# Explanation of the fault:

## Windows:

The Windows computer was missing its default gateway setting, so it knew how to talk to things nearby but had no exit path to reach outside addresses or the shared folder. Adding 192.168.254.2 as the default gateway gave it that way out so external traffic and network access could go through. Now it can reach outside addresses again and won't be stuck without a route



## Linux:

The Linux computer already had a default gateway and an IP address set up, yet it still couldn't reach outside addresses like 8.8.8.8 or look up names properly. Its network config had static settings with a mismatched DNS server (192.168.254.2), and traffic wasn't getting out past the local network. Switching it to get its network settings automatically via DHCP is how we're testing to get it connecting properly for reporting



# Note:

Windows was much easier for me here because checking the IP, gateway, and routes in cmd felt more direct and less tedious than digging into Linux config files and tools like netplan and resolvectl when I was already tired. In bash I had to deal with file permissions, editing yaml configs and extra checks that took longer to figure out, even though bash gives plenty of info once you know where to look

