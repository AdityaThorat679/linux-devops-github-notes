# 01 – Linux Basics and Filesystem

## What is Linux?
Linux is an open-source operating-system kernel. Linux distributions such as Ubuntu package the kernel with system tools and applications. Linux is widely used on servers, cloud platforms and DevOps infrastructure.

## Why DevOps engineers use Linux
- Manage servers and application environments.
- Inspect logs and troubleshoot failures.
- Manage users, permissions, processes and services.
- Automate repetitive work with shell scripts.
- Work with cloud virtual machines and containers.

## Shell and terminal
- **Terminal:** the application/window where you type commands.
- **Shell:** the program that interprets commands, for example Bash.
- **Bash:** a commonly used command-line shell.

## Navigation commands
| Command | Meaning | Example |
|---|---|---|
| `pwd` | Print current directory | `pwd` |
| `ls` | List files | `ls -l` |
| `ls -a` | Include hidden files | `ls -la` |
| `cd DIR` | Change directory | `cd /var/log` |
| `cd ..` | Go to parent directory | `cd ..` |
| `cd ~` | Go to home directory | `cd ~` |

## Create, view, copy, move and remove
| Command | Meaning | Example |
|---|---|---|
| `mkdir DIR` | Create directory | `mkdir practice` |
| `mkdir -p a/b` | Create nested directories | `mkdir -p app/logs` |
| `touch FILE` | Create empty file/update timestamp | `touch app.log` |
| `cat FILE` | Print file contents | `cat app.log` |
| `less FILE` | Read file page by page | `less app.log` |
| `cp SRC DEST` | Copy | `cp app.log app.bak` |
| `mv SRC DEST` | Move or rename | `mv old.txt new.txt` |
| `rm FILE` | Delete a file | `rm test.txt` |
| `rmdir DIR` | Remove an empty directory | `rmdir empty-dir` |

**Caution:** `rm -r` recursively deletes directories. Avoid `rm -rf` unless you have verified the exact path and understand the consequences.

## Search and inspect
```bash
find . -name "*.log"          # Find log files below current directory
grep "ERROR" application.log  # Find lines containing ERROR
head -n 20 application.log    # First 20 lines
tail -n 50 application.log    # Last 50 lines
tail -f application.log       # Follow new log lines
```

## Paths
- **Absolute path:** starts from `/`, e.g. `/var/log/syslog`.
- **Relative path:** starts from the current directory, e.g. `logs/app.log`.
- `.` means current directory; `..` means parent directory; `~` means your home directory.

## Quick practice
```bash
mkdir -p ~/linux-practice/logs
cd ~/linux-practice
touch logs/application.log
echo "Application started" >> logs/application.log
cat logs/application.log
pwd
ls -R
```
