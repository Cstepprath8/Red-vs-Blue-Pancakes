# Cookbook: MundiVeo Infrastructure

[![Branch](https://img.shields.io/badge/branch-mundiveo--infrastructure-blue)](../../tree/mundiveo-infrastructure)
[![Level](https://img.shields.io/badge/level-8%20(exam)-orange)](docs/challenge-brief.md)
[![Stack](https://img.shields.io/badge/stack-Docker%20%7C%20Kubernetes-informational)](https://kubernetes.io/docs/)

> **This is the repository's main deliverable.** Client: Johan de Klijn. Duration: 10 weeks.
> See the full assignment in [`docs/challenge-brief.md`](docs/challenge-brief.md).

## Contents
[1. Basics](#1-basic-details) · [2. Introduction](#2-introduction) · [3. Requirements](#3-requirements) · [4. Steps](#4-step-by-step-plan) · [5. Analysis](#5-analysis-and-findings) · [6. Troubleshooting](#6-problems-and-troubleshooting) · [7. Results](#7-results) · [8. Security](#8-security-advice) · [9. Reflection](#9-conclusion-and-reflection) · [10. Appendices](#10-appendices-repository-map)

**Quick links:** [Security tools](docs/security/README.md) · [Integration guide](docs/integration-guide.md) · [Runbook](docs/runbook.md) · [Scripts](cookbook/scripts/)

## 1. Basic details

| Field | Value |
|---|---|
| Project | MundiVeo Infrastructure (containers and Kubernetes) |
| Client | Johan de Klijn (MundiVeo) |
| Student / programme / core task | _fill in during execution_ |
| Lab type | DevOps / Linux (Docker, Kubernetes) |
| Date / version | _fill in_ / 0.1 |

## 2. Introduction

**What.** Build and test, in your own Linux VM, how the MundiVeo containers work together:
the interface, a test API with PostgreSQL, MinIO object storage and an FFmpeg video
processor. Start with Docker and Docker Compose, then move the stack to a lightweight
Kubernetes.

**Context.** MundiVeo will run at OVHcloud in Kubernetes, each component in its own pod.
Networking differs from a single server or Compose: components find each other by service
name, outside traffic enters through an ingress, and pod addresses change on restart. The
real upload and processing code does not exist yet, so you work with a simple test version
of that flow.

**Goal.** A tested, documented picture of how the containers work together in Kubernetes,
so the interface team can connect to it.

## 3. Requirements

| Component | Version (fill in) |
|---|---|
| Hypervisor and Linux VM (8 GB RAM or more) | |
| [Docker](https://docs.docker.com/) Engine and Compose | |
| Lightweight Kubernetes: [k3s](https://docs.k3s.io/) / minikube / kind | |
| kubectl, ingress controller | |
| [PostgreSQL](https://www.postgresql.org/docs/) and [MinIO](https://min.io/docs/) (official images), [FFmpeg](https://ffmpeg.org/) | |
| OpenSSL (self-signed test certificate) | |

The VM and cluster are **not reachable from the internet** and hold **test data only**.

## 4. Step-by-step plan

### Requirements tracker (B1 to B15, source: challenge brief)

| Req | Requirement | Prio | Step |
|---|---|---|---|
| B1 | Linux VM, described so it can be rebuilt | Must | 1 |
| B2 | Own Dockerfiles (test API, FFmpeg) and Compose with PostgreSQL and MinIO | Must | 2 to 4 |
| B3 | Lightweight Kubernetes in the VM | Must | 5 |
| B4 | Front-end, API, DB, object storage each in a pod with its own service | Must | 6 to 7 |
| B5 | Ingress: user to front-end, front-end to API (`/api`) | Must | 8 |
| B6 | DB data and uploads survive a pod restart | Must | 6, 10 |
| B7 | Test video converted by a separate FFmpeg processor, status visible | Must | 9 |
| B8 | Test report per connection | Must | 10 |
| B9 | Integration guide for the front-end team | Must | 12 |
| B10 | Failure behaviour (restart, failing processor, large upload, time-outs) | Should | 11 |
| B11 | Processor handles several videos at once | Should | 9 |
| B12 to B15 | Logs per pod, NetworkPolicy, DB backup/restore, OVHcloud cluster | Could | later |

Rules on every step: small images (multi-stage), `.dockerignore`, non-root, no secrets;
pods talk via service names; config via ConfigMaps and Secrets; a why comment in every
YAML; every test repeatable.

### Steps
### Step 1. Install and document the Linux VM (B1)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/01-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 2. Write the Dockerfile for the test API (B2)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/02-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 3. Write the Dockerfile for the FFmpeg processor (B2)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/03-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 4. Run the stack with Docker Compose: PostgreSQL, MinIO, temporary web server (B2)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/04-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 5. Install the lightweight Kubernetes distribution (B3)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/05-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 6. Deploy PostgreSQL and MinIO with persistent storage (B4, B6)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/06-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 7. Deploy the test API and front-end, each with a service (B4)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/07-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 8. Configure the ingress with a self-signed certificate (B5)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/08-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 9. Run the FFmpeg processor as a Job or worker with CPU and memory limits (B7, B11)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/09-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 10. Test every connection and write the test reports (B6, B8)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/10-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 11. Test failure behaviour: restart, failure, large upload, time-outs (B10)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/11-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 12. Write the integration guide and the runbook (B9)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/12-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

## 5. Analysis and findings

> _Fill in during execution._ Explain what the information means, not only what you see.

## 6. Problems and troubleshooting

> _Fill in during execution._ For each problem: investigation, cause, solution, and the check that proves it is solved. Use `cookbook/templates/troubleshooting-entry.md`.

## 7. Results

> _Fill in during execution._ A short, factual summary and the test that proves the goal was reached.

## 8. Security advice

> _Fill in during execution, using_ [`docs/security/`](docs/security/). Run the scan script in [`cookbook/scripts/`](cookbook/scripts/) and record the result in [`docs/evidence/`](docs/evidence/).

| Finding | Risk | Priority | Measure |
|---|---|---|---|
| _from your scan_ | | High / Medium / Low | |

## 9. Conclusion and reflection

> _Fill in during execution_ with SMART and STARR.

## 10. Appendices: repository map

| Path | Contents |
|---|---|
| [`docs/challenge-brief.md`](docs/challenge-brief.md) | The assignment in English |
| [`docs/security/`](docs/security/) | Offensive and defensive tools, one file per tool, plus the vulnerability checklist |
| [`docs/evidence/`](docs/evidence/) | Proof the cookbook was run on your own test system |
| [`cookbook/scripts/`](cookbook/scripts/) | Runnable scan and verification scripts |
| [`cookbook/tools/`](cookbook/tools/) | Tool register: version, licence, source, why |
| [`cookbook/templates/`](cookbook/templates/) | Templates for steps, tests, troubleshooting, decisions |
| [`results/`](results/) | Output produced by the scripts (your evidence) |

---
**Control question (guideline):** can a fellow student follow this cookbook and reproduce the work without extra explanation? If yes, it is reproducible.
