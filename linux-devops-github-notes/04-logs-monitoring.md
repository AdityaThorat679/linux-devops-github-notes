# 04 – Logs and Server Monitoring

## Why logs matter
Logs record events from the operating system, services and applications. They help identify errors, authentication failures and service problems.

Common Ubuntu locations:
- `/var/log/syslog`: general system messages (when rsyslog is configured).
- `/var/log/auth.log`: authentication and authorisation events.
- `/var/log/kern.log`: kernel messages (if configured).
- `/var/log/`: general log directory.
- Application-specific log paths depend on the application.

## Log commands
```bash
tail -n 100 /var/log/syslog
tail -f /path/to/application.log
grep -i "error" /path/to/application.log
grep -in "failed" /path/to/application.log
less /path/to/application.log
journalctl -u ssh -n 100
journalctl -u ssh -f
```

## Resource monitoring
| Command | What it shows |
|---|---|
| `df -h` | Filesystem disk usage |
| `du -sh DIRECTORY` | Total size of a directory |
| `free -h` | Memory and swap summary |
| `uptime` | Uptime and load averages |
| `top` | Live CPU/process view |
| `lscpu` | CPU details |
| `uname -a` | Kernel/system information |

## Production checks
1. Check disk: `df -h`.
2. Identify large directories: `sudo du -xhd1 /var 2>/dev/null`.
3. Check memory: `free -h`.
4. Check load/processes: `uptime` and `top`.
5. Check service status and logs.
6. Record findings before making changes.

Do not delete production logs blindly. Follow retention rules and confirm with the responsible team.
