#!/usr/bin/env bash
set -euo pipefail
D="$(cd "$(dirname "$0")" && pwd)"; RAYTHA="${RAYTHA:-raytha}"
SKIP_CHECK=1 bash "$D/../scripts/build-example.sh" "$D"
# Tidy routes made from titles with punctuation (portfolio/foo-inc. -> portfolio/foo-inc)
for t in $(jq -r '.types[]' "$D/example.json"); do
  "$RAYTHA" content list "$t" --all | jq -r '.data.items[] | select(.routePath | test("[.?!,]")) | "\(.id) \(.routePath | gsub("[.?!,]+";"") | gsub("-+";"-"))"' |
  while read -r id route; do "$RAYTHA" content settings "$t" "$id" --route-path "$route" >/dev/null && echo "    route -> $route" >&2; done
done
if [[ "${SKIP_CHECK:-0}" != "1" ]]; then "$RAYTHA" check | jq -r '.data | "    route check: \(.checked) checked, \(.failed) failed, \(.warnings) warnings"' >&2; fi
# Tidy slashes inside slugs (e.g. services/24/7-emergency-plumbing -> services/24-7-emergency-plumbing)
for t in $(jq -r '.types[]' "$D/example.json"); do
  pfx=$(jq -r --arg t "$t" '.contentTypes[] | select(.developerName==$t) | .defaultRouteTemplate | split("/") | .[:-1] | join("/")' "$D/schema.json")
  n=$(echo "$pfx" | awk -F/ '{print NF}')
  "$RAYTHA" content list "$t" --all | jq -r --argjson n "$n" '.data.items[] | (.routePath | split("/")) as $p | select(($p | length) > ($n + 1)) | "\(.id) \($p[0:$n] | join("/"))/\($p[$n:] | join("-"))"' |
  while read -r id route; do "$RAYTHA" content settings "$t" "$id" --route-path "$route" >/dev/null && echo "    route -> $route" >&2; done
done
