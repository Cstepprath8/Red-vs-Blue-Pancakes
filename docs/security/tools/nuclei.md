# Nuclei

> Template-based scanning for misconfigurations and exposures.

| Field | Value |
|---|---|
| Type | Offensive |
| Licence | MIT |
| Website | https://projectdiscovery.io/ |
| Documentation | https://docs.projectdiscovery.io/tools/nuclei/overview |

## What it is
A fast scanner that runs a large community library of YAML templates against a target.

## Why we chose it
Template-driven, easy to scope, and kept current by the community; good for catching
exposed files, weak headers and known component issues.

## Installation
```bash
go install -v github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest
```

## Usage (your own app only)
```bash
nuclei -u http://localhost:8080 -tags exposure,misconfig,http
```

## Verify
```bash
nuclei -version
```

## Screenshot
Add a screenshot of your own run here: `docs/evidence/NN-nuclei.png`

## Maps to
OWASP A02, A03 (misconfiguration, outdated components).

## Sources
- https://docs.projectdiscovery.io/tools/nuclei/overview
