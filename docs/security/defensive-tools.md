# Defensive tools: MundiVeo Infrastructure

Harden, scan and detect. Run them from `cookbook/scripts/security-scan.sh` so the results
are reproducible and land in `results/` as evidence.

| Tool | Role | Guide |
|---|---|---|
| Trivy | Image, filesystem, config and secret scanning | [trivy.md](tools/trivy.md) |
| kube-bench | CIS Kubernetes Benchmark | [kube-bench.md](tools/kube-bench.md) |
| Kubescape | Manifest and posture scanning (CNCF) | [kubescape.md](tools/kubescape.md) |
| Falco | Runtime threat detection (CNCF) | [falco.md](tools/falco.md) |
| Docker Bench | CIS Docker Benchmark | [docker-bench.md](tools/docker-bench.md) |
