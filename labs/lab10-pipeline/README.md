# Lab N ─ 10 The fleet report



Machine: DESKTOP-7PPNPK6

Date: 19.12.2026



## Result:

## How to run it:

Needs PowerShell 7 (pwsh) on Windows because it uses Get-CimInstance to grab live system info.

I run it from $HOME like this:

\& 'C:\\Users\\bolat\\osarch-bolatbek\\labs\\lab10-pipeline\\scripts\\Get-FleetReport.ps1'



## What was wrong with the input:

|Problem|How i found it|Rows|What the script does|
|-|-|-|-|
|two EmployeeIDs twice|Import-Csv input\\staff.csv \| Group-Object EmployeeId \| Where-Object Count -gt 1<br /><br />Select-String -Path input\\staff.csv -Pattern "E1007\|E1015"|8-9, 17-18|removes the second occurrence|
|department names spelled multiple ways<br />(FIN, Finance, finance, HR, Human Resources, I.T., Information Technology, it, IT, Logistics, Sales, sales)|Import-Csv input\\staff.csv \| Group-Object Department -CaseSensitive<br /><br />Select-String -Path input\\staff.csv -Pattern "FIN\|Finance\|finance\|HR\|Human Resources\|I.T.\|Information Technology\|it\|IT\|Logistics\|Sales\|sales"|2-26|assigns one name for each department|
|empty required fields|Import-Csv input\\staff.csv \| Where-Object { $\_.PSObject.Properties.Value -contains '' }<br /><br />Select-String -Path input\\staff.csv -Pattern "b.tokayev@innotech.kz\|a.dzhaksybekov@innotech.kz\|l.suleimenova@innotech.kz"|16, 19, 20|sets as "status = FLAGGED"|
|email with capital letters<br />(A.Tulegenova@INNOTECH.KZ)|Import-Csv input\\staff.csv \| Where-Object { $\_.Email -cmatch '\[A-Z]' } \| Select-Object EmployeeId, Email<br /><br />Select-String -Path input\\staff.csv -Pattern "E1009"|11|converts to lowercase|
|dates not in yyyy-mm-dd format<br />(15.03.2020, 01.07.2021, 03/04/2023, 2023-02-30, 22.11.2019)|Import-Csv input\\staff.csv \| Where-Object HireDate -notmatch '^\\d{4}-\\d{2}-\\d{2}$' \| Select-Object EmployeeId, HireDate<br /><br />Select-String -Path input\\staff.csv -Pattern "E1009\|E1003\|E1011\|E1020"|4, 11, 13, 21, 23|converts to right format (except 03/04/2023, its ambiguous so it gets flagged, and 2023-02-30 date doesn't exist so it gets flagged)|
|trailing spaces<br />(" finance ", "sales ", "zarina kenzhebekova ")|Import-Csv input\\staff.csv \| Where-Object { $\_.PSObject.Properties.Value \| Where-Object { $\_ -ne $\_.Trim() } }<br /><br />Select-String -Path input\\staff.csv -Pattern "E1006\|E1011\|E1015"|7, 13, 18|trims whitespace|
|staff hostnames not in inventory|Import-Csv input\\staff.csv \| Where-Object { $\_.Hostname.Trim() -and $\_.Hostname.Trim() -notin (Import-Csv input\\inventory.csv).Hostname } \| Select-Object EmployeeId, Hostname<br /><br />Select-String -Path input\\staff.csv -Pattern "E1001\| \|E1018\|E1019"|19, 21, 22|leaves machine columns empty and adds "no machine report"|



## Rows:

Rows in: 25

Duplicates removed: 2

Rows flagged: 6

Rows OK: 17

flagged rows:

E1011,Kamila Ismailova,sales ,k.ismailova@innotech.kz,ALM-SAL-02,03/04/2023 ─ ambiguous date format

E1014,Bauyrzhan Tokayev,Logistics,b.tokayev@innotech.kz,,2023-01-09 ─ empty hostname

,Arman Dzhaksybekov,Sales,a.dzhaksybekov@innotech.kz,ALM-SAL-04,2022-07-01 ─ missing employeeid

E1017,Leila Suleimenova,,l.suleimenova@innotech.kz,ALM-FIN-04,2021-03-15 ─ missing department

E1018,Olzhas Baimukhanov,Finance,o.baimukhanov@innotech.kz,ALM-FIN-05,2023-02-30 ─ impossible date, feb 30 doesn't exist

E1019,Assel Nurpeisova,HR,a.nurpeisova@innotech.kz,ALM-HR-03,2024-09-02 ─ no matching machine report



## What did not work the first time:

at first I tried typing Win32\_OperatingSystem:, Win32\_ComputerSystem:, and free -b straight into PowerShell, and it kept giving me "term not recognized" errors. I thought they were just normal commands I could copy from the table, not realizing the first two are CIM classes and free -b is only for Linux/macOS. I fixed it by using Get-CimInstance to actually query those classes and pull the properties I needed

