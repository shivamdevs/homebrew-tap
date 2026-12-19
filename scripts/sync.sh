#!/usr/bin/env bash
# Rebuilds every formula and cask from each project's latest release, in case a release
# couldn't publish here (each project's release workflow normally does that itself).
#
#   scripts/sync.sh          update everything
#   scripts/sync.sh alm      update one (alm, tuck, pr-dashboard)
set -euo pipefail
cd "$(dirname "$0")/.."

RAW=https://raw.githubusercontent.com/shivamdevs

fetch()
{ # url → stdout, with retries
  curl -fsSL --retry 3 --retry-delay 2 "$1"
}

copy()
{ # repo, path in repo, path here
  local tmp
  tmp=$(mktemp)
  fetch "${RAW}/$1/main/$2" >"${tmp}"
  grep -qE '^(class |cask )' "${tmp}" || {
    echo "sync: $1/$2 doesn't look like a formula or cask" >&2
    rm -f "${tmp}"; return 1
  }
  mv "${tmp}" "$3"
  chmod 644 "$3"
  echo "$3 <- $1/$2"
}

latest_tag()
{ # repo → vX.Y.Z
  local auth=()
  [[ -n "${GH_TOKEN:-}" ]] && auth=(-H "Authorization: Bearer ${GH_TOKEN}")
  curl -fsSL --retry 3 --retry-delay 2 ${auth[@]+"${auth[@]}"} "https://api.github.com/repos/shivamdevs/$1/releases/latest" |
    sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p' | head -n 1
}

pr_dashboard()
{
  local tag
  tag=$(latest_tag pr-dashboard)
  [[ -n "${tag}" ]] || {
    echo "sync: no pr-dashboard release found" >&2; return 1
  }
  local tmp
  tmp=$(mktemp)
  fetch "${RAW}/pr-dashboard/main/scripts/brew-formula.sh" | bash -s "${tag}" >"${tmp}"
  mv "${tmp}" Formula/pr-dashboard.rb
  chmod 644 Formula/pr-dashboard.rb
  echo "Formula/pr-dashboard.rb <- pr-dashboard ${tag}"
}

want=${1:-all}
case "${want}" in all | alm) copy alm Formula/alm.rb Formula/alm.rb ;; esac
case "${want}" in all | tuck) copy tuck Casks/tuck.rb Casks/tuck.rb ;; esac
case "${want}" in all | pr-dashboard) pr_dashboard ;; esac
case "${want}" in all | alm | tuck | pr-dashboard) ;; *)
  echo "sync: unknown package '${want}'" >&2; exit 1
  ;;
esac
