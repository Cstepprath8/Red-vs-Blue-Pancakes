#!/usr/bin/env bash
# Security scan for the MundiVeo Infrastructure challenge.
# Runs ONLY against your own repo/images/cluster. See ../../docs/security/ for scope.
# Writes a timestamped report to results/security/ (commit it as evidence).
set -euo pipefail
IMAGE="${1:-mundiveo/test-api:local}"
TS="$(date +%Y%m%d-%H%M%S)"; OUT="results/security/$TS"; mkdir -p "$OUT"; echo "Report: $OUT"

if command -v trivy >/dev/null; then
  echo "== Trivy: repo (vuln,secret,misconfig) =="
  trivy fs --scanners vuln,secret,misconfig --severity HIGH,CRITICAL . | tee "$OUT/trivy-fs.txt" || true
  echo "== Trivy: image $IMAGE =="
  trivy image --severity HIGH,CRITICAL "$IMAGE" | tee "$OUT/trivy-image.txt" || true
  [ -d k8s ] && { echo "== Trivy: manifests =="; trivy config k8s/ | tee "$OUT/trivy-config.txt" || true; }
else echo "  trivy not installed (see docs/security/tools/trivy.md)"; fi

if command -v kubescape >/dev/null && [ -d k8s ]; then
  echo "== Kubescape: manifests =="; kubescape scan k8s/ --format json --output "$OUT/kubescape.json" || true
else echo "  kubescape not installed or no k8s/ folder"; fi
echo "Done -> $OUT"
