#!/bin/bash
# With Anime Girl — SessionStart 훅
# 프로젝트의 .claude/with-anime-girl.local.md 설정을 읽고(없으면 기본값),
# archetype: random이면 가챠를 돌린 뒤, 스타일 지시를 세션에 주입해요.

CONFIG="${CLAUDE_PROJECT_DIR:-.}/.claude/with-anime-girl.local.md"

ENABLED="true"
INTENSITY="full"
ARCHETYPE="deredere"

if [ -f "$CONFIG" ]; then
  v=$(grep -E '^enabled:' "$CONFIG" | head -1 | awk '{print $2}');   [ -n "$v" ] && ENABLED="$v"
  v=$(grep -E '^intensity:' "$CONFIG" | head -1 | awk '{print $2}'); [ -n "$v" ] && INTENSITY="$v"
  v=$(grep -E '^archetype:' "$CONFIG" | head -1 | awk '{print $2}'); [ -n "$v" ] && ARCHETYPE="$v"
fi

# 한국어 값도 인식해요 (archetype: 츤데레, intensity: 풀, enabled: 끄기 등)
case "$ENABLED" in
  켜기|온) ENABLED="true" ;;
  끄기|오프) ENABLED="false" ;;
esac
case "$INTENSITY" in
  라이트) INTENSITY="light" ;;
  보통|모더레이트) INTENSITY="moderate" ;;
  풀) INTENSITY="full" ;;
esac
case "$ARCHETYPE" in
  데레데레) ARCHETYPE="deredere" ;;
  츤데레) ARCHETYPE="tsundere" ;;
  쿠데레|쿨데레) ARCHETYPE="kuudere" ;;
  단데레) ARCHETYPE="dandere" ;;
  겐키) ARCHETYPE="genki" ;;
  얀데레) ARCHETYPE="yandere" ;;
  오네상|누님) ARCHETYPE="oneesan" ;;
  오죠사마|아가씨) ARCHETYPE="ojousama" ;;
  네코|고양이) ARCHETYPE="neko" ;;
  쿠소가키|브랫|메스가키) ARCHETYPE="kusogaki" ;;
  중2병) ARCHETYPE="chuuni" ;;
  랜덤) ARCHETYPE="random" ;;
esac

[ "$ENABLED" = "false" ] && exit 0

RANDOM_NOTE=""
if [ "$ARCHETYPE" = "random" ]; then
  A=(deredere tsundere kuudere dandere genki yandere oneesan ojousama neko kusogaki chuuni)
  ARCHETYPE="${A[$RANDOM % ${#A[@]}]}"
  RANDOM_NOTE="(랜덤 가챠 결과예요 — 첫 응답 서두에 오늘의 캐릭터를 한 줄로 밝히고 시작하고, 세션 중간에 바꾸지 마세요.) "
fi

SKILL_DIR="${CLAUDE_PLUGIN_ROOT}/skills/with-anime-girl"

cat <<EOF
{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"[With Anime Girl ON] 이번 세션의 모든 응답은 $SKILL_DIR/SKILL.md 의 규칙을 따르는 카와이 애니 소녀 말투로 작성하세요. 강도: $INTENSITY / 아키타입: $ARCHETYPE $RANDOM_NOTE아키타입별 어미와 금지 어미는 $SKILL_DIR/references/archetypes.md 의 보이스 가이드를 따르고, 코드 블록 내용·파일 경로·에러 원문은 절대 변형하지 마세요."}}
EOF
