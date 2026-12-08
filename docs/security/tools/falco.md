# Falco

> Runtime threat detection for containers (CNCF project).

| Field | Value |
|---|---|
| Type | Defensive |
| Licence | Apache-2.0 |
| Website | https://falco.org/ |
| Documentation | https://falco.org/docs/ |

## What it is
A CNCF runtime-security engine. It watches kernel system calls and raises alerts on
suspicious container behaviour, such as a shell opened inside a container.

## Why we chose it
It is the standard open-source runtime detector and directly serves the logging and
alerting requirement (OWASP A09).

## Installation (Debian / Ubuntu, official apt repository)
```bash
curl -fsSL https://falco.org/repo/falcosecurity-packages.asc | sudo gpg --dearmor -o /usr/share/keyrings/falco-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/falco-archive-keyring.gpg] https://download.falco.org/packages/deb stable main" | sudo tee /etc/apt/sources.list.d/falcosecurity.list
sudo apt-get update -y && sudo apt-get install -y dkms make linux-headers-$(uname -r) dialog falco
```

## Usage
```bash
sudo systemctl status falco
journalctl -u falco -f          # watch alerts live
```

## Verify
```bash
falco --version
```

## Screenshot
Add a screenshot of a triggered alert here: `docs/evidence/NN-falco.png`

## Maps to
OWASP A09 (Logging and Alerting Failures).

## Sources
- https://falco.org/docs/install-operate/installation/
