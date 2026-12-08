# Vulnerabilities to check: Digital Twin

Besides the usual web risks, privacy and the trustworthiness of ingested data are central.
Mapped to OWASP Top 10:2025 and AVG.

| # | Weakness | Why it matters here | OWASP/AVG | Tool | Status |
|---|---|---|---|---|---|
| V1 | Injection in search/filter/map queries | Data theft, broken dashboard | A05 | [sqlmap](tools/sqlmap.md), [Semgrep](tools/semgrep.md) | |
| V2 | SSRF: the app fetches a URL from input | It calls external sources | A01 (SSRF) | [ZAP](tools/owasp-zap.md), [Nuclei](tools/nuclei.md) | |
| V3 | Personal data without a legal basis or minimisation | AVG core requirement | AVG/A06 | review | |
| V4 | Scraping a source whose terms or robots forbid reuse | "Public to view" is not "free to reuse" | legal/A06 | review | |
| V5 | Untrusted source data treated as fact (poisoning) | Wrong insights, false certainty | A08 | source review | |
| V6 | Vulnerable or wrongly-licensed dependencies | | A03 | [OSV-Scanner](tools/osv-scanner.md) | |
| V7 | Secrets (source API keys) in the repo | Key leak | A02/A04 | [Trivy](tools/trivy.md) | |
| V8 | Missing access control on the dashboard or admin | Exposure of combined data | A01 | ZAP | |
| V9 | No logging of access or changes | Late detection | A09 | review | |
| V10 | Re-identification from "anonymised" data | Linking sources can re-identify | AVG | privacy review | |
| V11 | Presenting an unreliable prediction as certain | The brief warns against false certainty | A06 | method review | |
| V12 | Raw errors from a failed source fetch shown to users | | A10 | ZAP | |

The two that decide this project: a legal basis for every source (V3/V4) and not dressing
weak data up as certainty (V11).

Sources: [OWASP Top 10:2025](https://owasp.org/Top10/) · [AVG/GDPR](https://autoriteitpersoonsgegevens.nl/)
