#!/usr/bin/env bash
# Publishes one formula or cask to this tap. Each project's release workflow clones the
# tap with its deploy key and runs this from the clone:
#
#   "$tap/scripts/publish.sh" FILE DEST "message"
#   "$tap/scripts/publish.sh" Formula/alm.rb Formula/alm.rb "alm v0.8.0"
set -euo pipefail
src=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
dest=$2
msg=$3
cd "$(dirname "$0")/.."
export GIT_AUTHOR_NAME="github-actions[bot]" GIT_AUTHOR_EMAIL="41898282+github-actions[bot]@users.noreply.github.com"
export GIT_COMMITTER_NAME="${GIT_AUTHOR_NAME}" GIT_COMMITTER_EMAIL="${GIT_AUTHOR_EMAIL}"

mkdir -p "$(dirname "${dest}")"
cp "${src}" "${dest}"
chmod 644 "${dest}"
git add "${dest}"
if git diff --cached --quiet; then
  echo "publish: ${dest} is already current"
  exit 0
fi
git commit -q -m "chore: ${msg}"
for attempt in 1 2 3 4 5; do
  git push -q origin HEAD:main && {
    echo "publish: ${dest} -> shivamdevs/homebrew-tap (${msg})"
    exit 0
  }
  echo "publish: push failed (attempt ${attempt}), rebasing" >&2
  git pull -q --rebase origin main
  sleep $((attempt * 2))
done
exit 1
