# Vulnerabilities to check: MundiVeo interface (users)

Viewers, moderators, admins (F1 to F12, F17, F18). Mapped to OWASP Top 10:2025.

| # | Weakness | Where | OWASP 2025 | Tool | Status |
|---|---|---|---|---|---|
| V1 | Roles enforced only in the UI, not on the server | F6, F17, F18 | A01 | [mitmproxy](tools/mitmproxy.md) | |
| V2 | IDOR: changing an ID reaches another user's data | F11/F12 | A01 | mitmproxy | |
| V3 | Stored/reflected XSS from comments/titles | F10/F11 | A05 | [ZAP](tools/owasp-zap.md), [Semgrep](tools/semgrep.md) | |
| V4 | Token stored insecurely or sent in the URL | F9 | A07 | mitmproxy | |
| V5 | Weak login: no rate limit, user enumeration | F9 | A07 | ZAP | |
| V6 | Missing security headers / CSP | all | A02 | ZAP, [Nikto](tools/nikto.md) | |
| V7 | Vulnerable or wrongly-licensed dependencies | all | A03 | [npm audit](tools/npm-audit.md), [OSV](tools/osv-scanner.md), [Retire.js](tools/retire-js.md) | |
| V8 | CORS too open (credentials + `*`) | `/api` | A01/A02 | review, ZAP | |
| V9 | Secrets in repo or baked into build | build | A02 | [Trivy](tools/trivy.md) | |
| V10 | Registration omits which data is stored and why | F9 | AVG + A06 | review | |
| V11 | API errors shown raw to the user | errors | A10 | ZAP | |

React escapes output by default, so the real XSS risk is `dangerouslySetInnerHTML` or
inserting comments as raw HTML (forbidden by the brief). Access control must be enforced by
the API; a hidden button is not security.

Sources: [OWASP Top 10:2025](https://owasp.org/Top10/) · [OWASP XSS Cheat Sheet](https://cheatsheetseries.owasp.org/)
