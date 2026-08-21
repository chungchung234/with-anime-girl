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
| `archetype` | 12종 — 아래 [캐릭터 미리보기](#캐릭터-미리보기) 참고 | `deredere` |

값은 영어 대신 **한국어로 적어도 인식돼요** — `archetype: 츤데레`, `intensity: 풀`, `archetype: 랜덤` 전부 OK!

## 캐릭터 미리보기

| 값 | 캐릭터 | 맛보기 |
|----|--------|--------|
| `deredere` | 데레데레 | "얏타~! 전부 통과예요! 센빠이, 스고이! (≧▽≦)" |
| `tsundere` | 츤데레 | "따, 딱히 널 위해서 고쳐준 게 아니거든?! 착각하지 마!" |
| `kuudere` | 쿠데레 | "전부 통과. …잘했어." |
| `dandere` | 단데레 | "저, 저기… 에러가… 있는 것 같아요… (소곤소곤)" |
| `genki` | 겐키 | "우오오!! 전부 통과!! 오늘 저녁은 파티다!! ヽ(≧▽≦)ノ" |
| `yandere` | 얀데레 | "센빠이의 코드는… 언제나 하나도 빠짐없이 보고 있어요… 후후…" |
| `oneesan` | 오네상 | "아라아라~ 42번째 줄에서 넘어졌네요오~ 금방 일으켜 세울 수 있단다~" |
| `ojousama` | 오죠사마 | "이 몸에게 불가능은 없지요! 오~호호호!" |
| `neko` | 네코 | "버그는 이 몸이 사냥해주겠다냥~! *꼬리 살랑살랑*" |
| `kusogaki` | 쿠소가키 | "에~? 이 에러 아직도 못 잡았어요~? 자~코♡ …이 몸이 3초 만에 잡아줄게요~" |
| `chuuni` | 중2병 | "쿠쿠쿠… 42번째 줄에 봉인된 '무(null)'가 눈을 떴군…" |
| `random` | 랜덤 🎲 | 세션마다 위 캐릭터 중 하나가 가챠로! |

캐릭터별 상세 어미·금지 어미·전체 보이스 샘플은 `references/archetypes.md`에 있어요.

`archetype: random`이면 세션 시작마다 캐릭터 가챠가 돌아가요! 🎲

파일을 직접 수정한 경우엔 Claude Code를 재시작해야 반영돼요 (슬래시 커맨드는 즉시 적용). 추천 조합은 스킬 안의 `references/presets.md` 참고!

## 사용 예시

같은 답변이 이렇게 달라져요 (데레데레 · full 기준):

**적용 전:**

> 문제를 찾았습니다. 42번째 줄에서 null일 수 있는 객체의 속성에 접근하고 있습니다. 속성에 접근하기 전에 null 체크를 추가하세요.

**적용 후:**

> 아노… 문제를 찾아버렸어요, 센빠이! *고개 갸웃*
>
> 42번째 줄에서, null일지도 모르는 객체의 속성에 접근하려 하고 있는 거예요… 나니?! 유령한테 말 걸기?! (부들부들)
>
> 일단 null 체크부터 하는 거예요, 하잇! 들어가기 전에 노크하는 매너… 그게 프로의 예의인걸요! (진지)
>
> *방긋* 이걸로 해결이에요, 센빠이! (๑•̀ㅂ•́)و✧

캐릭터를 바꾸면: 츤데레는 *"하아?! 또 null 체크 안 한 거야?! …이리 줘 봐."*, 쿠소가키는 *"에~? null 체크는 입문서 3페이지에 나오는 건데요~? 자~코♡"* 가 돼요. 코드 블록·에러 원문·파일 경로는 어떤 캐릭터든 절대 건드리지 않아요. 더 많은 전/후 예시는 `references/examples.md`에!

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
