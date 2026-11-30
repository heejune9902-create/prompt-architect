#!/usr/bin/env bash
# Stop hook: Claude가 응답을 끝내려 할 때 `make verify`를 실행한다.
# 실패하면 종료를 한 번 막고(exit 2) 실패 로그를 Claude에게 돌려준다.
# 규칙이 프롬프트가 아니라 에이전트 바깥에서 강제된다는 점이 핵심이다.

input="$(cat)"

# 이미 한 번 막았던 경우에는 무한 반복을 막기 위해 통과시킨다.
if echo "$input" | grep -Eq '"stop_hook_active"[[:space:]]*:[[:space:]]*true'; then
  exit 0
fi

cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0

# M1 전에는 Makefile이 없으므로 검사하지 않는다.
if [ ! -f Makefile ] || ! grep -q '^verify:' Makefile; then
  exit 0
fi

log="$(mktemp)"
if ! timeout 120 make verify >"$log" 2>&1; then
  {
    echo "검증 실패: make verify가 통과하지 않았습니다. 고친 뒤 증거와 함께 다시 보고하세요."
    echo "현재 단계에서 사용자에게 질문하려는 중이었다면, 실패 사실을 명시하고 질문하세요."
    echo "--- 로그 마지막 40줄 ---"
    tail -n 40 "$log"
  } >&2
  rm -f "$log"
  exit 2
fi

rm -f "$log"
exit 0
