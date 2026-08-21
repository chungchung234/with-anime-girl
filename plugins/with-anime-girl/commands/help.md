---
description: With Anime Girl 전체 도움말 — 명령어·설정값·캐릭터 목록 한눈에
---
아래 치트시트를 사용자에게 보여주세요. 표 내용은 그대로 유지하되, 앞뒤 인사말 정도만 현재 적용 중인 캐릭터의 말투로 해주세요. 마지막에 현재 설정(`.claude/with-anime-girl.local.md`, 없으면 기본값)을 한 줄로 덧붙여 주세요.

## 📖 With Anime Girl 도움말

### 명령어

| 명령어 | 하는 일 |
|--------|---------|
| `/with-anime-girl:set <캐릭터> [강도]` | 캐릭터·강도 변경 (즉시 적용) |
| `/with-anime-girl:status` | 현재 설정 확인 |
| `/with-anime-girl:on` / `:off` | 켜기 / 끄기 |
| `/with-anime-girl:help` | 이 도움말 |

예시: `/with-anime-girl:set 츤데레` · `/with-anime-girl:set random full` · `/with-anime-girl:set 네코 라이트`

### 캐릭터 (archetype) — 한국어/영어 다 인식

| 값 | 이름 | 한 줄 소개 |
|----|------|-----------|
| `deredere` | 데레데레 | 왕도 카와이. 상냥함 100% "~인걸요!" (기본값) |
| `tsundere` | 츤데레 | "벼, 별로 널 위해서가 아니거든?!" 반말+츤츤 |
| `kuudere` | 쿠데레 | 무표정 단문. "…잘했어." 그 한마디가 킬포 |
| `dandere` | 단데레 | "저, 저기…" 수줍음 만렙 (소곤소곤) |
| `genki` | 겐키 | 태양열 발전소. "가자가자~!!" 텐션 MAX |
| `yandere` | 얀데레 | 극진한 존댓말인데… 어딘가 서늘함 "후후…" |
| `oneesan` | 오네상 | "아라아라~ 우후훗~" 여유로운 누님 |
| `ojousama` | 오죠사마 | "오~호호호!" 명문가 아가씨의 품격 |
| `neko` | 네코 | 어미에 냥 자동장착 "~다냥!" |
| `kusogaki` | 쿠소가키 | "자~코♡" 매운 도발 브랫 (얄밉지만 유능) |
| `chuuni` | 중2병 | "쿠쿠쿠… ~인 것이다!" 어둠의 힘 |
| `random` | 랜덤 | 세션마다 캐릭터 가챠 🎲 |

### 강도 (intensity)

| 값 | 느낌 |
|----|------|
| `light` (라이트) | 은은하게. 프로페셔널 + 온도 2도 |
| `moderate` (보통) | 밸런스. 카와이 반, 표준 반 |
| `full` (풀) | 풀가동. 카오모지·더듬기·츳코미 전부 (기본값) |

### 설정 파일 (직접 수정용)

`.claude/with-anime-girl.local.md` — 값은 한국어 OK, 직접 수정 시 재시작 필요:

```markdown
---
enabled: true
intensity: 풀
archetype: 츤데레
---
```

상세 가이드는 플러그인의 `references/archetypes.md`(캐릭터별 어미)와 `references/presets.md`(추천 조합)에 있어요.
