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
   - [Test ID scheme (read first)](#test-id-scheme-read-first)
   - [Asset register](#asset-register)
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
    - [B. Test register and vulnerability checklist](#b-test-register-and-vulnerability-checklist)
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
| Version | 1.1 |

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
| [Nmap](https://nmap.org/) | Port and service exposure | Nmap Public Source License | `v7.991` |
| [OWASP ZAP](https://www.zaproxy.org/) | Ingress and `/api` DAST | Apache-2.0 | `v25.0.5.1` |
| [kube-hunter](https://github.com/aquasecurity/kube-hunter) | Kubernetes attack surface | Apache-2.0 | `v0.6.8` |
| [Nikto](https://cirt.net/Nikto2) | Web-server checks | GPL-2.0 | `v2.6.1 (LW 2.5)` |
| [testssl.sh](https://testssl.sh/) | TLS review of ingress and Proxmox UI | GPL-2.0 | `v3.2.4 (OpenSSL 3.6.5)` |

### Blue Team tools (Ubuntu test VM and cluster)

| Tool | Role | Licence | Version used |
|---|---|---|---|
| [Trivy](https://trivy.dev/) | Image, filesystem, config and secret scanning | Apache-2.0 | `<FILL IN>` |
| [kube-bench](https://github.com/aquasecurity/kube-bench) | CIS Kubernetes Benchmark | Apache-2.0 | `<FILL IN>` |
| [Kubescape](https://kubescape.io/) | Manifest and posture scanning | Apache-2.0 | `<FILL IN>` |
| [Falco](https://falco.org/) | Runtime threat detection | Apache-2.0 | `<FILL IN>` |
| [Docker Bench for Security](https://github.com/docker/docker-bench-security) | CIS Docker Benchmark | Apache-2.0 | `<FILL IN>` |

The VM and cluster are **not reachable from the internet** and hold **test data only**. All tools are open source and their licence is recorded above.

### Rules of engagement (read before the first scan)

- Scan **only** your own test environment, or the one target group assigned to your team. Never scan the client's production, OVHcloud, the live MundiVeo site, or any third-party system.
- Scan the Proxmox host only if your team manages it; otherwise mark its tests as N/A. Do not scan a shared Proxmox host.
- In the Netherlands, accessing or scanning a system without permission is a criminal offence (computervredebreuk, art. 138ab Wetboek van Strafrecht).
- The repository is public. Never put IP addresses, passwords, keys, tokens, real configuration or personal data in the repository or in an AI prompt.
- Use AI only for support (an explanation, finding the cause of an error). Store the full conversation in `docs/ai-provenance/`.
- You must be able to explain every command you run and every result you record.
- If you are not sure a target is in scope, stop and ask before you start.

---

## 4. Step-by-step plan

This is the core of the cookbook. Every step has the same parts: **Action**, **Command**, **Screenshot** (your own evidence), and **Why**. Replace every placeholder such as `<TARGET_IP>` or `<INGRESS_URL>` with the real address of your own test environment or assigned target. Those addresses must not appear in the public repository.

### Test ID scheme (read first)

Every test has its own ID so we can reference it everywhere (steps, screenshots, checklist, re-test log) and add new tests later without renumbering.

**Format:** `<asset prefix><asset number>.<test number>`

- The **asset prefix + number** names the thing under test, for example `P1` = Proxmox01, `P2` = Proxmox02, `U1` = Ubuntu01.
- The **test number** starts at `.1` for the first test on that asset and counts up: `.1`, `.2`, `.3`, `.4`, `.5`, ...
- Example: `P1.1` = the first test on Proxmox01 (the Nmap scan), `P1.2` = the second test on Proxmox01 (the testssl.sh scan).

To add a test later, give it the next free `.N` on that asset (for example a second Nmap scan on Ubuntu01 becomes `U1.2`).

**Asset prefixes:**

| Prefix | Asset type |
|---|---|
| `P` | Proxmox |
| `SW` | Switch |
| `U` | Ubuntu |
| `F` | Fedora |
| `DK` | Docker (engine / Compose) |
| `DC` | Docker Container |
| `KU` | Kubernetes (cluster) |
| `KP` | Kubernetes pod |
| `I` | Internal service |

**Naming:** save each screenshot as `screenshots/<test ID>-<short-name>.png`, for example `screenshots/P1.1-nmap.png` or `screenshots/I1.1-zap.png`.

### Asset register

Fill in the assets for your own environment and assign each an ID. Add rows (for example `DC2`, `KP2`) as needed.

| Asset ID | Asset | In scope? | Notes |
|---|---|---|---|
| `P1` | Proxmox01 (hypervisor) | `<yes / no - only if we manage it>` | Runs the Ubuntu test VM |
| `SW1` | Switch01 | `<yes / no>` | `<network switch, if in scope>` |
| `U1` | Ubuntu01 (test VM) | yes | Docker, Kubernetes, Falco, Blue tools |
| `F1` | Fedora01 | `<yes / no>` | `<only if used>` |
| `DK1` | Docker01 (engine + Compose on U1) | yes | Image builds |
| `DC1` | Docker Container - test API | yes | `<add DC2.. for front-end, PostgreSQL, MinIO, FFmpeg>` |
| `KU1` | Kubernetes01 (cluster: API, kubelet, etcd) | yes | k3s / minikube / kind |
| `KP1` | Kubernetes pods (k8s/ manifests) | yes | `<add KP2.. per pod if needed>` |
| `I1` | Internal service (ingress + `/api`) | yes | Entry point from outside |

> Each test below is labelled with the asset IDs it targets. The same tool can produce several tests (one per asset). A finding can map to more than one asset.

---

### Red Team steps (attack the assigned target)

#### Step 1. Confirm scope and prepare the Kali laptop

**Action.** Before any scan, write the assigned target and its addresses on the session sheet, fill in the asset register above, tick the scope boxes, and have a reviewer confirm. Confirm the Kali laptop can reach the target network and record the tool versions.

**Command**
```bash
# Record the versions you will use (write them in the Requirements table)
nmap --version
nikto -Version
docker run --rm ghcr.io/zaproxy/zaproxy:stable zap.sh -version
# Confirm the target is reachable (replace with your assigned target)
ping -c 2 <TARGET_IP>
```

**Screenshot.** `screenshots/00-scope-and-versions.png` - the signed scope sheet and the tool versions.

**Why.** Scope and authorization come first: scanning out of scope is a criminal offence and fails the rules of engagement. Recording versions and the asset register makes the work reproducible.

#### Step 2. Discover ports and services with Nmap

**Produces tests:** `P1.1` (Proxmox01, if in scope), `U1.1` (Ubuntu01), `KU1.1` (Kubernetes01 node).

**Action.** Run a full TCP port, service and version scan against each asset in scope. Compare the open ports with what is expected.

**Command**
```bash
sudo nmap -sS -sV -p- -T4 -oN screenshots/U1.1-nmap.txt <UBUNTU_VM_IP>        # U1.1
sudo nmap -sS -sV -p- -T4 -oN screenshots/KU1.1-nmap.txt <K8S_NODE_IP>        # KU1.1
sudo nmap -sS -sV -p- -T4 -oN screenshots/P1.1-nmap.txt <PROXMOX_IP>          # P1.1 (only if in scope)
```

**Screenshot.** `screenshots/U1.1-nmap.png`, `screenshots/KU1.1-nmap.png`, `screenshots/P1.1-nmap.png` - the open ports found per asset.

**Why.** Nmap is the first Red step: it shows which ports, services and versions are reachable, so we know the attack surface. Maps to OWASP A02 and CIS host hardening. On Kubernetes (`KU1.1`), confirm the kubelet (10250), etcd (2379-2380) and API server (6443) are not reachable from outside. On Proxmox (`P1.1`), confirm the web UI (8006) and SSH (22) are not reachable from the test network.

#### Step 3. Scan the web application and API with OWASP ZAP

**Produces tests:** `I1.1` (internal service: ingress + `/api`).

**Action.** Run a ZAP baseline scan against the target's front-end or ingress, then sort the alerts into OWASP categories.

**Command**
```bash
docker pull ghcr.io/zaproxy/zaproxy:stable
docker run --rm -t ghcr.io/zaproxy/zaproxy:stable \
  zap-baseline.py -t <INGRESS_URL>
```

**Screenshot.** `screenshots/I1.1-zap.png` - the ZAP report with alert counts.

**Why.** ZAP is OWASP's primary open-source DAST scanner. It tests the running application for broken access control, misconfiguration and injection. Maps to OWASP A01, A02, A05 (API behaviour: `/api` and CORS, upload limit and time-outs, security headers, error messages). If ZAP cannot reach the target, use the target's IP or hostname, not `localhost` (inside the container `localhost` is the container itself).

#### Step 4. Check the web server with Nikto

**Produces tests:** `I1.2` (internal service: ingress / front-end).

**Action.** Run Nikto against the same target as a quick addition to ZAP, and record dangerous methods, default files, old components and missing headers.

**Command**
```bash
nikto -h <INGRESS_URL> -o screenshots/I1.2-nikto.txt
```

**Screenshot.** `screenshots/I1.2-nikto.png` - the Nikto output.

**Why.** Nikto examines the web **server** (where ZAP examines the application logic), so the two together give wider coverage. Maps to OWASP A02, A03 (missing security headers, outdated components).

#### Step 5. Review TLS with testssl.sh

**Produces tests:** `I1.3` (ingress TLS), `P1.2` (Proxmox01 web UI, only if in scope).

**Action.** Clone testssl.sh and run it against the target's HTTPS ingress. Check that only TLS 1.2 and 1.3 are allowed, review the ciphers, HSTS header and certificate.

**Command**
```bash
git clone --depth 1 https://github.com/drwetter/testssl.sh.git
./testssl.sh/testssl.sh <INGRESS_URL>                      # I1.3
./testssl.sh/testssl.sh https://<PROXMOX_HOST>:8006        # P1.2 (only if in scope)
```

**Screenshot.** `screenshots/I1.3-testssl.png`, `screenshots/P1.2-testssl.png` - the protocol and cipher section of each report.

**Why.** Weak TLS is a cryptographic failure (OWASP A04). Self-signed test certificates will raise trust warnings; record them but focus on the protocol and cipher findings.

#### Step 6. Map the Kubernetes attack surface with kube-hunter

**Produces tests:** `KU1.2` (cluster), `KP1.1` (pod access).

**Action.** If the assigned target runs Kubernetes, run kube-hunter as a temporary pod to see what an attacker inside a pod can reach.

**Command**
```bash
kubectl config current-context   # confirm you point at the TEST cluster
kubectl run kube-hunter --rm -it --restart=Never \
  --image=aquasec/kube-hunter -- --pod
```

**Screenshot.** `screenshots/KU1.2-kube-hunter.png` - the report of nodes, services and weaknesses. Capture it before closing the terminal, because `--rm` removes the pod.

**Why.** kube-hunter shows the cluster attack surface (anonymous API, open kubelet, tokens). Maps to OWASP A01, A02 and the CIS Kubernetes Benchmark. It is no longer maintained (last release 2022), so confirm and fix its findings with kube-bench (`KU1.3`) and Kubescape (`KU1.4`, `KP1.3`) on the Blue side.

---

### Blue Team steps (defend our own MundiVeo infra)

#### Step 7. Scan images, files and manifests with Trivy

**Produces tests:** `DC1.1` (image), `DK1.1` (repo / Dockerfiles), `KP1.2` (manifests).

**Action.** On the Ubuntu test VM, scan our own image, project files and Kubernetes manifests. Record the HIGH and CRITICAL findings.

**Command**
```bash
trivy image <OUR_IMAGE>:local                      # DC1.1 (CTR / DCK)
trivy fs --scanners vuln,secret,misconfig .        # DK1.1
trivy config k8s/                                  # KP1.2
```

**Screenshot.** `screenshots/DC1.1-trivy-image.png`, `screenshots/DK1.1-trivy-fs.png`, `screenshots/KP1.2-trivy-config.png`.

**Why.** Trivy finds CVEs in images, misconfigurations in Dockerfiles and YAML, and secrets in code, before we deploy. Maps to OWASP A02, A03 (non-root USER, minimal image, no secrets, patched base images, Secrets not ConfigMaps). The script `cookbook/scripts/security-scan.sh` runs Trivy and Kubescape together and writes a timestamped report to `results/`.

#### Step 8. Check the Docker host with Docker Bench for Security

**Produces tests:** `U1.2` (host configuration), `DK1.2` (daemon / config files), `DC1.2` (images / runtime).

**Action.** Clone and run Docker Bench on our Docker host (the Ubuntu VM) during the Compose phase. List every WARN with its CIS control number and sort by asset.

**Command**
```bash
git clone https://github.com/docker/docker-bench-security.git
cd docker-bench-security && sudo ./docker-bench-security.sh
```

**Screenshot.** `screenshots/U1.2-docker-bench.png` - the WARN lines per section.

**Why.** Docker Bench is the official CIS Docker Benchmark script. Run it in the Compose phase (weeks 1-2), before moving to Kubernetes. Section 1 maps to Ubuntu (`U1.2`), sections 2-3 to Docker (`DK1.2`), sections 4-5 to the containers (`DC1.2`).

#### Step 9. Check the cluster with kube-bench

**Produces tests:** `KU1.3` (cluster CIS).

**Action.** Run kube-bench as a temporary pod against our own test cluster and list every WARN and FAIL. Use the k3s profile if the cluster is k3s.

**Command**
```bash
kubectl run kube-bench --rm -it --restart=Never \
  --image=aquasec/kube-bench:latest -- run --targets node
# k3s only:
# kubectl run kube-bench --rm -it --restart=Never \
#   --image=aquasec/kube-bench:latest -- run --benchmark cis-1.24
```

**Screenshot.** `screenshots/KU1.3-kube-bench.png` - the PASS/WARN/FAIL output. Capture before `--rm` removes the pod.

**Why.** kube-bench compares the cluster with the CIS Kubernetes Benchmark. Confirms the API server is not anonymous and RBAC is least-privilege, and that kubelet, etcd and API are not externally reachable.

#### Step 10. Scan manifests and posture with Kubescape

**Produces tests:** `KP1.3` (manifests), `KU1.4` (running cluster).

**Action.** Scan the YAML in `k8s/` before applying it, then scan the running cluster. Record the compliance score and each failed control.

**Command**
```bash
kubescape scan k8s/     # KP1.3: manifests before apply
kubescape scan          # KU1.4: running cluster
```

**Screenshot.** `screenshots/KP1.3-kubescape.png`, `screenshots/KU1.4-kubescape.png` - the compliance score and failed controls.

**Why.** Kubescape (CNCF) scores the cluster against the NSA-CISA and CIS frameworks and tells you how to fix each problem. Confirms CPU/memory limits, NetworkPolicy, and no privileged / hostPath / hostNetwork pods.

#### Step 11. Detect runtime threats with Falco

**Produces tests:** `DC1.3` (runtime detection).

**Action.** Confirm the Falco service runs, watch its alerts, then open a shell in one of our containers and confirm Falco reports it.

**Command**
```bash
sudo systemctl status falco
journalctl -u falco -f      # keep this terminal open
# second terminal - trigger a test event:
kubectl exec -it <POD> -- sh        # Kubernetes phase
# docker exec -it <CONTAINER> sh    # Compose phase
```

**Screenshot.** `screenshots/DC1.3-falco-alert.png` - the alert for the shell, with its time.

**Why.** Falco monitors kernel system calls and alerts on suspicious behaviour, such as a shell opening in a container. This proves our logging and alerting works (OWASP A09). If no alert appears, record that as a finding.

---

## 5. Analysis and findings

Explain what the information means, not only what you saw. Refer to the test IDs.

**Network data (`U1.1`, `KU1.1`, `P1.1`).** `<Which ports, IP addresses, protocols and services were open per asset? Which were expected and which were not?>`

**Web application and API (`I1.1`, `I1.2`).** `<Which OWASP categories did alerts fall into? Which headers were missing, which methods were dangerous, which errors leaked information?>`

**TLS (`I1.3`, `P1.2`).** `<Which protocols and ciphers were allowed? Was HSTS present? What did the certificate show?>`

**Kubernetes (`KU1.2`, `KU1.3`, `KU1.4`, `KP1.1`, `KP1.3`).** `<Was the API anonymous? Were kubelet/etcd/API externally reachable? Which CIS controls failed? Which manifests lacked limits, NetworkPolicy or ran privileged?>`

**Containers and images (`DC1.1`, `DC1.2`, `DC1.3`, `DK1.1`, `DK1.2`, `KP1.2`).** `<Which HIGH/CRITICAL CVEs, secrets or misconfigurations were found? Did containers run as root? Did Falco detect the shell?>`

**Interpretation.** For each finding, say why it is normal or suspicious, and which test ID and asset it maps to.

---

## 6. Problems and troubleshooting

A problem is not a mistake in the cookbook; it is valuable evidence when you show clearly how you investigated and solved it. For every problem, record the problem, your investigation, the solution, and the check that proves it is solved.

| # | Test ID | Problem | Investigation (cause) | Solution | Verification |
|---|---|---|---|---|---|
| 1 | `I1.1` | `<e.g. ZAP cannot reach the target>` | `<localhost inside the container is the container itself>` | `<Used the target IP/hostname instead of localhost>` | `<Re-ran the scan; ZAP reached the target>` |
| 2 | `U1.1` | `<e.g. Nmap SYN scan needs root>` | `<-sS requires root permissions>` | `<Ran the command with sudo>` | `<Scan completed with service/version output>` |
| 3 | `KU1.2` | `<e.g. kube-hunter report lost after scan>` | `<--rm removed the pod on exit>` | `<Captured the report before closing the terminal>` | `<Screenshot saved in screenshots/>` |
| 4 | `<>` | `<fill in during execution>` | | | |

Always record: the problem (with the exact error message), your investigation, the chosen solution, and the check that confirms it is solved. If you used AI to find the cause, note it and link the conversation in `docs/ai-provenance/`.

---

## 7. Results

A short, factual summary of what the execution produced.

- **Vulnerabilities found (Red, on the assigned target):** `<list, with test IDs>`
- **Flags found and how:** `<list each flag, the test ID / command, and the evidence file>`
- **Weaknesses found and hardened (Blue, on our own infra):** `<list, with test IDs>`
- **Assets affected:** `<list by asset ID>`
- **Relevant data, ports, services or logs:** `<list>`
- **Was the intended end result reached?** `<yes/no, with a short explanation>`
- **Which test confirmed the result?** `<e.g. a Nmap re-scan showing the port closed; a Trivy re-scan showing 0 HIGH/CRITICAL; a re-run smoke test>`

Asset coverage: record which assets were tested and which were N/A (with the reason), in [Appendix B](#b-test-register-and-vulnerability-checklist).

---

## 8. Security advice

Turn each finding into advice. Copy the most important rows to the team's summary page.

| # | Test ID | Finding | Asset | Risk | Priority (H/M/L) | Measure |
|---|---|---|---|---|---|---|
| 1 | `<e.g. KU1.3>` | `<finding from a scan>` | `<e.g. KU1>` | `<short risk>` | `<H/M/L>` | `<the fix>` |
| 2 | | | | | | |
| 3 | | | | | | |

**Our standing measures for the MundiVeo infra** (from our defence plan):

- Non-root containers: `USER` set in every Dockerfile.
- Images pinned and patched: fixed versions, latest patches.
- No secrets in images or env: only via Kubernetes Secrets.
- NetworkPolicy limits pod-to-pod traffic.
- CPU and memory limits on every container, especially FFmpeg.
- No privileged, hostPath or hostNetwork pods.
- TLS 1.2/1.3 and HSTS plus security headers on the ingress.
- Logging and alerting: logs per pod and Falco alerts.

---

## 9. Conclusion and reflection

### Summary

`<In two or three sentences: what we set out to do, what we found and fixed, and whether the goal was reached.>`

### SMART reflection

| SMART element | Our reflection |
|---|---|
| **Specific** | `<What exactly did we test and secure, for which assets and targets?>` |
| **Measurable** | `<How did we measure success? e.g. number of flags found, number of HIGH/CRITICAL findings closed, tests moved from Fail to Pass.>` |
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
├── screenshots/                 <- your own screenshots, named by test ID (P1.1-nmap.png, ...)
├── configs/                     <- configuration files referenced in the steps
├── scripts/                     <- runnable scripts (or cookbook/scripts/)
├── results/                     <- script output (evidence)
├── docs/
│   ├── evidence/                <- screenshots and output per test ID
│   ├── ai-provenance/           <- full AI conversations (no secrets)
│   └── security/                <- one file per tool, plus the checklist
└── k8s/                         <- Kubernetes manifests
```

Use the test ID in every file name, for example `screenshots/U1.1-nmap.png`, `screenshots/I1.1-zap.png`, `configs/firewall-config.txt`.

| Path | Contents |
|---|---|
| `screenshots/` | Screenshots that back each test, named by test ID |
| `results/` | Output produced by the scripts (your evidence) |
| `docs/security/` | Offensive and defensive tool guides, one file per tool |
| `docs/evidence/` | Proof the cookbook was run on your own test system |
| `docs/ai-provenance/` | Full AI conversations, linked from each pull request |

### B. Test register and vulnerability checklist

One row per test. The ID encodes the asset and the test number (see the [ID scheme](#test-id-scheme-read-first)). For each test, write Pass, Fail or N/A. Every Fail must have a finding in the cookbook and an evidence file. Add rows with the next free `.N` on an asset as you add tests.

| Test ID | Asset | Tool | What it checks | Group | Pass/Fail/N/A | Evidence ref. |
|---|---|---|---|---|---|---|
| `P1.1` | Proxmox01 | Nmap | Web UI (8006) and SSH (22) not reachable from the test network | Red | `<>` | `screenshots/P1.1-nmap.png` |
| `P1.2` | Proxmox01 | testssl.sh | Web UI: TLS 1.2/1.3 only, strong ciphers | Red | `<>` | `screenshots/P1.2-testssl.png` |
| `U1.1` | Ubuntu01 | Nmap | Only expected ports and services open on the VM | Red | `<>` | `screenshots/U1.1-nmap.png` |
| `U1.2` | Ubuntu01 | Docker Bench | Host configuration reviewed; WARNs recorded | Blue | `<>` | `screenshots/U1.2-docker-bench.png` |
| `DK1.1` | Docker01 | Trivy (fs) | Repo/Dockerfiles: non-root USER, minimal image, no secrets | Blue | `<>` | `screenshots/DK1.1-trivy-fs.png` |
| `DK1.2` | Docker01 | Docker Bench | Daemon and config files per CIS (sections 2-3) | Blue | `<>` | `screenshots/U1.2-docker-bench.png` |
| `DC1.1` | Docker Container | Trivy (image) | Base images pinned/patched; no secrets in image | Blue | `<>` | `screenshots/DC1.1-trivy-image.png` |
| `DC1.2` | Docker Container | Docker Bench | Images and runtime (sections 4-5); non-root | Blue | `<>` | `screenshots/U1.2-docker-bench.png` |
| `DC1.3` | Docker Container | Falco | Logs per pod/container; alert on suspicious behaviour | Blue | `<>` | `screenshots/DC1.3-falco-alert.png` |
| `KU1.1` | Kubernetes01 | Nmap | Kubelet (10250), etcd (2379-2380), API (6443) not externally reachable | Both | `<>` | `screenshots/KU1.1-nmap.png` |
| `KU1.2` | Kubernetes01 | kube-hunter | Attack surface; anonymous API | Red | `<>` | `screenshots/KU1.2-kube-hunter.png` |
| `KU1.3` | Kubernetes01 | kube-bench | API not anonymous; RBAC least-privilege (CIS) | Both | `<>` | `screenshots/KU1.3-kube-bench.png` |
| `KU1.4` | Kubernetes01 | Kubescape | Cluster posture score | Blue | `<>` | `screenshots/KU1.4-kubescape.png` |
| `KP1.1` | K8s pods | kube-hunter | What an attacker inside a pod can reach | Red | `<>` | `screenshots/KU1.2-kube-hunter.png` |
| `KP1.2` | K8s pods | Trivy (config) | Secrets via Kubernetes Secrets, not ConfigMaps/repo | Blue | `<>` | `screenshots/KP1.2-trivy-config.png` |
| `KP1.3` | K8s pods | Kubescape | CPU/memory limits; NetworkPolicy; no privileged/hostPath/hostNetwork | Blue | `<>` | `screenshots/KP1.3-kubescape.png` |
| `I1.1` | Internal service | OWASP ZAP | `/api` and CORS; upload limit/time-outs; error messages | Red | `<>` | `screenshots/I1.1-zap.png` |
| `I1.2` | Internal service | Nikto | Security headers present; server checks | Red | `<>` | `screenshots/I1.2-nikto.png` |
| `I1.3` | Internal service | testssl.sh | Ingress: TLS 1.2/1.3 only, strong ciphers, HSTS | Red | `<>` | `screenshots/I1.3-testssl.png` |
| `<next>` | `<asset>` | `<tool>` | `<fill in during execution>` | `<>` | `<>` | |

**Data and operations checks** (run as named tests when you execute them; give each the next free `.N` on its asset):

| Suggested test | Asset | Check |
|---|---|---|
| Restart test | `KP1.x` | DB and object data survive a pod restart |
| Backup test | `KP1.x` | DB backup and restore tested |
| Failure test | `KP1.x` | FFmpeg failure handled and visible, not silent |
| Data review | `U1.x` | Only test data in VM/cluster, never real personal data |

### C. Re-test log

After you apply a measure, run the same test again under the same test ID.

| # | Test ID | Finding (ref.) | Measure applied | Re-test command | Pass/Fail |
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
