# Cookbook: MundiVeo interface (creators)

[![Branch](https://img.shields.io/badge/branch-mundiveo--frontend--creators-blue)](../../tree/mundiveo-frontend-creators)
[![Level](https://img.shields.io/badge/level-6-yellow)](docs/challenge-brief.md)
[![Stack](https://img.shields.io/badge/stack-React%20%7C%20TypeScript%20%7C%20Vite-informational)](https://react.dev/)

> Client: Johan de Klijn. 10 weeks. Scope: creator studio and advertiser console (F13 to
> F16). The shared shell (F1 to F6) is coordinated with
> [`mundiveo-frontend-users`](../../tree/mundiveo-frontend-users).

## Contents
[1. Basics](#1-basic-details) · [2. Introduction](#2-introduction) · [3. Requirements](#3-requirements) · [4. Steps](#4-step-by-step-plan) · [5 to 10](#5-analysis-and-findings)

**Quick links:** [Security tools](docs/security/README.md) · [Accessibility](docs/accessibility.md) · [Dependencies](docs/dependencies.md) · [Scripts](cookbook/scripts/)

## 1. Basic details
| Field | Value |
|---|---|
| Project | MundiVeo interface: creator studio and advertiser console |
| Client | Johan de Klijn (MundiVeo) |
| Student / programme / core task | _fill in during execution_ |
| Lab type | Front-end (React, TypeScript) |
| Date / version | _fill in_ / 0.1 |

## 2. Introduction
**What.** Build the interface for creators and advertisers: video upload with progress and
status, studio dashboard, monetisation settings (Phase 2, non-functional), advertiser
console prototype.
**Context.** On big platforms, creators do not know how visibility and income are decided
and advertisers cannot predict cost. MundiVeo makes this transparent. Shared parts (F1 to
F6, Dockerfile, API layer) are agreed with `mundiveo-frontend-users`. The upload flow
depends on the infrastructure team (upload limit, time-outs, processing status).
**Goal.** A working creator and advertiser interface where cost, status and results are
clear up front and afterwards.

## 3. Requirements
| Component | Version (fill in) |
|---|---|
| Node.js / npm, Vite, React + TypeScript (strict) | |
| Tailwind CSS, Video.js | |
| ESLint + Prettier, test runner, Docker | |
| Integration guide from `mundiveo-infrastructure` | |

## 4. Step-by-step plan

### Requirements tracker
| Req | Requirement | Prio | Step |
|---|---|---|---|
| F1 to F6 | Shared shell (coordinate with the users branch) | Must | 1 |
| F13 | Upload with progress/status, title, description, thumbnail, ad slots, tags | Must | 2 to 3 |
| F14 | Studio dashboard: key figures, views chart, video list | Should | 4 |
| F15 | Monetisation settings (switches), Phase 2, non-functional | Should | 5 |
| F16 | Advertiser console: campaigns, create, report; no real payments | Should | 6 |

Rules per step: API only through one layer on `/api`; own login endpoints; no CDNs or
trackers; WCAG 2.2 AA; no hard-coded text; user content never as raw HTML; TSDoc;
AGPL-3.0-compatible dependencies only.

### Steps
### Step 1. Align the shared shell with the users branch (F1 to F6)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/01-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 2. Build the upload flow with drag-and-drop and progress (F13)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/02-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 3. Show the processing status from the API (F13)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/03-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 4. Build the studio dashboard (F14)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/04-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 5. Build the monetisation settings screen, marked Phase 2 (F15)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/05-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 6. Build the advertiser console prototype (F16)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/06-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 7. Test the upload flow on the infrastructure cluster (joint test, week 7)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/07-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 8. Test components, accessibility and security

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/08-<short-name>.png`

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
