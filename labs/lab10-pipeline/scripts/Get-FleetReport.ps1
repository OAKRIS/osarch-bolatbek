$root      = Split-Path $PSScriptRoot -Parent
$staffPath = "$root\input\staff.csv"
$invPath   = "$root\input\inventory.csv"
$outDir    = "$root\output"
$outCsv    = "$outDir\fleet-clean.csv"
$outHtml   = "$outDir\fleet-report.html"
New-Item -ItemType Directory -Force -Path $outDir | Out-Null

$os   = Get-CimInstance Win32_OperatingSystem
$cs   = Get-CimInstance Win32_ComputerSystem
$disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"

$live = [PSCustomObject]@{
    Hostname   = $env:COMPUTERNAME
    OS         = "$($os.Caption) $($os.Version)"
    MemoryGB   = [math]::Round($cs.TotalPhysicalMemory / 1GB, 1)
    FreeDiskGB = [math]::Round($disk.FreeSpace / 1GB, 1)
    UptimeDays = [math]::Round((Get-Uptime).TotalDays, 1)
    LastUser   = $cs.UserName
}
$machines = @{}
foreach ($row in Import-Csv $invPath) {
    $m = [PSCustomObject]@{
        Hostname   = $row.Hostname.Trim()
        OS         = $row.OS.Trim()
        MemoryGB   = [double]$row.MemoryGB
        FreeDiskGB = [double]$row.FreeDiskGB
        UptimeDays = [double]$row.UptimeDays
    }
    if ($m.Hostname) { $machines[$m.Hostname] = $m }
}
$liveMachine = [PSCustomObject]@{
    Hostname   = $live.Hostname.Trim()
    OS         = $live.OS.Trim()
    MemoryGB   = [double]$live.MemoryGB
    FreeDiskGB = [double]$live.FreeDiskGB
    UptimeDays = [double]$live.UptimeDays
}
$machines[$liveMachine.Hostname] = $liveMachine
$deptMap = @{
    'it' = 'IT'; 'i.t.' = 'IT'; 'information technology' = 'IT'
    'finance' = 'Finance'; 'fin' = 'Finance'
    'hr' = 'HR'; 'human resources' = 'HR'
    'sales' = 'Sales'
    'logistics' = 'Logistics'
}
$staffRaw = @(Import-Csv $staffPath)
$rowsIn = $staffRaw.Count
$seen = @{}
$duplicatesRemoved = 0
$dupLog = @()
$lineNo = 1
$people = @()
foreach ($r in $staffRaw) {
    $lineNo++
    $id = $r.EmployeeId.Trim()

    if ($id) {
        if ($seen.ContainsKey($id)) {
            $duplicatesRemoved++
            $dupLog += [PSCustomObject]@{
                CsvLine    = $lineNo
                EmployeeId = $id
                FullName   = $r.FullName.Trim()
            }
            continue
        }
        $seen[$id] = $true
    }

    $issues = @()
    $fullName = $r.FullName.Trim()
    $email = $r.Email.Trim().ToLower()
    $hostName = $r.Hostname.Trim()
    $deptRaw = $r.Department.Trim()
    $hireRaw = $r.HireDate.Trim()

    if (-not $id) { $issues += 'empty EmployeeId' }
    if (-not $fullName) { $issues += 'empty FullName' }

    $dept = ''
    if (-not $deptRaw) { $issues += 'empty Department' }
    elseif ($deptMap.ContainsKey($deptRaw.ToLower())) { $dept = $deptMap[$deptRaw.ToLower()] }
    else { $dept = $deptRaw; $issues += "unknown Department '$deptRaw'" }

    $hire = ''
    if (-not $hireRaw) { $issues += 'empty HireDate' }
    else {
        $d = [datetime]::MinValue
        $formats = [string[]]('yyyy-MM-dd', 'dd.MM.yyyy')
        if ([datetime]::TryParseExact($hireRaw, $formats, [Globalization.CultureInfo]::InvariantCulture, [Globalization.DateTimeStyles]::None, [ref]$d)) {
            $hire = $d.ToString('yyyy-MM-dd')
        }
        else { $hire = $hireRaw; $issues += "invalid HireDate '$hireRaw'" }
    }

    $mach = $null
    if (-not $hostName) { $issues += 'empty Hostname' }
    elseif ($machines.ContainsKey($hostName)) { $mach = $machines[$hostName] }
    else { $issues += 'no machine report' }

    $people += [PSCustomObject]@{
        EmployeeId = $id
        FullName   = $fullName
        Department = $dept
        Email      = $email
        Hostname   = $hostName
        HireDate   = $hire
        OS         = if ($mach) { $mach.OS } else { $null }
        MemoryGB   = if ($mach) { $mach.MemoryGB } else { $null }
        FreeDiskGB = if ($mach) { $mach.FreeDiskGB } else { $null }
        UptimeDays = if ($mach) { $mach.UptimeDays } else { $null }
        Status     = if ($issues.Count) { 'FLAGGED' } else { 'OK' }
        Issue      = $issues -join '; '
    }
}
$people = @($people | Sort-Object Department, FullName)
$flagged = @($people | Where-Object Status -eq 'FLAGGED')
$ok = @($people | Where-Object Status -eq 'OK')
$balanced = ($rowsIn -eq ($ok.Count + $flagged.Count + $duplicatesRemoved))
if (-not $balanced) { Write-Warning "Row counts do not add up" }

