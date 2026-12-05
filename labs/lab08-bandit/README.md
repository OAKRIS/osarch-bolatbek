# Lab N ─ 08



Machine: DESKTOP-7PPNPK6

Date: 05.12.2026



## Result:



|Level|Command|Reasoning|
|-|-|-|
|0|ssh bandit0@bandit.labs.overthewire.org -p 2220|The server listens on 2220, not the default 22, so the port has to be given with -p|
|1|cat ./-|Just - means standard input to cat, so the path ./- is needed to make it read the file|
|2|cat ./"--spaces in this filename--"|quotes keep the spaces inside one argument, and ./ stops the leading dashes being read as an option|
|3|ls -a inhere<br />cat inhere/...Hiding-From-You|names that start with a dot are hidden from ls, la -a makes them visible|
|4|cd inhere<br />file ./\*<br />cat ./-file07|file inspects the contents rather than the name, which shows the only file that is readable text, aka ascii|
|5|find inhere -type f -size 1033c ! -executable<br />cat inhere/maybehere07/.file2|find can filter by size in bytes and exclude executables, which narrows many files down to the target|
|6|find / -type f -user bandit7 -group bandit6 -size 33c 2>/dev/null<br />cat /var/lib/dpkg/info/bandit7.password|Searching from / by owner, group and size identifies the file, 2>/dev/null discards the "permission denied" errors.|
|7|cat data.txt \| grep millionth|grep prints only the lines that contain the given word, so the password next to it appears without reading the whole file|
|8|sort data.txt \| uniq -u|uniq only compares neighbouring lines, sort groups the copies and -u keeps the line that occurs once|
|9|strings data.txt \| grep "==="|strings extracts printable text from binary data, grep picks the lines marked with = signs.|
|10|base64 --decode data.txt|Base64 is a reversible encoding, so decoding restores the original text without the key|
|11|cat data.txt \| tr '\[A-Za-z]' '\[N-ZA-Mn-za-m]'|The text is shifted by 13 letters and since the alphabet has 26, tr shifting by 13 again reverses it for both cases|
|12|cd /tmp<br />mktemp -d<br />cd /tmp/tmp.zbyLAAUi7R<br />cp \~/data.txt .<br />xxd -r data.txt jstdata<br />mv jstdata jstdata.gz / gzip -d jstdata.gz / file jstdata<br />mv jstdata jstdata.bz2 / bzip2 -d jstdata.bz2 / file jstdata<br />mv jstdata jstdata.tar / tar -xf jstdata.tar / file jstdata<br />tar -xf data5.bin / bzip2 -d data6.bin<br />tar -xf data6.bin.out / mv data8.bin data8.gz / gzip -d data8.gz<br />ca data8|The home directory is read-only, xxd -r turns the hex dump back into binary, file identifies each compression layer so the matching tool can remove it, until the result is plain text|



## What did not work the first time:

Ran bash and shellcheck in powershell, which failed. git bash was not in the system path and shellcheck was not installed locally, i did not read the brief entirely. Script was validated via shellcheck.net, terminal session for script-run-level-5.txt was copied by hand.



## Evidence:

evidence/script-run-level-5.txt ─ terminal session proving the script successfully connects to bandit Level 5 and runs basic commands

evidence/script-run-no-argument.txt ─ terminal output showing that script refuses to run with a usage message and a non-zero exit code when no level argument is given

evidence/shellcheck-clean.txt ─ confirmation that script passed shellcheck static analysis with zero errors

