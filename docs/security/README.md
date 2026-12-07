# Security method

How the `docs/security/` folders on the challenge branches are built, which standards they use, and how the tools were chosen. Read this once; each branch then applies it to its own stack.

> **Authorization and scope.** Use these tools **only against your own test environment for this challenge** (your own VM, cluster, wiki instance or prototype), which holds test data and is not reachable from the internet. Never scan systems you do not own or run (the client's production, OVHcloud, the live Mundiveo site, or third-party services). In the Netherlands, accessing or scanning a system without permission is a criminal offence (*computervredebreuk*, art. 138ab Wetboek van Strafrecht). Record each run in your cookbook and in `docs/evidence/`, and keep no real secrets in prompts or in this public repository.

## Tool pages are always structured the same way
Each tool has: **Purpose** · **Why this tool** · **Install** · **Use** (your own test env) · **Verify** · **Source**. Per challenge there are 5 offensive tools (find weaknesses) and 5 defensive tools (harden, scan, detect), plus a `vulnerabilities.md` checklist.

## How the tools were chosen (selection criteria)
1. **Open source** — a challenge requirement, and free for a student VM.
2. **Actively maintained** — current CVE data and fixes (any exception is flagged on the page).
3. **Industry standard** — OWASP, CNCF or CIS reference tools, so the choice is defensible in the exam.
4. **Reproducible** — runs from a command or script, so results can be repeated and committed as evidence.
5. **Fit for the stack** — container/Kubernetes, web/SPA, Linux host, or data platform, as the challenge demands.

## Standards used
| Standard | Used for | Source |
|---|---|---|
| OWASP Top 10:2025 | Web application risks | https://owasp.org/Top10/ |
| OWASP ASVS | Deeper verification checklist | https://owasp.org/www-project-application-security-verification-standard/ |
| CIS Docker Benchmark | Container host/image hardening | https://www.cisecurity.org/benchmark/docker |
| CIS Kubernetes Benchmark | Cluster hardening | https://www.cisecurity.org/benchmark/kubernetes |
| AVG / GDPR | Personal-data processing | https://autoriteitpersoonsgegevens.nl/ |

### OWASP Top 10:2025 (reference)

Released November 2025. A03 (Software Supply Chain Failures) and A10 (Mishandling of Exceptional Conditions) are new; SSRF moved into A01.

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
| A09 | Security Logging & Alerting Failures |
| A10 | Mishandling of Exceptional Conditions |

Source: OWASP Top 10:2025 — https://owasp.org/Top10/
