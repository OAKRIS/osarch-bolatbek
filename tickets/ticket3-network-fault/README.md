# Ticket N3 — “The intern cannot see the shared folder”



## 1\. What was asked

From: Madina S. (Accounts)

Subject: internet not working on the new machines

The intern cannot open the shared folder and says the internet is

broken. I checked on my machine and everything is fine. Both new

computers have the problem. It was working on Friday. Please fix

today, we have reporting.



## 2\. What was actually needed

The request states that the intern cannot open a shared folder and says that the internet is broken on both new machines, with a deadline for today. However, it leaves out the IP addresses or hostnames of the two machines, the network path or IP of the shared folder, whether the machines are on the same subnet as Madina's computer, and whether any network changes happened over the weekend.



The request is wrong in blaming "the internet" as a whole thing. Accessing an internal shared folder uses the local office network, not the public internet. Since Madina's own computer works and these machines worked on Friday, it means the office network and file server are up, so the issues are in the two machines.



If I could ask Madina before starting, I would ask for the address of the shared folder, whether the new computers are connected to the same local network as hers, and whether anything works at all or if nothing connects. Without those answers, I assumed both machines need access to both the local office network and the internet, that each machine has its own broken network setting rather than a bad cable, and that any fix I make must be saved permanently so it still works after a restart.s

## 3\. What I did

**Since my current VMs did not have a pre-existing network issue, and the ticket requires an issue, I used Claude Sonnet 5.5 (free version) to create a script that randomly breaks the network so I could perform a genuine diagnostic.**



1. checking the internet connection on both vms
2. creating snapshots for both vms
3. powershell -ExecutionPolicy Bypass -File C:\\Users\\arrrs\\Desktop\\break-windows.ps1
4. ip addr
5. ipconfig
6. ipconfig -all
7. ping 8.8.8.8
8. ping google.com
9. sudo ip route add default via
10. ip route
11. route print -4
12. nslookup google.com
13. ping 192.168.254.2
14. route add 0.0.0.0 mask 0.0.0.0 192.168.254.2
15. route print -4
16. ping 8.8.8.8
17. ipconfig
18. sudo bash \~/break-linux.sh
19. ip addr
20. ip route
21. ping -c 4 8.8.8.8
22. ping 10.99.99.1
23. ping -c 4 google.com
24. resolvectl query google.com
25. ip rule
26. ip route show table all
27. resolvectl status
28. ls -la /etc/netplan
29. cat /etc/netplan/01-netcfg.yaml
30. sudo cat /etc/netplan/01-netcfg.yaml
31. sudo ufw status
32. ip neigh
33. sudo nano /etc/netplan/01-netcfg.yaml
34. ip addr
35. ping -c 4 8.8.8.8
36. sudo cat /etc/netplan/01-netcfg.yaml
37. sudo netplan apply
38. ip addr
39. ping -c 4 8.8.8.8

## 4\. Evidence

tickets/ticket3-network-fault/transcript-windows.md — cmd diagnostics steps

tickets/ticket3-network-fault/transcript-linux.md — bash diagnostics steps

tickets/ticket3-network-fault/explanation.md — three sentence explanations for madina

tickets/ticket3-network-fault/evidence/ — OSArch\_Tickets\_EN.pdf did not state what evidence is supposed to go in the folder

## 5\. What I would do differently

next time id at least grab a quick screenshot of what I saw even though the pdf doesnt spell out what goes in evidence folder, because leaving it empty seems suspicious and I kind of regret not saving anything to back up my steps

