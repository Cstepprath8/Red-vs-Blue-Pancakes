# OWASP ZAP

> Dynamic web scanner (DAST): test a running web application for common web risks.

| Field | Value |
|---|---|
| Type | Offensive |
| Licence | Apache-2.0 |
| Website | https://www.zaproxy.org/ |
| Documentation | https://www.zaproxy.org/docs/ |

## What it is
The flagship open-source web scanner from OWASP. It spiders an application and runs
passive and active checks against it.

## Why we chose it
Free, open source and mapped directly onto the OWASP Top 10 that the brief requires. The
containerised baseline scan runs anywhere with no local Java install.

## Installation (container)
```bash
docker pull ghcr.io/zaproxy/zaproxy:stable
```

## Usage (your own app only)
```bash
docker run --rm -t ghcr.io/zaproxy/zaproxy:stable \
  zap-baseline.py -t http://localhost:8080
```

## Verify
```bash
docker run --rm ghcr.io/zaproxy/zaproxy:stable zap.sh -version
```

## Screenshot
Add a screenshot of your own scan report here: `docs/evidence/NN-zap.png`

## Maps to
OWASP A01, A02, A05 (access control, misconfiguration, injection).

## Sources
- https://www.zaproxy.org/docs/
- https://www.zaproxy.org/docs/docker/baseline-scan/
