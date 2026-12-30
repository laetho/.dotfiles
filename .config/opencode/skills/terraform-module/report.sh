#!/usr/bin/env bash
# terrabench report: version spread, availability, e2e/test coverage, and test
# Go environment for Mattilsynet Terraform modules (map-tf-*) + workflows (wf-map-*).
#
# Usage:  report.sh [ORG] [GOOGLE_LATEST] [OUT_FILE]
#   ORG           default Mattilsynet
#   GOOGLE_LATEST default 8.12.0  (latest google provider on the public registry)
#   OUT_FILE      default /tmp/opencode/terraform_report.md
#
# Read-only: uses only `gh api` GET calls. Never clones or modifies repos.
# Requires: gh (authed), jq, base64.

set -uo pipefail
ORG="${1:-Mattilsynet}"
GOOGLE_LATEST="${2:-8.12.0}"
OUT="${3:-/tmp/opencode/terraform_report.md}"
GOOGLE_MAJOR="${GOOGLE_LATEST%%.*}"

# Test Go environment reference (canonical map-tf-bucket-transfer/tests).
GO_REF="1.26.0"
TERRATEST_REF="0.50.0"

get_tag() {  # $1=repo  -> echoes tag or "none"
  local v rc
  v=$(gh api "repos/$1/releases/latest" --jq '.tag_name' 2>/dev/null)
  rc=$?
  if [ "$rc" -ne 0 ] || [ -z "$v" ] || [ "$v" = "null" ]; then echo none; else echo "$v"; fi
}

active=$(gh repo list "$ORG" --limit 500 --json name,isArchived 2>/dev/null \
  | jq -r '.[] | select((.name|test("^map-tf|^wf-map"))) | select(.isArchived|not) | .name' | sort)
# `map-tf-*-fix` repos are maintained by other teams, not this org's modules.
modules=$(printf '%s\n' "$active" | grep '^map-tf' | grep -v -- '-fix$' || true)

: > /tmp/opencode/_rows.tsv
while IFS= read -r r; do
  [ -z "$r" ] && continue
  version=$(get_tag "$ORG/$r")
  pushed=$(gh api "repos/$ORG/$r" --jq '.pushed_at' 2>/dev/null || echo "-")
  top=$(gh api "repos/$ORG/$r/contents" --jq '[.[].name]' 2>/dev/null || echo '[]')
  has_tests=$(printf '%s' "$top" | jq -r 'if index("tests") then "yes" else "no" end' 2>/dev/null || echo "?")
  e2e="no"
  if [ "$has_tests" = "yes" ] && gh api "repos/$ORG/$r/contents/tests" --jq '[.[].name]' 2>/dev/null | grep -qi e2e; then e2e="yes"; fi
  if printf '%s' "$top" | grep -qiE 'e2e|\.tftest\.hcl'; then e2e="yes"; fi
  pin=$(gh api "repos/$ORG/$r/contents/versions.tf" --jq '.content' 2>/dev/null \
        | base64 -d 2>/dev/null \
        | awk '/source[ ]*=[ ]*"hashicorp\/google"/{seen=1} seen && /version[ ]*=/{ gsub(/.*version[ ]*=[ ]*"/,""); gsub(/".*/,""); print; exit }' \
        || echo "?")
  # Test Go environment (only meaningful when a tests/ dir exists).
  gover="–"; terr="–"
  if [ "$has_tests" = "yes" ]; then
    gm=$(gh api "repos/$ORG/$r/contents/tests/go.mod" --jq '.content' 2>/dev/null | base64 -d 2>/dev/null)
    gover=$(printf '%s' "$gm" | grep -m1 -E '^go([[:space:]]|$)' | awk '{print $2}')
    terr=$(printf '%s' "$gm" | grep -m1 -E 'gruntwork-io/terratest[[:space:]]+v?[0-9]' | awk '{ for (i=1;i<=NF;i++) if ($i ~ /^v?[0-9]+\.[0-9]+/) { print $i; exit } }')
    [ -z "$gover" ] && gover="–"
    [ -z "$terr" ] && terr="–"
  fi
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$r" "$version" "$pushed" "$has_tests" "$e2e" "$pin" "$gover" "$terr" >> /tmp/opencode/_rows.tsv
done <<< "$modules"

total=$(wc -l < /tmp/opencode/_rows.tsv | tr -d ' ')
tagged=$(awk -F'\t' '$2!="none"{n++} END{print n+0}' /tmp/opencode/_rows.tsv)
untagged=$((total - tagged))
withtests=$(awk -F'\t' '$4=="yes"{n++} END{print n+0}' /tmp/opencode/_rows.tsv)
withe2e=$(awk -F'\t' '$5=="yes"{n++} END{print n+0}' /tmp/opencode/_rows.tsv)

