# Vulnerabilities to check: Bedrijfswiki

A wiki fails on governance and access control more than on exotic exploits. Mapped to
OWASP Top 10:2025 and AVG.

| # | Weakness | Why it matters here | OWASP/AVG | Tool | Status |
|---|---|---|---|---|---|
| V1 | Confidential pages readable by the wrong role | Core promise of the classification scheme (WP4) | A01 | [ZAP](tools/owasp-zap.md), manual per role | |
| V2 | No MFA, weak login, no rate limit | Company knowledge behind one password | A07 | [Hydra](tools/hydra.md) | |
| V3 | SSO misconfiguration (claims not validated) | Account takeover | A07/A01 | mitmproxy, review | |
| V4 | No logging or audit trail of reads and edits | Late detection; no accountability | A09 | [Wazuh](tools/wazuh.md) | |
| V5 | Backups missing or unencrypted | Loss or leak of confidential knowledge | A04 | review | |
| V6 | No encryption at rest or in transit | Confidential content exposed | A04 | [testssl.sh](tools/testssl.md) | |
| V7 | Outdated wiki software or plugins | Known exploits | A03 | [Nikto](tools/nikto.md) | |
| V8 | Injection in search or page editing | Data theft or integrity | A05 | ZAP | |
| V9 | AVG-restricted data stored (personnel/medical/salary) | Must not be stored | AVG | content review | |
| V10 | AI answers from unvalidated or above-clearance pages | RAG leaks confidential or wrong info | A01/A06 | prompt tests | |
| V11 | Server reachable from the internet | Brief requires local, non-public hosting | A02 | [Nmap](tools/nmap.md) | |
| V12 | "Everyone may post anything", no review workflow | The classic reason wikis fail (WP3) | A06 | governance review | |

The two that decide this project: role-based access to classified pages (V1) and the RAG
assistant respecting validation status and the reader's clearance (V10).

Sources: [OWASP Top 10:2025](https://owasp.org/Top10/) · [AVG/GDPR](https://autoriteitpersoonsgegevens.nl/)
