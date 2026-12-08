# testssl.sh

> TLS and certificate review of an HTTPS endpoint.

| Field | Value |
|---|---|
| Type | Offensive |
| Licence | GPL-2.0 |
| Website | https://testssl.sh/ |
| Documentation | https://github.com/drwetter/testssl.sh |

## What it is
A single, dependency-light bash script that inspects the TLS configuration and
certificate of an endpoint.

## Why we chose it
The standard open-source TLS checker; no install beyond cloning the repository.

## Installation
```bash
git clone --depth 1 https://github.com/drwetter/testssl.sh.git
```

## Usage (your own endpoint only)
```bash
./testssl.sh/testssl.sh https://localhost
```

## Verify
```bash
./testssl.sh/testssl.sh --version
```

## Screenshot
Add a screenshot of your own report here: `docs/evidence/NN-testssl.png`

## Maps to
OWASP A04 (Cryptographic Failures).

## Sources
- https://testssl.sh/
