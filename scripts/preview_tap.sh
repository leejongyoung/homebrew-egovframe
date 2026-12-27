#!/usr/bin/env bash
# Offline comparison of the historical tap layout. Never push this local snapshot.
# Use --dry-run for a stat, or --no-push -m TITLE to retain a local comparison.
set -euo pipefail

UPSTREAM_REPO="eGovFramework/homebrew-egovframe"
UPSTREAM_URL="https://github.com/$UPSTREAM_REPO.git"
SOURCE="work"
DENYLIST=(
  ".github/MAINTENANCE.md"
  ".github/UPSTREAM_PR.md"
  ".github/workflows/sync-upstream.yml"
  "scripts/open_upstream_pr.sh"
  "scripts/preview_tap.sh"
  ".github/workflows/upstream-pr-monitor.yml"
  ".omp/"
  ".specify/"
  "tests/test_open_upstream_pr.py"
)
STRIP_FILES=(
  "README.md"
  "code-signing-guideline.md"
  docs/README.*.md
  docs/code-signing-guideline/*.md
  docs/contributing/CONTRIBUTING.*.md
  docs/security/SECURITY.*.md
  ".github/CONTRIBUTING.md"
  ".github/SECURITY.md"
  ".github/PULL_REQUEST_TEMPLATE.md"
  ".github/workflows/ci.yml"
)
REWRITE_FILES=(
  "README.md"
  "code-signing-guideline.md"
  docs/README.*.md
  docs/code-signing-guideline/*.md
  docs/contributing/CONTRIBUTING.*.md
  docs/security/SECURITY.*.md
  "docs/config.yml"
  ".github/CONTRIBUTING.md"
  ".github/SECURITY.md"
  ".github/PULL_REQUEST_TEMPLATE.md"
  ".github/ISSUE_TEMPLATE/config.yml"
)

message=""
base="main"
dry=0
local_snapshot=0
only=()
while [ $# -gt 0 ]; do
  case $1 in
    -m|--message) message=${2:?--message needs text}; shift 2 ;;
    --only) only+=("${2:?--only needs a path}"); shift 2 ;;
    --base) base=${2:?--base needs a branch}; shift 2 ;;
    --dry-run) dry=1; shift ;;
    --no-push) local_snapshot=1; shift ;;
    *) echo "unknown option: $1 (see the header of $0)" >&2; exit 2 ;;
  esac
done
if [ "$dry" = 0 ] && [ "$local_snapshot" = 0 ]; then
  echo "Local preview only: specify --dry-run or --no-push" >&2
  exit 2
fi
if [ "$dry" = 0 ] && [ -z "$message" ]; then
  echo "--message is required (commit message and PR title)" >&2
  exit 2
fi

cd "$(git rev-parse --show-toplevel)"
if ! git diff --quiet || ! git diff --cached --quiet; then
  echo "working tree has uncommitted changes; commit or stash them first" >&2
  exit 1
fi
original=$(git rev-parse --abbrev-ref HEAD)

git remote get-url upstream >/dev/null 2>&1 || git remote add upstream "$UPSTREAM_URL"
git fetch --quiet upstream "$base"
git fetch --quiet origin "$SOURCE"

in_denylist() {
  local path=$1 prefix
  for prefix in "${DENYLIST[@]}"; do
    case $path in "$prefix"*) return 0 ;; esac
  done
  return 1
}

selected() {
  local path=$1 want
  [ ${#only[@]} -eq 0 ] && return 0
  for want in "${only[@]}"; do
    case $path in "$want"|"$want"/*) return 0 ;; esac
  done
  return 1
}

# status<TAB>path for every difference between upstream and work (no rename detection: plain A/M/D).
changes=()
skipped=()
while IFS=$'\t' read -r status path; do
  [ -n "$path" ] || continue
  if in_denylist "$path"; then
    skipped+=("$path")
  elif selected "$path"; then
    changes+=("$status"$'\t'"$path")
  fi
done < <(git diff --name-status --no-renames "upstream/$base" "origin/$SOURCE")

if [ ${#skipped[@]} -gt 0 ]; then
  echo "fork-only, not sent (${#skipped[@]} files under: ${DENYLIST[*]})"
fi
if [ ${#changes[@]} -eq 0 ]; then
  echo "nothing to submit: no selected shared files"
  exit 0
fi

branch="tap-preview-$(date +%Y%m%d%H%M%S)-$$"
cleanup() {
  # Only ever runs on the throwaway submission branch (the tree was clean when we started).
  git reset -q --hard
  git checkout -q "$original"
  git branch -D "$branch" >/dev/null 2>&1 || true
}

git checkout -q -b "$branch" "upstream/$base"
for entry in "${changes[@]}"; do
  status=${entry%%$'\t'*}
  path=${entry#*$'\t'}
  if [ "$status" = D ]; then
    git rm -q -- "$path"
  else
    git checkout "origin/$SOURCE" -- "$path"
  fi
done

# Drop fork-only blocks; keep shared badges and their `latest-badge` markers for update_casks.py.
for file in "${STRIP_FILES[@]}"; do
  if [ ! -f "$file" ] || ! selected "$file"; then continue; fi
  tmp=$(mktemp)
  awk '
    /<!-- work-only:start -->|^# work-only:start$/ { skip = 1 }
    !skip { print }
    /<!-- work-only:end -->|^# work-only:end$/ { skip = 0; if ((getline line) > 0 && line != "") print line }
  ' "$file" > "$tmp"
  cat "$tmp" > "$file"
  rm -f "$tmp"
  git add -- "$file"
done

for file in "${REWRITE_FILES[@]}"; do
  if [ ! -f "$file" ] || ! selected "$file"; then continue; fi
  tmp=$(mktemp)
  # Keep the existing workflow badge images and result links from work unchanged.
  # Repointing them to upstream breaks images before its workflows are registered.
  # shellcheck disable=SC2016
  sed \
    -e '/\/actions\/workflows\/.*\/badge\.svg/b' \
    -e 's#leejongyoung/homebrew-egovframe#eGovFramework/homebrew-egovframe#g' \
    -e 's#leejongyoung/egovframe/#egovframework/egovframe/#g' \
    -e 's#tap leejongyoung/egovframe#tap egovframework/egovframe#g' \
    -e 's#(`work`)#(`main`)#g' \
    "$file" > "$tmp"
  cat "$tmp" > "$file"
  rm -f "$tmp"
  git add -- "$file"
done

if git grep --cached -l -e 'work-only:' >/dev/null 2>&1; then
  echo "refusing: fork-only markers are still present:" >&2
  git grep --cached -l -e 'work-only:' >&2
  cleanup
  exit 1
fi

if git diff --cached --quiet; then
  echo "nothing to submit: work differs from upstream/$base only by fork-only files"
  cleanup
  exit 0
fi
echo "would be sent to $UPSTREAM_REPO ($base) in the historical layout:"
git diff --cached --stat
if [ "$dry" = 1 ]; then
  cleanup
else
  git commit -q -m "$message"
  git checkout -q "$original"
  echo "Local comparison only: $branch"
fi
