# Offensive tools: MundiVeo interface

Find weaknesses in the running app and the calls it makes. One file per tool. Use only
against your own running interface and your own mock/test API (see the [security method](README.md)).

| Tool | Role | Guide |
|---|---|---|
| OWASP ZAP | DAST of the running app | [owasp-zap.md](tools/owasp-zap.md) |
| mitmproxy | Inspect/modify API calls, test roles (open-source proxy) | [mitmproxy.md](tools/mitmproxy.md) |
| Nikto | Server and header checks | [nikto.md](tools/nikto.md) |
| Nuclei | Misconfiguration and exposure templates | [nuclei.md](tools/nuclei.md) |
| sqlmap | Injection on your own test API | [sqlmap.md](tools/sqlmap.md) |
