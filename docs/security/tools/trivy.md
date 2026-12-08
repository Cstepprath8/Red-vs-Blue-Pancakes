# Trivy

> Image, filesystem, config and secret scanner.

| Field | Value |
|---|---|
| Type | Defensive |
| Licence | Apache-2.0 |
| Website | https://trivy.dev/ |
| Documentation | https://trivy.dev/latest/docs/ |

## What it is
A broad, fast open-source scanner from Aqua Security. One tool finds CVEs in images,
misconfigurations in Dockerfiles and YAML, and hardcoded secrets.

## Why we chose it
It covers dependencies, infrastructure-as-code and secrets in a single command and fits a
CI pipeline, so the same checks run locally and in GitHub Actions.

## Installation (Ubuntu / Debian, official apt repository)
```bash
sudo apt-get install -y wget gnupg
wget -qO - https://aquasecurity.github.io/trivy-repo/deb/public.key | gpg --dearmor | sudo tee /usr/share/keyrings/trivy.gpg > /dev/null
echo "deb [signed-by=/usr/share/keyrings/trivy.gpg] https://aquasecurity.github.io/trivy-repo/deb generic main" | sudo tee /etc/apt/sources.list.d/trivy.list
sudo apt-get update && sudo apt-get install -y trivy
```

## Usage (your own code and images)
```bash
trivy image <your-image>:local
trivy fs --scanners vuln,secret,misconfig .
trivy config k8s/
```

## Verify
```bash
trivy --version
```

## Screenshot
Add a screenshot of your own scan here: `docs/evidence/NN-trivy.png`

## Maps to
OWASP A02, A03 (misconfiguration, supply chain).

## Sources
- https://trivy.dev/latest/getting-started/installation/
