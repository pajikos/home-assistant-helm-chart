#!/usr/bin/env bash
# Decides whether the chart should move to a newer Home Assistant release.
#
# Prints nothing and exits 0 when appVersion is already current. When a newer
# stable release exists, waits until its multi-arch image is on GHCR, then
# writes version=<tag> to $GITHUB_OUTPUT (or stdout when run locally).
# Exits non-zero when the release cannot be read or the image does not show up
# in time, so the run fails visibly and the next run retries.
#
# Needs: gh (authenticated via GH_TOKEN), curl, jq, yq v4.
set -euo pipefail

chart_dir=${CHART_DIR:-charts/home-assistant}
wait_minutes=${IMAGE_WAIT_MINUTES:-60}

# Prints only the output of the successful attempt: gh api writes the error
# body to stdout when a request fails, which must not end up in the result.
retry() {
  local attempt out
  for attempt in 1 2 3 4 5; do
    if out=$("$@"); then
      printf '%s\n' "$out"
      return 0
    fi
    echo "Attempt $attempt failed: $*" >&2
    sleep $((attempt * 10))
  done
  return 1
}

# releases/latest never returns drafts or prereleases; the regex also rejects
# betas (2026.12.0b7) and dev builds in case that ever changes.
latest=$(retry gh api repos/home-assistant/core/releases/latest --jq .tag_name) || {
  echo "::error::Could not read the latest Home Assistant release from the GitHub API."
  exit 1
}
if ! [[ "$latest" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "::error::Latest Home Assistant release has an unexpected tag: '$latest'"
  exit 1
fi

current=$(yq '.appVersion' "$chart_dir/Chart.yaml")
if [[ "$latest" == "$current" ]]; then
  echo "appVersion $current is the latest stable Home Assistant release."
  exit 0
fi
if [[ "$(printf '%s\n%s\n' "$current" "$latest" | sort -V | tail -n1)" == "$current" ]]; then
  echo "::warning::Latest release $latest is older than appVersion $current, not downgrading."
  exit 0
fi
echo "Home Assistant $latest is newer than appVersion $current."

# The chart deploys image.repository:appVersion, so the bump must wait for that
# tag. HA publishes it 10-35 minutes after the GitHub release, sometimes later
# when its build has to be re-run.
repository=$(yq '.image.repository' "$chart_dir/values.yaml")
if [[ "$repository" != ghcr.io/* ]]; then
  echo "::error::image.repository '$repository' is not on ghcr.io; update the image check in this script."
  exit 1
fi
path=${repository#ghcr.io/}

# Each request is time-bounded so a stalled connection cannot outlast the
# wait deadline below.
curl_opts=(-fsS --connect-timeout 10 --max-time 30 --retry 3 --retry-max-time 60)

image_ready() {
  local token platforms
  token=$(curl "${curl_opts[@]}" "https://ghcr.io/token?scope=repository:$path:pull" | jq -r .token) || return 1
  platforms=$(curl "${curl_opts[@]}" \
    -H "Authorization: Bearer $token" \
    -H "Accept: application/vnd.oci.image.index.v1+json, application/vnd.docker.distribution.manifest.list.v2+json" \
    "https://ghcr.io/v2/$path/manifests/$latest" |
    jq -r '[.manifests[]? | select(.platform.os == "linux") | .platform.architecture] | join(" ")') || return 1
  [[ " $platforms " == *" amd64 "* && " $platforms " == *" arm64 "* ]]
}

deadline=$(($(date +%s) + wait_minutes * 60))
until image_ready; do
  if (($(date +%s) >= deadline)); then
    echo "::error::Image $repository:$latest (linux/amd64 + linux/arm64) is still not published after ${wait_minutes} minutes."
    exit 1
  fi
  echo "Waiting for $repository:$latest to be published..."
  sleep 60
done
echo "Image $repository:$latest is published."

if [[ -n "${GITHUB_OUTPUT:-}" ]]; then
  echo "version=$latest" >>"$GITHUB_OUTPUT"
else
  echo "version=$latest"
fi
