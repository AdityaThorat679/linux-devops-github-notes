# 07 – Linux and Networking Interview Revision

Try answering before reading the short answer.

1. **What is Linux?**  
   Linux is an open-source kernel used by Linux operating-system distributions, commonly used for servers and cloud workloads.

2. **What is the difference between a terminal and a shell?**  
   A terminal provides the interface; a shell interprets and executes commands.

3. **What does `pwd` do?**  
   Prints the current working directory.

4. **What is the difference between `df` and `du`?**  
   `df` reports filesystem space; `du` estimates space used by files/directories.

5. **What is a process?**  
   A running instance of a program.

6. **What is a daemon/service?**  
   A background process that provides a service; it may be managed by systemd.

7. **What does `chmod` do?**  
   Changes file or directory permissions.

8. **What does `chown` do?**  
   Changes file or directory ownership.

9. **How do you follow a log file live?**  
   Use `tail -f FILE`.

10. **What is SSH used for?**  
    Secure remote login and command execution.

11. **What is DNS?**  
    The Domain Name System resolves domain names to IP addresses and other records.

12. **What is the default SSH port?**  
    TCP port 22 by default.

13. **What is the difference between TCP and UDP?**  
    TCP provides a reliable ordered byte stream; UDP provides connectionless datagrams without built-in delivery/order guarantees.

14. **What is a firewall?**  
    A control that permits or blocks network traffic according to rules.

15. **How would you troubleshoot a service that is down?**  
    Check service status, processes, listening ports, logs, dependencies and recent changes; follow the incident/change process before making changes.

## Quick command recall
```bash
pwd
ls -la
whoami
id
df -h
du -sh DIRECTORY
free -h
uptime
ps -ef
top
systemctl status SERVICE
journalctl -u SERVICE -n 100
ip addr
ip route
ss -tuln
getent hosts example.com
curl -I https://example.com
```
