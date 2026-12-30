#!/bin/bash
# Build both first-party store packages on the certificate owner's machine.
set -euo pipefail
export COPYFILE_DISABLE=1
version=${1:?用法: bash scripts/sign-store.sh <商店版本> [打包修订版]}
revision=${2:-}
[[ "$version" =~ ^([0-9]+)\.([0-9]+)\.([0-9]+)$ ]] || exit 2
major=$((10#${BASH_REMATCH[1]}))
minor=$((10#${BASH_REMATCH[2]}))
patch=$((10#${BASH_REMATCH[3]}))
if (( major < 1 || (major == 1 && (minor < 9 || (minor == 9 && patch < 11))) )); then
  echo "飞牛网关需要商店 1.9.11 或更高版本" >&2
  exit 2
fi
[[ -z "$revision" || "$revision" =~ ^r[1-9][0-9]*$ ]] || exit 2
fpk_version="${version}${revision:+-$revision}"
root=$(cd "$(dirname "$0")/.." && pwd)
project=apps/fnos-apps-store/fnos
changes=$(git -C "$root" status --porcelain -- "$project")
[[ -z "$changes" ]] || { echo "请先核对并提交商店打包目录的改动" >&2; exit 1; }
fnpack=$(command -v "${FNPACK:-fnpack}") || { echo "请安装支持签名的 fnpack" >&2; exit 1; }
if [[ "$fnpack" != /* ]]; then fnpack="$PWD/$fnpack"; fi
"$fnpack" cert --help >/dev/null
key=${FNOS_SIGNING_DIR:?请指定仓库以外的签名材料目录}/developer.key
cert=$FNOS_SIGNING_DIR/developer.crt
[[ "$key" == /* && -f "$key" && -f "$cert" ]] || { echo "需要绝对路径、开发者私钥及飞牛签发的证书" >&2; exit 1; }
openssl x509 -in "$cert" -noout -checkend 0
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
out="$root/dist/fnos-apps-store_$fpk_version"
[[ ! -e "$out" ]] || { echo "输出已存在 $out" >&2; exit 1; }
mkdir -p "$root/dist" "$work/packages"
git -C "$root" archive HEAD "$project" | tar -xf - -C "$work"
src="$work/$project"
repo=conversun/fnos-store
release=$(gh api "repos/$repo/releases/tags/v$version")
for arch in x86 arm; do
  case "$arch" in
    x86) cpu=amd64 ;;
    arm) cpu=arm64 ;;
  esac
  stage="$work/$arch"
  mkdir -p "$stage/app"
  cp -R "$src"/{cmd,config,wizard,ICON.PNG,ICON_256.PNG} "$stage/"
  # fnpack includes the top-level config directory in app.tgz.
  cp -R "$src/ui" "$stage/app/"
  cp "$src/ICON_256.PNG" "$stage/app/ui/images/256.png"
  sed -e "s/^version .*/version         = $version/" -e "s/^platform .*/platform        = $arch/" \
    "$src/manifest" > "$stage/manifest"
  printf 'fpk_version     = %s\n' "$fpk_version" >> "$stage/manifest"
  asset=store-server-linux-$cpu
  digest=$(jq -er --arg asset "$asset" '.assets[] | select(.name==$asset) | .digest' <<< "$release")
  gh release download "v$version" -R "$repo" -p "$asset" -O "$stage/app/store-server"
  actual=$(shasum -a 256 "$stage/app/store-server")
  [[ "sha256:${actual%% *}" == "$digest" ]] || { echo "发行附件摘要不符 $asset" >&2; exit 1; }
  chmod 755 "$stage/app/store-server"
  (cd "$work" && "$fnpack" build --directory "$stage" --key "$key" --cert "$cert")
  package="$work/packages/fnos-apps-store_${fpk_version}_${arch}.fpk"
  mv "$work/fnos-apps-store.fpk" "$package"
  for entry in signature.json checksums.json developer.crt; do
    tar -xOzf "$package" "META-INF/$entry" > "$work/$entry"
    test -s "$work/$entry"
  done
  openssl x509 -in "$cert" -outform DER -out "$work/expected.der"
  openssl x509 -in "$work/developer.crt" -outform DER -out "$work/actual.der"
  cmp "$work/expected.der" "$work/actual.der"
  bash "$root/scripts/test/verify-fpk.sh" "$package"
done
mv "$work/packages" "$out"
echo "两份商店安装包已生成，请在飞牛应用中心验证签名和安装升级流程。输出目录 $out"
