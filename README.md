# Challenge Cookbooks

Cookbooks for four challenges of Gilde Opleidingen (Gilde DevOps Solutions). `main` is the
baseline hub; every challenge has its own branch, and **the README of that branch is the
cookbook**. Each cookbook follows the 10-section [cookbook guideline](docs/cookbook-guideline.md).

## Branches

| Branch | Challenge | Client | Difficulty | Duration |
|---|---|---|---|---|
| `main` | Baseline hub: guideline, shared rules, security method | – | – | – |
| [`mundiveo-infrastructure`](../../tree/mundiveo-infrastructure) | Containers + Kubernetes test environment | Johan de Klijn | 8 (exam) | 10 wk |
| [`mundiveo-frontend-users`](../../tree/mundiveo-frontend-users) | Interface: viewers, moderators, admins | Johan de Klijn | 6 | 10 wk |
| [`mundiveo-frontend-creators`](../../tree/mundiveo-frontend-creators) | Interface: creator studio + advertiser console | Johan de Klijn | 6 | 10 wk |
| [`bedrijfswiki`](../../tree/bedrijfswiki) | Secure, AI-ready company wiki for SMEs | Pilot companies (Venlo) | – | ~12 mo (plan) |
| [`digital-twinning`](../../tree/digital-twinning) | Digital Twin of the Community (Melick) | Cor Snoeijs | 7 | 10 wk |

Difficulty scale from the briefs: 1–3 beginner, 4–7 advanced, 8 exam level, 9–10 above exam level.

## What the submission must contain
1. A cookbook with **test scripts, tooling and templates ready to test** — per branch: `cookbook/scripts/`, `docs/security/`, `cookbook/templates/`.
2. **Proof it was run on your own test system** — per branch: `docs/evidence/` and the output in `results/`.

## Layout of every challenge branch
```
README.md                 the cookbook (sections 1-10)
docs/
  challenge-brief.md      the assignment in English (source: the challenge PDF)
  security/               5 offensive + 5 defensive tools + vulnerability checklist
  evidence/               proof you ran it on your own test system
  ai-provenance/          full AI conversations
cookbook/
  scripts/                runnable scan + verification scripts
  tools/                  tool register (version, licence, source, why)
  templates/              step / test / troubleshooting / decision templates
results/                  script output (your evidence)
```

## Shared rules (strictest across the four briefs)
- Work only in this GitHub repository: feature branches + pull requests, reviewed by someone other than the author.
- Every PR has an AI disclosure ([template](.github/pull_request_template.md)); full AI conversations in `docs/ai-provenance/`. No vibe coding.
- Public repository: never commit or prompt real IPs, passwords, keys, configuration or personal data.
- You must be able to explain every line (code, Dockerfiles, YAML, scripts).
- AVG/GDPR: tell the client which data is processed and why; use test, anonymised or fictional data.
- Open-source tools only, licence recorded in `cookbook/tools/README.md`.
- Nothing is pushed to Codeberg; the client does that after review.

## Method and sources
- [Cookbook guideline](docs/cookbook-guideline.md) — how to write a reproducible cookbook.
- [Security method](docs/security/README.md) — authorization, standards and how the tool pages are structured.
- [Sources](docs/sources.md) — every official source used across the repository.

## Regenerate the structure
**Actions → Scaffold cookbook branches → Run workflow.** It only adds missing files and never overwrites your work.
