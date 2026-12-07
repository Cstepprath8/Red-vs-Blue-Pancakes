# 🍳 MundiVeo Infrastructure Cookbook

[![Cookbook](https://img.shields.io/badge/type-cookbook-blue)](docs/cookbook-guideline.md)
[![OWASP Top 10](https://img.shields.io/badge/security-OWASP%20Top%2010%3A2025-red)](https://owasp.org/Top10/)
[![License: open source](https://img.shields.io/badge/tools-open%20source-green)](docs/sources.md)

A reproducible, step-by-step cookbook for the **MundiVeo Infrastructure** challenge of
Gilde Opleidingen (Gilde DevOps Solutions). This is the main focus of the repository:
building and testing, in a self-built Linux virtual machine, how the MundiVeo containers
(interface, test API with PostgreSQL, MinIO object storage and an FFmpeg video processor)
work together in Kubernetes.

> 👉 **The full infrastructure cookbook lives on the [`mundiveo-infrastructure`](../../tree/mundiveo-infrastructure) branch.**
> The `main` branch is the hub: the guideline, the shared rules, the security method and the sources.

## 🎯 What we are building

MundiVeo is a European, open-source alternative to YouTube, with privacy and transparency
first. Our team works on the **infrastructure**: we start with Docker and Docker Compose,
then move the stack to a lightweight Kubernetes (k3s, minikube or kind), and we test and
document how the containers reach each other through service names and an ingress. The
result is a tested, documented picture the interface team can build on.

## 🗂️ Repository structure

Each challenge has its own branch, and **the README of that branch is the cookbook**.

| Branch | Focus | Client | Level |
|---|---|---|---|
| ⭐ [`mundiveo-infrastructure`](../../tree/mundiveo-infrastructure) | **Containers and Kubernetes (our main deliverable)** | Johan de Klijn | 8 (exam) |
| [`mundiveo-frontend-users`](../../tree/mundiveo-frontend-users) | Interface: viewers, moderators, admins | Johan de Klijn | 6 |
| [`mundiveo-frontend-creators`](../../tree/mundiveo-frontend-creators) | Interface: creator studio and advertiser console | Johan de Klijn | 6 |
| [`bedrijfswiki`](../../tree/bedrijfswiki) | Secure, AI-ready company wiki for SMEs | Pilot companies (Venlo) | project |
| [`digital-twinning`](../../tree/digital-twinning) | Digital Twin of the Community (Melick) | Cor Snoeijs | 7 |

Inside every challenge branch:

```
README.md                 the cookbook (10 sections, with a table of contents)
docs/
  challenge-brief.md      the assignment in English
  security/               offensive and defensive tools (one file per tool) + checklist
    tools/<tool>.md        install, configure, use, verify, sources per tool
  evidence/               proof you ran it on your own test system
  ai-provenance/          full AI conversations
cookbook/
  scripts/                runnable scan and verification scripts
  tools/                  tool register (version, licence, source, why)
  templates/              step / test / troubleshooting / decision templates
results/                  script output (your evidence)
```

## 🧭 Quick navigation

- 📘 [Cookbook guideline](docs/cookbook-guideline.md) (how to write a reproducible cookbook)
- 🛡️ [Security method](docs/security/README.md) (authorization, standards, tool selection)
- 🔗 [Sources](docs/sources.md) (every official source used in this repository)
- 📝 [Pull request template](.github/pull_request_template.md)

## 📦 What we deliver (the submission)

1. A cookbook with **test scripts, tooling and templates ready to test**: `cookbook/scripts/`, `docs/security/`, `cookbook/templates/`.
2. **Proof it was run on our own test system**: `docs/evidence/` and the output in `results/`.

## ✅ Shared rules (strictest across the briefs)

- Work only in this GitHub repository: feature branches and pull requests, reviewed by someone other than the author.
- Every PR has an AI disclosure ([template](.github/pull_request_template.md)); full AI conversations in `docs/ai-provenance/`. No vibe coding.
- Public repository: never commit or prompt real IPs, passwords, keys, configuration or personal data.
- You must be able to explain every line (code, Dockerfiles, YAML, scripts).
- AVG/GDPR: state which data is processed and why; use test, anonymised or fictional data.
- Open-source tools only, licence recorded in `cookbook/tools/README.md`.
- Nothing is pushed to Codeberg; the client does that after review.

## 🔄 Regenerate or refresh the structure

This repository is scaffolded by a GitHub Actions workflow. Run it from
**Actions → Scaffold cookbook branches → Run workflow**.

- Leave **refresh** off for a safe add-only run (existing files are never changed).
- Turn **refresh** on to update the generated documentation to the latest version. Your
  own evidence (`docs/evidence/` screenshots, `results/`, `docs/ai-provenance/` content) is
  never written, so it is safe.
