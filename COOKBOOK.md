# Cookbook: MundiVeo Infrastructure - Red vs Blue Pancakes

Team Mundiveo - Backend & Infrastructure | Challenge: MundiVeo Infrastructure (containers and Kubernetes) | Client: Johan de Klijn

> This cookbook is our team's reproducible manual for the Red vs Blue Pancakes security test days. It records, step by step, what we did, which command we ran, the evidence we captured, and why. Someone else must be able to follow it and reach the same result without extra explanation.

<!-- Replace every placeholder written like <THIS>. Fill in the "fill in" cells during execution. -->

---

## Table of contents

1. [Basic details](#1-basic-details)
2. [Introduction](#2-introduction)
3. [Requirements](#3-requirements)
4. [Step-by-step plan](#4-step-by-step-plan)
   - [Test classes and checklist map](#test-classes-and-checklist-map)
   - [Red Team steps (attack the assigned target)](#red-team-steps-attack-the-assigned-target)
     - [Step 1. Confirm scope and prepare the Kali laptop](#step-1-confirm-scope-and-prepare-the-kali-laptop)
     - [Step 2. Discover ports and services with Nmap](#step-2-discover-ports-and-services-with-nmap)
     - [Step 3. Scan the web application and API with OWASP ZAP](#step-3-scan-the-web-application-and-api-with-owasp-zap)
     - [Step 4. Check the web server with Nikto](#step-4-check-the-web-server-with-nikto)
     - [Step 5. Review TLS with testssl.sh](#step-5-review-tls-with-testsslsh)
     - [Step 6. Map the Kubernetes attack surface with kube-hunter](#step-6-map-the-kubernetes-attack-surface-with-kube-hunter)
   - [Blue Team steps (defend our own MundiVeo infra)](#blue-team-steps-defend-our-own-mundiveo-infra)
     - [Step 7. Scan images, files and manifests with Trivy](#step-7-scan-images-files-and-manifests-with-trivy)
     - [Step 8. Check the Docker host with Docker Bench for Security](#step-8-check-the-docker-host-with-docker-bench-for-security)
     - [Step 9. Check the cluster with kube-bench](#step-9-check-the-cluster-with-kube-bench)
     - [Step 10. Scan manifests and posture with Kubescape](#step-10-scan-manifests-and-posture-with-kubescape)
     - [Step 11. Detect runtime threats with Falco](#step-11-detect-runtime-threats-with-falco)
5. [Analysis and findings](#5-analysis-and-findings)
6. [Problems and troubleshooting](#6-problems-and-troubleshooting)
7. [Results](#7-results)
8. [Security advice](#8-security-advice)
9. [Conclusion and reflection](#9-conclusion-and-reflection)
10. [Appendices](#10-appendices)
    - [A. Repository map](#a-repository-map)
    - [B. Vulnerability checklist by class](#b-vulnerability-checklist-by-class)
    - [C. Re-test log](#c-re-test-log)
    - [D. Sources](#d-sources)

---

## 1. Basic details

| Field | Value |
|---|---|
| Project | MundiVeo Infrastructure (containers and Kubernetes) - Red vs Blue Pancakes |
| Client | Johan de Klijn (MundiVeo) |
| Team | Mundiveo - Backend & Infrastructure |
| Student name(s) | `<FIRST AND LAST NAME>` |
| Programme / level | `<PROGRAMME NAME AND LEVEL>` |
| Core task / work process | `<e.g. P2-K2-W1>` |
| Lab type | DevOps / Linux (Docker, Kubernetes), security testing |
| Red Team work machine | Kali Linux laptop |
| Blue Team work machine | Ubuntu test VM on Proxmox VE |
| Test day(s) / date | `<DATE>` |
| Version | 1.0 |

---

## 2. Introduction

**What we do.** On the test days, our team plays two roles at the same time. As **Red** we are assigned one other group's system, recognise its stack, pick the matching tools, and look for weaknesses and flags. As **Blue** we defend our own MundiVeo infrastructure against another group that attacks us: we harden it, scan it and monitor it. This cookbook records both roles for the MundiVeo Infrastructure challenge.

**Context.** MundiVeo is a European, open-source alternative to YouTube, with privacy and transparency first. Our system is the infrastructure: an interface, a test API with PostgreSQL, MinIO object storage and an FFmpeg video processor. The stack starts on Docker and Docker Compose on an Ubuntu VM (on Proxmox VE) and then moves to a small Kubernetes cluster (k3s, minikube or kind). At OVHcloud, MundiVeo will run in Kubernetes with each component in its own pod, reachable from outside only through an ingress. Our test VM and cluster have no connection to the internet and contain only test data.

**Goal.** As Red: find and document as many flags as possible in the assigned target, each with the command used and a screenshot as evidence. As Blue: harden, scan and monitor our own infra so that we give no flags away, and turn every finding into security advice for the cookbook. The result is a reproducible record that a teacher can follow to see what we did, how we worked, and what the outcome was.

**Standards used.** OWASP Top 10:2025, CIS Docker Benchmark, CIS Kubernetes Benchmark.

---

## 3. Requirements

Anyone who wants to reproduce this work needs the items below. Record the exact version you actually used, so the work stays reproducible.

### Systems

| System | Version / status (fill in) |
|---|---|
| Proxmox VE (hypervisor running the test VM) | `<FILL IN>` |
| Ubuntu test VM (8 GB RAM or more) | `<e.g. 24.04 LTS>` |
| Kali Linux laptop (Red Team) | `v2026.4 (Kali-rolling)` |
| Lightweight Kubernetes: k3s / minikube / kind | `<FILL IN>` |
| Docker Engine and Docker Compose | `<FILL IN>` |
| PostgreSQL, MinIO, FFmpeg (official images) | `<FILL IN>` |

### Red Team tools (Kali laptop)

| Tool | Role | Licence | Version used |
|---|---|---|---|
| [Nmap](https://nmap.org/) | Port and service exposure (PVE, UBU, K8S) | Nmap Public Source License | `v7.991` |
| [OWASP ZAP](https://www.zaproxy.org/) | Ingress and `/api` DAST (K8S, CTR) | Apache-2.0 | `v25.0.5.1` |
| [kube-hunter](https://github.com/aquasecurity/kube-hunter) | Kubernetes attack surface (K8S, POD) | Apache-2.0 | `V0.6.8` |
| [Nikto](https://cirt.net/Nikto2) | Web-server checks (K8S, CTR) | GPL-2.0 | `v2.6.1 (LW 2.5)` |
| [testssl.sh](https://testssl.sh/) | TLS review of ingress and Proxmox UI (K8S, PVE) | GPL-2.0 | `v3.2.4 (OPENSSL 3.6.5)` |

### Blue Team tools (Ubuntu test VM and cluster)

| Tool | Role | Licence | Version used |
|---|---|---|---|
| [Trivy](https://trivy.dev/) | Image, filesystem, config and secret scanning (DCK, K8S, POD, CTR) | Apache-2.0 | `<FILL IN>` |
| [kube-bench](https://github.com/aquasecurity/kube-bench) | CIS Kubernetes Benchmark (K8S) | Apache-2.0 | `<FILL IN>` |
| [Kubescape](https://kubescape.io/) | Manifest and posture scanning (K8S, POD) | Apache-2.0 | `<FILL IN>` |
| [Falco](https://falco.org/) | Runtime threat detection (UBU, POD, CTR) | Apache-2.0 | `<FILL IN>` |
| [Docker Bench for Security](https://github.com/docker/docker-bench-security) | CIS Docker Benchmark (UBU, DCK, CTR) | Apache-2.0 | `<FILL IN>` |

The VM and cluster are **not reachable from the internet** and hold **test data only**. All tools are open source and their licence is recorded above.

### Rules of engagement (read before the first scan)

- Scan **only** your own test environment, or the one target group assigned to your team. Never scan the client's production, OVHcloud, the live MundiVeo site, or any third-party system.
- Scan the Proxmox host only if your team manages it; otherwise mark checks P1 and P2 as N/A. Do not scan a shared Proxmox host.
- In the Netherlands, accessing or scanning a system without permission is a criminal offence (computervredebreuk, art. 138ab Wetboek van Strafrecht).
- The repository is public. Never put IP addresses, passwords, keys, tokens, real configuration or personal data in the repository or in an AI prompt.
- Use AI only for support (an explanation, finding the cause of an error). Store the full conversation in `docs/ai-provenance/`.
- You must be able to explain every command you run and every result you record.
- If you are not sure a target is in scope, stop and ask before you start.

---

## 4. Step-by-step plan

This is the core of the cookbook. Every step has the same parts: **Action**, **Command**, **Screenshot** (your own evidence), and **Why**. Replace every placeholder such as `<TARGET_IP>` or `<INGRESS_URL>` with the real address of your own test environment or assigned target. Those addresses must not appear in the public repository.

### Test classes and checklist map

The test environment has six classes, read from the bottom of the stack to the top. Each finding gets one or more class codes.

| Code | Class | What lives here | Checklist items |
|---|---|---|---|
| PVE | Proxmox VE | Hypervisor that runs the test VM | P1, P2 |
| UBU | Ubuntu | Guest OS / test VM | U1, U2, D3 |
| DCK | Docker | Engine, Compose and image builds | DK1, C2, C4 |
| K8S | Kubernetes | Cluster, control plane and ingress | K1, K2, K4, I1-I5 |
| POD | Pods | Pod specs and pod-to-pod traffic | C5, K3, K5, D1, D2, D5 |
| CTR | Containers | Container processes and their images | C1, C3, D4 |

The full checklist is in [Appendix B](#b-vulnerability-checklist-by-class). For each check, record Pass, Fail or N/A; every Fail must have a finding and an evidence file.

---

### Red Team steps (attack the assigned target)

#### Step 1. Confirm scope and prepare the Kali laptop

**Action.** Before any scan, write the assigned target and its addresses on the session sheet, tick the scope boxes, and have a reviewer confirm. Confirm the Kali laptop can reach the target network and record the tool versions.

**Command**
```bash
# Record the versions you will use (write them in the Requirements table)
nmap --version
nikto -Version
docker run --rm ghcr.io/zaproxy/zaproxy:stable zap.sh -version
# Confirm the target is reachable (replace with your assigned target)
ping -c 2 <TARGET_IP>
```

**Screenshot.** `screenshots/01-scope-and-versions.png` - the signed scope sheet and the tool versions.

**Why.** Scope and authorization come first: scanning out of scope is a criminal offence and fails the rules of engagement. Recording versions makes the work reproducible.

#### Step 2. Discover ports and services with Nmap

**Action.** Run a full TCP port, service and version scan against each assigned target host. Compare the open ports with what is expected.

**Command**
```bash
sudo nmap -sS -sV -p- -T4 -oN screenshots/02-nmap-scan.txt <TARGET_IP>
```

**Screenshot.** `screenshots/02-nmap-scan.png` - the scan and the open ports found.

**Why.** Nmap is the first Red step: it shows which ports, services and versions are reachable, so we know the attack surface. Maps to OWASP A02 and CIS host hardening (checklist P1, U1, K2). For a Kubernetes target, confirm that the kubelet (10250), etcd (2379-2380) and API server (6443) are not reachable from outside.

#### Step 3. Scan the web application and API with OWASP ZAP

**Action.** Run a ZAP baseline scan against the target's front-end or ingress, then sort the alerts into OWASP categories.

**Command**
```bash
docker pull ghcr.io/zaproxy/zaproxy:stable
docker run --rm -t ghcr.io/zaproxy/zaproxy:stable \
  zap-baseline.py -t <INGRESS_URL>
```

**Screenshot.** `screenshots/03-zap-scan.png` - the ZAP report with alert counts.

**Why.** ZAP is OWASP's primary open-source DAST scanner. It tests the running application for broken access control, misconfiguration and injection. Maps to OWASP A01, A02, A05 (checklist I2, I3, I4, I5). If ZAP cannot reach the target, use the target's IP or hostname, not `localhost` (inside the container `localhost` is the container itself).

#### Step 4. Check the web server with Nikto

**Action.** Run Nikto against the same target as a quick addition to ZAP, and record dangerous methods, default files, old components and missing headers.

**Command**
```bash
nikto -h <INGRESS_URL> -o screenshots/04-nikto.txt
```

**Screenshot.** `screenshots/04-nikto-scan.png` - the Nikto output.

**Why.** Nikto examines the web **server** (where ZAP examines the application logic), so the two together give wider coverage. Maps to OWASP A02, A03 (checklist I4).

#### Step 5. Review TLS with testssl.sh

**Action.** Clone testssl.sh and run it against the target's HTTPS ingress. Check that only TLS 1.2 and 1.3 are allowed, review the ciphers, HSTS header and certificate.

**Command**
```bash
git clone --depth 1 https://github.com/drwetter/testssl.sh.git
./testssl.sh/testssl.sh <INGRESS_URL>
```

**Screenshot.** `screenshots/05-testssl-scan.png` - the protocol and cipher section of the report.

**Why.** Weak TLS is a cryptographic failure (OWASP A04). Maps to checklist I1 (ingress) and P2 (Proxmox UI, only if in scope). Self-signed test certificates will raise trust warnings; record them but focus on the protocol and cipher findings.

#### Step 6. Map the Kubernetes attack surface with kube-hunter

**Action.** If the assigned target runs Kubernetes, run kube-hunter as a temporary pod to see what an attacker inside a pod can reach.

**Command**
```bash
kubectl config current-context   # confirm you point at the TEST cluster
kubectl run kube-hunter --rm -it --restart=Never \
  --image=aquasec/kube-hunter -- --pod
```

**Screenshot.** `screenshots/06-kube-hunter.png` - the report of nodes, services and weaknesses. Capture it before closing the terminal, because `--rm` removes the pod.

**Why.** kube-hunter shows the cluster attack surface (anonymous API, open kubelet, tokens). Maps to OWASP A01, A02 and the CIS Kubernetes Benchmark (checklist K1). It is no longer maintained (last release 2022), so confirm and fix its findings with kube-bench and Kubescape on the Blue side.

---

### Blue Team steps (defend our own MundiVeo infra)

#### Step 7. Scan images, files and manifests with Trivy

**Action.** On the Ubuntu test VM, scan our own image, project files and Kubernetes manifests. Record the HIGH and CRITICAL findings.

**Command**
```bash
trivy image <OUR_IMAGE>:local                      # CTR / DCK
trivy fs --scanners vuln,secret,misconfig .        # DCK
trivy config k8s/                                  # POD / K8S
```

**Screenshot.** `screenshots/07-trivy-scan.png` - the HIGH/CRITICAL summary for each mode.

**Why.** Trivy finds CVEs in images, misconfigurations in Dockerfiles and YAML, and secrets in code, before we deploy. Maps to OWASP A02, A03 (checklist C1, C2, C3, C4, K4). The script `cookbook/scripts/security-scan.sh` runs Trivy and Kubescape together and writes a timestamped report to `results/`.

#### Step 8. Check the Docker host with Docker Bench for Security

**Action.** Clone and run Docker Bench on our Docker host (the Ubuntu VM) during the Compose phase. List every WARN with its CIS control number and sort by class.

**Command**
```bash
git clone https://github.com/docker/docker-bench-security.git
cd docker-bench-security && sudo ./docker-bench-security.sh
```

**Screenshot.** `screenshots/08-docker-bench.png` - the WARN lines per section.

**Why.** Docker Bench is the official CIS Docker Benchmark script. Run it in the Compose phase (weeks 1-2), before moving to Kubernetes. Section 1 maps to UBU (U2), sections 2-3 to DCK (DK1), sections 4-5 to CTR (C1).

#### Step 9. Check the cluster with kube-bench

**Action.** Run kube-bench as a temporary pod against our own test cluster and list every WARN and FAIL. Use the k3s profile if the cluster is k3s.

**Command**
```bash
kubectl run kube-bench --rm -it --restart=Never \
  --image=aquasec/kube-bench:latest -- run --targets node
# k3s only:
# kubectl run kube-bench --rm -it --restart=Never \
#   --image=aquasec/kube-bench:latest -- run --benchmark cis-1.24
```

**Screenshot.** `screenshots/09-kube-bench.png` - the PASS/WARN/FAIL output. Capture before `--rm` removes the pod.

**Why.** kube-bench compares the cluster with the CIS Kubernetes Benchmark. Maps to checklist K1 (API not anonymous, RBAC least-privilege) and K2 (kubelet, etcd and API not externally reachable).

#### Step 10. Scan manifests and posture with Kubescape

**Action.** Scan the YAML in `k8s/` before applying it, then scan the running cluster. Record the compliance score and each failed control.

**Command**
```bash
kubescape scan k8s/     # POD: manifests before apply
kubescape scan          # K8S: running cluster
```

**Screenshot.** `screenshots/10-kubescape.png` - the compliance score and failed controls.

**Why.** Kubescape (CNCF) scores the cluster against the NSA-CISA and CIS frameworks and tells you how to fix each problem. Maps to checklist C5 (CPU/memory limits), K3 (NetworkPolicy) and K5 (no privileged, hostPath or hostNetwork pods).

#### Step 11. Detect runtime threats with Falco

**Action.** Confirm the Falco service runs, watch its alerts, then open a shell in one of our containers and confirm Falco reports it.

**Command**
```bash
sudo systemctl status falco
journalctl -u falco -f      # keep this terminal open
# second terminal - trigger a test event:
kubectl exec -it <POD> -- sh        # Kubernetes phase
# docker exec -it <CONTAINER> sh    # Compose phase
```

**Screenshot.** `screenshots/11-falco-alert.png` - the alert for the shell, with its time.

**Why.** Falco monitors kernel system calls and alerts on suspicious behaviour, such as a shell opening in a container. This proves our logging and alerting works. Maps to OWASP A09 (checklist D4). If no alert appears, record that as a finding.

---

## 5. Analysis and findings

Explain what the information means, not only what you saw.

**Network data (Nmap).** `<Which ports, IP addresses, protocols and services were open on the target? Which were expected and which were not?>`

**Web application and API (ZAP, Nikto).** `<Which OWASP categories did alerts fall into? Which headers were missing, which methods were dangerous, which errors leaked information?>`

**TLS (testssl.sh).** `<Which protocols and ciphers were allowed? Was HSTS present? What did the certificate show?>`

**Kubernetes (kube-hunter, kube-bench, Kubescape).** `<Was the API anonymous? Were kubelet/etcd/API externally reachable? Which CIS controls failed? Which manifests lacked limits, NetworkPolicy or ran privileged?>`

**Containers and images (Trivy, Docker Bench, Falco).** `<Which HIGH/CRITICAL CVEs, secrets or misconfigurations were found? Did containers run as root? Did Falco detect the shell?>`

**Interpretation.** For each finding, say why it is normal or suspicious, and which class and checklist item it maps to.

---

## 6. Problems and troubleshooting

A problem is not a mistake in the cookbook; it is valuable evidence when you show clearly how you investigated and solved it. For every problem, record the problem, your investigation, the solution, and the check that proves it is solved.

| # | Problem | Investigation (cause) | Solution | Verification |
|---|---|---|---|---|
| 1 | `<e.g. ZAP cannot reach the target>` | `<localhost inside the container is the container itself>` | `<Used the target IP/hostname instead of localhost>` | `<Re-ran the scan; ZAP reached the target>` |
| 2 | `<e.g. Nmap SYN scan needs root>` | `<-sS requires root permissions>` | `<Ran the command with sudo>` | `<Scan completed with service/version output>` |
| 3 | `<e.g. kube-hunter report lost after scan>` | `<--rm removed the pod on exit>` | `<Captured the report before closing the terminal>` | `<Screenshot saved in screenshots/>` |
| 4 | `<fill in during execution>` | | | |

Always record: the problem (with the exact error message), your investigation, the chosen solution, and the check that confirms it is solved. If you used AI to find the cause, note it and link the conversation in `docs/ai-provenance/`.

---

## 7. Results

A short, factual summary of what the execution produced.

- **Vulnerabilities found (Red, on the assigned target):** `<list>`
- **Flags found and how:** `<list each flag, the tool/command, and the evidence file>`
- **Weaknesses found and hardened (Blue, on our own infra):** `<list, with checklist IDs>`
- **Systems/components affected:** `<list>`
- **Relevant data, ports, services or logs:** `<list>`
- **Was the intended end result reached?** `<yes/no, with a short explanation>`
- **Which test confirmed the result?** `<e.g. a Nmap re-scan showing the port closed; a Trivy re-scan showing 0 HIGH/CRITICAL; a re-run smoke test>`

Class coverage: record which of PVE, UBU, DCK, K8S, POD, CTR were tested and which were N/A (with the reason), in [Appendix B](#b-vulnerability-checklist-by-class).

---

## 8. Security advice

Turn each finding into advice. Copy the most important rows to the team's summary page.

| # | Finding | Class | Risk | Priority (H/M/L) | Measure |
|---|---|---|---|---|---|
| 1 | `<finding from a scan>` | `<e.g. K8S>` | `<short risk>` | `<H/M/L>` | `<the fix>` |
| 2 | | | | | |
| 3 | | | | | |

**Our standing measures for the MundiVeo infra** (from our defence plan):

- Non-root containers: `USER` set in every Dockerfile (C1).
- Images pinned and patched: fixed versions, latest patches (C4).
- No secrets in images or env: only via Kubernetes Secrets (C3, K4).
- NetworkPolicy limits pod-to-pod traffic (K3).
- CPU and memory limits on every container, especially FFmpeg (C5).
- No privileged, hostPath or hostNetwork pods (K5).
- TLS 1.2/1.3 and HSTS plus security headers on the ingress (I1, I4).
- Logging and alerting: logs per pod and Falco alerts (D4).

---

## 9. Conclusion and reflection

### Summary

`<In two or three sentences: what we set out to do, what we found and fixed, and whether the goal was reached.>`

### SMART reflection

| SMART element | Our reflection |
|---|---|
| **Specific** | `<What exactly did we test and secure, for which classes and targets?>` |
| **Measurable** | `<How did we measure success? e.g. number of flags found, number of HIGH/CRITICAL findings closed, checklist items moved from Fail to Pass.>` |
| **Achievable** | `<Was the scope realistic for the test day and our tools and time?>` |
| **Relevant** | `<Why does this matter for the MundiVeo infra and the client?>` |
| **Time-bound** | `<Did we finish within the test day(s)? What stayed for the re-test log?>` |

### STARR reflection

| STARR element | Our reflection |
|---|---|
| **Situation** | `<The Red vs Blue test day: we attacked one assigned target and defended our own MundiVeo infra.>` |
| **Task** | `<What was our job as Red and as Blue?>` |
| **Action** | `<What did we actually do, step by step and tool by tool?>` |
| **Result** | `<What was the outcome? Flags, findings, fixes, re-tests.>` |
| **Reflection** | `<What went well, what was difficult, what would we do differently next time, and what did we learn?>` |

### Control question

Can a fellow student follow this cookbook and reproduce our work without extra explanation? `<Yes / explain what would still be needed.>`

---

## 10. Appendices

### A. Repository map

Place this cookbook in the same GitHub repository as the project, on the `mundiveo-infrastructure` branch. Suggested layout:

```
mundiveo-infrastructure/
├── README.md
├── COOKBOOK.md                  <- this file
├── screenshots/                 <- your own screenshots (01-..., 02-..., numbered)
├── configs/                     <- configuration files referenced in the steps
├── scripts/                     <- runnable scripts (or cookbook/scripts/)
├── results/                     <- script output (evidence)
├── docs/
│   ├── evidence/                <- screenshots and output per step/requirement
│   ├── ai-provenance/           <- full AI conversations (no secrets)
│   └── security/                <- one file per tool, plus the checklist
└── k8s/                         <- Kubernetes manifests
```

Use clear, numbered file names, for example `screenshots/01-nmap-scan.png`, `screenshots/02-zap-scan.png`, `configs/firewall-config.txt`.

| Path | Contents |
|---|---|
| `screenshots/` | Numbered screenshots that back each step |
| `results/` | Output produced by the scripts (your evidence) |
| `docs/security/` | Offensive and defensive tool guides, one file per tool |
| `docs/evidence/` | Proof the cookbook was run on your own test system |
| `docs/ai-provenance/` | Full AI conversations, linked from each pull request |

### B. Vulnerability checklist by class

For each check, write Pass, Fail or N/A. Each Fail must have a finding in the cookbook and an evidence file.

| # | Check | Tool(s) | Group | Pass/Fail/N/A | Evidence ref. / notes |
|---|---|---|---|---|---|
| P1 | Proxmox web UI (8006) and SSH (22) not reachable from the test network | Nmap | Red | `<>` | |
| P2 | Proxmox web UI: TLS 1.2/1.3 only, strong ciphers | testssl.sh | Red | `<>` | |
| U1 | Only expected ports and services open on the Ubuntu VM | Nmap | Red | `<>` | |
| U2 | Docker host configuration reviewed; WARNs recorded | Docker Bench | Blue | `<>` | |
| D3 | Only test data in VM/cluster, never real personal data | Review | Both | `<>` | |
| DK1 | Docker daemon and config files per CIS (Docker Bench 2-3) | Docker Bench | Blue | `<>` | |
| C2 | Minimal / multi-stage image, `.dockerignore` | Review + Trivy | Blue | `<>` | |
| C4 | Base images pinned and patched | Trivy (image) | Blue | `<>` | |
| K1 | API server not anonymous; RBAC least-privilege | kube-bench, Kubescape | Both | `<>` | |
| K2 | Kubelet (10250), etcd (2379-2380), API (6443) not externally reachable | Nmap, kube-bench | Both | `<>` | |
| K4 | Secrets via Kubernetes Secrets, not ConfigMaps or repo | Trivy (config) | Blue | `<>` | |
| I1 | Ingress: TLS 1.2/1.3 only, strong ciphers, HSTS | testssl.sh | Red | `<>` | |
| I2 | `/api` reachable only as intended; CORS not `*` with credentials | ZAP, review | Red | `<>` | |
| I3 | Upload size limit and request time-outs at ingress and API | ZAP, load test | Red | `<>` | |
| I4 | Security headers present | ZAP, Nikto | Red | `<>` | |
| I5 | API errors do not leak stack traces or internal hosts | ZAP | Red | `<>` | |
| C5 | CPU and memory limits on every container (especially FFmpeg) | Kubescape | Blue | `<>` | |
| K3 | NetworkPolicy limits pod-to-pod traffic | Kubescape | Blue | `<>` | |
| K5 | No privileged / hostPath / hostNetwork pods | Kubescape | Blue | `<>` | |
| D1 | DB and object data survive a pod restart | Restart test | Both | `<>` | |
| D2 | DB backup and restore tested | Runbook | Both | `<>` | |
| D5 | FFmpeg failure handled and visible, not silent | Failure test | Both | `<>` | |
| C1 | Images run as non-root (`USER` set) | Trivy, Docker Bench | Blue | `<>` | |
| C3 | No secrets in images or env | Trivy (secret) | Blue | `<>` | |
| D4 | Logs per pod; alerts on suspicious behaviour | Falco, `kubectl logs` | Blue | `<>` | |

### C. Re-test log

After you apply a measure, run the same test again.

| # | Finding (ref.) | Class | Measure applied | Re-test command | Pass/Fail |
|---|---|---|---|---|---|
| 1 | `<>` | `<>` | `<>` | `<>` | `<>` |
| 2 | | | | | |
| 3 | | | | | |

### D. Sources

- Red vs Blue Pancakes - Handbook and Tool Documentation (Part 1) and Test Reports (Part 2), v2.0, December 2026.
- Training: "Een Cookbook maken in GitHub" (Gilde DevOps Solutions).
- [OWASP Top 10:2025](https://owasp.org/Top10/)
- [CIS Benchmarks](https://www.cisecurity.org/cis-benchmarks) (Docker and Kubernetes)
- Tool documentation: Nmap, OWASP ZAP, kube-hunter, Nikto, testssl.sh, Trivy, kube-bench, Kubescape, Falco, Docker Bench for Security (see the links in [Section 3](#3-requirements)).
