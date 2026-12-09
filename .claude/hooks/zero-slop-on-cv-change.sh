#!/usr/bin/env bash
set -euo pipefail

root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
state="$root/.claude/.zero-slop-hash"

current=$(cat "$root"/latex/resume/*.tex "$root"/latex/shared/*.tex "$root"/latex/cv/*.tex "$root"/latex/coverletter/*.tex 2>/dev/null | shasum -a 256 | cut -d' ' -f1)

if [ ! -f "$state" ]; then
  echo "$current" > "$state"
  exit 0
fi

if [ "$(cat "$state")" = "$current" ]; then
  exit 0
fi

echo "$current" > "$state"
printf '%s\n' '{"decision":"block","reason":"CV/resume text under latex/ changed. Run the zero-slop skill (/zero-slop) on the changed prose in latex/resume/summary.tex, latex/shared/*.tex and latex/coverletter/*.tex: preserve facts, numbers and LaTeX markup, use no semicolons, then rebuild with ./build.sh and confirm page counts."}'
