#!/usr/bin/env bash
# Every stylesheet a page references must be named site.<first 10 of its sha256>.css, so a change
# always gets a new name and browsers never mix a new page with a cached old stylesheet.
set -uo pipefail
f=0
for p in index.html 404.html; do
  for ref in $(grep -oE '/assets/site[^"]*\.css' "$p"); do
    file=".${ref}"; name=$(basename "$file")
    if [ ! -f "$file" ]; then echo "FAIL $p references missing $ref"; f=1; continue; fi
    want="site.$(shasum -a 256 "$file" | cut -c1-10).css"
    if [ "$name" = "$want" ]; then echo "ok   $p $name"; else echo "FAIL $p uses $name but its content needs $want"; f=1; fi
  done
  grep -q '/assets/site\.css"' "$p" && { echo "FAIL $p uses the unversioned site.css"; f=1; }
done
exit "$f"
