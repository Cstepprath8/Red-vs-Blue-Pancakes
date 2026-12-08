# kube-hunter

> Kubernetes attack-surface discovery (anonymous API, exposed kubelet, tokens).

| Field | Value |
|---|---|
| Type | Offensive |
| Licence | Apache-2.0 |
| Website | https://github.com/aquasecurity/kube-hunter |
| Documentation | https://github.com/aquasecurity/kube-hunter |

## What it is
A tool that probes a Kubernetes cluster from an attacker's point of view.

## Why we chose it
It is the classic way to learn the Kubernetes attack surface.

> **Note:** kube-hunter is no longer actively maintained (last release 2022). Use it to
> learn, then confirm and fix findings with the maintained [kube-bench](kube-bench.md) and
> [Kubescape](kubescape.md).

## Installation and usage (as a one-off pod in your own cluster)
```bash
kubectl run kube-hunter --rm -it --restart=Never \
  --image=aquasec/kube-hunter -- --pod
```

## Verify
The pod prints a report of nodes, services and any weaknesses found.

## Screenshot
Add a screenshot of your own run here: `docs/evidence/NN-kube-hunter.png`

## Maps to
OWASP A01, A02 (access control, misconfiguration); CIS Kubernetes Benchmark.

## Sources
- https://github.com/aquasecurity/kube-hunter
