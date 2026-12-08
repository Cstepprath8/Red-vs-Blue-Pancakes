# Wazuh

> SIEM and host intrusion detection (logging and audit trail).

| Field | Value |
|---|---|
| Type | Defensive |
| Licence | GPL-2.0 |
| Website | https://wazuh.com/ |
| Documentation | https://documentation.wazuh.com/ |

## What it is
A full open-source SIEM and XDR platform with central logging, file-integrity monitoring
and alerting.

## Why we chose it
It directly serves the logging and audit-trail requirement: who read or changed which
page, and failed logins.

## Installation (quickstart, single node)
```bash
curl -sO https://packages.wazuh.com/4.x/wazuh-install.sh && sudo bash ./wazuh-install.sh -a
```

## Usage
Enrol the server as an agent, then watch login events, file changes and alerts in the
dashboard.

## Verify
The dashboard is reachable and the agent shows "active".

## Screenshot
Add a screenshot of the dashboard here: `docs/evidence/NN-wazuh.png`

## Maps to
OWASP A09 (Logging and Alerting Failures).

## Sources
- https://documentation.wazuh.com/
