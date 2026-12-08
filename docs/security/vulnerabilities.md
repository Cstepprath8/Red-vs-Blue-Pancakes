# Vulnerabilities to check: MundiVeo Infrastructure

Mapped to the CIS Docker and Kubernetes Benchmarks and OWASP Top 10:2025. Fill the status
during execution and link evidence from `docs/evidence/`.

## Container and image (CIS Docker, OWASP A02/A03)
| # | Check | Tool | Status |
|---|---|---|---|
| C1 | Images run as non-root (`USER` set) | [Trivy](tools/trivy.md), [Docker Bench](tools/docker-bench.md) | |
| C2 | Minimal/multi-stage image, `.dockerignore` | review + Trivy | |
| C3 | No secrets in images or env | Trivy (secret) | |
| C4 | Base images pinned and patched | Trivy (image) | |
| C5 | CPU and memory limits on every container (esp. FFmpeg) | [Kubescape](tools/kubescape.md) | |

## Kubernetes cluster (CIS Kubernetes, OWASP A01/A02)
| # | Check | Tool | Status |
|---|---|---|---|
| K1 | API server not anonymous; RBAC least-privilege | [kube-bench](tools/kube-bench.md), [kube-hunter](tools/kube-hunter.md) | |
| K2 | Kubelet (10250), etcd (2379-2380), API (6443) not externally reachable | [Nmap](tools/nmap.md), kube-bench | |
| K3 | NetworkPolicy limits pod-to-pod traffic | Kubescape | |
| K4 | Secrets via Kubernetes Secrets, not ConfigMaps or repo | Trivy (config) | |
| K5 | No privileged / hostPath / hostNetwork pods | Kubescape | |

## Ingress, API and TLS (OWASP A01/A02/A04/A10)
| # | Check | Tool | Status |
|---|---|---|---|
| I1 | TLS 1.2/1.3 only, strong ciphers, HSTS | [testssl.sh](tools/testssl.md) | |
| I2 | `/api` reachable only as intended; CORS not `*` + credentials | [ZAP](tools/owasp-zap.md), review | |
| I3 | Upload size limit and request time-outs at ingress and API | ZAP, load test | |
| I4 | Security headers present | ZAP, [Nikto](tools/nikto.md) | |
| I5 | API errors do not leak stack traces or internal hosts | ZAP | |

## Data and operations (OWASP A09, AVG)
| # | Check | Tool | Status |
|---|---|---|---|
| D1 | DB and object data survive a pod restart | restart test (B6) | |
| D2 | DB backup and restore tested | runbook | |
| D3 | Only test data in VM/cluster, never real personal data | review | |
| D4 | Logs per pod; alerts on suspicious behaviour | [Falco](tools/falco.md), `kubectl logs` | |
| D5 | FFmpeg failure handled and visible, not silent | failure test (B10) | |

Sources: [CIS Benchmarks](https://www.cisecurity.org/cis-benchmarks) · [OWASP Top 10:2025](https://owasp.org/Top10/)
