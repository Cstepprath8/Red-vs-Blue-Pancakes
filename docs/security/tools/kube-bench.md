# kube-bench

> Checks the cluster against the CIS Kubernetes Benchmark.

| Field | Value |
|---|---|
| Type | Defensive |
| Licence | Apache-2.0 |
| Website | https://github.com/aquasecurity/kube-bench |
| Documentation | https://github.com/aquasecurity/kube-bench |

## What it is
An open-source tool that checks whether Kubernetes is configured against the CIS
Kubernetes Benchmark.

## Why we chose it
It is the reference CIS checker for Kubernetes and runs as a one-off pod with no install.

## Installation and usage (one-off pod in your own cluster)
```bash
kubectl run kube-bench --rm -it --restart=Never \
  --image=aquasec/kube-bench:latest -- run --targets node
```
For k3s use its profile, for example `-- run --benchmark cis-1.24` (k3s differs from kubeadm).

## Verify
Output lists PASS / WARN / FAIL per CIS control.

## Screenshot
Add a screenshot of your own run here: `docs/evidence/NN-kube-bench.png`

## Maps to
OWASP A02 (misconfiguration); CIS Kubernetes Benchmark.

## Sources
- https://github.com/aquasecurity/kube-bench
