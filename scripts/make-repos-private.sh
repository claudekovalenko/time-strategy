#!/usr/bin/env bash
# Make every public repo on your account private, except the ones listed in KEEP_PUBLIC.
#
#   1. Install the GitHub CLI (https://cli.github.com) and run: gh auth login
#   2. Preview what will change:   bash scripts/make-repos-private.sh
#   3. Actually change it:         bash scripts/make-repos-private.sh --apply
#
# Sites on GitHub Pages keep working on a private repo only with GitHub Pro.
set -euo pipefail

OWNER="claudekovalenko"

# Repos to leave public (your portfolio). Edit this list before running with --apply.
KEEP_PUBLIC=(
  gamified-greek
  church-finder
  rythem-based-game
)

APPLY=false
[[ "${1:-}" == "--apply" ]] && APPLY=true

changed=0; kept=0
while read -r repo; do
  [[ -z "$repo" ]] && continue
  if printf '%s\n' "${KEEP_PUBLIC[@]}" | grep -qx "$repo"; then
    echo "keep public  $repo"; kept=$((kept+1)); continue
  fi
  if $APPLY; then
    gh repo edit "$OWNER/$repo" --visibility private --accept-visibility-change-consequences >/dev/null \
      && echo "made private $repo" || echo "FAILED       $repo"
  else
    echo "would make private  $repo"
  fi
  changed=$((changed+1))
done < <(gh repo list "$OWNER" --visibility public --limit 1000 --json name --jq '.[].name')

echo
if $APPLY; then echo "Done: $changed made private, $kept kept public."
else echo "Preview only: $changed would be made private, $kept kept public. Run again with --apply to do it."; fi
