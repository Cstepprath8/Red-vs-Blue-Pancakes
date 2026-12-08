#!/usr/bin/env bash
# Smoke test: are the front-end and API reachable through the ingress? (backs B8)
# Set HOST to your own ingress hostname. -k allows the self-signed test cert.
set -euo pipefail
HOST="${HOST:-https://mundiveo.localtest.me}"
check() { local l="$1" u="$2" w="$3" g; g="$(curl -sS -k -o /dev/null -w '%{http_code}' "$u" || echo 000)"
  [ "$g" = "$w" ] && echo "PASS  $l ($g)" || echo "FAIL  $l (got $g, want $w)"; }
check "front-end"    "$HOST/"            200
check "API via /api" "$HOST/api/health"  200
