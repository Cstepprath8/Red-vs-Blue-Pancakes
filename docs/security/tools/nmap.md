# Nmap

> Network and service discovery: see which ports and services are reachable from outside.

| Field | Value |
|---|---|
| Type | Offensive |
| Licence | Nmap Public Source License |
| Website | https://nmap.org/ |
| Documentation | https://nmap.org/book/man.html |

## What it is
The de facto open-source network scanner. It reports open ports, running services and
their versions, and can run scripts for deeper checks.

## Why we chose it
Precise, scriptable and reproducible, it is the standard first step to confirm that only
the ports you expect are reachable on your VM or cluster node.

## Installation (Ubuntu / Debian)
```bash
sudo apt update && sudo apt install -y nmap
```

## Usage (your own host only)
```bash
nmap -sS -sV -p- -T4 <YOUR_HOST_IP>     # full TCP port and service/version scan
```

## Verify
```bash
nmap --version
```

## Screenshot
Add a screenshot of your own scan here: `docs/evidence/NN-nmap.png`

## Maps to
OWASP A02 (Security Misconfiguration), CIS host hardening.

## Sources
- https://nmap.org/book/man.html
