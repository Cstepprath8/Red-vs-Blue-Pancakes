# Defensive tools: Bedrijfswiki

Harden the host and provide the logging and audit trail WP4 requires. Run the host checks
from `cookbook/scripts/security-audit.sh`.

| Tool | Role | Guide |
|---|---|---|
| Lynis | Linux host hardening audit | [lynis.md](tools/lynis.md) |
| OpenSCAP | CIS/SCAP compliance scan | [openscap.md](tools/openscap.md) |
| Wazuh | SIEM, logging and audit trail | [wazuh.md](tools/wazuh.md) |
| Fail2ban | Block brute-force | [fail2ban.md](tools/fail2ban.md) |
| ClamAV | Malware scan on uploads | [clamav.md](tools/clamav.md) |
