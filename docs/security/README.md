# Security: Bedrijfswiki

> ### Authorization and scope
> Use these tools **only against your own test environment for this challenge** (your own test wiki on your own test server, with test content and test accounts),
> which holds test data and is not reachable from the internet. Never scan systems you do
> not own or run (the client's production, OVHcloud, the live MundiVeo site, or third
> party services). In the Netherlands, accessing or scanning a system without permission
> is a criminal offence (computervredebreuk, art. 138ab Wetboek van Strafrecht). Record
> every run in your cookbook and in `docs/evidence/`, and keep no real secrets in prompts
> or in this public repository.

## Chosen tools and why (local Linux server, web wiki, SSO/MFA, AVG)

| # | Offensive | Role | Defensive | Role |
|---|---|---|---|---|
| 1 | [Nmap](tools/nmap.md) | service exposure on the server | [Lynis](tools/lynis.md) | Linux host hardening audit |
| 2 | [OWASP ZAP](tools/owasp-zap.md) | scan the wiki app | [OpenSCAP](tools/openscap.md) | CIS/SCAP compliance scan |
| 3 | [Hydra](tools/hydra.md) | login brute-force (justifies MFA) | [Wazuh](tools/wazuh.md) | SIEM, logging and audit trail |
| 4 | [testssl.sh](tools/testssl.md) | TLS of the wiki | [Fail2ban](tools/fail2ban.md) | block brute-force |
| 5 | [Nikto](tools/nikto.md) | server and known-file checks | [ClamAV](tools/clamav.md) | malware scan on uploads |

The defensive set maps onto WP4 (MFA, logging and audit, encryption, backup). Full guides:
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
