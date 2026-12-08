#!/usr/bin/env bash
# Security scan for the MundiVeo interface. Runs ONLY against your own code/deps/image.
# See ../../docs/security/ for scope. Writes a timestamped report to results/security/.
set -euo pipefail
TS="$(date +%Y%m%d-%H%M%S)"; OUT="results/security/$TS"; mkdir -p "$OUT"; echo "Report: $OUT"
[ -f package.json ] && { echo "== npm audit =="; npm audit --omit=dev | tee "$OUT/npm-audit.txt" || true; }
command -v osv-scanner >/dev/null && { echo "== OSV-Scanner =="; osv-scanner --lockfile=package-lock.json | tee "$OUT/osv.txt" || true; } || echo "  osv-scanner not installed"
command -v semgrep >/dev/null && { echo "== Semgrep =="; semgrep --config p/owasp-top-ten --config p/react --config p/typescript src/ | tee "$OUT/semgrep.txt" || true; } || echo "  semgrep not installed"
command -v retire >/dev/null && { echo "== Retire.js =="; retire --path . | tee "$OUT/retire.txt" || true; } || echo "  retire not installed"
command -v trivy >/dev/null && { echo "== Trivy (repo) =="; trivy fs --scanners vuln,secret,misconfig --severity HIGH,CRITICAL . | tee "$OUT/trivy-fs.txt" || true; } || echo "  trivy not installed"
echo "Done -> $OUT"
