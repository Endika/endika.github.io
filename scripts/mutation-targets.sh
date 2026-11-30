#!/usr/bin/env bash
# Comma-separated logic files a PR must leave without surviving mutants: every changed
# file in src/lib plus the src/lib file behind every changed test. Pages, components,
# data and the client wiring stay out.
set -euo pipefail
base="$1"
# A deleted test counts too: removing it can leave its source with surviving mutants.
git diff --name-only --diff-filter=AMRD "$base"...HEAD -- src tests |
  while read -r f; do
    case "$f" in
      tests/*.test.ts) f="src/lib/$(basename "$f" .test.ts).ts" ;;
    esac
    [ -f "$f" ] && echo "$f"
  done |
  grep -E '^src/lib/.*\.ts$' |
  sort -u | paste -sd, - || true
