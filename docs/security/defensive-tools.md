# Defensive tools: Digital Twin

Protect the supply chain, your own code, the container and the host. Run them from
`cookbook/scripts/security-scan.sh` (plus Lynis on the host).

| Tool | Role | Guide |
|---|---|---|
| OSV-Scanner | Dependency CVEs (Node and Python) | [osv-scanner.md](tools/osv-scanner.md) |
| Semgrep | SAST (injection, SSRF, secrets) | [semgrep.md](tools/semgrep.md) |
| Trivy | Image, filesystem and secret scanning | [trivy.md](tools/trivy.md) |
| Lynis | Host hardening audit | [lynis.md](tools/lynis.md) |
| Fail2ban | Block brute-force on exposed endpoints | [fail2ban.md](tools/fail2ban.md) |
