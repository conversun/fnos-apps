#!/bin/bash
set -euo pipefail
dir="$(cd "$(dirname "$0")" && pwd)"
source "$dir/meta.env"
source "$dir/../../lib/docker-package.sh"
version="$(docker_version "${1:-}")"
echo "VERSION=$version"
if [[ -n ${GITHUB_OUTPUT:-} ]]; then
    echo "version=$version" >> "$GITHUB_OUTPUT"
fi
