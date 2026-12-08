# Scripts

Runnable, reproducible scripts. They write output to `results/` (your evidence) and skip
any tool that is not installed. Install instructions are in [`../../docs/security/`](../../docs/security/).

| Script | Purpose |
|---|---|
| `security-scan.sh` | npm audit, OSV-Scanner, Semgrep, Retire.js, Trivy; timestamped report |
