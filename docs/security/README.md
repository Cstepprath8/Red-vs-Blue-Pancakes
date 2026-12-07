# 🛡️ Security method

How the `docs/security/` folders on the challenge branches are built, which standards they use, and how the tools were chosen. Read this once; each branch then applies it to its own stack.

> ### ⚠️ Authorization and scope
> Use these tools **only against your own test environment for this challenge** (your own VM, cluster, wiki instance or prototype),
> which holds test data and is not reachable from the internet. Never scan systems you do
> not own or run (the client's production, OVHcloud, the live MundiVeo site, or third
> party services). In the Netherlands, accessing or scanning a system without permission
> is a criminal offence (computervredebreuk, art. 138ab Wetboek van Strafrecht). Record
> every run in your cookbook and in `docs/evidence/`, and keep no real secrets in prompts
> or in this public repository.

## One file per tool
Each tool has its own Markdown file under `docs/security/tools/` with the same sections:
**What it is**, **Why we chose it**, **Installation**, **Usage** (your own test env),
**Verify**, **Screenshot**, **Maps to** and **Sources**. The `offensive-tools.md` and
`defensive-tools.md` pages are short indexes that link to those files.

## How the tools were chosen (selection criteria)
1. **Open source**: a challenge requirement, and free for a student VM.
2. **Actively maintained**: current data and fixes (any exception is flagged on the tool page).
3. **Industry standard**: OWASP, CNCF or CIS reference tools, so the choice is defensible.
4. **Reproducible**: runs from a command or script, so results can be repeated and committed as evidence.
5. **Fit for the stack**: container and Kubernetes, web and SPA, Linux host, or data platform.

## Standards used
| Standard | Used for | Source |
|---|---|---|
| OWASP Top 10:2025 | Web application risks | https://owasp.org/Top10/ |
| OWASP ASVS | Deeper verification checklist | https://owasp.org/www-project-application-security-verification-standard/ |
| CIS Docker Benchmark | Container host and image hardening | https://www.cisecurity.org/benchmark/docker |
| CIS Kubernetes Benchmark | Cluster hardening | https://www.cisecurity.org/benchmark/kubernetes |
| AVG / GDPR | Personal-data processing | https://autoriteitpersoonsgegevens.nl/ |

### 📚 OWASP Top 10:2025 (reference)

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
