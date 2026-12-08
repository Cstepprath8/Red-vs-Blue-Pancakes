# Evidence: proof the cookbook was run on your own test system

The submission asks for two things: a cookbook with scripts, tooling and templates ready
to test, and proof that you ran it on your own test system. This folder is that proof.

> _Fill in during execution._ Use only material from your own test environment.

## What to put here
- Numbered screenshots of each important step: `01-vm-install.png`, `02-compose-up.png`.
- The output of the scripts in [`../../cookbook/scripts/`](../../cookbook/scripts/) (they also write to `results/`).
- A short caption per file: what it shows and which step or requirement it belongs to.

## Index

| File | Step / requirement | What it shows |
|---|---|---|
| _fill in during execution_ | | |

## Generate script evidence
```bash
# from the repository root, on your own test system:
bash cookbook/scripts/security-scan.sh   # writes a timestamped report to results/
```
Commit the `results/` output together with your screenshots. That combination is the proof.
