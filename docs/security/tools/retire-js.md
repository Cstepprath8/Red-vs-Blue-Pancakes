# Retire.js

> Detects front-end JavaScript libraries with known vulnerabilities.

| Field | Value |
|---|---|
| Type | Defensive |
| Licence | Apache-2.0 |
| Website | https://retirejs.github.io/retire.js/ |
| Documentation | https://github.com/RetireJS/retire.js |

## What it is
A scanner that flags JavaScript libraries with known vulnerabilities, including copies
bundled into your build.

## Why we chose it
It is the standard OWASP-recommended check for vulnerable front-end libraries.

## Installation
```bash
npm install -g retire
```

## Usage
```bash
retire --path .
```

## Verify
```bash
retire --version
```

## Screenshot
Add a screenshot of your own run here: `docs/evidence/NN-retire.png`

## Maps to
OWASP A03 (Software Supply Chain Failures).

## Sources
- https://retirejs.github.io/retire.js/
