# Lab N ─ 07



Machine: DESKTOP-7PPNPK6

Date: 29.11.2026



## Result:





|#|challenge|command|time|
|-|-|-|-|
|1|Print the full path of the directory you are in.|cd|2.59|
|2|Show the name of this computer and the account you are logged in as.|whoami<br />hostname|12.84|
|3|With one command, create C:\\dojo\\logs\\old and C:\\dojo\\backup.|mkdir C:\\dojo\\logs\\old C:\\dojo\\backup|1:15.33|
|4|With one line, create C:\\dojo\\notes.txt containing “dojo started” on the first line and the current time on the second.|(echo dojo started \& echo %time%) > C:\\dojo\\notes.txt|2:04.4|
|5|Show the full path of the ping program that runs when you type ping.|where ping|2:45.62|
|6|Show your IPv4 address, default gateway and DNS servers — and no other lines of ipconfig’s output.|ipconfig \| findstr /c:"IPv4" /c:"Default Gateway" /c:"DNS Servers"|5:30.02|
|7|Save the list of running processes to C:\\dojo\\procs.txt, then print how many lines the file has.|tasklist > C:\\dojo\\procs.txt<br />find /c /v "" C:\\dojo\\procs.txt|7:07.12|
|8|Start Notepad from the shell, find its PID, and end it by PID.|start notepad<br />tasklist \| findstr /i notepad<br />taskkill /f /pid 13268|9:51.60|
|9|Print only the ERROR lines of app.log.|findstr "ERROR" C:\\dojo\\logs\\app.lo|11:00.60|
|10|Print how many lines of app.log are not INFO lines. A number, not the lines.|findstr /v "INFO" C:\\dojo\\logs\\app.log \| find /c /v ""|12:05.09|
|11|Copy app.log into C:\\dojo\\backup, then show the size of both copies with one dir command.|copy C:\\dojo\\logs\\app.log C:\\dojo\\backup<br />dir C:\\dojo\\logs\\app.log C:\\dojo\\backup|13:18.91|
|12|Run dir C:\\nothing-here so that nothing appears on screen and the error message ends up in C:\\dojo\\errors.txt.|type dir C:\\nothing-here 2> C:\\dojo\\errors.txt<br />type C:\\dojo\\errors.txt|15:46.12|
|13|In one line: ping your gateway once and print “gateway OK” if it answers, otherwise “gateway DOWN”. Nothing else on screen.|ping -n 1 192.168.254.1 \| findstr TTL= > nul \&\& echo gateway OK \|\| echo gateway DOWN|18:59.38|
|14|Print every line of app.log that mentions user1, case-insensitive, with line numbers. Explain why there is more than one.|findstr /i /n "user1" C:\\dojo\\logs\\app.log|21:05.12|
|15|Print scores.txt sorted from the highest score to the lowest.|sort /r C:\\dojo\\scores.txt|21:49.08|
|16|List only the processes using more than 50 MB of memory.|tasklist /FI "memusage gt 51200"|23:34.82|
|17|Find which process is listening on TCP port 135. Give its name, not just its PID.|netstat  -ano \| findstr ":135" \| findstr LISTENING<br />tasklist /fi "pid eq 1392"|26:03.45|
|18|Make the name dojo.test resolve to 127.0.0.1 on this machine, prove it with ping, then undo the change and prove that too. You need an elevated prompt — the UAC consent box is the one window you may click today.|echo 127.0.0.1 dojo.test >> C:\\Windows\\System32\\drivers\\etc\\hosts<br />ping -n 1 dojo.test<br />findstr /v "dojo.test" C:\\Windows\\System32\\drivers\\etc\\hosts > C:\\dojo\\hosts.tmp<br />copy /y C:\\dojo\\hosts.tmp C:\\Windows\\System32\\drivers\\etc\\hosts<br />ipconfig /flushdns<br />ping -n 1 dojo.test|31:18.12<br />38:25.49|
|19|List every file (not directory) under C:\\dojo, including subfolders, with its path and its size in bytes.|for /r C:\\dojo %f in (\*) do @echo %f %\~zf|41:15.83|
|20|Mirror C:\\dojo\\logs to C:\\dojo\\backup\\logs with a log file at C:\\dojo\\robocopy.log. Add a file to the source, mirror; delete it, mirror; mirror once more. Print the exit code after each run and explain each one.|robocopy C:\\dojo\\logs C:\\dojo\\backup\\logs /MIR /LOG+:C:\\dojo\\robocopy.log<br />echo run 1 exit code: %errorlevel%<br />echo run 2 exit code: %errorlevel%<br />echo run 3 exit code: %errorlevel%<br />echo run 4 exit code: %errorlevel%|53:44.88|



Explanation for №14:

"user1" is a substring, so it also matches user10–user19 and the ERROR and WARN lines for user1 match too



Explanation for №20:

run 1 exit code: 1 - files were copied

run 2 exit code: 1 - new file was copied

run 3 exit code: 2 - deleted file was in the backup so the mirror removed it

run 4 exit code: 0 - folders were identical, no changes took place



## What did  not work the first time:

Opened winshell instead of cmd so the first "for ..." commands did not work. Redid first steps in cmd.

On the first run during 4th challenge overwrote the output-all-challenges.txt file on accident (> vs >>). Started the challenge from the beginning after clearing the output-all-challenges.txt.



## Evidence:

evidence/screenshots - screenshots of the solutions and outputs of all challenges

evidence/output-all-challenges - commands output for each challenge

