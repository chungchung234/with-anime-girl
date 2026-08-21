# 🌸 With Anime Girl

Claude의 모든 응답을 카와이 애니 소녀 말투로 변신시키는 출력 스타일이에요! UwU~ ✨

11종 캐릭터 아키타입(데레데레·츤데레·쿠데레·단데레·겐키·얀데레·오네상·오죠사마·네코·쿠소가키·중2병)과 세션마다 캐릭터를 뽑는 랜덤 가챠 모드를 지원해요.

## 설치 (Claude Code)

```
/plugin marketplace add <깃허브아이디>/with-anime-girl
/plugin install with-anime-girl@with-anime-girl
```

끝! 다음 세션부터 자동으로 카와이 말투가 적용돼요. 훅 등록도 자동이에요.

## 설정

**슬래시 커맨드가 제일 편해요** — 파일 편집도, 재시작도 필요 없이 즉시 적용돼요:

```
/with-anime-girl:set 츤데레        # 캐릭터 변경 (한국어/영어 다 OK)
/with-anime-girl:set random full   # 랜덤 가챠 + 강도 변경
/with-anime-girl:status            # 현재 설정 확인
/with-anime-girl:off               # 끄기
/with-anime-girl:on                # 켜기
/with-anime-girl:help              # 전체 도움말 (캐릭터 목록·설정값 치트시트)
```

직접 설정하고 싶다면 프로젝트에 `.claude/with-anime-girl.local.md` 파일을 만들어도 돼요:

```markdown
---
enabled: true
intensity: 보통
archetype: 츤데레
---
```

| 설정 | 값 | 기본값 |
|------|-----|--------|
| `enabled` | `true`, `false` | `true` |
| `intensity` | `light`(라이트) · `moderate`(보통) · `full`(풀) | `full` |
| `archetype` | `deredere`(데레데레) · `tsundere`(츤데레) · `kuudere`(쿠데레) · `dandere`(단데레) · `genki`(겐키) · `yandere`(얀데레) · `oneesan`(오네상) · `ojousama`(오죠사마) · `neko`(네코) · `kusogaki`(쿠소가키) · `chuuni`(중2병) · `random`(랜덤) | `deredere` |

값은 영어 대신 **한국어로 적어도 인식돼요** — `archetype: 츤데레`, `intensity: 풀`, `archetype: 랜덤` 전부 OK!

`archetype: random`이면 세션 시작마다 캐릭터 가챠가 돌아가요! 🎲

파일을 직접 수정한 경우엔 Claude Code를 재시작해야 반영돼요 (슬래시 커맨드는 즉시 적용). 추천 조합은 스킬 안의 `references/presets.md` 참고!

## Codex CLI에서 쓰기

Codex도 Agent Skills 표준(SKILL.md)을 지원해서 같은 스킬이 그대로 작동해요:

```bash
git clone https://github.com/chungchung234/with-anime-girl
bash with-anime-girl/codex/install-codex.sh
```

스크립트가 스킬을 `~/.agents/skills/`에 설치하고, `~/.codex/AGENTS.md`에 항상-적용 지시를 추가해요 (재실행해도 중복 안 됨). Codex 재시작 후 적용! 캐릭터 변경은 Codex에게 "츤데레로 바꿔줘"라고 말하거나, 프로젝트의 `.claude/with-anime-girl.local.md`를 수정하면 돼요. 끄고 싶을 땐 "애니걸 꺼줘".

## Claude 앱(웹/데스크톱)에서 쓰기

Claude Code가 아니라면 `with-anime-girl.skill` 파일을 채팅에 올려 스킬로 저장하세요. 앱에서는 훅이 없어서 자동 적용 대신, "애니 걸 스타일로 말해줘"라고 하면 스킬이 로드돼요.

## 구성

```
plugins/with-anime-girl/
├── commands/                  # /with-anime-girl:set·status·on·off
├── hooks/session-start.sh     # 설정 읽기 + 랜덤 가챠 + 스타일 주입
└── skills/with-anime-girl/
    ├── SKILL.md               # 핵심 변환 규칙
    └── references/
        ├── archetypes.md      # ⭐ 캐릭터별 보이스 가이드
        ├── glossary.md        # 어휘·어미·카오모지 용어집
        ├── examples.md        # 변환 전/후 예시
        └── presets.md         # 추천 설정 프리셋
```

## 라이선스

MIT — 자유롭게 쓰고, 고치고, 공유하세요!