versions=$(awk -F'\t' '$2!="none"{print $2}' /tmp/opencode/_rows.tsv | sed 's/^v//' | sort -V)
vmin=$(printf '%s\n' "$versions" | head -1); [ -z "$vmin" ] && vmin="–"
vmax=$(printf '%s\n' "$versions" | tail -1); [ -z "$vmax" ] && vmax="–"
vcount=$(printf '%s\n' "$versions" | grep -c . || true)
majors=$(printf '%s\n' "$versions" | cut -d. -f1 | sort -u | tr '\n' ' ')
v0=$(printf '%s\n' "$versions" | cut -d. -f1 | grep -c '^0$' || true)

# Test Go environment aggregates.
nomod=$(awk -F'\t' '$7=="–"{n++} END{print n+0}' /tmp/opencode/_rows.tsv)
gocur=$(awk -F'\t' '$7!="–" && $7+0>=1.26{n++} END{print n+0}' /tmp/opencode/_rows.tsv)
goold=$(awk -F'\t' '$7!="–" && $7+0<1.26{n++} END{print n+0}' /tmp/opencode/_rows.tsv)
terrcur=$(awk -F'\t' '$8!="–"{v=substr($8,2); if (v+0>=0.50) n++} END{print n+0}' /tmp/opencode/_rows.tsv)
terrold=$(awk -F'\t' '$8!="–"{v=substr($8,2); if (v+0<0.50) n++} END{print n+0}' /tmp/opencode/_rows.tsv)

D=$(date -u +%FT%TZ)
{
  printf -- '# Terraform module report — %s\n\n' "$ORG"
  printf -- '_Generated %s · registry google provider latest: **%s**_\n\n' "$D" "$GOOGLE_LATEST"
  printf -- '## Summary\n\n'
  printf -- '| Metric | Value |\n|---|---|\n'
  printf -- '| Active modules | %s |\n' "$total"
  printf -- '| With published tag | %s |\n' "$tagged"
  printf -- '| No tag yet | %s |\n' "$untagged"
  printf -- '| Tag range (min / max) | %s / %s |\n' "$vmin" "$vmax"
  printf -- '| Versions observed | %s |\n' "$vcount"
  printf -- '| Major versions present | %s |\n' "${majors:-–}"
  printf -- '| Tags at 0.x | %s |\n' "$v0"
  printf -- '| Have a tests/ dir | %s |\n' "$withtests"
  printf -- '| Have e2e tests | %s |\n\n' "$withe2e"
  printf -- '## Modules\n\n'
  printf -- '| Module | Version | Last pushed | tests/ | e2e | google provider pin | go | terratest |\n|---|---|---|---|---|---|---|---|\n'
  awk -F'\t' '{printf "| %s | %s | %s | %s | %s | %s | %s | %s |\n", $1, $2, $3, $4, $5, $6, $7, $8}' /tmp/opencode/_rows.tsv
  printf '\n## Test Go environment\n\n'
  printf -- '- Reference (canonical `map-tf-bucket-transfer/tests`): `go` **%s**, `terratest` **v%s**.\n' "$GO_REF" "$TERRATEST_REF"
  printf -- '- modules with a `tests/go.mod`: %s (on go >= 1.26.0: %s · below: %s)\n' "$((total - nomod))" "$gocur" "$goold"
  printf -- '- terratest >= v%s: %s · below: %s\n' "$TERRATEST_REF" "$terrcur" "$terrold"
  printf -- '- modules without `tests/go.mod`: %s\n\n' "$nomod"
  printf -- '| Module | go | terratest | flag |\n|---|---|---|---|\n'
  awk -F'\t' '$7=="–"{f="no tests/go.mod"} $7!="–" && $7+0<1.26{f="go " $7 " < 1.26.0"} $8!="–" && substr($8,2)+0<0.50{f=f " · terratest " $8 " < v'$TERRATEST_REF'"} $7=="–" || $7+0<1.26 || substr($8,2)+0<0.50 {printf "| %s | %s | %s | %s |\n", $1, $7, $8, f}' /tmp/opencode/_rows.tsv
  printf '\n## Availability\n\n'
  printf -- '- Public registry latest `google`: **%s** (major **%s**).\n' "$GOOGLE_LATEST" "$GOOGLE_MAJOR"
  printf -- '- The canonical module (`map-tf-bucket-transfer`) pins google `~> 8.12` (7.x before the 8.x pilot), one major behind registry latest when pinned to 7.x.\n'
  printf -- '- Modules without a published tag are unreleased; consumers cannot pin `?ref=vX.Y.Z` yet.\n'
  printf -- '\n## Workflow repos (wf-map-*)\n\n'
  for w in $(printf '%s\n' "$active" | grep '^wf-map' || true); do
    wpush=$(gh api "repos/$ORG/$w" --jq '.pushed_at' 2>/dev/null || echo "-")
    printf -- '- `%s` (last pushed %s)\n' "$w" "$wpush"
  done
} > "$OUT"

echo "Report written to: $OUT"
echo "modules=$total tagged=$tagged untagged=$untagged tests=$withtests e2e=$withe2e  range=$vmin..$vmax  majors=$majors  go:cur=$gocur/old=$goold/nomod=$nomod  terratest:cur=$terrcur/old=$terrold"
