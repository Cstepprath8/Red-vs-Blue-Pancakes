# sqlmap

> SQL-injection testing of your own API parameters.

| Field | Value |
|---|---|
| Type | Offensive |
| Licence | GPL-2.0 |
| Website | https://sqlmap.org/ |
| Documentation | https://github.com/sqlmapproject/sqlmap/wiki |

## What it is
The standard open-source tool for detecting and exploiting SQL injection.

## Why we chose it
It proves whether an API parameter reaches the database unsafely. Point it only at your
own test or mock API.

## Installation (Ubuntu / Debian)
```bash
sudo apt install -y sqlmap
```

## Usage (your own test API only)
```bash
sqlmap -u "http://localhost:3000/api/videos?search=test" --batch --level=2
```

## Verify
```bash
sqlmap --version
```

## Screenshot
Add a screenshot of your own run here: `docs/evidence/NN-sqlmap.png`

## Maps to
OWASP A05 (Injection). The fix is parameterised queries in the API.

## Sources
- https://github.com/sqlmapproject/sqlmap/wiki/Usage
