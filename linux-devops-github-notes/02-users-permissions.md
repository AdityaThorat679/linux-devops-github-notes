# 02 – Users, Groups and Permissions

## User and identity commands
| Command | Meaning |
|---|---|
| `whoami` | Show effective current username |
| `id` | Show user ID and group IDs |
| `who` | Show logged-in sessions |
| `groups` | Show groups for current user |
| `getent passwd USER` | Look up a user account |
| `sudo COMMAND` | Run a command with elevated privileges, if authorised |

Account administration examples (usually require `sudo`):
```bash
sudo useradd -m trainee       # Create user with home directory
sudo passwd trainee           # Set/change password
sudo usermod -aG sudo trainee # Add user to sudo group (Ubuntu)
sudo userdel trainee          # Delete user; review data/home implications first
```

## Permission basics
Linux permissions apply to:
- `u`: owner (user)
- `g`: group
- `o`: others

Permission letters:
- `r`: read
- `w`: write
- `x`: execute (for directories, permits traversal)

Example:
```bash
ls -l script.sh
chmod u+x script.sh
chmod 755 script.sh
```

Numeric permissions:
| Number | Permission |
|---:|---|
| 0 | `---` |
| 1 | `--x` |
| 2 | `-w-` |
| 3 | `-wx` |
| 4 | `r--` |
| 5 | `r-x` |
| 6 | `rw-` |
| 7 | `rwx` |

`chmod 755 file` means owner has `rwx`; group and others have `r-x`.

Ownership:
```bash
sudo chown USER:GROUP FILE
sudo chown -R USER:GROUP DIRECTORY
```

**Interview point:** `chmod` changes permissions; `chown` changes ownership. Avoid broad permissions such as `chmod 777` on production files unless there is a justified, reviewed need.
