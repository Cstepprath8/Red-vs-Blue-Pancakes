# Cookbook: MundiVeo interface (users)

[![Branch](https://img.shields.io/badge/branch-mundiveo--frontend--users-blue)](../../tree/mundiveo-frontend-users)
[![Level](https://img.shields.io/badge/level-6-yellow)](docs/challenge-brief.md)
[![Stack](https://img.shields.io/badge/stack-React%20%7C%20TypeScript%20%7C%20Vite-informational)](https://react.dev/)

> Client: Johan de Klijn. 10 weeks. Scope: viewers, moderators, admins (F1 to F12, F17,
> F18). The shared shell (F1 to F6) is coordinated with
> [`mundiveo-frontend-creators`](../../tree/mundiveo-frontend-creators).

## Contents
[1. Basics](#1-basic-details) · [2. Introduction](#2-introduction) · [3. Requirements](#3-requirements) · [4. Steps](#4-step-by-step-plan) · [5 to 10](#5-analysis-and-findings)

**Quick links:** [Security tools](docs/security/README.md) · [Accessibility](docs/accessibility.md) · [Dependencies](docs/dependencies.md) · [Scripts](cookbook/scripts/)

## 1. Basic details
| Field | Value |
|---|---|
| Project | MundiVeo interface: viewers, moderators, admins |
| Client | Johan de Klijn (MundiVeo) |
| Student / programme / core task | _fill in during execution_ |
| Lab type | Front-end (React, TypeScript) |
| Date / version | _fill in_ / 0.1 |

## 2. Introduction
**What.** Build the part of the interface used by viewers, moderators and admins: top bar
and settings, homepage, search, register and login, watch page with comments and "up
next", moderation queue, admin overview.
**Context.** MundiVeo is an open-source, European alternative to YouTube (privacy and
transparency first). The same app is built on two branches: this one (users) and
`mundiveo-frontend-creators`. Shared parts (F1 to F6, Dockerfile, API layer) are agreed
between both.
**Goal.** A working, accessible, multilingual interface that shows users why a video is
recommended and what happens with their data.

## 3. Requirements
| Component | Version (fill in) |
|---|---|
| Node.js / npm, Vite, React + TypeScript (strict) | |
| Tailwind CSS, Video.js | |
| ESLint + Prettier, test runner, Docker | |
| MundiVeo technical design / ERD (read) | |

## 4. Step-by-step plan

### Requirements tracker
| Req | Requirement | Prio | Step |
|---|---|---|---|
| F1 to F6 | Shell: top bar, responsive, theme, text size, languages, roles | Must | 3 to 6 |
| F7 | Homepage with trending; watch without login | Must | 7 |
| F8 | Search on title/tags/description | Must | 8 |
| F9 | Register and login with data statement | Must | 9 |
| F10 to F12 | Watch page, comments, "up next" with reason | Must | 10 |
| F17 | Moderator review queue | Should | 11 |
| F18 | Admin overview | Could | 11 |

Rules per step: API only through one layer on `/api`; own login endpoints; no CDNs or
trackers; WCAG 2.2 AA; no hard-coded text; user content never as raw HTML; TSDoc;
AGPL-3.0-compatible dependencies only.

### Steps
### Step 1. Set up the project: Vite, React, TypeScript strict, Tailwind, ESLint, Prettier

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/01-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 2. Build the API layer with a mock API on /api

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/02-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 3. Load translations from the database; remove hard-coded text (F5)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/03-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 4. Build the top bar with language/theme/text-size settings (F1, F3, F4)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/04-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 5. Make the layout responsive (F2)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/05-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 6. Build role-based routing and screens (F6)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/06-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 7. Build the homepage with trending videos (F7)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/07-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 8. Build search on title, tags, description (F8)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/08-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 9. Build registration and login with the data statement (F9)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/09-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 10. Build the watch page: Video.js, comments, up next (F10 to F12)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/10-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 11. Build the moderator queue and admin overview (F17, F18)

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/11-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 12. Write the Dockerfile; hand the container to the infrastructure team

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/12-<short-name>.png`

**Why.** Why this step, and why this tool or setting.

### Step 13. Test components, accessibility and security

> _Fill in during execution. Keep the four parts below; the guideline requires them._

**Action.** What you do, in order.

**Command**
```bash
# the exact command, copy and paste ready
```

**Evidence.** Your own screenshot or output: `docs/evidence/13-<short-name>.png`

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
