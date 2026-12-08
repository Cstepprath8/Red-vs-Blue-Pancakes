# Vulnerabilities to check: MundiVeo interface (creators)

Creator studio and advertiser console (F13 to F16). Upload is the biggest risk area.
Mapped to OWASP Top 10:2025.

| # | Weakness | Where | OWASP 2025 | Tool | Status |
|---|---|---|---|---|---|
| V1 | Upload accepts dangerous types or no size cap | F13 | A06/A10 | review, ingress limits | |
| V2 | Thumbnail/creative fetched from a user URL (SSRF) | F13/F16 | A01 (SSRF) | [mitmproxy](tools/mitmproxy.md), review | |
| V3 | Stored XSS via title/description/tags | F13 | A05 | [ZAP](tools/owasp-zap.md), [Semgrep](tools/semgrep.md) | |
| V4 | A creator can see/edit another creator's videos or stats | F14 | A01 | mitmproxy | |
| V5 | Advertiser console triggers real spend or payment | F16 | A06 | review (brief: none) | |
| V6 | Monetisation (Phase 2) wired to a live endpoint | F15 | A01/A06 | review (must be inert) | |
| V7 | Missing security headers / CSP | all | A02 | ZAP, [Nikto](tools/nikto.md) | |
| V8 | Vulnerable or wrongly-licensed dependencies | all | A03 | [npm audit](tools/npm-audit.md), [OSV](tools/osv-scanner.md), [Retire.js](tools/retire-js.md) | |
| V9 | Secrets in repo or baked into build | build | A02 | [Trivy](tools/trivy.md) | |
| V10 | Upload or processing errors shown raw or lost | F13 | A10 | ZAP, review | |
| V11 | No statement of which creator/advertiser data is stored | F13/F16 | AVG + A06 | review | |

Validate uploads by type and size on the server, never trust the client; the file goes to
the infrastructure pipeline, so agree limits and time-outs with that team. Any URL the app
fetches server-side is an SSRF risk (A01 now covers SSRF).

Sources: [OWASP Top 10:2025](https://owasp.org/Top10/) · [OWASP File Upload and SSRF Cheat Sheets](https://cheatsheetseries.owasp.org/)
