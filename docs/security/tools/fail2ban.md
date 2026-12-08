# Fail2ban

> Blocks brute-force attempts by banning IPs after repeated failed logins.

| Field | Value |
|---|---|
| Type | Defensive |
| Licence | GPL-2.0 |
| Website | https://github.com/fail2ban/fail2ban |
| Documentation | https://github.com/fail2ban/fail2ban/wiki |

## What it is
A lightweight open-source service that watches logs and bans IPs that fail to authenticate
too often (SSH and web logins).

## Why we chose it
It is the control that answers the weak-login findings from the Hydra test.

## Installation (Ubuntu / Debian)
```bash
sudo apt install -y fail2ban
```

## Usage
Add a jail for the application's auth log, then check it:
```bash
sudo fail2ban-client status
```

## Verify
Trigger a few failed logins and confirm the ban appears in the status output.

## Screenshot
Add a screenshot of a ban here: `docs/evidence/NN-fail2ban.png`

## Maps to
OWASP A07 (Authentication Failures), A09.

## Sources
- https://github.com/fail2ban/fail2ban
