#!/bin/bash
# Check downloaded workflow artifacts, then verify GitHub's copy before publication.
set -euo pipefail
tag=$1
title=$2
notes=$3
shift 3
(( $# > 0 )) || exit 1

for package in "$@"; do
  echo "Checking $package"
  gzip -t "$package"
  tar -tzf "$package" >/dev/null
done

# Keep the exact ID so a failed upload cannot leave a draft blocking a retry.
url=$(gh api 'repos/{owner}/{repo}/releases' -f tag_name="$tag" -f name="$title" \
  -f body="$notes" -F draft=true --jq .url)
discard_draft() {
  if gh api "$url" | jq -e --arg tag "$tag" '.draft and .tag_name == $tag' >/dev/null; then
    gh api --method DELETE "$url"
  fi
}
trap discard_draft EXIT
gh release upload "$tag" "$@"
release=$(gh api "$url")
jq -e --arg tag "$tag" --argjson count "$#" \
  '.draft and .tag_name == $tag and (.assets | length) == $count' <<<"$release" >/dev/null
for package in "$@"; do
  hash=$(sha256sum "$package")
  if ! jq -e --arg name "${package##*/}" --arg digest "sha256:${hash%% *}" \
    'any(.assets[]; .name == $name and .state == "uploaded" and .digest == $digest)' \
    <<<"$release" >/dev/null; then
    echo "::error::Failed to verify ${package##*/} in draft $tag"
    exit 1
  fi
done
gh api --method PATCH "$url" -F draft=false --jq .html_url
trap - EXIT
