# Security: MundiVeo interface

> ### Authorization and scope
> Use these tools **only against your own test environment for this challenge** (your own running copy of the interface and your own mock/test API (localhost or your test cluster)),
> which holds test data and is not reachable from the internet. Never scan systems you do
> not own or run (the client's production, OVHcloud, the live MundiVeo site, or third
> party services). In the Netherlands, accessing or scanning a system without permission
> is a criminal offence (computervredebreuk, art. 138ab Wetboek van Strafrecht). Record
> every run in your cookbook and in `docs/evidence/`, and keep no real secrets in prompts
> or in this public repository.

**Scope of this branch:** viewers, moderators and admins. Access control and XSS from user content are the focus.

## Chosen tools and why (React/TypeScript single-page app on `/api`)

| # | Offensive | Role | Defensive | Role |
|---|---|---|---|---|
| 1 | [OWASP ZAP](tools/owasp-zap.md) | DAST of the running app | [npm audit](tools/npm-audit.md) | dependency CVEs (brief) |
| 2 | [mitmproxy](tools/mitmproxy.md) | inspect/modify calls, test roles | [OSV-Scanner](tools/osv-scanner.md) | lockfile CVEs |
| 3 | [Nikto](tools/nikto.md) | server/header checks | [Semgrep](tools/semgrep.md) | SAST for JS/TS |
| 4 | [Nuclei](tools/nuclei.md) | misconfig/exposure templates | [Retire.js](tools/retire-js.md) | vulnerable JS libraries |
| 5 | [sqlmap](tools/sqlmap.md) | injection on your own test API | [Trivy](tools/trivy.md) | built image and repo |

These map onto the brief (OWASP Top 10, `npm audit`, dependency-licence checks). Full
guides: [offensive](offensive-tools.md) · [defensive](defensive-tools.md) · [vulnerability checklist](vulnerabilities.md).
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
