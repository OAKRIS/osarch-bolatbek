# Linux diagnostic table:

|Command|Expected|Got|Concluded|
|-|-|-|-|
|ip addr|a valid ip address|10.99.99.50|ip valid, located on a 10.x.x.x subnet instead of 192.168.x.x, ens33 is up|
|ip route|present default route|yes, default via 10.99.99.1|turns out static default route is already configured on linux|
|ping -c 4 8.8.8.8|no packet loss|100% packet loss, Destination Host Unreachable|external traffic fails even with default route set|
|ping 10.99.99.1|no packet loss|yes, 0% packet loss|gateway ip replies locally so the route to the gateway works but traffic still isnt getting past it to 8.8.8.8.|
|ping -c 4 google.com|reply|Temporary failure in name resolution|name resolution fail, likely a side effect of the routing issue rather than the main cause|
|resolvectl query google.com|resolved address|resolve call failed: lookup failed due to system error: no route to host|confirms the lookup hit a routing error, which points back to routing rather than dns itself|
|ip rule|normal routing rules|standard rules|-|
|ip route show table all|same static default route|default via 10.99.99.1|-|
|resolvectl status|dns matching with vm subnet|dns server is 192.168.254.2 on ens33 (10.99.99.50/24 is on 10.99.99.x)|dns points to 192.168.254.2 on a different subnet, which explains why it couldnt reach it and the external routing issue|
|ls -la /etc/netplan<br />cat /etc/netplan/01-netcfg.yaml|contents of the netplan config file|permission denied|arrrs(me) doesn't have permissons because etc/netplan owned by root|
|sudo cat /etc/netplan/01-netcfg.yaml|contents of the netplan config file|static ip 10.99.99.50/24, default route via 10.99.99.1, and nameserver 192.168.254.2|default route is written in netplan (aka not missing), so the block isnt a missing line in this file.|
|sudo ufw status|firewall off|yes, status: inactive|firewall isnt blocking the traffic|
|ip neigh|neighbor entries on the subnet|10.99.99.1...failed|nothing answered 10.99.99.1|
|sudo nano /etc/netplan/01-netcfg.yaml (replaced static settings with dhcp4: true) + ip addr + ping -c 4 8.8.8.8|a 192.168.254.x address and replies|address still 10.99.99.50, 100% packet loss|editing the file did not change the running network, need to check the change was saved and applied|
|sudo cat /etc/netplan/01-netcfg.yaml + sudo netplan apply|changes applied|-|-|
|ip addr<br />ping -c 4 8.8.8.8|a 192.168.254.x address and replies|yes, 192.168.254.130<br />0% packet loss|confirmation that the fix worked (reboot survived)|



