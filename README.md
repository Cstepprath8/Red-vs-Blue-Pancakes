# Challenge Cookbooks – Baseline

This repository holds the cookbooks for four challenges from Gilde Opleidingen (Gilde DevOps Solutions).
The `main` branch is the baseline: it explains the repository, the cookbook guideline and the shared rules.
Every challenge has its own branch, and **the README of that branch is the cookbook**.

## Branches

| Branch | Challenge | Client | Difficulty | Duration |
|---|---|---|---|---|
| `main` | Baseline: overview, cookbook guideline, PR template | – | – | – |
| [`mundiveo-infrastructure`](../../tree/mundiveo-infrastructure) | Mundiveo infrastructure: containers and Kubernetes test environment | Johan de Klijn | 8 | 10 weeks |
| [`mundiveo-frontend-users`](../../tree/mundiveo-frontend-users) | Mundiveo user interface: viewers, moderators, admins | Johan de Klijn | 6 | 10 weeks |
| [`mundiveo-frontend-creators`](../../tree/mundiveo-frontend-creators) | Mundiveo user interface: creator studio and advertiser console | Johan de Klijn | 6 | 10 weeks |
| [`bedrijfswiki`](../../tree/bedrijfswiki) | Knowledge retention and AI-supported company wiki for SMEs in Limburg | Pilot companies, Venlo | – | ~12 months (project plan) |
| [`digital-twinning`](../../tree/digital-twinning) | Digital Twin of the Community (Melick, municipality of Roerdalen) | Cor Snoeijs | 7 | 10 weeks |

Difficulty scale used in the briefs: 1–3 beginner, 4–7 advanced, 8 exam level, 9–10 above exam level.

## Layout of every challenge branch

```
README.md              <- the cookbook (sections 1-10 of the guideline)
cookbook/
  scripts/             <- scripts used in the steps
  tools/               <- tool register: version, licence, why chosen
  templates/           <- step, test report, troubleshooting and decision templates
docs/
  challenge-brief.md   <- the assignment, in English
  ai-provenance/       <- full AI conversations
  security/            <- offensive + defensive tool guides and the vulnerability checklist
  screenshots/         <- your own evidence, numbered
  ...                  <- challenge-specific documentation
```

## The challenges in short

### Mundiveo (two branches of work on one system)
Mundiveo is a European, open-source alternative to YouTube, built around privacy, transparency and digital sovereignty. The functional and technical designs are public at [jdeklijn/mundiveo-platform](https://github.com/jdeklijn/mundiveo-platform); a mock-up is on [mundiveo.com](https://mundiveo.com).

- **Infrastructure** – find out and test how the containers (interface, test API with PostgreSQL, MinIO object storage, FFmpeg video processor) work together in Kubernetes, inside your own Linux VM. Start with Docker and Compose, then move to a lightweight Kubernetes (k3s, minikube or kind). Deliver test reports, a runbook and an integration guide for the interface team.
- **User interface** – build the interface in React + TypeScript, Tailwind CSS and Video.js (Vite). Split here into two branches: *users* (viewers, moderators, admins) and *creators* (upload, studio, monetisation, advertisers).

The two teams depend on each other: the interface team hands over a container that serves static files and calls the API on the relative path `/api`; the infrastructure team hands back an integration guide (base URL, CORS, upload limit, timeouts, playback URLs, processing status). In week 7 they test together on the cluster.

### Bedrijfswiki
A project plan (about 12 months) for SMEs in Limburg: capture company knowledge that now lives in people's heads, SharePoint, network drives and mailboxes, in a secure, locally hosted wiki. Governance (who may publish what) is expected to be the most important part. An AI assistant may only answer from validated wiki pages (RAG). Gilde Opleidingen develops lesson modules from it; funding through the SLIM subsidy is being considered.

### Digital Twin of the Community
An open challenge for Melick (municipality of Roerdalen): bring information about initiatives, facilities and developments together from several sources, show it on a map or dashboard, and analyse it. You pitch your own solution to the client. Social value comes first; technology is the means. Predictions are optional: a well-founded insight is worth more than an unreliable forecast.

## Rules for every branch
These combine the strictest rules from the four briefs.

- Work only in this GitHub repository: feature branches and pull requests, reviewed by someone other than the author.
- Every PR contains an AI disclosure ([PR template](.github/pull_request_template.md)); full AI conversations go into `docs/ai-provenance/`. No vibe coding.
- The repository is public: never put IP addresses, passwords, keys, real configuration or personal data in prompts, code or screenshots.
- You must be able to explain every line: code, Dockerfiles, YAML and scripts.
- Personal data (AVG/GDPR): tell the client which data is processed and why; use test, anonymised or fictional data.
- Open-source tools only, with the licence recorded in `cookbook/tools/README.md`.
- Nothing is pushed to Codeberg; the client does that after review.

## Writing the cookbook
Follow the [cookbook guideline](docs/cookbook-guideline.md). The test for a finished cookbook: can a fellow student redo the work from it without extra explanation from the teacher?

## Regenerating the structure
**Actions → Scaffold cookbook branches → Run workflow.** The workflow only creates files that are missing and never overwrites existing work. To regenerate a file, delete it on its branch and run the workflow again.
