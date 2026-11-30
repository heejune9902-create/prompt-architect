# 예시: Prompt Architect로 만든 지침 키트

Prompt Architect의 설계 절차(S0~S7)로 실제 작업용 지침을 만든 예시 두 개입니다. 같은 스킬로 만들었어도 작업 성격에 따라 넣은 장치가 크게 다릅니다.

| 폴더 | 작업 | 무게 |
| --- | --- | --- |
| [autopack-agent-kit](autopack-agent-kit) | 업무 설명을 받아 프롬프트·MCP·권한·테스트를 묶은 "자동화 패키지"를 만드는 서비스를 Claude Code로 개발 | 무거움: 마일스톤, 독립 검증 서브에이전트, 권한 설정, Stop 훅 |
| [hypothesis-research-kit](hypothesis-research-kit) | 정형 데이터로 정량적 가설을 통계적으로 검증(증명이 아니라 검증)하는 연구 | 가벼움: 한 세션에 가설 하나라 서브에이전트·훅 없이 `CLAUDE.md`만 |

각 폴더의 `README.md`에는 리포트에서 다룬 원칙이 지침의 어느 부분에 들어갔는지 표로 정리되어 있습니다.

## 들어 있는 파일

| 키트 | 파일 |
| --- | --- |
| autopack-agent-kit | `CLAUDE.md`, `KICKOFF.md`, `README.md`, `.claude/settings.json`, `.claude/agents/package-verifier.md`, `.claude/agents/catalog-researcher.md`, `.claude/hooks/verify-on-stop.sh` |
| hypothesis-research-kit | `CLAUDE.md`, `KICKOFF.md`, `README.md` |

`.claude` 폴더는 숨김 폴더라 GitHub 웹에서는 보이지만 압축을 풀거나 복사할 때 빠지기 쉽습니다. 함께 옮겼는지 확인하세요.

예시 문서는 한국어로만 제공합니다.
