# Defensive tools: MundiVeo interface

Protect the supply chain, your own code and the container. Run them from
`cookbook/scripts/security-scan.sh`.

| Tool | Role | Guide |
|---|---|---|
| npm audit | Dependency CVEs (required by the brief) | [npm-audit.md](tools/npm-audit.md) |
| OSV-Scanner | Lockfile CVEs, broader database | [osv-scanner.md](tools/osv-scanner.md) |
| Semgrep | SAST for JS/TS (XSS, secrets) | [semgrep.md](tools/semgrep.md) |
| Retire.js | Known-vulnerable JS libraries | [retire-js.md](tools/retire-js.md) |
| Trivy | Scan the built image and the repo | [trivy.md](tools/trivy.md) |
