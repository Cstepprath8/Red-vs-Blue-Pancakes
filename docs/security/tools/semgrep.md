# Semgrep

> Static analysis (SAST) for insecure code.

| Field | Value |
|---|---|
| Type | Defensive |
| Licence | LGPL-2.1 |
| Website | https://semgrep.dev/ |
| Documentation | https://semgrep.dev/docs/ |

## What it is
A fast, rule-based code scanner with ready-made rule sets for OWASP, React, TypeScript and
general security audits.

## Why we chose it
It catches insecure patterns (building HTML or SQL from input, secrets in code) directly
in the source, before anything runs.

## Installation
```bash
pipx install semgrep       # or: pip install semgrep
```

## Usage
```bash
semgrep --config p/owasp-top-ten --config p/security-audit .
```

## Verify
```bash
semgrep --version
```

## Screenshot
Add a screenshot of your own run here: `docs/evidence/NN-semgrep.png`

## Maps to
OWASP A05 (Injection), A01 (SSRF), A02.

## Sources
- https://semgrep.dev/docs/
