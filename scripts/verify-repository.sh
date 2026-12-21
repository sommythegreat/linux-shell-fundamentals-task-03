#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
for f in README.md .github/workflows/validate.yml docs/step-by-step.md docs/answers.md docs/prompt-reference.md evidence/README.md screenshots/README.md reference/adapted-GH05T-labvm-linux-shell-lab.pdf scripts/run-lab.sh scripts/capture-evidence.sh; do
  [[ -f "$root/$f" ]] || { echo "Missing: $f" >&2; exit 1; }
done
bash -n "$root/scripts/run-lab.sh" "$root/scripts/capture-evidence.sh"
echo 'Static repository check passed; VM activity must be completed separately.'
