# Nikto

> Web server checks: dangerous methods, default files and header problems.

| Field | Value |
|---|---|
| Type | Offensive |
| Licence | GPL-2.0 |
| Website | https://cirt.net/Nikto2 |
| Documentation | https://github.com/sullo/nikto/wiki |

## What it is
A fast open-source web server scanner that checks for known issues, outdated components
and misconfigurations.

## Why we chose it
A quick, well-known complement to ZAP that focuses on the server rather than the app.

## Installation (Ubuntu / Debian)
```bash
sudo apt install -y nikto
```

## Usage (your own server only)
```bash
nikto -h http://localhost:8080
```

## Verify
```bash
nikto -Version
```

## Screenshot
Add a screenshot of your own scan here: `docs/evidence/NN-nikto.png`

## Maps to
OWASP A02, A03 (misconfiguration, outdated components).

## Sources
- https://github.com/sullo/nikto/wiki
