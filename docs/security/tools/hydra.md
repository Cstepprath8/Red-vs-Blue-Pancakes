# Hydra

> Login brute-force resistance: the evidence for needing MFA and rate limiting.

| Field | Value |
|---|---|
| Type | Offensive |
| Licence | AGPL-3.0 |
| Website | https://github.com/vanhauser-thc/thc-hydra |
| Documentation | https://github.com/vanhauser-thc/thc-hydra |

## What it is
A fast open-source login tester that tries many username and password combinations.

## Why we chose it
It shows whether the login resists guessing. Run it only against a throwaway test account
that you created yourself.

## Installation (Ubuntu / Debian)
```bash
sudo apt install -y hydra
```

## Usage (your own test account only)
```bash
hydra -l testuser -P /usr/share/wordlists/rockyou.txt \
  <your-host> https-post-form "/login:username=^USER^&password=^PASS^:F=incorrect"
```

## Verify
```bash
hydra -h
```

## Screenshot
Add a screenshot of your own run here: `docs/evidence/NN-hydra.png`

## Maps to
OWASP A07 (Authentication Failures). The control is Fail2ban plus MFA and rate limiting.

## Sources
- https://github.com/vanhauser-thc/thc-hydra
