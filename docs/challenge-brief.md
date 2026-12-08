# Challenge brief: MundiVeo Infrastructure

*English summary of "Opdracht: Mundiveo infrastructuur" (Gilde Opleidingen). Authoritative
source: the PDF in the project. Client: Johan de Klijn. Level 8 (exam), 10 weeks.*

## Background
MundiVeo is an open-source, European alternative to YouTube with privacy and transparency
first. It is in its start-up phase; the functional and technical designs are public on
GitHub. You work as developers at Gilde DevOps Solutions. The client is exploring
cooperation with knowledge institutions and has applied for NLnet funding.

## Problem
MundiVeo runs as separate containers: interface, infrastructure (with the database), and a
separate processor that converts uploads into several qualities. At OVHcloud these run in
Kubernetes, each in its own pod. Networking differs from a single server or Compose:
components find each other by service name, outside traffic enters via an ingress, and pod
addresses change on restart. Until tested, developers build on assumptions.

## Goal
A tested, documented picture of how the containers (interface, infrastructure with
database, video processor) work together in Kubernetes. Out of scope: the real API logic
and all AI features; you use a simple test API.

## Conditions
No vibe coding (AI only for support, full conversation delivered); explainable code and
configuration; documentation and comments (open source); you keep ownership; (extra)
record progress as content; AVG (state which data is processed and why); partner AI rules
in the code conventions; no sensitive data in AI conversations (public repo).

## Technical requirements
1. Linux VM, hypervisor of choice, 8 GB RAM or more. 2. Docker, own Dockerfiles, small
images (multi-stage), `.dockerignore`, non-root, no secrets. 3. Lightweight open-source
Kubernetes (k3s/minikube/kind), choice justified, YAML in its own folder. 4. Pods
communicate via service names. 5. Ingress to front-end and API (`/api`); self-signed cert
is fine. 6. Persistent storage for PostgreSQL and object storage (MinIO in test, EU-hosted
S3 in production). 7. FFmpeg as a Kubernetes Job or worker with CPU and memory limits. 8.
Config and secrets via ConfigMaps and Secrets. 9. Reproducible tests. 10. VM and cluster
not internet-reachable; test data only. 11. Open-source tools only, licence recorded. 12.
GitHub only; branches and PRs reviewed by someone else; AI disclosure per PR; nothing to
Codeberg. 13. README in the deploy folder, a runbook, and a why comment in every YAML. 14.
(Could) extensible with a new manifest.

## Needs analysis (B1 to B15)
See the tracker in the cookbook (README section 4). The integration guide (B9) must cover:
API base URL, CORS, upload limit and time-outs, how playback URLs are built, how the
front-end reads processing status, and how anyone starts the environment locally.

## Resources
- https://github.com/jdeklijn/mundiveo-platform (technical design, sections 1 and 2)
- https://mundiveo.com
- Docker, Kubernetes and the chosen distribution; OVHcloud Managed Kubernetes; official PostgreSQL, MinIO and FFmpeg docs.

Assessment: with the official SPL assessment form.
