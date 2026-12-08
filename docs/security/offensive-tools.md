# Offensive tools: MundiVeo Infrastructure

Find weaknesses from an attacker's point of view. One file per tool, with install and
usage. Use only against your own test VM and cluster (see the [security method](README.md)).

| Tool | Role | Guide |
|---|---|---|
| Nmap | Port and service discovery on the VM and nodes | [nmap.md](tools/nmap.md) |
| OWASP ZAP | DAST against the ingress and `/api` | [owasp-zap.md](tools/owasp-zap.md) |
| kube-hunter | Kubernetes attack-surface discovery (unmaintained; learn only) | [kube-hunter.md](tools/kube-hunter.md) |
| Nikto | Web-server checks on the ingress | [nikto.md](tools/nikto.md) |
| testssl.sh | TLS and certificate review of the ingress | [testssl.md](tools/testssl.md) |
