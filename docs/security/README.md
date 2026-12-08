# Security: MundiVeo Infrastructure

> ### Authorization and scope
> Use these tools **only against your own test environment for this challenge** (your own MundiVeo test VM and Kubernetes cluster),
> which holds test data and is not reachable from the internet. Never scan systems you do
> not own or run (the client's production, OVHcloud, the live MundiVeo site, or third
> party services). In the Netherlands, accessing or scanning a system without permission
> is a criminal offence (computervredebreuk, art. 138ab Wetboek van Strafrecht). Record
> every run in your cookbook and in `docs/evidence/`, and keep no real secrets in prompts
> or in this public repository.

## Chosen tools and why (container and Kubernetes stack)

| # | Offensive | Role | Defensive | Role |
|---|---|---|---|---|
| 1 | [Nmap](tools/nmap.md) | port and service exposure | [Trivy](tools/trivy.md) | image/IaC/secret scanning |
| 2 | [OWASP ZAP](tools/owasp-zap.md) | ingress and `/api` DAST | [kube-bench](tools/kube-bench.md) | CIS Kubernetes Benchmark |
| 3 | [kube-hunter](tools/kube-hunter.md) | cluster attack surface | [Kubescape](tools/kubescape.md) | manifest and posture scanning |
| 4 | [Nikto](tools/nikto.md) | web-server checks | [Falco](tools/falco.md) | runtime threat detection |
| 5 | [testssl.sh](tools/testssl.md) | ingress TLS review | [Docker Bench](tools/docker-bench.md) | CIS Docker Benchmark |

These are the standard open-source and CNCF tools for container and Kubernetes security,
so the choice is defensible and well documented. Full guides:
[offensive](offensive-tools.md) · [defensive](defensive-tools.md) · [vulnerability checklist](vulnerabilities.md).
### OWASP Top 10:2025 (reference)

Released November 2025. A03 (Software Supply Chain Failures) and A10 (Mishandling of
Exceptional Conditions) are new; SSRF moved into A01.

| ID | Category |
|---|---|
| A01 | Broken Access Control (incl. SSRF) |
| A02 | Security Misconfiguration |
| A03 | Software Supply Chain Failures |
| A04 | Cryptographic Failures |
| A05 | Injection |
| A06 | Insecure Design |
| A07 | Authentication Failures |
| A08 | Software or Data Integrity Failures |
| A09 | Security Logging and Alerting Failures |
| A10 | Mishandling of Exceptional Conditions |

Source: [OWASP Top 10:2025](https://owasp.org/Top10/)
