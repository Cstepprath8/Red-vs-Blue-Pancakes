# Scripts

Runnable, reproducible scripts. They write output to `results/` (your evidence) and skip
any tool that is not installed. Install instructions are in [`../../docs/security/`](../../docs/security/).

| Script | Purpose |
|---|---|
| `security-scan.sh` | Trivy (repo + image + manifests) and Kubescape; writes a timestamped report |
| `smoke-test.sh` | Checks the ingress and `/api` are reachable (backs the B8 test reports) |
