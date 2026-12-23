#!/usr/bin/env sh
set -eu
COLOR=0
while IFS= read -r line; do
  [ -z "$line" ] && continue
  sess=$(printf '%s' "$line" | cut -d' ' -f1)
  digest=$(printf '%s' "$line" | cut -d' ' -f2)
  printf '{"session":"%s","layer":"%s","color":%d}\n' "$sess" "$digest" "$COLOR"
done