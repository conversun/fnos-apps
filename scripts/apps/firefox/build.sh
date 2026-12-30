#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

VERSION="${VERSION:-latest}"
WORK_DIR=$(mktemp -d)
trap 'rm -rf "$WORK_DIR"' EXIT

mkdir -p "${WORK_DIR}/docker"
cp "${SCRIPT_DIR}/../../../apps/firefox/fnos/docker/docker-compose.yaml" "${WORK_DIR}/docker/"
# Portable in-place edit: bare `sed -i` is GNU-only and aborts on macOS.
sed -i.bak "s/\${VERSION}/${VERSION}/g" "${WORK_DIR}/docker/docker-compose.yaml"
rm -f "${WORK_DIR}/docker/docker-compose.yaml.bak"

# Keep the original font and its OFL license together in the package.
font_dir="$WORK_DIR/docker/noto-sc"
font_url=https://raw.githubusercontent.com/google/fonts/a85815a42757630ce188fdad368c2dfc444d4773/ofl/notosanssc
mkdir -p "$font_dir"
curl -fsSL --retry 4 --connect-timeout 15 "$font_url/NotoSansSC%5Bwght%5D.ttf" -o "$font_dir/NotoSansSC.ttf"
curl -fsSL --retry 4 --connect-timeout 15 "$font_url/OFL.txt" -o "$font_dir/OFL.txt"
(
    cd "$font_dir"
    shasum -a 256 -c - <<'EOF'
a3041811a78c361b1de50f953c805e0244951c21c5bd412f7232ef0d899af0da  NotoSansSC.ttf
1c05c68c34f9708415aada51f17e1b0092d2cea709bf4a94cd38114f9e73d7d9  OFL.txt
EOF
)

cp -a "${SCRIPT_DIR}/../../../apps/firefox/fnos/ui" "${WORK_DIR}/ui"

cd "${WORK_DIR}"
tar czf "${SCRIPT_DIR}/../../../app.tgz" docker/ ui/

echo "Built app.tgz for firefox ${VERSION}"
