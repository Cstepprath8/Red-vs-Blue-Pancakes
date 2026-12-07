# Security overview (Baseline)

Each challenge branch has its own `docs/security/` folder with three pages:

- **`offensive-tools.md`** – five tools to *find* weaknesses, from an attacker's point of view.
- **`defensive-tools.md`** – five tools to *harden*, scan and detect.
- **`vulnerabilities.md`** – the broad weaknesses to check, mapped to OWASP Top 10:2025, the CIS benchmarks and AVG/GDPR.

The challenges ask you to run security audits, follow the OWASP Top 10 and deliver reproducible tests. These pages give the concrete tools and checks to do that.

## Authorization and scope (read first)

> Use every tool in these folders **only against your own test environment for the challenge**: your own VM, your own cluster, your own wiki instance, your own prototype – all holding test data only.
>
> **Never** point them at systems you do not own or run: the client's production systems, OVHcloud, the real Mundiveo site, or third-party services such as Hoplr, Mijnbuurtje, L1 or a municipal website. In the Netherlands, accessing or scanning a system without permission is a criminal offence (*computervredebreuk*, art. 138ab Wetboek van Strafrecht).
>
> The challenge rules reinforce this: the VM and cluster are not reachable from the internet and contain test data only. Record each tool run in your cookbook (step, exact command, result, screenshot). The AI-provenance rule still applies: never put real IP addresses, passwords, keys or tokens in a prompt or anywhere in this public repository.

## Reference standards used on these pages

| Standard | Used for | Where |
|---|---|---|
| OWASP Top 10:2025 | Web application risks | all web-facing challenges |
| OWASP ASVS | Verification checklist | depth beyond the Top 10 |
| CIS Docker Benchmark | Container host / image hardening | Mundiveo infrastructure |
| CIS Kubernetes Benchmark | Cluster hardening | Mundiveo infrastructure |
| AVG / GDPR | Personal-data processing | every challenge that stores data |

### OWASP Top 10:2025 (for reference)

| ID | Category |
|---|---|
| A01:2025 | Broken Access Control (now includes SSRF) |
| A02:2025 | Security Misconfiguration |
| A03:2025 | Software Supply Chain Failures |
| A04:2025 | Cryptographic Failures |
| A05:2025 | Injection |
| A06:2025 | Insecure Design |
| A07:2025 | Authentication Failures |
| A08:2025 | Software or Data Integrity Failures |
| A09:2025 | Security Logging & Alerting Failures |
| A10:2025 | Mishandling of Exceptional Conditions |

The 2025 edition was released in November 2025; A03 (Software Supply Chain Failures) and A10 (Mishandling of Exceptional Conditions) are the new categories, and SSRF moved into A01.
