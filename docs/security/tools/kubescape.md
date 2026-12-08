# Kubescape

> Manifest and posture scanning against NSA-CISA and CIS frameworks (CNCF project).

| Field | Value |
|---|---|
| Type | Defensive |
| Licence | Apache-2.0 |
| Website | https://kubescape.io/ |
| Documentation | https://kubescape.io/docs/ |

## What it is
A CNCF open-source Kubernetes security platform. It scans manifests and the live cluster
for misconfigurations and scores them against security frameworks.

## Why we chose it
It scans YAML before you apply it and the running cluster afterwards, with clear,
actionable fixes.

## Installation
```bash
curl -s https://raw.githubusercontent.com/kubescape/kubescape/master/install.sh | /bin/bash
# or on Ubuntu:  sudo add-apt-repository ppa:kubescape/kubescape && sudo apt install kubescape
```

## Usage
```bash
kubescape scan k8s/     # your manifests, before you apply
kubescape scan          # the running cluster
```

## Verify
```bash
kubescape version
```

## Screenshot
Add a screenshot of your own compliance score here: `docs/evidence/NN-kubescape.png`

## Maps to
OWASP A01, A02 (access control, misconfiguration); NSA-CISA and CIS Kubernetes.

## Sources
- https://kubescape.io/docs/
