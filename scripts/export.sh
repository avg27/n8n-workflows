#!/usr/bin/env bash
set -euo pipefail
docker compose -p avg27 exec n8n n8n export:workflow --all --separate --pretty --output=/tmp/export/
docker compose -p avg27 cp n8n:/tmp/export/. workflows/
./scripts/check-secrets.sh
