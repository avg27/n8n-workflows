# n8n-workflows

승인 요청, 복구 실행, 알림을 연결하는 n8n 워크플로예요. n8n은 **연결만** 하고, 실행 권한 판단은 백엔드가 해요.

| 워크플로 | 하는 일 | 단계 |
|---|---|---|
| `incident-router` | 백엔드가 보낸 허용 작업에 따라 알림·복구 흐름으로 분기 | 1차 |
| `approval-rollback` | Grafana 승인 링크 전송 → 승인되면 `POST /actions/{id}/execute` → 재검증 결과 알림 | 2차 |
| `notify-discord` | 상태 변경을 Discord로 전송, 실패한 메시지만 재전송 | 1차 |
| `code-fix-validation` | Worker 실행 → 임시 서버 검증 → Draft PR | 3차 |

## 가져오기 / 내보내기

```bash
# infra의 n8n 컨테이너가 떠 있어야 해요
./scripts/import.sh   # workflows/*.json → n8n
./scripts/export.sh   # n8n → workflows/*.json
```

## 규칙

- **자격증명은 커밋하지 않아요.** export 파일에는 자격증명 이름만 들어가요. 실제 값은 각자 n8n에서 만들어요.
- 커밋 전에 `./scripts/check-secrets.sh`로 토큰처럼 보이는 문자열이 없는지 확인해요.
- 백엔드 호출에는 공유 비밀값으로 서명한 헤더를 붙여요 (백엔드 웹훅 서명 규칙과 같게).
