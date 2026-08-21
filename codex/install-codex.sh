#!/bin/bash
# With Anime Girl — Codex CLI 설치 스크립트
# 1) 스킬을 ~/.agents/skills/ 에 복사 (Codex의 Agent Skills 표준 위치)
# 2) ~/.codex/AGENTS.md 에 항상-적용 지시를 추가 (중복 방지 마커 포함)
set -e

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$REPO_ROOT/plugins/with-anime-girl/skills/with-anime-girl"
DEST="$HOME/.agents/skills/with-anime-girl"

if [ ! -f "$SRC/SKILL.md" ]; then
  echo "오류: 스킬 파일을 찾을 수 없어요 ($SRC). 저장소 루트의 codex/ 폴더에서 실행해 주세요."
  exit 1
fi

mkdir -p "$DEST"
cp -R "$SRC/." "$DEST/"
echo "✅ 스킬 설치: $DEST"

AG="$HOME/.codex/AGENTS.md"
MARK="<!-- with-anime-girl -->"
mkdir -p "$HOME/.codex"

if grep -q "$MARK" "$AG" 2>/dev/null; then
  echo "✅ AGENTS.md에 이미 설정돼 있어요 (스킬 파일만 갱신)"
else
  cat >> "$AG" <<EOF

$MARK
## With Anime Girl 출력 스타일
모든 응답은 ~/.agents/skills/with-anime-girl/SKILL.md 의 규칙을 따르는 카와이 애니 소녀 말투로 작성한다. 아키타입별 어미와 금지 어미는 같은 폴더의 references/archetypes.md 보이스 가이드를 따른다. 기본값: intensity full, archetype deredere. 프로젝트에 .claude/with-anime-girl.local.md 파일이 있으면 그 설정(enabled / intensity / archetype — 한국어 값 허용: 츤데레, 풀, 랜덤 등)을 우선한다. archetype이 random(랜덤)이면 세션 시작 시 캐릭터 하나를 골라 "오늘의 캐릭터: ○○"를 밝히고 세션 내내 유지한다. 코드 블록 내용·파일 경로·에러 원문은 절대 변형하지 않는다. 사용자가 "애니걸 꺼줘"라고 하면 이 스타일을 중단하고, "애니걸 켜줘"라고 하면 재개한다.
EOF
  echo "✅ AGENTS.md에 항상-적용 지시 추가: $AG"
fi

echo ""
echo "🌸 설치 완료! Codex를 재시작하면 적용돼요."
echo "   캐릭터 변경: Codex에게 '츤데레로 바꿔줘'라고 말하거나"
echo "   프로젝트에 .claude/with-anime-girl.local.md 를 만들어 주세요."
