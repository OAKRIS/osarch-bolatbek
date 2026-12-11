# Lab N ─ 09 The help-system scavenger hunt



Machine: DESKTOP-7PPNPK6

Date: 11.12.2026



## Result:

## Q1

**Answer:** *Stop-Service* is the cmdlet that stops a running service, parameter *Force* stops when other services depend on it

**Path:** Get-Command \*service\*, Get-Help Stop-Service -Examples, Get-Help Stop-Service -Parameter Force



## Q2

**Answer:** *Get-Command -Noun Process*, finds commands by noun

**Path:** Get-Command \*service\*, Get-Help Get-Command -Examples, Get-Help Get-Command -Parameter \*, Get-Command \*service\*, Get-Command \*process\*, Get-Command -Noun Process



## Q3

**Answer:** *Depth* parameter limits the number of subfolder levels aka how deep it goes, *Recurse* goes into the subfolders

**Path:** Get-Help Get-ChildItem -Examples, Get-Help Get-ChildItem -Parameter Depth, Get-Help Get-ChildItem -Parameter Recurse



## Q4

**Answer:** *Get-ChildItem -Hidden,* only hidden items

**Path:** Get-Help Get-ChildItem -Examples, Get-Help Get-ChildItem -Parameter Force, Get-Help Get-ChildItem -Parameter Hidden



## Q5

**Answer:** ? -> Where-Object, % -> ForEach-Object, sort -> Sort-Object

**Path:** Get-Alias ?, Get-Alias %, Get-Alias sort



## Q6

**Answer:** *Get-Content* cmdlet with *-Tail* 10 parameter, last 10 lines of a text file

**Path:** Get-Command \*Get\*, Get-Help Get-Content -Examples, Get-Help Get-Content -Parameter Tail



## Q7

**Answer:** *about\_Comparison\_Operators* explains comparison operators, -*ceq* operator tests quality case sensitively

**Path:** Get-Help about\_\*operator\*, Get-Help about\_Comparison\_Operators -Examples



## Q8

**Answer:** *WS = WorkingSet64* holds the memory used by process in bytes

**Path:** Get-Process \*, Get-Process | Get-Member



## Q9

**Answer:** Get-Process | Sort-Object CPU -Descending | Select-Object -First 5 Name, CPU | Format-List \*

**Path:** Get-Process \*, Get-Help Get-Process -Examples, Get-Command \*Sort\*, Get-Help Sort-Object -Examples, Get-Help Select-Object -Examples



## Q10

**Answer:** *Test-NetConnection* checks, *-port* takes the port

**Path:** Get-Command \*port\*, Get-Help Test-NetConnection -Examples, Get-Help Test-Connection -Examples, Get-Help Test-NetConnection -Parameter Port



## Q11

**Answer:** *Import-Csv* cmdlet reads the csv file into objects, *-Delimiter* reads files separated by semicolons

**Path:** Get-Command \*csv\*, Get-Help Import-Csv -Examples, Get-Help Import-Csv -Parameter Delimiter



## Q12

**Answer:** *Get-ExecutionPolicy -List* current execution policy, about\_Execution\_Policies explains the scopes

**Path:** Get-Help about\_\*operator\*, Get-Help about\_\*execution\*, Get-Help about\_Execution\_Policies -Examples, Get-Help Get-ExecutionPolicy -Examples, Get-Help Get-ExecutionPolicy -Parameter List



## Q13

**Answer:** *Get-WinEvent -LogName System -MaxEvents 20*, 20 most recent entries of the System event log

**Path:** Get-Command \*event\*, Get-Help Get-WinEvent -Examples, Get-Help Get-WinEvent -Parameter MaxEvents, Get-WinEvent -LogName System -MaxEvents 20



## Q14

**Answer:** *Get-Date* returns a System.DateTime object, the method is *.AddDays(30)*

**Path:** Get-Help Get-Date -Examples, Get-Date | Get-Member, Get-Help Get-Date -Parameter Date



## Q15

**Answer:** *-WhatIf* shows what it would do without doing it, documented in *about\_CommonParameters*

**Path:** Get-Help about\_\*parameter\*, Get-Help about\_CommonParameters -Examples



## CMD:

### Q4

**Answer:** dir /a:h

**Path:** dir /?, dir /a:h

For Q4 dir /? gave a table for /a that showed h as hidden files with no example. Powershell explained the equivalent in a sentence and showed it in use. help in cmd did show the command, but in order to test it it had to be ran, as opposed to powershell, which is more convenient in this case.



### Q6

**Answer:** cmd has no built-in equivalent

**Path:** help, more /?, find/?

For Q6 help listed every available command but none of them read the end of a file. more /? described a pager that started from the beginning and find /? described string searching. Nothing in those pages mentioned last reading from the end.Get-Help Get-Content -Parameter Tail in PowerShell answered it in one step with clear description. cmd help system gave me no path to prove the capability was missing, I had to read three separate help pages and conclude the absence myself



### Q13

**Answer:** cmd has no built-in equivalent in help

**Path:** help

For Q13 help listed every CMD command and none of them read the System event log. PowerShell's Get-WinEvent -LogName System -MaxEvents 20 was fully explained in Get-Help Get-WinEvent -Examples. cmd gave me no path to this answer at all, so PowerShell was clearly easier



## What did not work the first time:

md-equivalents.txt only contained the final question's help output, because I used > on accident for the last redirect, which overwrote the file. Issue is > overwrites and >> appends. I repeated the commands and double checked >>.



## Evidence:

evidence/cmd-equivalents.txt ─ outputs of the cmd help