$owner = @{}
foreach ($p in $people) {
    if ($p.Hostname -and -not $owner.ContainsKey($p.Hostname)) {
        $owner[$p.Hostname] = $p.FullName
    }
}
$noOwner = @($machines.Values | Where-Object { -not $owner.ContainsKey($_.Hostname) } | Sort-Object Hostname)

$attention = @()
foreach ($m in ($machines.Values | Sort-Object Hostname)) {
    if ([double]$m.FreeDiskGB -lt 10 -or [double]$m.UptimeDays -gt 30) {
        $attention += [PSCustomObject]@{
            Hostname   = $m.Hostname
            OS         = $m.OS
            FreeDiskGB = $m.FreeDiskGB
            UptimeDays = $m.UptimeDays
            Owner      = if ($owner.ContainsKey($m.Hostname)) { $owner[$m.Hostname] } else { '(no owner)' }
        }
    }
}
$cols = 'EmployeeId','FullName','Department','Email','Hostname','HireDate','OS','MemoryGB','FreeDiskGB','UptimeDays','Status','Issue'
$people | Select-Object -Property $cols | Export-Csv -Path $outCsv -NoTypeInformation -Encoding utf8BOM

function ConvertTo-Section($Title, $Rows, $Props) {
    $part = "<h2>$Title</h2>"
    if (@($Rows).Count -eq 0) { return "$part<p>None.</p>" }
    $table = $Rows | Select-Object -Property $Props | ConvertTo-Html -Fragment | Out-String
    return $part + $table.Replace('<table>', '<table border="1">')
}

$html = "<html><head><meta charset='utf-8'><title>Fleet report</title></head><body>"
$html += "<h1>Fleet report</h1>"
$html += "<p>Rows in: $rowsIn<br>"
$html += "Duplicates removed: $duplicatesRemoved<br>"
$html += "Rows flagged: $($flagged.Count)<br>"
$html += "Rows OK: $($ok.Count)</p>"

foreach ($g in ($people | Group-Object Department)) {
    $name = if ($g.Name) { $g.Name } else { '(no department)' }
    $html += ConvertTo-Section "$name ($($g.Count))" $g.Group @('EmployeeId','FullName','Email','Hostname','HireDate','Status','Issue')
}

$html += ConvertTo-Section 'Needs attention' $attention @('Hostname','OS','FreeDiskGB','UptimeDays','Owner')
$html += ConvertTo-Section 'Machines with no owner' $noOwner @('Hostname','OS','FreeDiskGB','UptimeDays')
$html += ConvertTo-Section 'Flagged rows' $flagged @('EmployeeId','FullName','Department','Hostname','HireDate','Issue')
$html += ConvertTo-Section 'Duplicates removed' $dupLog @('CsvLine','EmployeeId','FullName')
$html += "</body></html>"
$html | Set-Content -Path $outHtml -Encoding utf8
Write-Host "Rows in $rowsIn = OK $($ok.Count) + flagged $($flagged.Count) + duplicates $duplicatesRemoved"
Write-Host "Wrote $outCsv"
Write-Host "Wrote $outHtml"