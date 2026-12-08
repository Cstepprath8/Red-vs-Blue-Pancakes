# mitmproxy

> Intercepting proxy: read and modify each request between the browser and the API.

| Field | Value |
|---|---|
| Type | Offensive |
| Licence | MIT |
| Website | https://mitmproxy.org/ |
| Documentation | https://docs.mitmproxy.org/ |

## What it is
An open-source interactive HTTPS proxy. It shows every request the app makes and lets you
replay or change them.

## Why we chose it
It is the open-source way to test role-based access control: log in as one role, then
replay a request as another role and change IDs. (Burp Suite does the same but is not open
source, so we use mitmproxy to meet the open-source requirement.)

## Installation (Ubuntu / Debian)
```bash
sudo apt install -y mitmproxy     # or: pipx install mitmproxy
```

## Usage (your own app only)
```bash
mitmweb --listen-port 8080        # then set the browser proxy to 127.0.0.1:8080
```

## Verify
```bash
mitmproxy --version
```

## Screenshot
Add a screenshot of a replayed request here: `docs/evidence/NN-mitmproxy.png`

## Maps to
OWASP A01 (Broken Access Control, IDOR), A07 (Authentication Failures).

## Sources
- https://docs.mitmproxy.org/
