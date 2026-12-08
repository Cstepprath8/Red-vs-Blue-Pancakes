# Docker Bench for Security

> Checks the Docker host, daemon, images and runtime against the CIS Docker Benchmark.

| Field | Value |
|---|---|
| Type | Defensive |
| Licence | Apache-2.0 |
| Website | https://github.com/docker/docker-bench-security |
| Documentation | https://github.com/docker/docker-bench-security |

## What it is
The official Docker script that implements the CIS Docker Benchmark.

## Why we chose it
It is the standard check for the Docker Compose phase (weeks 1 to 2) before you move to
Kubernetes.

## Installation and usage
```bash
git clone https://github.com/docker/docker-bench-security.git
cd docker-bench-security && sudo ./docker-bench-security.sh
```

## Verify
Output lists WARN / PASS / INFO per CIS Docker control.

## Screenshot
Add a screenshot of your own run here: `docs/evidence/NN-docker-bench.png`

## Maps to
OWASP A02 (misconfiguration); CIS Docker Benchmark.

## Sources
- https://github.com/docker/docker-bench-security
