#!/bin/bash
set -euo pipefail
script="$(cd "$(dirname "$0")/../ci" && pwd)/publish-fpks.sh"
sandbox=$(mktemp -d)
trap 'rm -rf "$sandbox"' EXIT
cd "$sandbox"
echo test >manifest
tar -czf test_x86.fpk manifest
cp test_x86.fpk test_arm.fpk
head -c 30 test_arm.fpk >truncated.fpk
digest=$(sha256sum test_x86.fpk)
export digest="sha256:${digest%% *}"

gh() {
  case "$1 $2" in
    'api repos/{owner}/{repo}/releases') [[ "$*" == *"draft=true"* ]] && touch created && echo mock-url ;;
    "release upload") [[ "$3" == test/v1 && "$#" == 5 ]] ;;
    "api mock-url")
      jq -n --arg digest "$digest" --arg arm "${arm:-$digest}" --argjson draft "${draft:-true}" \
        '{draft:$draft,tag_name:"test/v1",assets:[
          {name:"test_x86.fpk",state:"uploaded",digest:$digest},
          {name:"test_arm.fpk",state:"uploaded",digest:$arm}]}'
      ;;
    "api --method")
      if [[ "$3 $4" == "DELETE mock-url" ]]; then
        touch discarded
      else
        [[ "$3 $4 $5 $6" == "PATCH mock-url -F draft=false" ]] && touch published
      fi ;;
    *) return 99 ;;
  esac
}
export -f gh

publish() {
  bash "$script" test/v1 title notes test_x86.fpk "$1"
}
if publish truncated.fpk; then exit 1; fi
[[ ! -f created ]]
if arm=wrong publish test_arm.fpk; then exit 1; fi
[[ -f created && -f discarded && ! -f published ]]
rm discarded
if draft=false publish test_arm.fpk; then exit 1; fi
[[ ! -f discarded && ! -f published ]]
publish test_arm.fpk
[[ -f published && ! -f discarded ]]

# Two pages, including a duplicate, a draft and a recently replaced revision.
expired=$(jq -n '
  def release($tag; $time): {tag_name:$tag, published_at:($time|todateiso8601), draft:false};
  [release("test/v4-r2";110),release("test/v4-r1";90),release("test/v4";80)],
  [release("test/v4";80),release("test/v3";70),release("test/v2";60),release("test/v1";50),
   release("other/v1";10), (release("test/v5";120) | .draft=true)]' |
  jq -sr --arg prefix test/v --argjson cutoff 100 -f "$(dirname "$script")/expired-releases.jq")
[[ "$expired" == $'test/v4\ntest/v1' ]]
