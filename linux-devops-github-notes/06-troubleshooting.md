# 06 – Production Troubleshooting Scenarios

Use a safe, evidence-first approach. Do not restart services, kill processes or delete files before understanding impact and following the change/incident process.

## Scenario 1: Website is not opening
```bash
systemctl status nginx
ss -tuln
curl -v http://localhost
journalctl -u nginx -n 100
```
Check service state, listening port, local response and logs. Nginx may not be installed or may use a different configuration.

## Scenario 2: Disk space is high
```bash
df -h
sudo du -xhd1 /var 2>/dev/null
```
Identify the full filesystem and largest directories. Check log rotation and retention. Do not manually delete files without approval.

## Scenario 3: DNS is not resolving
```bash
getent hosts example.com
cat /etc/resolv.conf
ip route
```
Check the hostname, resolver configuration and network route.

## Scenario 4: Application port is not reachable
```bash
ss -tuln
nc -vz SERVER_IP PORT
```
Confirm the service is listening on the expected interface and port. Check host/network firewall rules and cloud security rules with the infrastructure team.

## Scenario 5: High memory or CPU
```bash
free -h
top
ps aux --sort=-%mem | head
ps aux --sort=-%cpu | head
```
Identify resource-consuming processes, compare with normal behaviour and inspect application logs/metrics before taking action.

## Incident notes template
- Incident/ticket ID:
- Date and time:
- Affected application/server:
- User impact:
- Symptoms and exact error:
- Checks performed:
- Findings/evidence:
- Action taken and approval:
- Current status:
- Follow-up/prevention:
