#!/bin/bash
# generate-apps-json.sh — Regenerate apps.json from manifests + GitHub releases
# Runs in CI only. The Store app NEVER calls this script.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
REPO="conversun/fnos-apps"
OUTPUT="${REPO_ROOT}/apps.json"

# shellcheck source=../lib/service-port.sh
source "${REPO_ROOT}/scripts/lib/service-port.sh"
# shellcheck source=../lib/install-wizard.sh
source "${REPO_ROOT}/scripts/lib/install-wizard.sh"

command -v jq >/dev/null 2>&1 || { echo "[ERROR] jq is required" >&2; exit 1; }
command -v gh >/dev/null 2>&1 || { echo "[ERROR] gh CLI is required" >&2; exit 1; }

parse_manifest() {
  local file="$1" key="$2"
  sed -n "s/^${key}[[:space:]]*=[[:space:]]*//p" "$file" | head -1
}

FPK_TMP="$(mktemp -d)"
trap 'rm -rf "$FPK_TMP"' EXIT

# release_wizard <slug> <release_tag> <asset> -> the released package's install
# form, taken from the previous catalog while the release stays the same.
release_wizard() {
  local slug="$1" tag="$2" asset="$3" known
  known=$(jq -c --arg slug "$slug" --arg tag "$tag" \
    '.apps[]? | select(.slug == $slug and .release_tag == $tag) | .install_wizard // empty' \
    <<< "${EXISTING_APPS_JSON:-null}")
  if [ -n "$known" ]; then
    printf '%s\n' "$known"
    return 0
  fi
  curl -fsSL --retry 3 --connect-timeout 20 --max-time 600 -o "$FPK_TMP/app.fpk" \
    "https://github.com/${REPO}/releases/download/${tag}/${asset}" || return 1
  install_wizard "$FPK_TMP/app.fpk"
}

