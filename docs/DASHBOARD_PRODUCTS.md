# 대시보드 상품 등록표

Creator Dashboard에 만들 로벅스 상품 전부와, 만든 뒤 ID를 적을 자리. 지시서 #16(2026-10-25)에서 만들었다.

⚠️ **이 문서는 목록과 절차만 둔다. 가격 · 효과의 원본은 `src/shared/Config/ShopConfig.lua`, 이름 · 설명의 원본은
`src/shared/Localization/Strings.lua`(`shop.<키>.name` · `.desc`)다** (지시서 #L1 K6 — 2026-10-25부터 Config에는 이름이 없다).
아래 값은 그 파일들을 옮겨 적은 것이라, 어긋나면 원본이 맞다(CLAUDE.md "문서 > 복사본은 반드시 어긋난다").
등록할 때는 ShopConfig(가격)와 Strings(이름 · 설명)를 열어 놓고 그 값을 넣는다.

⚠️ **대시보드 이름 · 설명은 영어(Strings의 en)로 넣는다** — 게임 기본 언어가 영어다(`DESIGN.md` "12. 언어").
한국어(Strings의 ko — 아래 표의 이름 · 설명)는 대시보드 번역 자리(Localization → Translate → 한국어 → Products 탭)에 사람이 넣는다
(`docs/LOCALIZATION.md` 3절 "대시보드 상품 이름의 번역"). 영어 목록은 `python3 -I tools/export_localization_csv.py`의 `shop.` 줄로도 뽑을 수 있다.

문서 갱신: 2026-11-29 (지시서 #53 — x2 Blox 설명) · 2026-11-29 (지시서 #52 — 기존 상품 대시보드 설명 채움 · blox2x 필터) · 2026-11-29 (지시서 #51 — Open Cloud API로 새 8개 등록 · 선해금 2 ~ 8 가격 · x2 Rebirths 판매 중지 · 7절 API 도구) · 2026-11-27 (지시서 #44 — Instant Craft 49 R$ · 설명 효과 그대로) · 2026-11-26 (#42 — 운동기구 선해금 12종: 새 4개 등록 대기 · 2 ~ 8 가격 바꾸기)

---

## 1. 지금 상태 (2026-11-29 — #51)

- **#51(2026-11-29): API로 등록(Open Cloud — `tools/roblox_products.py` · 7절).** 새 게임패스 4개 · 새 개발자 상품 4개(선해금 9 ~ 12) 등록 ·
  선해금 2 ~ 8 가격 바꾸기 · x2 Rebirths 판매 중지. 다시 읽기로 목록 파일과 같음을 확인 · 서버 시작 `[ShopPriceCheck]` 46개 일치 · 다름 0.
  대시보드 상품 47개 = 게임패스 27(판매 중 26 + x2 Rebirths 판매 중지) · 개발자 상품 20. 게임 코드가 쓰는 것은 46개.
- ✅ **대시보드 설명 채움(#52 — 2026-11-29 `--sync-text` · 다시 읽기 확인)**: 비어 있던 38개 중 37개를 게임 안 영어 설명(Strings `shop.*` en)과 같게.
  행운 상품은 숫자 그대로(x2 · x10 · Luck x5 · x100), 즉시 제작은 "연출 없이 바로 결과"(빨라진다고 쓰지 않음).
  ✅ **x2 Blox(blox2x) — #53**: "2x Blox when you claim"(Strings en)은 Roblox 텍스트 필터가 `####`로 가렸다(#52) →
  대시보드만 **"All Blox rewards are doubled."**(첫 후보 · 필터 통과 · 다시 읽기 확인). 게임 안 Strings 문장은 그대로.
  → 38개 전부 채워짐. 대시보드 설명이 게임 문장과 다른 상품은 이것 하나(products.json `_note`).
  x2 Rebirths(판매 중지)는 설명 없음 그대로.
- 아래는 #17 당시 기록:
- **39개 전부 대시보드에 등록됐다(사람).** 게임패스 23(일반 13 · 힘 배수 계단 10) · 개발자 상품 16(롤 4 · 포션 3 · 포션 번들 1 · 운동기구 선해금 8).
- 아래 ID · 가격은 사람이 대시보드에서 옮겨 준 값이다(지시서 #17). 지시서 #17 3단계가 ShopConfig에 넣는다 — 넣기 전에는 게임에서 여전히 "준비 중"이다.
- ShopConfig 가격은 대시보드 가격과 같아야 한다. 서버가 시작할 때 GetProductInfoAsync로 읽어 다르면 WARN만 한다(자동으로 고치지 않는다 — `DESIGN.md` 9장).
- 개발자 상품 지급 함수는 지시서 #17 4단계가 넣는다. 그 전에는 ID가 있어도 서버가 `not_available`로 거부한다(결제되고 지급 안 되는 상태를 만들지 않는다).

## 2. 대시보드 절차 (공식 문서 — 2026-10-25 확인)

게임패스 — https://create.roblox.com/docs/production/monetization/passes
```
만들기    Creations에서 게임 선택 → Monetization ⟩ Passes → Create pass
          아이콘(512×512 이하 · 원 밖에 중요한 내용 없음 · jpg/png/bmp) · 이름 · 설명 · 분류 → Create pass
ID 복사   Monetization ⟩ Passes → 패스 썸네일에 마우스 → ⋯ → Copy Asset ID
가격      확인 못 함 — 위 페이지에 가격을 정하는 단계가 적혀 있지 않다(판매 상태 "Listed" 언급만 있다)
```

개발자 상품 — https://create.roblox.com/docs/production/monetization/developer-products
```
만들기    Creations에서 게임 선택 → Monetization ⟩ Developer Products → Create developer product
          아이콘(512×512 이하 · jpg/png/bmp) · 이름 · 설명 · 분류 · 가격(1 ~ 10억 로벅스) → Save Changes
ID 복사   Monetization ⟩ Developer Products → 썸네일에 마우스 → ⋯ → Copy Asset ID
주의      "팔기 전에 영수증을 제대로 처리하고 지급할 것 — ProcessReceipt API" (같은 페이지)
```

Studio 구매 — MarketplaceService 레퍼런스(2026-10-30 확인,
https://create.roblox.com/docs/reference/engine/classes/MarketplaceService#PromptProductPurchase)에
"In Studio, mocked purchases don't check that the product belongs to the current game"(게임패스도 같은 문장)가 있다 — **Studio 구매는 모의다.**
로벅스가 빠지는지 · 영수증이 어떻게 오는지는 서술이 없다(확인 못 함) → 지시서 #17 7단계에서 사람이 한 번 사 보고 관측했다(2026-10-31):
구매 창에 테스트(모의) 표시 · 로벅스 잔액 그대로 · 영수증은 실제 ProcessReceipt로 온다(Power Potion — `docs/PENDING.md` "#17 단계 7").
MCP로는 실제 프롬프트를 누르지 않는다 — 구매 경로는 테스트용 가짜 게이트웨이(`MarketplaceGateway.fake`)로 잰다.

## 3. ID를 넣는 자리

`src/shared/Config/ShopConfig.lua`의 키별 ID 표. 키 하나에 ID 하나 — `ShopConfig.validate`가 ID 0 이하 · 같은 ID 두 번 ·
게임패스 ID와 개발자 상품 ID가 섞이는 것을 거부한다(지시서 #17).

넣은 뒤 확인:
- Play 서버 로그 `[Bootstrap][VERIFY][SHOP]` 줄 — 그 패스를 가진 계정이면 `owned=`에 키가 보인다
- 상점 창 로벅스 탭에서 "준비 중"이 초록 구매 버튼 + 가격으로 바뀐다
- 가격 WARN 줄이 없어야 한다(서버 시작 때 GetProductInfoAsync 대조)

## 4. 게임패스 (23)

대시보드 이름은 영어 그대로 적는다. 로벅스 행운 상품(★)은 제한 지역 유저에게 숨기고 보유해도 효과를 끈다(DESIGN 9장 S13).
```
키                 대시보드 이름          ID            R$
autoClicker        Auto Clicker           2052132045     49
autoClickerOP      OP Auto Clicker        2053242108     89
rebirth2x          x2 Rebirths            2054058093     99   판매 중지(#51 API · 2026-11-29) — 새 경제에 없음
damage2x           x2 Damage              2052696040    149
blox2x             x2 Blox                2054262102    199
hatch3x            Triple Hatch           2052474059     99
petLuck2x        ★ x2 Pet Luck            2052954089     99
petStorage100      +100 Pet Storage       2054172019     49
petSlots3          +3 Pet Slots           2053284114    199
auraLuck10x      ★ x10 Aura Luck          2053680063    299
titleLuck10x     ★ x10 Title Luck         2052546070    299
voidTrainingZone   Void Training Zone     2054052054    799
autoAdvance        Auto Advance           2053542093    199   (효과는 #18)
```
힘 배수 계단 — 보유한 단계 중 **가장 높은 하나만** 적용된다(곱하지 않는다). 가진 단계 이하는 살 수 없다(R1).
```
strength2x     x2 Power      2052216044      3
strength4x     x4 Power      2052702002      9
strength8x     x8 Power      2052210043     29
strength16x    x16 Power     2052438033     79
strength32x    x32 Power     2054039990    149
strength64x    x64 Power     2052954081    249
strength128x   x128 Power    2052480115    399
strength256x   x256 Power    2053890027    499
strength512x   x512 Power    2053164055    599
strength1024x  x1024 Power   2052390076    699
```

새 경제(지시서 #31 희준 결정 · #37부터 유일한 경제):
- **x2 Rebirths(2054058093)는 새 경제에 없다.** #37에서 코드 · 상점 줄 · 효과를 지웠다(`ShopConfig`에 없음 — 사도 아무 일도 없다).
- 로블록스 게임패스는 지울 수 없고 판매 중지만 할 수 있다(희준 — 지시서 #31 문장. 2026-11-24 공식 passes 페이지에는 삭제 · 판매 중지 절차와
  이미 산 사람의 소유 유지가 적혀 있지 않다 — 확인 못 함). ✅ **판매 중지 완료(#51 — 2026-11-29 API `isForSale = false` · 다시 읽기 확인)**
  (ROADMAP 출시 체크리스트 30).
- **새 게임패스 4개(#35) — ✅ #51 API 등록(2026-11-29 · 판매 중 · 가격 고정 `isManagedPricingEnabled = false` · 아이콘 없음 — 1월 UI 때)**.
  코드 자리 `ShopConfig.V2_GAMEPASS_IDS`(규칙: nil이면 상점 줄 · 효과 없음 — 테스트가 가짜 ID 표로 잰다). 4개 모두 제한 지역에서 숨긴다(랜덤의 재료 · 횟수를 로벅스로 늘린다 — POLICY_CHECK).
  트리플 부화는 Triple Hatch(2052474059) 재사용.
- **#44(2026-11-27 희준 가격 결정)**: Instant Craft 79 → **49 R$**. 설명은 효과 그대로 "제작 연출 없이 바로 결과"(속도 · 진행을 앞당긴다고 쓰지 않는다 —
  유형 측정에서 시간 효과가 25층 −1% · 15종 −1.5%, `docs/TUNING.md` 12절). 게임 문구는 en · ko만(이름 규칙 — 4개 언어는 1월 말).
  운동기구 선해금은 지금 꼴 그대로(29 · 39 · 49 · 69 · 79 · 99 · 129 · 149 · 199 · 249 · 299 · 449 · 공허 799 — 5절 · 3절)
```
키            대시보드 이름   R$   설명(영어 = 대시보드 · 한국어 = 게임 문구)                                  아이콘(임시)       ID
bigBag        Big Bag         99   Bag capacity ×2 / 가방 용량 ×2                                         가방 실루엣       2098430106
instantCraft  Instant Craft   49   No craft animation — see results right away / 제작 연출 없이 바로 결과   망치 + 번개       2100379946
tripleCraft   Triple Craft    99   Craft 3 at once (uses 15 ores) / 한 번에 3회 제작(광석 15개)            망치 ×3          2099816106
instantHatch  Instant Hatch   49   Skip hatch animations — hatch every 1s / 부화 연출 생략 · 1초마다 부화   알 + 번개        2098466052
(4개 다 판매 중 · API로 등록(2026-11-29) · 아이콘은 아직 없음)
```

## 5. 개발자 상품 (20)

```
키              대시보드 이름       ID            R$
luckyRoll5    ★ Lucky Roll x5      3722238324     49
luckyRoll15   ★ Lucky Roll x15     3722238413    149
superRoll5    ★ Super Roll x5      3722238507     99
superRoll15   ★ Super Roll x15     3722238589    249
strengthPotion  Power Potion       3722238698     19
damagePotion    Damage Potion      3722238762     19
luckPotion    ★ Luck Potion        3722238841     29
potionBundle  ★ Potion Bundle      3722238982    999
gymUnlock1      Gym 1 Unlock       3722239093     29
gymUnlock2      Gym 2 Unlock       3722239174     39   (49 → 39 — #51 API로 바꿈 · 2026-11-29)
gymUnlock3      Gym 3 Unlock       3722239239     49   (79 → 49 — #51)
gymUnlock4      Gym 4 Unlock       3722239675     69   (99 → 69 — #51)
gymUnlock5      Gym 5 Unlock       3722239721     79   (149 → 79 — #51)
gymUnlock6      Gym 6 Unlock       3722239888     99   (199 → 99 — #51)
gymUnlock7      Gym 7 Unlock       3722240101    129   (299 → 129 — #51)
gymUnlock8      Gym 8 Unlock       3722240268    149   (449 → 149 — #51)
gymUnlock9      Gym 9 Unlock       3737493857    199   (새로 — #51 API 등록)
gymUnlock10     Gym 10 Unlock      3737493860    249   (새로 — #51)
gymUnlock11     Gym 11 Unlock      3737493862    299   (새로 — #51)
gymUnlock12     Gym 12 Unlock      3737493864    449   (새로 — #51)
```

**운동기구 개편 A2(지시서 #42 — 2026-11-26 희준 결정 · `DESIGN.md` "운동기구 개편 A2")** — 선해금이 12종이 됐다.
- ✅ **새 개발자 상품 4개 등록 — #51 API(2026-11-29)**(설명 영어 = `Strings` `shop.gymUnlock.desc`의 {n}에 번호). ID는 `ShopConfig.GYM_UNLOCK_NEW_IDS`
  (규칙: nil이면 상품 표에 없어 "로벅스로 열기" 프롬프트 · 구매 · 지급이 없다 — 테스트가 가짜 ID 표로 잰다). Play에서 기구 9 ~ 12 프롬프트가 켜짐 확인.
- ✅ **기존 7개(gymUnlock2 ~ 8) 대시보드 가격 바꾸기 — #51 API**. 서버 시작 `[ShopPriceCheck]` 다름 0.
지급(지시서 #17): 롤 → `rollCredits` · 포션 → `potions` 보관함(번들은 종류마다 +99) · 선해금 → `gymUnlocks` 기록. 규칙은 `DESIGN.md` 9장 "구매 규칙 · 지급 · 사용".

✅ 게임 화면 영어 이름 = 대시보드 이름(39개 전부). #17에서 운동기구 선해금("Gym {n} Unlock"), #18 N1에서 나머지 3개
(x2 Rebirths · Triple Hatch · +3 Pet Slots — `a77fadb`)를 맞췄다. 한국어 이름은 그대로.

## 6. 아이콘

**임시 아이콘으로 등록했다(2026-10-30 사람).** 단색 원 + 글자. 나중에 정식 아이콘으로 바꾼다(디자인 담당 제작 목록에 올릴 것 — `docs/PENDING.md`).

## 7. API 도구 — 상품 더하기 · 가격 · 판매 여부 (지시서 #51)

대시보드를 손으로 만지지 않고 Open Cloud API로 맞춘다. 도구 `tools/roblox_products.py`(표준 라이브러리만) · 목록 `tools/products.json`
(상품마다 키 · 종류 표 · 영어 이름 · 영어 설명(Strings `shop.<키>` en) · 가격 · 판매 여부 · ID — 가격 원본은 여전히 ShopConfig, 손으로 맞춘다).
**상품을 더할 때**: products.json에 한 줄(id는 `null`) → `python -I tools/roblox_products.py`(비교만 — 바꿀 목록 출력,
`--plan-out 파일`로 저장) → 목록이 뜻한 것과 같으면 `--apply`(만들기 · 바꾸기 → 받은 ID를 products.json에 적음 → 다시 읽어 확인) → 받은 ID를 ShopConfig에 넣는다.
가격 바꾸기 · 판매 중지도 같다(products.json의 price · forSale만 고치고 비교 → `--apply`). `--only 키,키`로 일부만 적용한다.
- 같은 이름이 이미 있으면 새로 만들지 않고 그 ID를 쓴다(다시 돌려도 두 번 안 생긴다 — 비교에 ADOPT 줄). 이름이 같은 상품이 둘이면 멈춘다.
- 바꾸는 것은 가격 · 판매 여부뿐이다. 이름 · 설명 차이는 "참고"로만 보고하고 `--sync-text`를 줄 때만 바꾼다. 목록에 없는 대시보드 상품은 보고만 한다.
- 요청은 multipart/form-data(JSON 본문은 415) · `isManagedPricingEnabled = false`(정한 가격 그대로) · 아이콘은 안 보낸다(1월 UI 때).
- 429는 쉬고 다시 시도 · 401 · 403 · 415 등은 다시 시도하지 않고 멈춘다(권한 · 형식 문제 — 보고).
- **키는 환경 변수 `ROBLOX_API_KEY`에서만 읽는다**(헤더 `x-api-key`로만 보냄 · 파일 · 화면 · 로그에 쓰지 않는다 — 오류 출력은 가린다).
  권한: game-pass read · write, developer-product read · write · privo3 한 게임(universe 10692940070)으로 제한.
  ⚠️ **API 키는 60일 동안 안 쓰면 만료된다** — 3월 업데이트 때 만료돼 있으면 Creator Hub에서 다시 만들어 환경 변수를 바꾼다(권한 · 게임 제한은 위와 같게).
- **1월 아이콘도 이 도구로 올릴 수 있다** — 만들기 · 바꾸기 요청에 `imageFile`(파일, 5 MB 이하)을 넣으면 된다(게임패스 바꾸기는 `file`도 받는다 — 공식 문서).
  지금 도구는 아이콘을 보내지 않는다. 1월에 products.json에 아이콘 경로 칸을 더하고 multipart에 파일 부분을 붙인다(그때 지시서).
- Roblox 텍스트 필터가 이름 · 설명을 가리면(`#`만 남음) 요청은 성공해도 글이 바뀌지 않는다 — 비교에 `[필터]` 줄 · `--sync-text` 다시 읽기 실패로 알린다(#52 blox2x).
  필터는 대시보드 글에만 걸린다(게임 안 Strings 문장은 그대로 보인다).
- universeId는 products.json에 있으면 그것, 없으면 placeId로 공개 API에서 찾는다(키를 보내지 않는다).
