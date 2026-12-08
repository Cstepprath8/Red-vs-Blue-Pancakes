# Security: Digital Twin of the Community

> ### Authorization and scope
> Use these tools **only against your own test environment for this challenge** (your own prototype on your own host, with public, anonymised or fictional test data),
> which holds test data and is not reachable from the internet. Never scan systems you do
> not own or run (the client's production, OVHcloud, the live MundiVeo site, or third
> party services). In the Netherlands, accessing or scanning a system without permission
> is a criminal offence (computervredebreuk, art. 138ab Wetboek van Strafrecht). Record
> every run in your cookbook and in `docs/evidence/`, and keep no real secrets in prompts
> or in this public repository.

## Chosen tools and why (data platform and web app that ingests public data)

| # | Offensive | Role | Defensive | Role |
|---|---|---|---|---|
| 1 | [Nmap](tools/nmap.md) | service exposure on your host | [OSV-Scanner](tools/osv-scanner.md) | dependency CVEs (Node/Python) |
| 2 | [OWASP ZAP](tools/owasp-zap.md) | scan the dashboard/app | [Semgrep](tools/semgrep.md) | SAST (injection, SSRF, secrets) |
| 3 | [Nuclei](tools/nuclei.md) | misconfig/exposure/SSRF templates | [Trivy](tools/trivy.md) | image/filesystem/secret scanning |
| 4 | [sqlmap](tools/sqlmap.md) | injection on your own API/DB | [Lynis](tools/lynis.md) | host hardening audit |
| 5 | [Nikto](tools/nikto.md) | server/header checks | [Fail2ban](tools/fail2ban.md) | block brute-force |

Injection and SSRF (the app fetches external data) are the key technical risks;
privacy and legal basis is the key non-technical risk. Full guides:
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