echo "Fetching release list from ${REPO}..."
ALL_RELEASES=$(gh api "repos/${REPO}/releases?per_page=100" --paginate |
  jq -s '[.[][] | select(.draft == false and .published_at != null)
    | {tagName: .tag_name, publishedAt: .published_at, downloads: ([.assets[].download_count] | add // 0)}] | unique_by(.tagName)')

NOW=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

# Load existing apps.json to preserve historical download counts
EXISTING_APPS_JSON=""
if [ -f "$OUTPUT" ]; then
  EXISTING_APPS_JSON=$(cat "$OUTPUT")
fi

APPS_JSON="[]"

for app_dir in "${REPO_ROOT}"/scripts/apps/*/; do
  [ -f "${app_dir}/meta.env" ] || continue

  slug=$(basename "$app_dir")

  FILE_PREFIX=""
  RELEASE_TITLE=""
  DEFAULT_PORT=""
  HOMEPAGE_URL=""
  CATEGORY=""
  POST_INSTALL_NOTE=""
  SUPPORTED_ARCH="x86 arm"
  source "${app_dir}/meta.env"

  manifest="${REPO_ROOT}/apps/${slug}/fnos/manifest"
  if [ ! -f "$manifest" ]; then
    echo "[WARN] No manifest for ${slug}, skipping" >&2
    continue
  fi

  appname=$(parse_manifest "$manifest" "appname")
  display_name=$(parse_manifest "$manifest" "display_name")
  desc=$(parse_manifest "$manifest" "desc")
  port_spec=$(manifest_service_port "$manifest")

  service_port=""
  service_port_spec=""
  if primary_port=$(service_port_primary "$port_spec"); then
    if [[ "$port_spec" == *,* || "$primary_port" == '${'* ]]; then
      service_port_spec="$port_spec"
    fi
    if [[ "$primary_port" != '${'* ]]; then
      service_port="$primary_port"
    fi
  elif [ -n "$port_spec" ]; then
    printf '[WARN] %s 的 service_port=%q 无效，使用默认端口\n' "$slug" "$port_spec" >&2
  fi

  if [ -z "$service_port" ] && ! service_port=$(normalize_port_number "$DEFAULT_PORT"); then
    if [ -n "$DEFAULT_PORT" ]; then
      printf '[WARN] %s 的 DEFAULT_PORT=%q 无效，使用 0\n' "$slug" "$DEFAULT_PORT" >&2
    fi
    service_port=0
  fi

  if [ -z "$HOMEPAGE_URL" ]; then
    HOMEPAGE_URL=$(parse_manifest "$manifest" "maintainer_url")
  fi
  HOMEPAGE_URL="${HOMEPAGE_URL%\"}"
  HOMEPAGE_URL="${HOMEPAGE_URL#\"}"

  latest_release=$(echo "$ALL_RELEASES" | jq -r \
    --arg prefix "${slug}/" \
    '[.[] | select(.tagName | startswith($prefix))] | sort_by(.publishedAt) | last // empty')

  if [ -z "$latest_release" ] || [ "$latest_release" = "null" ]; then
    echo "[WARN] No release found for ${slug}, skipping" >&2
    continue
  fi

  release_tag=$(echo "$latest_release" | jq -r '.tagName')
  updated_at=$(echo "$latest_release" | jq -r '.publishedAt')

  github_count=$(echo "$ALL_RELEASES" | jq \
    --arg prefix "${slug}/" \
    '[.[] | select(.tagName | startswith($prefix)) | .downloads] | add // 0')

  existing_count=0
  if [ -n "$EXISTING_APPS_JSON" ]; then
    existing_count=$(echo "$EXISTING_APPS_JSON" | jq -r \
      --arg slug "$slug" \
      '.apps[]? | select(.slug == $slug) | .download_count // 0')
    existing_count="${existing_count:-0}"
  fi

  if [ "$existing_count" -gt "$github_count" ]; then
    download_count="$existing_count"
  else
    download_count="$github_count"
  fi

  tag_version="${release_tag#${slug}/v}"
  version="${tag_version%%-r[0-9]*}"
  fpk_version="$tag_version"

  icon_url="https://raw.githubusercontent.com/${REPO}/main/apps/${slug}/fnos/ICON_256.PNG"

  app_type="native"
  if [ -f "${REPO_ROOT}/apps/${slug}/fnos/docker/docker-compose.yaml" ]; then
    app_type="docker"
  fi

  if ! wizard=$(release_wizard "$slug" "$release_tag" "${FILE_PREFIX}_${fpk_version}_${SUPPORTED_ARCH%% *}.fpk"); then
    echo "[WARN] ${slug}: 无法读取安装向导，商店将在安装时读取" >&2
    wizard=null
  fi

  app_obj=$(jq -n \
    --arg slug "$slug" \
    --arg appname "$appname" \
    --arg file_prefix "$FILE_PREFIX" \
    --arg display_name "$display_name" \
    --arg description "$desc" \
    --arg version "$version" \
    --arg fpk_version "$fpk_version" \
    --arg release_tag "$release_tag" \
    --argjson service_port "$service_port" \
    --arg service_port_spec "$service_port_spec" \
    --arg homepage_url "$HOMEPAGE_URL" \
    --arg icon_url "$icon_url" \
    --arg updated_at "$updated_at" \
    --argjson download_count "$download_count" \
    --arg app_type "$app_type" \
    --arg category "$CATEGORY" \
    --arg supported_arch "$SUPPORTED_ARCH" \
    --arg post_install_note "$POST_INSTALL_NOTE" \
    --argjson wizard "$wizard" \
    '{
      slug: $slug,
      appname: $appname,
      file_prefix: $file_prefix,
      display_name: $display_name,
      description: $description,
      version: $version,
      fpk_version: $fpk_version,
      release_tag: $release_tag,
      service_port: $service_port,
      homepage_url: $homepage_url,
      icon_url: $icon_url,
      platforms: ($supported_arch | split(" ") | map(select(. != ""))),
      updated_at: $updated_at,
      download_count: $download_count,
      app_type: $app_type,
      category: $category
    } + (if $service_port_spec != "" then {service_port_spec: $service_port_spec} else {} end)
      + (if $post_install_note != "" then {post_install_note: $post_install_note} else {} end)
      + (if $wizard then {install_wizard: $wizard} else {} end)')

  APPS_JSON=$(echo "$APPS_JSON" | jq --argjson app "$app_obj" '. + [$app]')
  echo "  ✓ ${slug} → ${release_tag}"
done

APPS_JSON=$(echo "$APPS_JSON" | jq 'sort_by(.slug)')

# Stream the catalog: Linux limits each individual exec argument to 128 KiB.
printf '%s\n' "$APPS_JSON" | jq \
  --argjson schema_version 1 \
  --arg generated_at "$NOW" \
  --arg source_name "$REPO" \
  --arg source_url "https://github.com/${REPO}" \
  '{
    schema_version: $schema_version,
    generated_at: $generated_at,
    source: {
      name: $source_name,
      url: $source_url
    },
    apps: .
  }' > "$OUTPUT"

app_count=$(jq '.apps | length' "$OUTPUT")
echo ""
echo "Generated ${OUTPUT} with ${app_count} apps."
