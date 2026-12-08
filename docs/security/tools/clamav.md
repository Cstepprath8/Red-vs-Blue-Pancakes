# ClamAV

> Malware scanning of uploaded files and attachments.

| Field | Value |
|---|---|
| Type | Defensive |
| Licence | GPL-2.0 |
| Website | https://www.clamav.net/ |
| Documentation | https://docs.clamav.net/ |

## What it is
The standard open-source antivirus engine.

## Why we chose it
It scans files uploaded to the wiki before they can spread through the knowledge base.

## Installation (Ubuntu / Debian)
```bash
sudo apt install -y clamav clamav-daemon && sudo freshclam
```

## Usage
```bash
clamscan -r /var/lib/wiki/uploads
```

## Verify
```bash
clamscan --version
```

## Screenshot
Add a screenshot of a scan result here: `docs/evidence/NN-clamav.png`

## Maps to
OWASP A08 (Software or Data Integrity Failures).

## Sources
- https://docs.clamav.net/
