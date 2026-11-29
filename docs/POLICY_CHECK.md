# 유료 랜덤 상품 정책 점검 (사람용 한 장)

처음 작성 2026-11-20 (지시서 #27 단계 2). 갱신 2026-11-24 (지시서 #28 — 칭호 · 펫 창 확률 보기) · 2026-11-28 (지시서 #48 — 새 경제 뒤 재점검 0절) · 2026-11-29 (#49 — 알 4 · #50 — Enhanced resource drops 판단 되돌림). 상품을 새로 만들거나 뽑기 · 행운 식을 바꾸면 **이 표에 한 줄을 더하고** 아래 "다시 볼 때의 순서"를 돈다.
테스트 원본은 `src/client/Tests/PaidRandomPolicyTests.client.lua`(점검표 한 칸 = 검사 한 묶음). 상품 목록 · 가격 원본은 `Shared/Config/ShopConfig`.

## 0. 새 경제 뒤 재점검 (2026-11-28 — 지시서 #48 2부)

다시 읽은 공식 페이지(2026-11-28 · 모두 갱신 날짜 표시 없음): paid-random-items · ui/text-filtering · production/promotion/content-ratings ·
monetization/developer-products · PolicyService 참조. 1절 R1 ~ R4는 그대로다. 새로 적어 둘 문장(원문 짧게):
- 반올림: "round to four or more decimal places lower than the decimal place with the first non-zero number" + 안내문
  "Probabilities are rounded; total of displayed individual probabilities may not equal 100%." — 아니면 보이는 합이 **정확히 100%**
- 확률 수정 아이템 예: "Luck boosts" · "Pity systems" · **"Enhanced resource drops"** · "Rate-up scrolls" — 구매 전에 숫자로 설명 · 켜진 동안 갱신
- 간접 구매: 로벅스로 산 것(열쇠 · 다시 굴리기 표 등)으로 랜덤을 굴리면 "disclose the odds … before they spend"
- 글 거르기: 직접 통제하지 않는 글을 다른 사람에게 보이면 TextService(FilterStringAsync → GetNonChatStringForBroadcastAsync). 안 하면 게임이 내려간다

```
점검                               결과
1 구매 전 모든 결과 · 합 100       아우라 · 칭호 · 펫: 통과(RollOdds 최대 나머지 — 보이는 합 정확히 100)
                                  대장간 제작(간접 — 큰 가방 · 즉시 · 트리플 제작이 로벅스): 고침 — 줄마다 따로 반올림해 보이는 합이 칸 수마다
                                  99.95 · 100.07 · 100.00 · 100.10 · 100.02 · 100.05%였다 → 표 전체를 한 자릿수로 맞춰 정확히 100(EconomyV2Logic.formatPctList)
2 0%로 보이는 값                  0이 아닌 확률은 0%로 보이지 않는다(가장 작은 값이 유효 숫자 2자리 · 테스트). 진짜 0(그 칸 수에서 나올 수 없는
                                  등급 — 0칸 신화 · 전설 · 1 ~ 3칸 전설)은 "0%"로 보인다 → 숨길지 판단(PENDING "#48 남은 것")
3 행운 상품 숫자 · 켜진 동안 갱신   그대로 통과(2절 표 — #27 · #28)
4 제한 지역 숨김 = 코드             Play(TEST_PAID_RANDOM_RESTRICTED · min30): 로벅스 탭 17 → 11줄(숨김 행운 포션 · 포션 번들 · Triple Hatch ·
                                  x2 Pet Luck · x10 Aura Luck · x10 Title Luck — #37과 같음 · 새 패스 4개는 ID nil이라 누구에게도 없다)
                                  고침: 펫 창 로벅스 칸에 Triple Hatch가 "구매"로 보였다(창 줄은 paidRandom만 봤다 · 서버는 거부) → 로벅스 탭과 같은 숨김
5 재화를 로벅스로 파는 길           없음 — 상품 효과 종류 전부(ShopConfig): autoClick · hatchMulti · luckPass · petStorage · damageMult · petSlots · bloxMult ·
                                  gymPass · autoAdvance · strengthTier · rollCredit(아우라 뽑기 횟수 — 유료 랜덤 · 공개) · potion · potionBundle · gymUnlock.
                                  블럭스 · 코인 · 광석 · 토큰을 주는 효과가 없다(코드 보상 · 일일 보상은 무료)
6 사람이 쓴 글을 남에게             채팅 = Roblox 기본(자동 거름) · 코드 입력 = 본인만(서버가 표와 대조 · 남에게 안 보임) · 펫 이름 붙이기 없음 ·
                                  관리자 공지(#48 새로) = TextService로 거른 글만 · 거르기 실패면 안 보냄
7 그 밖                            거래 없음(IsPaidItemTradingAllowed 해당 없음) · 현금화 보상 없음 · 도박 없음 · 다른 게임 개발자 상품 판매 없음
                                  (2026-05-30부터 막힘 — 해당 없음)
~~남은 위험~~ → 판단(#50)          "Enhanced resource drops"와 자동 진행(199 R$)의 드롭 전부 줍기 — **해당 안 됨으로 판단(2026-11-29 희준 · #50)**.
                                  #49에서 제한 유저는 반경만 줍게 했다가(`f7eefe4`) 되돌렸다(`a33d017`). 이유:
                                  ① #49 Play에서 제한 유저 + 자동 진행이 드롭 96개 중 0개를 주웠다 — 산 사람이 오히려 손해를 본다
                                  ② 공식 예 "Enhanced resource drops"는 드롭 양 · 확률을 늘리는 것이다. 자동 진행은 누구나 걸어가면 주울 수 있는
                                     드롭을 대신 주울 뿐 양을 늘리지 않는다
                                  큰 가방은 한 런의 양(용량)을 늘리므로 제한 지역에서 **그대로 숨긴다**(RESTRICTED_RANDOM_PASSES).
                                  설명은 하나 — "목표층까지 진행 · 드롭을 전부 주워요"(구매 전 효과 설명 · 제한 지역도 같다).
                                  확인: OreDropServiceTests 네 경우(보유면 제한 · 비제한 둘 다 먼 드롭) · PaidRandomPolicyTests 설명 하나 ·
                                  Play(제한 · 자동 진행 · min10 45초 드롭 96 · 주움 93)
알 4(#49)                          코인 부화(무료 랜덤) — 구매 전 확률 4줄 합 정확히 100% · 0% 없음(펫 행운 패스 ×2 켠 확률도 — Egg4Tests).
                                  행운 상품 · Triple Hatch · 즉시 부화는 다른 알과 같은 경로(제한 지역 숨김 그대로)
```

확인한 방법: `ForgeServiceTests`(표 글자 합 · 0% 금지) · `PaidRandomPolicyTests`(창 로벅스 칸 숨김) · `RobuxShopTests` + Play 1번(위 4). 설문 답안 → `docs/LAUNCH_QUESTIONNAIRE.md`.

## 1. 공식 요구 (2026-11-20 다시 읽음)

원문: https://create.roblox.com/docs/production/monetization/paid-random-items (페이지에 갱신 날짜 표시 없음)

```
R1 대상      로벅스로 직접 · 간접(로벅스로 산 게임 화폐) 산 랜덤 결과. 예: 로벅스로 돌리는 룰렛 · 로벅스로 산 젬 · 뽑기권으로 돌리는 룰렛
             로벅스나 화폐를 쓰지 않는 행동 보상의 랜덤은 확률 공개 의무가 없다
R2 구매 전   "가능한 결과 전부와 실제 숫자 확률" · 확률은 % · 모든 최종 결과의 합이 정확히 100%
             결과가 많으면 구매 전에 누를 수 있는 Info · Details 팝업에 목록을 둬도 된다
R3 행운 상품  "다른 랜덤 결과의 확률을 바꾸는 유료 아이템도 구매 전에 설명" ·
             "그 아이템이 활성인 동안 바뀐 확률을 동적으로 갱신해 실제 확률을 보여야 한다"
R4 제한 유저  ArePaidRandomItemsRestricted가 true면 로벅스 · 로벅스로 산 화폐로 유료 랜덤 생성기와 상호작용할 수 없다.
             처리 5가지: 무료 획득 경로 · 정해진 순서 공개 · 결과별 확정 구매 · 숨김 · 오류 문구로 구매 막기
             (우리 선택 = 숨김 + 보유 효과 끄기 — 사람 결정 2026-10-25, `Server/Systems/PolicyGate`)
```

## 2. 상품 × 화면 점검표

판정: 통과 · 고침(#27) · 고침(#28) · 확인 못 함. "보이는 곳"의 창 이름은 화면 문구 그대로.

```
상품(종류)                     보이는 곳                 구매 전 표시                         활성 중 표시                       제한 유저
럭키 롤 5 · 15 (개발자 상품)    아우라 창 로벅스 탭만      고침 — 줄에 "행운 ×5: <전설> a% → b%"  고침 — 확률 보기 "럭키 롤": 카드 넷   통과 — 탭 · 줄 · 사용 버튼 없음 ·
 = 로벅스로 사는 뽑기(R1·R2)                              + 확률 보기로 결과 넷 전부 · 합 100   = 행운×5 실제 확률(서버와 같은 항)    서버 rollCredit restricted
슈퍼 롤 5 · 15 (개발자 상품)    아우라 창 로벅스 탭만      고침 — "행운 ×100: …" + 확률 보기     고침 — 확률 보기 "슈퍼 롤"            통과 — 위와 같음
10배 아우라 행운 (게임패스)     상점 로벅스 탭 · 아우라 창  고침(#28 후속) — 줄 "행운 ×10: …" 그대로  통과 — 아우라 카드 확률에 ×10 ·       통과 — 줄 · 버튼 · 단계 ·
                                                        + 아우라 창 확률 보기: 카드 넷 전부    가지면 "더하면" 단계 건너뜀           "확률 보기" 버튼 숨김 · 효과 1
                                                        보통 → ×10 패스 더하면 → 럭키 → 슈퍼
                                                        (합 100) · 상점 줄 "확률 보기"로 연다
10배 칭호 행운 (게임패스)       상점 로벅스 탭 · 칭호 창    고침(#28) — 줄 "행운 ×10: …" 그대로 +  통과 — 칭호 표 확률에 ×10 ·          통과 — 줄 · 버튼 · 토글 ·
                                                        칭호 창 확률 보기: 6줄 전부 지금 ↔     가지면 토글 숨김(이미 "지금"에 든다)   "확률 보기" 버튼 숨김 · 효과 1
                                                        더하면(합 100) · 상점 줄 "확률 보기"로 연다
2배 펫 행운 (게임패스)          상점 로벅스 탭 · 펫 창      고침(#28) — 줄 "행운 ×2: …" 그대로 +   통과 — 알 확률 줄에 ×2 ·              통과 — 줄 · 토글 ·
                                                        펫 창 확률 보기: 고른 알 4종 전부 지금  가지면 토글 숨김                      "확률 보기" 버튼 숨김 · 효과 1
                                                        ↔ 더하면(합 100) · 상점 줄 "확률 보기"
행운 포션 (개발자 상품)         상점 로벅스 탭(포션 묶음)   통과 — "15분 동안 칭호 · 아우라 · 펫   통과 — 켠 동안 세 창 확률 ×2 ·         통과 — 줄 숨김 · 켜기 거부
                                                        행운 ×2"                              끝나면(부스트 사라짐) 돌아온다         (PotionRequestService) · 효과 1
포션 번들 (개발자 상품)         상점 로벅스 탭              통과 — "각 99개"(행운 포션 포함 —     행운 포션과 같다                       통과 — 줄 숨김(paidRandom)
                                                        행운 포션 줄의 설명이 효과)
뽑기 창 셋(블럭스 뽑기)          칭호 · 아우라 · 펫 창       통과 — 결과 전부 · % · 합 100(RollOdds) — 블럭스는 로벅스로 팔지 않는다(DESIGN 9장 P1)
리미티드 펫                     일일 보상 7일째             해당 없음 — 어느 알 확률표에도 없다(뽑기가 아니다 — PetConfig validate · 테스트)
```

확인한 방법: 순수 로직 · 창 실물 테스트(`PaidRandomPolicyTests` 40(#27 21 + #28 19) · `RobuxShopTests` · `WindowProductTests` · `AuraWindowTests` ·
`TitleWindowTests` · `PetWindowTests` · `PolicyGateTests`) + Studio 화면(Mock 프리셋 floor9 · 가짜 영수증 럭키 · 슈퍼 롤 5 ·
가짜 제한 판정 `TEST_PAID_RANDOM_RESTRICTED` — en · ko 캡처, 아래 7절). 폰 틀 705×338 en · ko: 확률 보기 글자 · 카드 확률 넘침 0 · 11px.
#28: 같은 테스트 6 · 7절 + Studio 화면(floor9 · `TEST_GAMEPASSES { titleLuck10x, petLuck2x }` · `TEST_PAID_RANDOM_RESTRICTED` — en · ko 캡처).
폰 틀 705×338 en · ko: 칭호 · 펫 토글 두 상태 · 상점 "확률 보기" 버튼 · 줄 이름 넘침 0 · 11px 이상(토글 칭호 205×15 · 펫 217×14px).

### 새 경제(지시서 #30 · #31 사람 결정 · #35 코드 · #37부터 유일한 경제) — 제한 지역에서 숨길 상품

#35 코드 목록(원본 `EconomyV2Config.RESTRICTED_RANDOM_PASSES` — 제한 유저에게: 로벅스 탭 줄 없음 · 구매 요청 restricted ·
보유해도 효과 없음): bigBag(큰 가방) · instantCraft(즉시 제작) · tripleCraft(트리플 제작) · instantHatch(즉시 부화) · hatch3x(Triple Hatch).
행운 상품(paidRandom)은 기존 경로 그대로. 새 패스 4개는 #51(2026-11-29)에 등록됐다 — 제한 아님은 로벅스 탭에 4줄이 보이고,
제한 흉내(TEST_PAID_RANDOM_RESTRICTED)에서는 4개 · Triple Hatch · 행운 상품이 빠졌다(Play 확인 — 남은 줄: 계단 · 포션 2 · 게임패스 8).
제작 · 교환 · 부화(코인)는 제한 유저에게도 보인다(무료 랜덤). 테스트 `PetV2Tests` · `RobuxShopTests` · `PaidRandomPolicyTests`.
#37 Play(2026-11-25 · floor9 · `TEST_PAID_RANDOM_RESTRICTED`): 로벅스 탭 17줄 → 11줄 — 숨김 Luck Potion · Potion Bundle · Triple Hatch ·
x2 Pet Luck · x10 Aura Luck · x10 Title Luck. 펫 창 3마리 부화 버튼은 보이되 눌리지 않는다. x2 Rebirths는 #37에서 지워 어느 쪽에도 없다

원본 `DESIGN.md` "16. 경제 재설계 > 제한 지역". 상품을 만드는 지시서에서 위 표에 한 줄씩 옮긴다(가격 · ID는 미정 — PENDING N2).
```
숨김(랜덤의 재료나 횟수를 로벅스로 늘린다)
  큰 가방 (게임패스 · 새)        광석(제작 재료)을 한 런에 더 많이 가져온다 → 확률 제작 횟수가 로벅스로 는다
  제작 연출 생략 (새)           연출 없이 바로 결과 · 자동 제작이 서버 최소 간격마다 → 같은 시간에 확률 제작을 더 굴린다(#31 — #30 "빠른 제작")
  트리플 제작 (새)              한 번에 3회(광석 15개) → 확률 제작 횟수 ×3
  부화 연출 생략 (새)           부화 연출 없이 바로 결과 → 같은 시간에 펫 뽑기를 더 굴린다(#31 — #30 "빠른 부화")
  트리플 부화 (기존 Triple Hatch 재사용)  한 번에 3개 → 펫 뽑기 횟수 ×3
  행운 상품 전부(기존)          위 표 그대로 — 새 경제에서도 숨긴다. 로벅스 행운은 제작 확률에 적용하지 않는다(DESIGN 16장)
판다(S14 기준 — 일반 성장 상품)
  힘 배수 계단 · 2배 데미지 · 2배 블럭스 · 자동 진행 · 자동 클리커
  ⚠️ 자동 진행은 드롭을 전부 자동으로 줍는다(가방 상한은 그대로) — 광석이 느는 효과가 있다. 사람 결정은 "판다"(지시서 #30).
     S14와 같은 종류의 위험(버는 속도)이라 4절 S14와 함께 다시 본다
게임 자체는 그대로
  제작 · 펫 뽑기는 플레이로 얻은 재화(광석 · 코인)만 쓴다 → 무료 랜덤. 블럭스 · 코인 · 광석 · 토큰은 로벅스로 팔지 않는다(CLAUDE.md 금지 사항)
```

## 3. 고친 곳 (지시서 #27 — 화면 · Strings만. 판정 로직 · 확률 값은 그대로)

- 아우라 창 **"확률 보기"** 버튼(안내 줄 오른쪽 — 원래 "행운 ×N 적용" 자리): 누를 때마다 보통 → 럭키 롤 → 슈퍼 롤 → 보통.
  카드 넷의 확률 칸이 그 롤의 실제 확률로 바뀐다(행운 = 업그레이드 × 행운 패스 × 행운 포션 × 롤 배수 — 서버 `AuraService`
  `rollProductMult`와 같은 항). 제한 유저는 버튼 대신 원래 행운 글자(상품이 없으니 보통만).
- 행운 상품 줄(상점 로벅스 탭 · 아우라 창 로벅스 탭 · 칭호 창 상품 버튼 상태 줄)이 **배수를 숫자로 먼저** 보인다:
  `행운 ×5: 오로라 1.0% → 5.0%`(럭키 롤 — 팩 1 · 실물 캡처) (Strings `shop.oddsChange`). 전에는 배수 없이 `오로라 1.0% → 5.0%`만 있었다.
- Strings 새 키 4개: `shop.oddsChange` · `aura.odds.normal` · `aura.odds.lucky` · `aura.odds.super`(en · ko).
- Studio 전용 가짜 제한 판정 `TEST_PAID_RANDOM_RESTRICTED`(Bootstrap — 커밋 값 nil · `PolicyGateTests`가 잰다) — 제한 유저 화면을 띄워 보는 용도.

### 고친 곳 (지시서 #28 — 화면 · Strings만. 판정 로직 · 확률 값은 그대로)

- 칭호 창(맨 윗줄 왼쪽) · 펫 창(안내 줄 오른쪽)의 원래 "행운 ×N 적용" 자리가 **"확률 보기" 토글**이 된다: 지금 ↔ 그 뽑기의 행운 패스를 더하면.
  표의 확률 칸 전부(칭호 6줄 · 고른 알 4종)가 그 행운의 실제 확률로 바뀐다(합 100). 행운 = 그 창의 지금 행운(업그레이드 × 가진 패스 ×
  켜진 포션) × 패스 배수 — 서버 `RollService.computeLuck`의 `luckPassMult` 자리(패스는 뽑기마다 하나라 안 가졌을 때 그 자리는 1). 공용 로직
  `UI/Logic/OddsPreviewLogic`. 이미 가졌거나 제한 유저면 토글 대신 원래 행운 글자(가진 것은 "지금"에 이미 들어 있다).
- 상점 로벅스 탭 칭호 · 펫 행운 패스 줄(안 가짐)에 둘째 버튼 **"확률 보기"** — 누르면 그 창을 "더하면"으로 연다. 줄 설명(배수 + 가장 귀한 것)은 그대로.
  (#28 후속: 아우라 패스 줄에도 있다 — 아래.)
- Strings 새 키 3개: `odds.preview.now` · `odds.preview.pass` · `shop.oddsLink`(en · ko).

### 고친 곳 (#28 후속 — 사람 판단 ① ②를 Claude가 정함 · 화면 · Strings만)

- 아우라 창 확률 보기에 **"×10 패스를 더하면"** 단계: 보통 → 더하면 → 럭키 → 슈퍼 → 보통. x10 Aura Luck을 안 가졌고 제한 유저가 아닐 때만
  (가졌으면 건너뛴다 — "보통"에 이미 들어 있다). 카드 넷 전부가 산 뒤 확률(합 100) — 칭호 · 펫과 같은 `OddsPreviewLogic.luck`.
- 상점 로벅스 탭 10배 아우라 행운 줄(안 가짐)에도 "확률 보기" → 아우라 창을 더하면으로 연다(`AuraWindow.showOdds` — 로벅스 탭은 닫는다).
- 토글 글자 세 창 공통 꼴: en "With x10 Pass (Luck x20)" · ko "×10 패스를 더하면 (행운 ×20)"(`odds.preview.pass` + 패스 이름 `odds.passName`).
  지금 · 보통 · 럭키 · 슈퍼 글자도 같은 꼴("Odds Now (Luck x2)" · "럭키 롤 확률 (행운 ×10)"). 행운 배수는 뒤 0을 지운다(`OddsPreviewLogic.luckNum` —
  20 · 2.5 · 1.25 · 100. Formatter는 그대로).

## 4. 남은 위험 · 사람이 볼 것

- **S14 — 2배 블럭스(게임패스)가 블럭스를 "유료 화폐"로 만드는가.** 2026-11-20 다시 확인: 공식 페이지(위 URL)는 "로벅스로 산 게임 화폐"만
  말하고, 버는 속도를 올리는 상품은 **언급이 없다**. 판정은 그대로 "위험 기록 · 판다"(#16 사람 결정). 같은 주제의 로블록스 공지
  https://devforum.roblox.com/t/clarifying-requirements-for-paid-random-items/4654622 가 검색에 걸렸지만 이 세션에서는 본문을 읽지 못했다
  → **사람이 읽고** 2배 블럭스 · 뽑기에 대한 서술이 있는지 본다. 있으면 판매 중단 · 제한 지역 숨김 확대 · 그대로 중 하나를 정한다.
  2026-11-24(#28): 다시 확인하지 않았다 — S14 판정 · 공지 미확인 상태 그대로(공식 페이지도 2026-11-20 읽은 것 기준).
- ~~행운 패스의 구매 전 설명은 "배수 + 가장 귀한 것 하나"다~~ → 해소. 칭호 · 펫(#28) · 아우라(#28 후속) 모두 창 확률 보기로 결과 전부의 전후 확률.
- 아우라 창 로벅스 탭을 보는 동안에는 카드가 숨는다 — 결과 전부는 팩 탭을 한 번 눌러야 보인다(확률 보기 버튼은 탭 화면에도 남는다).
- 확률 0.0% 칸: 행운이 크면 낮은 등급이 실제로 0이 되거나 표시 자릿수 아래로 내려간다(슈퍼 롤 팩 1 = 오로라 100.0%). 합은 100.0%다.
- 게시 서버에서 PolicyService 응답이 실제로 오는지는 Studio로 볼 수 없다 — 비공개 테스트 서버 로그 `[PolicyGate] … 제한=… (정책 응답=true)`.

## 5. 다시 볼 때의 순서 (출시 전 · 상품을 새로 만들 때)

1. 위 공식 URL을 다시 읽고 1절 R1 ~ R4가 바뀌었는지 본다(날짜를 고쳐 적는다)
2. 새 상품이면 `ShopConfig`에 `paidRandom`을 맞게 단다(행운 · 롤 충전 · 행운이 든 묶음 = true — `ShopConfig.validate`가 잰다)
3. 2절 표에 한 줄을 더한다: 보이는 곳 · 구매 전 표시 · 활성 중 표시 · 제한 유저
4. `PaidRandomPolicyTests`에 그 줄의 검사를 더한다 → 플래그 끈 Play로 개수 · 통과 확인
5. 화면은 Mock 프리셋 + `TEST_RECEIPTS` · `TEST_GAMEPASSES` · `TEST_PAID_RANDOM_RESTRICTED`로 띄워 en · ko 캡처(실제 구매 창은 누르지 않는다)

## 6. 관련 원본

`Server/Systems/PolicyGate`(제한 판정) · `Shared/ShopEffectsLogic`(행운 항 — 제한이면 1) · `Shared/RollOdds`(확률 · 합 100) ·
`UI/Logic/RobuxShopLogic`(상품 줄 · 숨김 · 행운 패스 줄 확률 보기) · `UI/Logic/AuraWindowLogic`(확률 보기) · `UI/Logic/OddsPreviewLogic`(칭호 · 펫 확률 보기) · `DESIGN.md` 6장 "유료 랜덤 아이템 정책" · 9장 S13 · S14

## 7. 캡처 (HANDOFF — 세션 기록, 커밋 안 됨)

`HANDOFF/screens-2026-11-20/` p27_aura_normal_en · p27_aura_lucky_en · p27_aura_super_en · p27_aura_robux_en · p27_aura_lucky_ko ·
p27_aura_robux_ko · p27_aura_restricted_en · p27_shop_robux_restricted_en
`HANDOFF/screens-2026-11-24/` 28-ko-shop-link · 28-ko-title-pass · 28-ko-title-now · 28-ko-pet-pass · 28-ko-pet-now · 28-en-shop-link ·
28-en-title-pass · 28-en-pet-pass · 28-en-title-owned · 28-en-pet-owned · 28-ko-title-restricted · 28-ko-pet-restricted ·
28b-en-aura-pass · 28b-ko-aura-pass(#28 후속)
