# OpenSCAP

> CIS / SCAP compliance scanning of the operating system.

| Field | Value |
|---|---|
| Type | Defensive |
| Licence | LGPL-2.1 |
| Website | https://www.open-scap.org/ |
| Documentation | https://www.open-scap.org/tools/openscap-base/ |

## What it is
The open standard (SCAP) toolset for automated compliance checking. It scans the OS
against a policy such as a CIS profile and writes a readable report.

## Why we chose it
It turns a hardening policy into a repeatable, evidenced scan.

## Installation (Ubuntu / Debian)
```bash
sudo apt install -y libopenscap8 ssg-debderived
```

## Usage
```bash
sudo oscap xccdf eval --profile cis --report scap-report.html \
  /usr/share/xml/scap/ssg/content/ssg-<os>-ds.xml
```

## Verify
```bash
oscap --version
```

## Screenshot
Add the generated `scap-report.html` or a screenshot here: `docs/evidence/NN-openscap.png`

## Maps to
OWASP A02 (misconfiguration); CIS benchmarks.

## Sources
- https://www.open-scap.org/
