# 05 – Networking Basics for DevOps

## Core terms
- **IP address:** logical address used to identify an interface on an IP network.
- **Private IP:** address used inside private networks; not directly routable across the public internet.
- **Public IP:** globally routable internet address.
- **DNS:** translates names such as `example.com` into IP addresses.
- **DHCP:** automatically provides IP configuration to clients.
- **Gateway:** next-hop device used to reach other networks.
- **Subnet:** a logical range of IP addresses.
- **Firewall:** allows or blocks traffic according to rules.
- **Port:** identifies a service/application endpoint on a host.
- **SSH:** secure remote administration protocol.

## Useful commands
```bash
ip addr                  # Show interface addresses
ip route                 # Show routing table/default gateway
hostname -I              # Show assigned IP addresses
ping -c 4 example.com     # Test reachability (ICMP may be blocked)
getent hosts example.com # Test name resolution
nslookup example.com     # DNS lookup (if installed)
dig example.com          # Detailed DNS lookup (if installed)
curl -I https://example.com # Test an HTTP(S) response
ss -tuln                 # Show listening TCP/UDP sockets
nc -vz HOST PORT         # Test TCP connection (if netcat is installed)
```

## Common ports to remember
| Port | Common service |
|---:|---|
| 20/21 | FTP data/control |
| 22 | SSH |
| 25 | SMTP |
| 53 | DNS |
| 67/68 | DHCP |
| 80 | HTTP |
| 110 | POP3 |
| 123 | NTP |
| 143 | IMAP |
| 443 | HTTPS |
| 3306 | MySQL |
| 5432 | PostgreSQL |
| 1521 | Oracle Database |
| 3389 | RDP |
| 8080 | Common alternate web/application port |

Ports can be changed by configuration; these are common defaults.

## TCP vs UDP
- **TCP:** connection-oriented, reliable byte stream, preserves order.
- **UDP:** connectionless datagrams; delivery and ordering are not guaranteed by UDP itself.
- DNS commonly uses UDP, but can also use TCP. HTTP/3 uses QUIC over UDP.

## HTTP vs HTTPS
- HTTP commonly uses port 80.
- HTTPS commonly uses port 443 and protects traffic using TLS.
- HTTPS provides encryption and server authentication when correctly configured.

## OSI model
| Layer | Name | Examples/concepts |
|---:|---|---|
| 7 | Application | HTTP, DNS |
| 6 | Presentation | Data format, encryption concepts |
| 5 | Session | Session management |
| 4 | Transport | TCP, UDP |
| 3 | Network | IP, routing |
| 2 | Data Link | Ethernet, MAC |
| 1 | Physical | Cables, radio, signals |

## Troubleshooting sequence
1. Is the host/interface configured? `ip addr`
2. Is a route available? `ip route`
3. Does name resolution work? `getent hosts HOST`
4. Is the destination reachable? `ping` (where permitted)
5. Is the service port reachable? `nc -vz HOST PORT`
6. Does the application respond? `curl -v URL`
