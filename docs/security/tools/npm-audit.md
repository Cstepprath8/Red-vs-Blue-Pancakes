# npm audit

> Known vulnerabilities in your npm dependency tree (required by the brief).

| Field | Value |
|---|---|
| Type | Defensive |
| Licence | Bundled with npm (Node.js) |
| Website | https://docs.npmjs.com/ |
| Documentation | https://docs.npmjs.com/cli/commands/npm-audit |

## What it is
A command built into npm that reports known CVEs in your installed packages.

## Why we chose it
It is the first line of supply-chain defence, needs no setup, and is named in the brief.

## Installation
Comes with Node.js and npm. Check with `npm --version`.

## Usage
```bash
npm audit --omit=dev     # production dependencies
npm audit fix            # safe automatic upgrades
```

## Verify
A run prints a table of advisories (or "found 0 vulnerabilities").

## Screenshot
Add a screenshot of your own run here: `docs/evidence/NN-npm-audit.png`

## Maps to
OWASP A03 (Software Supply Chain Failures). Record findings in `docs/dependencies.md`.

## Sources
- https://docs.npmjs.com/cli/commands/npm-audit
