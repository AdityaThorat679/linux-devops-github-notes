# 03 – Processes and Services

## Process
A process is a running instance of a program. Each process has a process ID (PID).

| Command | Meaning |
|---|---|
| `ps -ef` | List processes |
| `ps aux` | Detailed process list (common Linux format) |
| `top` | Live process/resource view |
| `pgrep -a nginx` | Find matching process names |
| `kill PID` | Send the default TERM signal |
| `kill -9 PID` | Send KILL; use only when graceful termination fails |

## Services with systemd
A service is commonly a background program managed by the service manager.

```bash
systemctl status ssh
sudo systemctl start ssh
sudo systemctl stop ssh
sudo systemctl restart ssh
sudo systemctl enable ssh
sudo systemctl disable ssh
```

- `start`: start now.
- `stop`: stop now.
- `restart`: restart now.
- `status`: inspect current state and recent messages.
- `enable`: configure start at boot.
- `disable`: remove automatic start at boot.

The service name differs by distribution and installation. For example, Nginx may use `nginx`; SSH server on Ubuntu commonly uses `ssh`.

## Interview scenario
**An application is not responding. What do you check?**
1. Check the service: `systemctl status SERVICE`.
2. Check processes: `ps -ef | grep PROCESS`.
3. Inspect service logs: `journalctl -u SERVICE -n 100`.
4. Check listening ports: `ss -tulnp`.
5. Check application logs and recent deployment/configuration changes.
