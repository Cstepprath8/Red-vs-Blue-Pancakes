#!/usr/bin/env bash
# Host and app audit for the Bedrijfswiki test server. Runs ONLY on your own test server.
# See ../../docs/security/ for scope. Writes a timestamped report to results/security/.
# Run OpenSCAP and Wazuh separately (see docs/security/tools/).
set -euo pipefail
TS="$(date +%Y%m%d-%H%M%S)"; OUT="results/security/$TS"; mkdir -p "$OUT"; echo "Report: $OUT"
UPLOADS="${1:-/var/lib/wiki/uploads}"
command -v lynis >/dev/null && { echo "== Lynis =="; sudo lynis audit system --quiet --logfile "$OUT/lynis.log" || true; } || echo "  lynis not installed"
command -v fail2ban-client >/dev/null && { echo "== Fail2ban =="; sudo fail2ban-client status | tee "$OUT/fail2ban.txt" || true; } || echo "  fail2ban not installed"
if command -v clamscan >/dev/null && [ -d "$UPLOADS" ]; then echo "== ClamAV: $UPLOADS =="; clamscan -r "$UPLOADS" | tee "$OUT/clamav.txt" || true
else echo "  clamscan not installed or $UPLOADS missing"; fi
echo "Done -> $OUT"
