# Windows diagnostic table:

|Command|Expected|Got|Concluded|
|-|-|-|-|
|ipconfig|missing or invalid ip address|IPv4 Address. . . . . . . . . . . : 192.168.254.128 (valid),<br />Default gateway is blank|local subnet traffic is fine, interface is up. no default gateway means vm cant route traffic outside local subnet, no internet access|
|ipconfig -all|disabled dhcp|DHCP Enabled. . . . . . . . . . . : No|machine is not getting network settings automatically|
|ping 8.8.8.8|no reply|Packets: Sent = 4, Received = 0, Lost = 4 (100% loss)|traffic cant reach external addresses|
|route print -4|absent default route|default route is missing, Persistent Routes is None|absent route explains packet loss, traffic outside 192.168.254.0/24 has no gateway to forward it to|
|nslookup google.com|ip addresses for google.com from dns|returned ipv6 and ipv4 addresses via 192.168.254.2|dns lookup works, so name resolution isnt the problem, 192.168.254.2 is also a candidate gateway IP worth testing|
|ping 192.168.254.2|reply|Packets: Sent = 4, Received = 4, Lost = 0 (0% loss),|its reachable on the local subnet, works as a gateway candidate|
|route add 0.0.0.0 mask 0.0.0.0 192.168.254.2|-|OK!|192.168.254.2 is added as the default route|
|route print -4|default route present|yes, 0.0.0.0|default route is in place, the VM has a path out|
|ping 8.8.8.8|0% loss|yes, Packets: Sent = 4, Received = 4, Lost = 0 (0% loss),|external ping works, missing default route was the issue|
|ipconfig|default gateway is present|Default Gateway . . . . . . . . . : 192.168.254.2|default gateway is set to 192.168.254.2 on the interface|
|route -p add 0.0.0.0 mask 0.0.0.0 192.168.254.2 |persistent route saved|OK!|adding -p saves the default route permanently, as changes did not persist after the first reboot|
|reboot, ping 8.8.8.8|0% loss|yes, Packets: Sent = 4, Received = 4, Lost = 0 (0% loss)|fix survived the reboot|



