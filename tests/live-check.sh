#!/usr/bin/env bash
# Live check: the published page and every file it references load (200) over the given scheme.
# Usage: tests/live-check.sh [base url, default https://code.altolumo.com]. Run after every publish.
set -uo pipefail
base="${1:-https://code.altolumo.com}"
page=$(curl -fsS "$base/") || { echo "FAIL $base/ did not load"; exit 1; }
f=0
for p in $(printf '%s' "$page" | grep -oE '(href|src)="/[^"]*"' | sed -E 's/^(href|src)="//; s/"$//' | sort -u); do
  code=$(curl -s -o /dev/null -w '%{http_code}' "$base$p")
  if [ "$code" = 200 ]; then echo "ok   $code $p"; else echo "FAIL $code $p"; f=1; fi
done
css=$(curl -fsS "$base/assets/fonts/inter.css" 2>/dev/null || true)
for p in $(printf '%s' "$css" | grep -oE 'url\([^)]*\)' | sed -E "s/^url\(['\"]?//; s/['\"]?\)$//"); do
  case "$p" in /*) u="$base$p";; *) u="$base/assets/fonts/$p";; esac
  code=$(curl -s -o /dev/null -w '%{http_code}' "$u"); [ "$code" = 200 ] && echo "ok   $code font $p" || { echo "FAIL $code font $p"; f=1; }
done
grep -q 'upgrade-insecure-requests' <<< "$page" && [ "${base%%:*}" = http ] && { echo "FAIL the page upgrades assets to https while served over http"; f=1; }
echo "failures=$f"; exit "$f"
