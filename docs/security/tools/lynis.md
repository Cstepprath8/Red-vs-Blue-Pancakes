# Lynis

> Linux host hardening audit (CISOfy).

| Field | Value |
|---|---|
| Type | Defensive |
| Licence | GPL-3.0 |
| Website | https://cisofy.com/lynis/ |
| Documentation | https://cisofy.com/documentation/lynis/ |

## What it is
An open-source audit tool that checks a Linux server against hardening best practice and
reports a hardening index.

## Why we chose it
It is the standard Linux audit tool and is ideal for a locally hosted server.

## Installation (Ubuntu / Debian)
```bash
sudo apt install -y lynis
# newest version via the CISOfy repository:
# echo "deb https://packages.cisofy.com/community/lynis/deb/ stable main" | sudo tee /etc/apt/sources.list.d/cisofy-lynis.list
```

## Usage
```bash
sudo lynis audit system
```

## Verify
```bash
lynis show version
```

## Screenshot
Add a screenshot of your hardening index here: `docs/evidence/NN-lynis.png`

## Maps to
OWASP A02 (misconfiguration); host hardening.

## Sources
- https://cisofy.com/lynis/
