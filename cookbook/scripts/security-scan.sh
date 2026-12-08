#!/usr/bin/env bash
# Security scan for the Digital Twin prototype. Runs ONLY against your own code/deps/host.
# See ../../docs/security/ for scope. Writes a timestamped report to results/security/.
set -euo pipefail
TS="$(date +%Y%m%d-%H%M%S)"; OUT="results/security/$TS"; mkdir -p "$OUT"; echo "Report: $OUT"
if command -v osv-scanner >/dev/null; then
  [ -f package-lock.json ] && osv-scanner --lockfile=package-lock.json | tee "$OUT/osv-node.txt" || true
  [ -f requirements.txt ]  && osv-scanner --lockfile=requirements.txt  | tee "$OUT/osv-py.txt"   || true
else
  [ -f package.json ] && command -v npm >/dev/null && npm audit --omit=dev | tee "$OUT/npm-audit.txt" || true
  command -v pip-audit >/dev/null && pip-audit | tee "$OUT/pip-audit.txt" || true
fi
command -v semgrep >/dev/null && { echo "== Semgrep =="; semgrep --config p/owasp-top-ten --config p/security-audit . | tee "$OUT/semgrep.txt" || true; } || echo "  semgrep not installed"
command -v trivy >/dev/null && { echo "== Trivy (repo) =="; trivy fs --scanners vuln,secret,misconfig --severity HIGH,CRITICAL . | tee "$OUT/trivy-fs.txt" || true; } || echo "  trivy not installed"
echo "Done -> $OUT (run 'sudo lynis audit system' on the host separately)"
