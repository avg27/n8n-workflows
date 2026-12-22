#!/usr/bin/env bash
# 토큰·키처럼 보이는 값이 워크플로 파일에 있으면 실패해요.
set -euo pipefail
if grep -rEn '(ghp_|github_pat_|sk-[A-Za-z0-9]{20,}|xox[bp]-|discord\.com/api/webhooks/[0-9]+/)' workflows/; then
  echo "비밀값으로 보이는 문자열이 있어요. 지우고 다시 커밋하세요." >&2
  exit 1
fi
echo "비밀값 검사 통과"
