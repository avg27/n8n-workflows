#!/usr/bin/env bash
set -euo pipefail
for f in workflows/*.json; do
  [ -e "$f" ] || { echo "가져올 워크플로가 없어요."; exit 0; }
  docker compose -p avg27 cp "$f" n8n:/tmp/
  docker compose -p avg27 exec n8n n8n import:workflow --input="/tmp/$(basename "$f")"
done
