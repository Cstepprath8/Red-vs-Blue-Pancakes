# OSV-Scanner

> Lockfile vulnerability scanning via the OSV database (Google).

| Field | Value |
|---|---|
| Type | Defensive |
| Licence | Apache-2.0 |
| Website | https://google.github.io/osv-scanner/ |
| Documentation | https://google.github.io/osv-scanner/usage/ |

## What it is
The officially supported front end to the OSV database. It reads lockfiles and reports
known vulnerabilities, broader than `npm audit`.

## Why we chose it
It works across ecosystems (Node, Python and more) from the lockfile, with fewer missed
advisories.

## Installation
```bash
go install github.com/google/osv-scanner/v2/cmd/osv-scanner@latest
# or:  sudo snap install osv-scanner
```

## Usage
```bash
osv-scanner --lockfile=package-lock.json     # Node
osv-scanner --lockfile=requirements.txt      # Python
```

## Verify
```bash
osv-scanner --version
```

## Screenshot
Add a screenshot of your own run here: `docs/evidence/NN-osv-scanner.png`

## Maps to
OWASP A03 (Software Supply Chain Failures).

## Sources
- https://google.github.io/osv-scanner/
