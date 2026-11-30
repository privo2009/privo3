# 개발 로드맵

문서 갱신: 2026-11-30 (지시서 #54 — 계정 요건 = 게시 수수료) · 2026-11-29 (지시서 #53 — x2 Blox 설명 · 고리 오류 줄 · 테스트 5134 그대로) · 2026-11-29 (지시서 #52 — 상품 설명 · 개수 테스트 설정에서 셈 · 테스트 5134 그대로 · #51 사람 작업 완료) · 2026-11-29 (지시서 #50 — 제한 지역 자동 진행 줍기 되돌림 · 테스트 5134)

## 원칙
- 아래에서 위로 쌓는다. BigNum이 흔들리면 전부 무너진다
- 각 단계마다 검증하고 커밋한다
- 한 단계가 끝나기 전에 다음으로 넘어가지 않는다

---

## 지금 위치 · 시험 뒤 할 일 (2026-11-26 지시서 #41 · #42 — 시험 전 마지막)

```
지금 위치   코드 기반 끝 — 새 경제(#37) · 리모트 보안 · 데이터 안전(#38) · UI 키트 · 미리보기(#39) · 6개 언어(#40) · 마무리(#41) ·
            이름 번역 규칙 · 정수 표시 · 운동기구 A2(#42) · 자동 플레이 봇 · 이동 검사 · 리뷰 · 유형별 측정(#43 — 시험 기간 혼자)
            · 걷기 시뮬(#45) · 배율 0.5(#46 · #47 확정) · 소프트 셧다운 · 정책 재점검 · 설문 초안 · 저사양 모드 · 관리 도구(#48) · 알 4(#49) · 제한 지역 줍기 되돌림(#50)
            · 상품 API 도구 · 새 8개 등록 · 가격 7개 · x2 Rebirths 판매 중지(#51 — tools/roblox_products.py) · 상품 설명 38개 · 개수 테스트 설정에서 셈(#52 · #53)
            테스트 5134 / 0 failed(서버 89행 3523 · 클라 49행 1611 — 아래 "테스트 현황") · 시각 요소(모델 · UI 그림 · 맵)는 아직 임시 도형
점검 도구   모델 · UI를 갈아 끼운 뒤 · 2월 테스트 전: Bootstrap TEST_AUTOPLAY = "fresh" · "min30" · "hour2" · "pre_rebirth"(CLAUDE.md "자동 플레이 봇")
주의(#44)   시뮬 25층 126분은 층마다 진행 벽까지 걷기를 안 센다 — 넣으면 190분(TUNING 14). 2월에 실제 25층 시간을 잰다
다시 시작   HANDOFF 가장 최근 날짜 파일의 "시험 뒤 다시 시작하는 법" 한 쪽부터(세션 기록) · 남은 일 원본은 docs/PENDING.md
```

시험 뒤 순서:
```
1  사람 작업(시험 끝나면 바로)
   - ✅ 대시보드에 새 게임패스 4개 등록(Big Bag 99 · Instant Craft 49(#44) · Triple Craft 99 · Instant Hatch 49 R$) — #51 API(2026-11-29)
   - ✅ x2 Rebirths(2054058093) 판매 중지 — #51 API(2026-11-29)
   - Studio 설정 2개: 아바타 R15 고정 · Workspace.PlayerCharacterDestroyBehavior 켜짐 확인
   - ✅ 계정 요건 결정(2026-11-30 희준) — 게시 수수료 1,000 로벅스(1월 말, 90일 뒤 환불 · 출시 체크리스트 31) · 12/20 마감 없앰
   - ✅ 운동기구 선택지 — A2로 결정(2026-11-26 희준 · 지시서 #42에서 구현)
   - ✅ 대시보드 운동기구 선해금 새 개발자 상품 4개 등록(Gym 9 ~ 12 Unlock · 199 · 249 · 299 · 449 R$) — #51 API · ShopConfig.GYM_UNLOCK_NEW_IDS
     · ✅ 기존 7개(gymUnlock2 ~ 8) 대시보드 가격 바꾸기(39 · 49 · 69 · 79 · 99 · 129 · 149) — #51 API · [ShopPriceCheck] 다름 0
2  12/18부터     Astra 모델링 — docs/ASSET_ORDER.md(곡괭이 → 광석 → 제작 연출 → … 우선순위 차례)
3  1월           UI 템플릿 방식(스킨 1벌 → 미리보기 관문 — docs/UI.md "UI 키트") · 시각 요소 넣기 · 번역 GPT 교차 검토(LOCALIZATION 6절)
4  1월 말        출시 준비 — 계정 요건 · 심사 · 게임 이름 · 설명 번역 · 상품 번역(출시 체크리스트 31 · 34 · 35)
                 · 4개 언어 이름 번역 · 화면 확인(UI · 이름 확정 뒤 한 번에 — #42 이름 번역 규칙 · docs/LOCALIZATION.md)
5  2월           플레이 테스트 1주 — 확인 목록 한 곳: docs/PENDING.md "2월 플레이 테스트 확인 목록"
6  2월 말        출시(출시 체크리스트 D)
```

---

## 테스트 현황

**테스트 개수는 여기에만 적는다.** Phase 절에는 어떤 파일이 생겼는지만 쓰고
개수는 쓰지 않는다 — 두 군데 적으면 반드시 어긋난다.

전부 Studio에서 Rojo 연결 후 Play 하면 서버 시작 시 자동 실행된다.

| 파일 | 개수 | 대상 |
|---|---:|---|
| `Tests/BigNumTests.server.lua` | 96 | BigNum 사칙연산·비교·직렬화·정밀도·비율 변환 |
| `Tests/FormatterTests.server.lua` | 38 | 숫자 표기 (접미사, 자릿수) · 정수 표시 formatCount(1 · 15 · 0 · number · 1000 이상 · 음수 · 반올림 — #42) · 1 미만 값 0.50 · 0.00 · −0.25(#46) |
| `Tests/TestGateTests.server.lua` | 6 | 테스트 · 리포트 게이트(#27 T3) — Studio 주입 true 실행 · false 몸통 0번 · 주입 없음 = IsStudio · 이 Play는 Studio · boolean 아님 거부 · 끝 표시 목록에 있음 |
| `Tests/TestRunLogicTests.server.lua` | 18 | 테스트 끝 표시(#26) — 요약 줄 읽기 · 끝 줄 꼴(읽기 코드 필터에 걸림 · 행으로 안 읽힘) · 모으기(다시 읽어도 한 번 · 목록 밖 · 빠짐 · 두 번 찍힘) · 기대 목록(Tests로 끝나는 Script · LocalScript) · 실물 서버 목록 · 상한 |
| `Tests/ConfigTests.server.lua` | 103 | 모든 Config의 validate + 스모크 · 파생 함수(getSlots · getStorage · getUnlockedPacks) · TitleConfig validate 거부 5종 · 블럭스 상품 금지(P1) · AuraConfig m = 사다리 × 비율 · G4 · 단조 거부(#11) · PetConfig m · 비용 100/100K/100M · 해금 · 실효 증가분 · totalMult(nil 구멍) · 강화 4단계 · validate 거부 · Attribute 직렬화(#12) · 레벨 L1 경계(1 · 2 · 3 · 4 · 2^k ± 가수 1 ulp · 10^2000대) · 진행률 0 이상 1 미만 · L2 상한(레벨 48) · 환생 뒤 0(#13) · ShopConfig 검사(가격 · 키 · 계단 순증가 · blox 거부 · 행운 표시 = 효과 · 같은 ID — #16) · 대시보드 ID 39 등록 · ID 표 섞임 · 0 거부 · ownedHigher R1 · R2 · rollCreditLuck(#17) · 1번 패드 덮어쓰기 = Config · 2번부터 식 · 사본 · validate 거부 3종(#24 P1) · #49 알 4는 25층(기대만) |
| `Tests/BlockShuffleTests.server.lua` | 3 | 파괴 순서 결정론적 셔플 |
| `Tests/WarpConfigTests.server.lua` | 31 | 워프 비용 곡선(지수·단조)·순수성·거부 사유 3종 |
| `Tests/AttackConfigTests.server.lua` | 29 | 펀치 속도·판정 반경 파생·경계(이하) |
| `Data/SchemaTests.server.lua` | 62 | 프로필 스키마 검증 · v5(지운 4필드 · 장착/보유 상한 = 게임패스 최대 · selectedPack 범위 · LIMITS = Config) · v6(upgrades.moveSpeed 없음 · 7키 — #13) · v7(purchases · potions · rollCredits · gymUnlocks · boosts remainingSec — #16) · v8(daily {streak, lastClaimDay} · redeemedCodes · onboarding — 템플릿 · 통과 · 거부 — #20) · v9(cosmetics.reduceMotion · sfxEnabled — 템플릿 · 통과 · 거부 — #25) · v10 버전 줄(#32 — 개수 그대로) |
| `Data/MigrationsTests.server.lua` | 68 | schemaVersion 마이그레이션·멱등성·v4 lifeBlox · v5 삭제 4필드(값 보존 · 방어 · 멱등) · v5 → v6 moveSpeed 삭제(값 보존 · 방어 · 멱등 — #13) · v6 → v7(boosts expiresAt → remainingSec · 새 표 · 멱등 — #16) · v7 → v8(freePotionDay 삭제 · v7 값 그대로 · 플레이한 프로필 끝남 · 범위 밖 0 · 덮지 않음 · 멱등 — #20) · v8 → v9(reduceMotion false · sfxEnabled true · 기존 설정 · v8 값 그대로 · 덮지 않음 · bool 아님 기본값 · cosmetics 없음 무해 · 멱등 · v9 검증 통과 — #25) · CURRENT 10 · v8→v9 결과가 최신까지(#32 — 버전 줄 4개 고침 · 개수 그대로) |
| `Systems/CurrencyServiceTests.server.lua` | 61 | 재화 단일 게이트·롤백·rebirths·lifeBlox(이번 생애 누적) · 결과가 음수인 변경 거부 · 정상 흐름 그대로(#39) |
| `Systems/BlockServiceTests.server.lua` | 51 | 배치·데미지 오버플로우·클리어 |
| `Systems/ChallengeServiceTests.server.lua` | 85 | 타이머·보상 갱신·진입점 거부·source 식별·블럭스 획득 배수 한 함수(payableReward)·view nextReward · 앞 항이 없어도 뒤 항이 곱해진다(#12) |
| `Systems/ClickServiceTests.server.lua` | 47 | 입력 위생·초당 상한 윈도우·통지 억제·자동 경로 |
| `Systems/PadServiceTests.server.lua` | 36 | 패드 배치·해금 경계·디바운스·세팅/클램프 |
| `Systems/SpeedServiceTests.server.lua` | 21 | 요청값 클램프·입력 위생·환생 하향·최대치 상승 불변 |
| `Systems/SpeedRequestServiceTests.server.lua` | 32 | 요청 빈도 상한·폐기·로그 억제·응답 payload |
| `Systems/RebirthServiceTests.server.lua` | 71 | 거부 시 부작용 0·순서·누적·부분 실패·패드 되돌리기(11단계) ※ |
| `Systems/WarpServiceTests.server.lua` | 84 | 거부 시 차감 0·차감이 런 시작보다 먼저·부분 실패 3종·W1 런 중 거부·W2 차감→이동→시작 순서·캐릭터 없음 거부·이동 실패에도 런 시작 ※ |
| `Systems/AttackServiceTests.server.lua` | 92 | 반경 밖 미호출·이중 계산 방지·경계(float32 이웃)·방향 독립·데미지 업그레이드 한 번만 곱함·플레이어별 펀치 주기(틱 · 몰아치기 없음) · 앞 항이 없어도 뒤 항이 곱해진다(#12) · 결과 코드 8개(move_suspect — #43 이동 검사) |
| `Tests/UiThemeTests.server.lua` | 72 | 색 역할 8종 존재·밝은/기본/어두운 3단계·Color3 타입 · 희귀도 6단계(역할 hex 재사용 금지 · 서로 다름 · 채도 증가 · 밝기 비감소) |
| `Tests/AssetRegistryTests.server.lua` | 125 | 24종 등록·source/scaleType/placeholderRole 검증·resolve() 도착·미도착 판정 ※ |
| `Tests/AssetImageTests.server.lua` | 16 | 미도착→Frame·도착→ImageLabel·SliceCenter·UIStroke 3px |
| `Tests/TextScaleTests.server.lua` | 16 | 글자 5단계 존재·heightFraction·maxTextSize 값 일치 ※ |
| `Tests/ScreenControllerTests.client.lua` | 29 | ScreenGui 3층·지연 생성·Window 단일 오픈·Overlay 다중·배경 흐리게·오류 케이스·closeAll이 자기 인스턴스에만 닿음 |
| `Tests/StoreTests.client.lua` | 30 | 초기값·구독/해지·setSource 교체·BigNum 형태 유지·싱글톤 API 존재 · 누수 없음(싱글톤에 쓰지 않음) |
| `Tests/PanelTests.client.lua` | 19 | 크기 2종 규격·제목/X버튼/여백의 화면 기준 환산 일치(root-상대 Scale 보정) |
| `Tests/ButtonTests.client.lua` | 37 | 색 6종 생성·크기 2종·비활성 gray 전환·미도착/도착 눌림 처리 ※ |
| `Tests/ValuePanelTests.client.lua` | 15 | 8자/4자 폭 AspectRatio·TextScaled·MaxTextSize·잘림 방지 |
| `Tests/LayoutTests.client.lua` | 22 | 구역 비율·중앙 금지 판정 경계·getBounds AnchorPoint 보정 |
| `Tests/BloxDisplayTests.client.lua` | 13 | 중앙 금지 미침범·Store 구독 반영·8자 잘림 방지 |
| `Tests/ChallengeInfoTests.client.lua` | 17 | 상단 정보 15% 안·타이머 특대 단계·active=false 레이아웃 유지 |
| `Tests/MenuRailTests.client.lua` | 59 | 6개 생성·좌측 레일 폭·세로 합계·BloxDisplay 비침범·AspectRatio·라벨 2~4자·격자 열 수 구성값 ※ |
| `Tests/HudVisibilityTests.client.lua` | 31 | PlayerGui 부착·Visible·Enabled·AbsoluteSize·10프레임 지속 관찰 ※ · **방식 변경(#26):** root가 없으면 네 검사를 건너뛰지 않고 실패로 센다 |
| `Tests/HudLayoutTests.client.lua` | 47 | **방식 변경(#26):** 첫 PlayerState를 받은 뒤(상한 20초 — 넘으면 실패 1) · 뷰포트 게이트 뒤 실물 HudGui — 크기 0(진행 0% 채움 예외) · 인셋/뷰포트 경계 침범(위 · 아래 · 왼 · 오른 넷) · 형제 겹침 · 칸 안 자식 · 컴포넌트 간 겹침 · 터치 조작부 겹침은 **요소 · 쌍마다 판정하고 종류마다 check 하나**(틀린 요소 이름은 detail — 예전엔 요소마다 세어 512 / 522로 흔들렸다) · MenuRail 격자 배치(행은 MenuRail.Items에서) · PowerBlock · 구좌 · 자동 도구 예산 · 글자 하한 · 구좌 가격이 칸 안 · 표기 통일 ※ |
| `Tests/PowerBlockTests.client.lua` | 50 | 세 행 Y 범위·하단 띠·8자/4자 규격·진행률 경계·Store 구독 반영·다른 인스턴스 미유출 · 레벨 바 L1(2^k → 레벨 k · 그 레벨 안 위치 · LevelConfig 그대로 — #13) |
| `Tests/ShopSlotsTests.client.lua` | 36 | 상점 4구좌 배치·ShopConfig 원본 참조·가격 표기 2꼴 |
| `Tests/AutoToolsTests.client.lua` | 29 | 자동 도구 아이콘 배치 · 미보유 잠김 · 꺼짐 비교는 보유 Store(#16) · 자동 진행 HitArea 있음(#18 AA11 — 옛 "없음" 검사를 바꿨다) |
| `Systems/ArenaServiceTests.server.lua` | 99 | 스폰 좌표·경계 높이·스테이지 수에 따른 경계 확장·출입구 개방·어깨 벽·바닥 파생과 파트 상한 분할(층 수 흔들기)·전 층 바닥 위 · #46 바닥 장마다 8줄 → 한 줄(장 수가 배율에 따라 바뀐다) · M2 이동 시간은 위 끝(≤ 4 · 5초 + 1) |
| `Systems/CashoutPadServiceTests.server.lua` | 50 | 발판 좌표·측면 오프셋·디바운스·런당 1회·플레이어별 격리·source 경로·층 불일치 무시·UiTheme 색 · 근처 확인(멀면 cashout 0 · 런 없으면 묻지 않음 — #23 N1) |
| `Tests/SuccessRateReportTests.server.lua` | 157 | 확률 시뮬레이터 식 — 펀치 간격·속도 미곱·반경 밖 지연·런 중 클릭·걷기 시간·진행 규칙 2종·모델 범위·seed 결정성·워프 비교(판단·워프 런)·문턱 구간 비교(구간 수·순서·합산·seed 재현)·운동기구 훈련·공허 구매자·업그레이드 S5(가장 싼 것부터 · 예산 = getLeftover · 최대 레벨 건너뜀)·TEMP 후보 교체 되돌림 · 칭호 S7(자동 롤 기준 · 지출 · 장착 · 배수 한 번씩 · 후보 권한) · S5' 1차 4종 · 아우라 A4(20% · 가장 높은 팩 · 장착 · m 클릭 · 1펀치 한 번씩 · 후보 G4) · 펫 E11(15% · 슬롯 먼저 · 가장 높은 알 · 크래프팅 연쇄 · 실효 증가분 순 장착 · 가득 차면 약한 것 놓아주기 · 클릭 힘 한 번 · 데미지 없음 · 후보 되돌림) · S5' 3종(L3) · 걷기 L1 · L2 · 배수 세 자리 공개 함수 · rebirth 공개 · 관측 고리가 결과를 안 바꿈 · StandardPathReport cliffRatio · boundaries · TARGETS · metrics(#13) · #45 걷기 · 로비(거리 = 배치 · 같은 seed 넣고 뺀 차 = 거리 ÷ 속도 · 진행 · 수령 따로 · 옛 경제 · 자동 진행은 안 걷는다 · 로비 런마다 · 옛 경제에 없음 · 오류 없이 끝) |
| `Tests/EconomyV2Tests.server.lua` | 50 | 새 경제(#30 · #37부터 유일한 경제) — validate · 곡괭이 15종 · 교환 비용 · 별 · 강화 · 광석 구간 · 정수 게이지 · 확률표 합 100 · 칸 단조 · 전설 상한 · ??? 5칸만 · 최고 칸 조합 · 제작 · 교환 · 별 · 강화 · 배수 곱 · 가방 바꿔 줍기 · 환생 v2 비용 · b^n · 나머지 · 운동기구 해금 · RebirthService v2 경로(가짜 deps) |
| `Tests/EconomyV2DecisionTests.server.lua` | 21 | 새 경제 #31 결정(deps) — 제작 · 부화 연출 + 스킵(무료 · 연출 생략 · 트리플 · 자동 회수) · 대장간 여는 조건(층 · 환생 수 — Claude 제안) · 상위 광석 드롭 기대값 · 확률 드롭 평균 · 강화 블럭스 변형 nil · 임시 이름 25(en · ko · 뒤 Pickaxe / 곡괭이 · 겹침 없음) · x2 Rebirths(빠진 상품 · 효과 1 · 구매 not_available · 끄면 그대로) · 분석 rebirth v2 · 환생 v2 결과 비용 |
| `Tests/EconomyV2SaveTests.server.lua` | 28 | 새 경제 저장 v10(#32) — Schema 상한 = Config · 기본값(시작 곡괭이 보유 · 장착) · v9 → v10 이주(기본 · 기존 값 · 멱등 · 꼴 틀림만 기본) · 검증 거부 · InventoryService 관문(광석 · 토큰 · 장비 종류별 · 장착 · 대장간 — 실패면 그대로 · 사유 · 사본 읽기) · 코인 = CurrencyService 재화 |
| `Tests/EquipmentServiceTests.server.lua` | 29 | 장비 서버(#34) — 장착(없음 · 같은 것 다시 · 대장간 닫혀도 장착) · 강화(비용 등급 × 단계 · 낮은 광석부터 · 부족 · +10 · 없는 곡괭이) · 별(여벌 · 1개 남김 · 누적 26 · 5성) · 요청(가짜 deps · 연타) · 데미지 배수 일치(게임 multFromSave = 시뮬 equippedMult · AttackService.punchDamageFactor) · 펀치 데미지 업그레이드 빠짐 · 가방 넘침 · 용량 즉시 · 손 모델(붙음 · 등급 색 · 묶음 · 하나만 · 지움) · 플래그 꺼짐 |
| `Tests/OnboardingTipsTests.server.lua` | 28 | 새 경제 안내 · 에셋 자리(#36) — 조건 · 순서(blox → coins) · 한 번만 · 가방 · 환생 · 대장간 · 장착 · 알 · 지난 것 글 없이 · 안내 끔 · floor9 꼴 접속 · 서비스(한 틱에 하나 · 동기화 · 연타) · 건너뛰기 = 안내 끔(새 경제만) · 저장(tips · tipsOff · 버전 10) · 문장 · HUD 칸 · 자리 89칸 · contentId · 틀 · 불러오기(성공 · 빈 · 실패 · 전부 nil) · 손 모델 틀 · 휘두르기 자리 · 플래그 꺼짐 · #49 자리 목록 알 4(기대 — PetConfig에서 센다) |
| `Tests/PetV2Tests.server.lua` | 18 | 새 경제 펫(#35 — 가짜 deps) — 코인 부화 · 부족 · 간격(무료 · 즉시 부화) · 트리플 3마리 · 코인 3배 · 꺼짐 블럭스 · 자동 부화(반복 · 기다림 · 멈춤 · 알 번호) · 새 패스 4개(ID nil 줄 없음 · 가격 · 설정 ID · 가짜 소유 효과) · 제한 지역 목록 · R6 Right Arm · 플래그 꺼짐 |
| `Tests/ForgeServiceTests.server.lua` | 33 | 대장간 서버(#33 — 가짜 deps · Schema.new 데이터에 InventoryService 순수 함수) — 점수 표 · 층 → 토큰 등급 · 자동 채우기 · 확률 표시 합 · 0% 금지 · 꼴 · 제작 거부(닫힘 · 모양 · 광석) · 난수 주입 결과 · 토큰 · 간격(무료 · 생략 ID 자리 · 트리플) · 자동 제작 반복 · 멈춤 · 교환(부족 · 차감 · 일반 · ??? · 닫힘) · 지급 원자성 · 요청 연타 · 플래그 꺼짐 init 없음 · 표 글자 합 정확히 100%(#48 정책 재점검) |
| `Tests/OreDropServiceTests.server.lua` | 26 | 새 경제 드롭 · 줍기(#32 — 가짜 deps) — 반경(수평) · 가방 자리 · 바꿔 줍기 · 바닥에 남기 · 자동 진행 전부 · 높은 광석부터 · 층 이동 시 드롭 사라짐 · 수령 → 인벤토리 · 실패 · 이탈 → 비움 · 코인 유지 · 대장간 8층 영구(환생 뒤) · 첫 광석 안내 한 번 · ChallengeService 고리(순서 · 던져도 런 그대로) · #49 · #50 자동 진행 줍기 네 경우(제한 · 비제한 × 보유 · 미보유 — #50: 보유면 둘 다 전부) |
| `Systems/GymServiceTests.server.lua` | 53 | 운동기구 조건·배수·가격 순증가·해금 경계·공허 훈련 구역(로벅스 전용·맨 끝·가장 비쌈·가장 셈·ShopConfig 가격)·스폰 구역 안·게이트 앞·패드와 안 겹침·발판 판정·배수 결정 · getShopKey · 선해금 가격 = ShopConfig(#16) · A2(#42 — 12기구 표 · 환생별 열린 수 · 등록 1 ~ 8 / ID nil 9 ~ 12 · 가격표 · ID 들어오면 줄 · 미등록 구매 거부 · 3줄 × 5열 · 모델 자리) |
| `Tests/CashoutPadViewTests.server.lua` | 23 | 런 상태 → 발판 켜짐(클리어 + 같은 층)·꺼짐(미클리어·다른 층·런 없음)·켜진 발판 1개·역할 키 |
| `Tests/AdvanceWallViewTests.server.lua` | 97 | 런 상태 → 벽 모습(숨김·닫힘·열림)·크기 파생·층별 위치·잘못된 stage·LevelConfig 깊이 소스 등록 |
| `Tests/AdvanceWallServiceTests.server.lua` | 29 | 트리거 스펙(최종층 없음·중심·크기)·층 대조·런 없음·디바운스 창·플레이어 격리 · 근처 확인(멀면 advance 0 · 층 불일치면 묻지 않음 — #23 N1) |
| `Tests/AdvanceWallRendererTests.client.lua` | 62 | 상태별 충돌·투명·색(닫힘·열림·최종층·숨김)·create 계약(Anchored·CanTouch=false) |
| `Tests/EntranceGateServiceTests.server.lua` | 28 | 런 없음→1층 startRun·런 있음 무동작·서 있기 반복·디바운스 공유·플레이어 격리·스펙 파생(지면·블록 바깥면 앞) · 근처 확인(멀면 startRun 0 · 런 있으면 묻지 않음 — #23 N1) |
| `Tests/RunDeathServiceTests.server.lua` | 9 | 런 있음 abandon 1회·런 없음 0회·같은 죽음 두 번 차단·리스폰 뒤 새 죽음 |
| `Systems/PlayerStateServiceTests.server.lua` | 82 | 상태 스냅샷 형태 · 직렬화 왕복 · 같음 비교 · 로드 시 1회 · 빈도 상한 · sync 모음(로드 전 요청 포함) · 리스폰 · 퇴장 · 업그레이드 레벨 8키 · 칭호 요약 · 아우라 요약 · 펫 요약(보유 · 단계 · 장착 · 파생 슬롯 · 숨기기 · JSON 왕복) · 상점 요약(보유 게임패스 · 제한 · 부스트 BOOST_RESYNC_SEC 허용 · 자동 클리커 · JSON 왕복 — #16) · 보관함 · 롤 · 선해금 요약 · 비교 · notify(#17) · 설정 요약(템플릿 값 · 비교 · 옛 프로필 기본값 · JSON 왕복 — #25) |
| `Tests/PlayerStateClientTests.client.lua` | 49 | payload 형태 판정 · Store 반영 · 틀린 payload 통째로 버림 · 업그레이드 표(키 · 음수 · 복사) · 칭호 · 아우라 · 펫 요약(형태 · 깊은 복사) · 상점 요약(형태 · 받은 시각 · 깊은 복사 — #16) · 보관함 · 롤 · 선해금 수신(옛 payload · 이상한 값 · 통지 — #17) · 일일 보상 · 안내 수신(onboarding을 daily보다 먼저 · 옛 payload 기본값 — #20) · 설정 수신(값 · 옛 payload · 이상한 값 기본값 — #25) |
| `Tests/CoreScreensTests.client.lua` | 56 | 런 안내 · 로딩 판정, 3D 안내 내용(서버 · Config 원본), 화면 규칙(Offset 0 · 금지 구역 밖 · 층 순서 · 역할 색), 패드 표시 역할 3종 · 역할별 높이 · 다음 해금 크기 · 벽 표시 서버 nextReward |
| `Systems/RebirthRequestServiceTests.server.lua` | 12 | 환생 요청 거부 경로(블럭스 부족 · 빈도 상한 · 부분 실패) · 성공 결과 형태 |
| `Tests/RebirthWindowTests.client.lua` | 41 | 표시 값(서버와 같은 함수) · 사유 문구 · 확인 단계 없이는 요청 안 나감 · 잠김 · 창 규격 · 버튼 그림 ZIndex · 남는 것에 업그레이드 · 상점 안내 · 상점으로 · 자동이 꺼지면 auto_active 문구 지움(#18) |
| `Tests/RebirthV2WindowTests.client.lua` | 15 | 새 경제 환생 창(#30 — economyV2 인자) — 다음 비용 · 잠김 · ×b^n 전후 · 사유 문구 · 초기화 첫 줄 · 새 키 7 · 확인 두 번 · 성공 문구 · 끔이면 지금 창 |
| `Tests/EconomyV2ShopTests.client.lua` | 3 | 새 경제 상점(#31 G14 · #37) — x2 Rebirths 줄 없음(가져도) · 클라 임시 이름 25 |
| `Tests/EquipmentClientTests.client.lua` | 17 | 장비 클라(#34) — 15칸 등급순 · 배수 · 장착 · 실루엣 · 강화 미리보기(낮은 광석부터 · 부족 · 최대) · 별 미리보기(여벌 · 1개 남김 · 최대) · 창(테두리 · 이름 등급 색 · 버튼 상태 · 사유) · AutoLocalize · FONT · 상태 · HUD 장비 버튼 · 상점 줄(펀치 데미지 빠짐) |
| `Tests/OnboardingTipsClientTests.client.lua` | 17 | 새 경제 안내 클라(#36) — 줄(글 없는 것 · 차례 · 같은 것 · 모르는 키) · 강조 · 보인 시간만 · 알겠어요 · 띠(기존 안내 뒤) · 꺼짐 그대로 · 4단계 문장 · 상태 · HUD 코인 · 가방 칸 · 레일 칸 자리 · 그림 자리 · 드롭 · 대장간 틀 · 부화 그림 |
| `Tests/PetV2ClientTests.client.lua` | 9 | 새 경제 펫 클라(#35) — 펫 창 로직(코인 · 사유 · 트리플 3배 · 제한 끔) · 펫 창(코인 문구 · 자동 부화 토글) · 부화 연출(스킵 5초 · 닫힘) · 로벅스 탭(제한 켜고 끔 · 새 패스 ID nil) · 상태 |
| `Tests/ForgeClientTests.client.lua` | 21 | 대장간 클라(#33) — 칸 넣기 · 빼기 · 가진 수 · 게이지 · 받을 토큰 · 자동 채우기 · 확률 줄 0% 금지 · 교환 줄 · ??? 잠김 · 창(게이지 · 확률표 · 등급 색 · 결과 스킵 5초 · 자동 목록 · 교환소 탭 · AutoLocalize · FONT) · HUD 대장간 버튼 · 로비 대장간 프롬프트 · 플래그 꺼짐 |
| `Tests/EconomyV2ClientTests.client.lua` | 16 | 새 경제 클라 표시(#32) — 상태(kind별) · 드롭 표시(풀링 · 물리 없음 · 재질 색 · 줍기 날아감 · 층 이동 지움) · 코인 이펙트(상한 · 풀 · Scale만) · HUD(Strings · AutoLocalize false · UiTheme.FONT · 자리) · 새 키 5 |
| `Tests/TouchSafeLayoutTests.client.lua` | 13 | 폰 실측 사각형으로 겹침 판정(구좌 · 자동 도구 겹침, 힘 블록 안 겹침) · 점프 버튼 위로 올림 양(간격 포함) · 올릴 필요 없으면 0 · Scale 환산 |
| `Systems/WarpRequestServiceTests.server.lua` | 12 | 워프 요청 payload 위생(invalid_stage) · 서버 거부 사유 그대로(W1 · 블럭스 부족) · 성공 결과 형태 · 빈도 상한 · 결과 매번 송신 |
| `Tests/WarpWindowTests.client.lua` | 41 | 표시 값(WarpConfig.cost 원본) · 잠김(블럭스 부족 · W1 런 중) · 사유 문구 · 확인 단계 · 쪽 넘김 · 창 규격 · 행 색 3단계 · 자동 중 auto_active 잠김이 먼저(런 사이 · 런 중 — #18 AA9) |
| `Tests/UpgradeConfigTests.server.lua` | 57 | 노출 7종(칭호 #10 · 아우라 행운 #11 · 펫 슬롯 · 펫 행운 #12 · 이동 속도 삭제 L3 #13) · 비노출 없음 · 펫 슬롯 최대 1레벨 · 스키마 7키 · 효과 선형(S1) · 펀치 속도 증가량 유도 · 최대 레벨 = 상한(S2) · 최대 속도는 레벨로만(L2 · L3 — moveSpeed 구매 invalid · 되살리면 validate 거부) · 비용 단조 증가 · canBuy 사유 3종 · validate 거부 |
| `Systems/UpgradeServiceTests.server.lua` | 34 | 구매 거부 경로(잘못된 항목 · 최대 레벨 · 블럭스 부족 · 프로필 없음) 부작용 0 · 차감 → 레벨 → 통지 순서 · 부분 실패 · 저장값 읽기 · 환생 경로가 업그레이드를 안 건드림 · moveSpeed 요청 거부(L3 — #13) · 환생이 2배 환생 배수를 읽기만(#16) |
| `Systems/UpgradeRequestServiceTests.server.lua` | 13 | 구매 요청 payload 위생 · 서버 거부 사유 그대로 · 성공 결과 형태 · 빈도 상한(중복 요청) · 퇴장 정리 |
| `Data/TestPresetGateTests.server.lua` | 47 | 테스트 프리셋 — 이름 = 뽑기 도구 시점 목록 · 6종 스키마 검증 · 값 = 프리셋 · id가 Config에 있다 · 장착 ≤ 슬롯 · Studio가 아니면 무시 + ERROR · 없는 이름 무시 · 켜지면 새 스토어 .Mock만(실제 스토어 호출 0) · ProfileStore Mock 실물 왕복(UserMockStore에만) · 커밋된 TEST_PRESET = nil(#13) · 일일 보상 시드(커밋 nil · Mock 템플릿 daily) · 첫 접속 안내 fresh만(#20) · #38 새 경제 필드(곡괭이 id · 장착 보유 · 광석 칸 · 대장간 fresh 닫힘 · 열린 뒤 계속(#45) · 시간 순 환생) · #44 pre_rebirth(프리셋 7개 · 블럭스만 다음 환생 비용 이상 · 나머지 hour1 그대로 · lifeBlox 같은 만큼) |
| `Tests/UpgradeShopTests.client.lua` | 45 | 상점 표시 값(UpgradeConfig 원본) · 잠김(MAX · 블럭스 부족) · 사유 문구 · 요청 한 번만(결과 대기 · 시간 뒤 풀림 · 잠긴 줄) · 로벅스 자리 숨김 · 창 규격 · 행운 줄 문구(#11) · 8줄 스크롤 목록 · 줄 높이 유지 · 펫 슬롯 · 펫 행운 문구(#12) · 7줄(이동 속도 삭제 · '최대 속도 도달' 없음 — #13) · RobuxSlot 삭제 · 처음 탭 업그레이드(#16) |
| `Tests/FeedbackTests.client.lua` | 46 | 클릭 팝업 증가분 · 문구 · 진행, HUD 환생 배수(서버와 같은 함수), 환생 안내(×이전 → ×이후 · 알림층 · 상단 띠 안), 운동기구 3D 표시 역할 · 문구, 패드 · 기구 본체 색 · 필요 환생 수 정수 · 기구 모델 얹기(#42) |
| `Systems/LogFoldTests.server.lua` | 12 | 첫 줄은 찍는다 · 창 안 반복은 접는다 · 창 뒤 'N번 더' 요약 + 새 줄 · 키(플레이어 · 사유)별 · ChallengeService 판정은 그대로 · #44 걷다 나는 거부 3종 print · 이상은 warn(rejectLevel) |
| `Systems/RollLogicTests.server.lua` | 26 | 순차 판정 — 높은 등급 우선 · p 경계 · 행운 · p ≥ 1 확정 · 폴백(난수 안 씀) · 합 > 1 · 깨진 입력 · 분포 · seed 결정성 · 표본 |
| `Systems/RollServiceTests.server.lua` | 28 | 행운 체인 G14 · 행운 업그레이드 1 + 증가량 × 레벨(G13) · 롤 상품은 아우라만 · 깨진 배수 · RNG 주입 · 복구 · seed · 결과 코드 · 앞 항이 없어도 뒤 항이 곱해진다(#12) |
| `Systems/TitleServiceTests.server.lua` | 52 | 거부 경로 부작용 0 · 잔액 미리 보기 · 차감 → 롤 순서 · 신규 / 중복 · 자동 장착 · 저장 1회 · 롤 시계(수동 · 자동 공용) · 자동 루프 틱 · 장착 · 토글 · 행운 전달 · 요약 · 배수 힘 · 블럭스 한 번씩 |
| `Systems/TitleRequestServiceTests.server.lua` | 19 | payload 위생 · 빈도 상한 · 사유 코드 그대로 · 응답 필드 전부 · 자동 롤 알림 모양 |
| `Tests/TitleWindowTests.client.lua` | 62 | 칭호 창 값(Config · 서버 원본 · 행운 반영 확률) · 보유 / 장착 / 잠김 · 사유 문구 · 결과 문구 · 토스트 판정 · 요청 한 번만 · 롤 간격 잠금 · 토글 두 채널 · 희귀도 색 · 토스트 큐(3개 · 순서 · 오래된 것부터) · 토스트 자리 |
| `Tests/RollOddsTests.server.lua` | 21 | 실제 등장 확률 분포(합 1 · 손계산 · p ≥ 1 · 폴백 · 순수) · 표시 % 합 100(최대 나머지 · 1/50000 비영 · 반올림 경계) · 행운 문구 |
| `Systems/AuraServiceTests.server.lua` | 46 | 거부 부작용 0(잠긴 · 월드 밖 · 잔액 · 시계 · 잘못된 팩) · 차감 → 판정 · 신규 / 중복 · 더 높은 m 자동 장착 · 저장 1회 · 장착 · 팩 선택 · 행운 전달 · 요약 · m 힘 · 1펀치 한 번씩 · 럭키 · 슈퍼 롤 쓰기(비용 없음 · 횟수 −1 · 행운 ×5 · ×100 · 제한 · none_owned · 잠긴 팩 · 시계 — #17) |
| `Systems/AuraRequestServiceTests.server.lua` | 29 | payload 위생 · 빈도 상한 · 사유 그대로 · 응답 필드 전부 · 설정 화이트리스트(키 · 타입 · 빈도 · 프로필 없음) · rollCredit payload · 전달 · 사유(#17) · 허용 키 넷 · reduceMotion · sfxEnabled 저장 · bool 아님 거부(#25) |
| `Tests/AuraWindowTests.client.lua` | 45 | 카드 값(m · 실제 확률 합 100 · 행운) · 희귀도 매핑 · 보유 / 장착 · 팩 탭 · 잠김 사유 · 결과 판정(모달 · 런 중 토스트) · 요청 한 번만 · 롤 시계 잠금 · 칭호 버튼 · 사유 표 +2(none_owned · restricted — #17) |
| `Tests/BlockingQueueTests.client.lua` | 14 | 차단층 큐(한 번에 하나 · 닫으면 다음 · 우선순위 · 가로채지 않음 · 순서) · 결과 모달 표시 · 차단층 |
| `Tests/SettingsWindowTests.client.lua` | 20 | 설정 토글(반대 값 1건 · 두 채널 · 거부 문구) · 파티클 방출량(등급 · 숨기기 · 내 것은 보임 · 전체 상한) · 둘째 항목 펫 숨기기(#12) · 셋째 · 넷째 항목 연출 줄이기 · 효과음(기본값 · 반대 값 · Store 반영 · 줄 겹침 없음) · 폰 틀 705×338 넘침 0 · 11px(#25) · 다섯째 저사양 모드(서버 요청 없음 · #48) |
| `Systems/PetServiceTests.server.lua` | 84 | 부화 거부 부작용 0(잠긴 알 · 월드 밖 · 저장 공간 가득 · 잔액 · 경합 · 시계 · 잘못된 알) · 차감 → 판정 · uid 문자열 · 깨진 nextUid · 새 종만 저장 · 빈 슬롯 자동 장착 · 장착 ≤ 파생 슬롯 · 해제 · equipBest · 크래프팅(재료 순서 · 장착 자리 이어받기 · 부족 · 최대 · 연쇄) · 놓아주기 · 로드 정리 · E3 · 한 번만 · 데미지 없음 · 요약 · 프로필 크기 · 펫 게임패스(슬롯 · 저장 · 잘라내기는 소유 확인 뒤에만) · 3배 부화(거부 부작용 0 · 비용 3배 한 번 · 3마리 · 롤 시계 1회 — #16) |
| `Systems/PetRequestServiceTests.server.lua` | 28 | payload 위생(알 번호 · uid 숫자 문자열) · 빈도 상한 · 사유 그대로 · 응답 필드 전부 · 퇴장 정리 · 설정 hideOtherPets · hatch3(결과 1건에 3마리 · pets 목록 — #16) |
| `Tests/PetWindowTests.client.lua` | 63 | 알 탭 · 잠김 사유(해금 · 보관함 · 잔액) · 실제 확률 합 100 · 행운 · 희귀도 매핑 · 격자 · 슬롯 수 = 파생값 · 상세(크래프팅 가능 · 놓아주기 막힘) · 결과 판정(모달 · 토스트) · 요청 한 번만 · 놓아주기 확인 단계 · 추적 계획(내 펫 먼저 · 숨기기 · 파트 상한 · 자리 · 치는 모습) · #49 알 탭 넷 · 알 4 25층 해금 · 잠긴 안내 · 부화 버튼 |
| `Systems/GamepassServiceTests.server.lua` | 29 | 게임패스 소유 S1 — 조회 성공 · 실패 · RETRY_SEC 재시도 · 구매 완료 즉시 소유 · ID 0 조회 안 함 · 가짜 소유 Studio 전용(밖이면 무시 + ERROR) · 커밋된 TEST_GAMEPASSES = nil(#16) · G-OWN Studio 실제 소유 무시 · 실서버 그대로 · 구매 완료 반영 · 가짜 소유만(#17) |
| `Systems/PolicyGateTests.server.lua` | 12 | 유료 랜덤 아이템 제한 S13 — 확인 전 · 판정 실패 · 필드 없음은 제한 · false만 허용 · 퇴장(#16) · 가짜 제한 판정 TEST_PAID_RANDOM_RESTRICTED(nil · Studio true · false · Studio 밖 · boolean 아님 ERROR · 응답보다 먼저 · 커밋 값 nil — #27 +5) |
| `Systems/ProductServiceTests.server.lua` | 25 | 영수증 S2 · S3 — 같은 PurchaseId 두 번 지급 1회 · 프로필 미로드 · 저장 실패 NotProcessedYet · 지급 함수 없음 ERROR · 기록 상한 100 · ProfileStore Mock 실물 저장 확인(#16) · 분석 통지 onGranted 영수증당 1회(#23 A3) · 선해금 12 영수증 멱등(#42) |
| `Systems/PurchaseRequestServiceTests.server.lua` | 38 | 구매 요청 채널 — payload · 빈도 · 판정 순서(invalid_key · already_owned · restricted · not_registered · not_available) · 프롬프트 · 닫힘 결과 · 실물 게이트웨이 ID 0(#16) · 상위 보유 거부 ladder_owned_higher · auto_owned_higher · 선해금 already_unlocked(#17) · beta 개발자 상품 beta_disabled · 허용 목록 · 게임패스 판매 · studio · live 그대로(#23 E5) |
| `Systems/ProductGrantsTests.server.lua` | 27 | 개발자 상품 지급 16 — 포션 · 번들(반쪽 지급 없음) · 롤 · 선해금 · 표 없음 거부 · 등록 16 · 같은 영수증 지급 1회 · 알림(#17) · 가짜 영수증 TEST_RECEIPTS(Studio + Mock만 · 커밋 값 nil — #17 단계 6) · #38 상품 16종 전부 같은 영수증 두 번 = 지급 1회 · 프로필 없음 NotProcessedYet |
| `Systems/PotionRequestServiceTests.server.lua` | 12 | 포션 켜기 — payload · invalid · none_owned · 보관 −1 · 부스트 · 연장 · 제한 유저 행운 포션 · 부스트 실패 되돌림 · 빈도(#17) |
| `Systems/PlusPromptServiceTests.server.lua` | 8 | Roblox Plus(S16) — 꺼짐 · 커밋 플래그 false · 세션 한 번 · 구독자 제외 · 모르는 이유 · 새 세션 · 환생 알림(#17) |
| `Systems/AutoAdvanceServiceTests.server.lua` | 50 | 자동 진행 — 요청 위생 · 미보유 · 목표층(0 · 26 · 소수 · 문자열) · 런 중 · 캐릭터 · 시작 순서 · advance("auto") 한 번 · 이동은 advance 뒤 · 벽 트리거 이중 진행 없음 · 디바운스 · 목표층 수령 · 반복 간격 · 실패 · 수동 수령 · 중지(런 유지) · character_lost · 퇴장 · 단일 루프 · 구매 직후 · 마지막 층 · 안전층 경계 · 워프 · 환생 auto_active · PlayerState 요약(#18) · 안전층 여유 S15(Config 0.9 · 경계 층 D − 1펀치 · 실물 표 1층 내려감 — #20) |
| `Systems/ShopPriceCheckTests.server.lua` | 12 | 대시보드 가격 대조 — 일치 · 할인 전 값 일치 · 다름 · 판매 안 함 · 조회 실패 · 등록 상품만 · WARN만 · 고치지 않음 · 실제 표 39개(#17) |
| `Systems/ShopEffectsTests.server.lua` | 29 | 로벅스 효과 — 미보유 1 · 보유 정확한 배수 · 계단 최고만 · 공허 OR · 공허 × 계단 곱 · 결합 자리 한 번씩 · 2배 환생 얻는 수 · 행운 패스 · 포션 · 제한이면 1(#16) |
| `Systems/BoostServiceTests.server.lua` | 18 | 부스트 S7 — 감소 · 연장 · 만료 · 같은 종류 한 번만 · 오프라인 중 안 줄어듦(남은 초 저장) · 요약 순서 · 숨김(#16) |
| `Systems/AutoClickServiceTests.server.lua` | 20 | 자동 클리커 S8 — 초당 15 · 30 · 소수 이월 · 수동 무시 · 수동 상한 10 불변 · 미보유 not_owned · 보유가 사라지면 끔 · 세션 토글(#16) |
| `Tests/RobuxShopTests.client.lua` | 82 | 로벅스 상점 UI — 탭 전환 · 표시 값(ShopConfig) · 보유 / 준비 중 / 구매 가능 · 계단 지금 단계 · 행운 줄 확률 숫자 · 제한 숨김 · 요청 한 번만 · HUD 구좌 · 자동 클리커 잠김 · 부스트 표시 · 뽑기 창 행운 · 환생 창 2배 · 공허 표시 · 폰 705×338 틀(11px · 넘침 0)(#16) · R2 보유(상위) · HUD 계단 구좌 다음 단계 · 사유 문구 2(#17) · 포션 묶음(줄 · 켜기 한 번 · 제한 숨김) · openPotions · 창별 상품 줄 · 부스트 표시 누르기(#17) · 사유 문구 beta_disabled(#23 E5) |
| `Tests/WindowProductTests.client.lua` | 31 | 창별 상품 버튼 — 아우라 로벅스 탭 · 롤 사용 · 펫 로벅스 탭 · ×3 부화 · 칭호 10배 행운 버튼 · 운동기구 프롬프트 · 선해금 표시 · 폰 705×338 넘침 0 · 11px(#17) · 미등록 선해금 프롬프트 끔(#42) |
| `Tests/AutoAdvanceWindowTests.client.lua` | 28 | 자동 진행 UI — 창 값 = 서버 요약 · 목표층 범위 · 기본 = 안전층 · 버튼 색 · 글자(안전층 경계) · 요청 한 번만 · 켜지면 닫힘 · HUD 세 상태 · 상태 줄 · 사유 · 워프 · 환생 auto_active 문구 · 17키 en · ko · 폰 705×338(#18) |
| `Tests/LocaleTests.server.lua` | 39 | 다국어 표 · 고르기(#L1) — 모든 키에 en · 자리 표시 집합 = en · 없는 키 "?" + WARN · ko 없으면 en · 치환 · 언어 고르기(K2) · TEST_LOCALE 관문(Studio 전용) · Config id → 이름 키(K6) · 커밋된 TEST_LOCALE = nil · K11 신호 기다리기(바로 · 늦게 · 상한) · 서버가 LocaleReady를 세운다(#L2) |
| `Tests/LocaleLangTests.server.lua` | 37 | 유럽 4개 언어(#40) — 지원 언어 6 · Lang 파일 목록 · 언어 판별(es-mx · pt-pt · fr-ca · 대문자 · 밑줄 · 그 밖 en) · 고아 키 0 · 언어마다 모든 키 · 자리 표시 = en · 줄바꿈 = en · 없거나 빈 번역 → en · 메뉴 라벨 8자 · TEST_LOCALE de · Kick 안내문 · 이름 번역 규칙(#42 — 이름 키 빼고 모든 키 · 이름 키 Lang에 없음 · 꼴마다 키 · 이름은 영어 · 문장은 그 언어) |
| `Tests/LocaleClientTests.client.lua` | 27 | K10 우리 GUI 루트 전수 AutoLocalize = false(예외: Freecam · 플레이스 StarterGui 복사본) · K11 지금 언어 = TEST_LOCALE 또는 계정 언어 · 첫 언어는 서버 신호 뒤 · 신호 전 기억 없는 호출 0 · 토스트 setLimit · 알림층 폰 705×338 틀(런 안내 3 · 오류 · 로딩 · 환생 안내 · 가장 긴 칭호 · 아우라 · 펫 토스트 · 결과 모달 — 넘침 0 · 11px · 그 Play의 언어) · 토스트 폰 예외(2개 · 두 줄)(#L2) · 글자 전부 UiTheme.FONT · 힘 블록 환생 배수 라벨 폰 한 줄 · 값 · 힘 수치와 안 겹침(#17 F1 · F2) · K10 화면이 상한 15초 안에 섰다(#26 +1) · **방식 변경(#26):** K11 Studio 전용 2개는 Studio 밖이면 건너뜀 2개로 센다 · 모달 등장 연출은 자기 판만 끝낸다(#27 — finishAll 경합 · 개수 그대로) |
| `Systems/RewardServiceTests.server.lua` | 19 | 무료 보상 지급 R1 — 형식(포션 힘 · 데미지만 · bloxScaled · 펫) · bloxScaled 양(maxStage 0 · 9 · 25 · 상한) · 세 형식 지급 · 전부 아니면 0(틀린 항목 · 보관함 가득 · 블럭스 거부 · 프로필 없음) · PetService.grant(uid · 자동 장착 · 새 펫 저장 · 가득)(#20) |
| `Systems/DailyServiceTests.server.lua` | 35 | 일일 보상 D1 ~ D5 · T1 — UTC 일 번호 경계 · 판정(처음 · 연속 · 끊김 · 오늘 · 7일 뒤 · 깨진 값) · 받기 · 같은 날 두 번 · 7일째 리미티드 · 보관함 가득 거부 후 같은 날 성공 · 날이 바뀌면 1일 · 요청 채널 · 리미티드(알 표에 없음 · 크래프팅) · 보상표 · TEST_DAY_OFFSET 관문 · 커밋 nil · PlayerState daily(#20) |
| `Systems/CodeServiceTests.server.lua` | 19 | 코드 입력 C1 ~ C5 — 정리(공백 · 대소문자 · 빈 · 긴 · 문자열 아님) · 표 · 성공 기록 · 결과에 입력 글자 없음 · 이미 받음 · 만료 · 보관함 가득 · 틀린 5번/분 막힘 → 1분 뒤 풀림 · 창 밖 횟수 · 빈도(#20) |
| `Systems/OnboardingServiceTests.server.lua` | 27 | 첫 접속 안내 O1 ~ O5 — 단계마다 신호 · 분석 이벤트 1 ~ 5 · 확인 → 완료 보상 1회 · 순서가 어긋난 신호 버림 · 재접속 이어가기 · 클릭 수 세션 메모리 · 건너뛰기(보상 · 이벤트 없음) · 기존 프로필 끝남 · 요청 채널 · 설정 · 훅 · PlayerState onboarding(#20) |
| `Tests/DailyRewardWindowTests.client.lua` | 26 | 일일 보상 UI — 칸(서버 원본 · bloxScaled = 서버 식 · 리미티드 tier6) · 버튼 · 남은 시간 · 사유 · 자동 등장(안내 뒤 · 런 아님 · 그날 한 번) · 큐 순서 · 배지 · 요청 한 번만 · en · ko · 폰 705×338(#20) · 등장 연출은 자기 판만 끝낸다(#27 — finishAll 경합 · 개수 그대로) |
| `Tests/CodeWindowTests.client.lua` | 14 | 코드 입력 UI — 결과 문구(서버 결과 · Strings만) · 입력 글자를 되보이지 않음 · 보내면 비움 · 한 번만 · 결과 줄 빈칸 시작 · 설정 창 버튼 · en · ko · 폰 넘침 0 · 입력칸 위 45% 안(#20) |
| `Tests/PaidRandomPolicyTests.client.lua` | 51 | 유료 랜덤 상품 점검(#27 — docs/POLICY_CHECK.md) — 럭키 · 슈퍼 롤 줄(아우라 창에서만 · 배수 숫자 + a% → b%) · 확률 보기 결과 전부 · 합 100(팩 셋) · 패스 · 포션 함께 곱 · 모드 순환 · 제한 유저(줄 · 창 상품 · 사용 버튼 없음) · 행운 패스 줄 · 보유 후 창 확률 · 제한이면 효과 1 · 행운 포션 설명 · ×2 · 끝나면 복귀 · 칭호 표 합 100 · 번들 숨김 · 알 확률 합 100 · 리미티드 없음 · 창 확률 보기 버튼 실물 · 폰 틀 글자 · **#28 +19:** 칭호 · 펫 확률 보기(패스 키 · 볼 수 있음 · 더하면 = 산 뒤 확률(업그레이드 · 포션) · 결과 전부 · 합 100 · 가짐 · 제한이면 그대로 · 토글 글자) · 상점 행운 패스 줄 확률 보기(칭호 · 펫만 · 가지면 없음 · 창 상품 줄엔 없음) · 창 실물(토글 · 보유 · 제한 숨김 · showOdds) · 상점 줄 → 그 창 · 요청 0 · 폰 틀(토글 두 상태 · 상점 버튼) · **#28 후속 +9:** 아우라 더하면 단계 · 순서 · 보유 · 제한 숨김 · 산 뒤 확률 합 100 · 배수 꼴(20 · 2.5 · 1.25 · 100) · 공통 토글 글자 · 창 실물(showOdds) · 폰 틀 네 단계 · **#48 +1:** 제한 유저 창 로벅스 칸도 숨김 목록(Triple Hatch) 0줄 · **#49 +1:** 자동 진행 설명(#50: 일반 · 제한 같은 문장 하나) |
| `Tests/OnboardingBandTests.client.lua` | 28 | 첫 접속 안내 띠 — 단계 문구 · 숨김 · 건너뛰기 두 번 누름 · 확인 한 번만 · 창이 열리면 숨김 · 3D 대상 · 자리(중앙 금지 밖) · en · ko · 폰 1 ~ 5단계(#20) · 토스트와 자리 나누기(#26 +11 — 띠 아래 칸 자리 · 띠 보임 알림 · 내리기 · 되돌리기 · 폰 틀 띠와 겹침 0 · 가장 긴 토스트 문구 19개 넘침 0 · 11px) |
| `Tests/UiFxTests.client.lua` | 59 | UI 효과(#21) — 버튼 상태 전이 · 목표 Scale · 트윈 종류 · 잘림 상한 · 실물(가운데 기준 · 쉬면 원래 배치 · 터치 · 비활성 2종 · 격자 · 목록 · 다른 UIScale 래퍼 · 스크롤 안 · 파괴 정리 · 공용 진입점 · 직접 만든 HitArea 연결) · 빛 띠(키포인트 · Offset · 가시성 · 상한 · 색 · 덮개 ZIndex · 글씨 색 · 그라디언트 · 숨김 · 상한 · 프리셋 · 둥근 모서리 · 9-slice · 떼기 · 파괴 · HUD 구좌 · 상점 줄) · 커밋 값(ENABLED · 멈춤 nil) |
| `Tests/DataConfigTests.server.lua` | 31 | 데이터 환경(#23 E1 ~ E6) — DATA_ENV 커밋 값 beta · live만 · Studio면 언제나 studio · Studio 밖 beta · live · 잘못된 값 · 저장소 이름 3종 · Studio에서 beta · live 거부 · 시작 로그 줄 · beta 개발자 상품 거부 · 허용 목록(ShopConfig 개발자 상품) · 게임패스 판매 |
| `Tests/ProximityTests.server.lua` | 25 | 근처 확인(#23 N1) — 여유 식 = REACH + 최고 속도 × LAG · 프레임 드랍 근거(기준 fps 한 프레임 · 10fps) · 근처 · 멀리 · 경계 · 루트 없음 · 회전된 파트 · 캐릭터 없음 · 거부 수 · 실제 파트 크기(수령 발판 · 패드 · 얇은 트리거를 최고 속도로 지난 뒤) |
| `Tests/AnalyticsTests.server.lua` | 56 | 분석 래퍼(#23 A1 ~ A5) — 흐름표 11종 · 엔진 Enum 이름 · 흐름별 호출 1회 · 모아 보내기(합 · 마지막 잔액) · tick · 나갈 때 · 1e15 넘으면 blox_flow_large(log10 · 필드 · 10^2000) · 경계 · inf · NaN · 음수 거부 · 상한(창 · 플레이어별 · 버림 로그) · pcall 실패 무해 · Player 아님 건너뜀 · 도우미 4종 · 퍼널 · 처음 깬 층 중복 없음(firstClear) · 이벤트 이름 7개 · admin_action · reason admin silent(#48) |
| `Tests/FxTests.client.lua` | 78 | 화면 연출(#25 U1 ~ U7) — 구간 표본 · 사양 = Config · log10 보간(0 · 같은 값 · 줄어듦 · 10^2000 · 지수 경계) · 계획 · 스로틀 · 가운데 기준 · 크래프팅 순서(결과 · PlayerState 어느 쪽 먼저 · 거부 · 시간 초과) · 구동기(가짜 시계 · 끝값 · onDone · 교체 · finish · cancel · 연출 줄이기 · 멈춤값 · 정리) · UIScale 하나 규칙 · 튀기 가운데 기준 · 창 열기 · 닫기(닫는 중 다른 창 · 같은 창 다시 · 알림 순서 · 연출 없는 인스턴스) · 결과 모달(보통 · 영웅 이상 · 빛 띠 1회) · 빛 띠 1회 모드 · 연출 줄이기(버튼 · 빛 띠) · 블럭스 올라가기 · 레벨 · 환생 배수 튀기 · 크래프팅 연결 · UiFxTests 요약 줄을 본 뒤 시작(상한 30초 — 넘으면 실패 1, #26 +1) |
| `Tests/SfxTests.client.lua` | 19 | 효과음(#25 S1 ~ S3) — 키 12개 · 커밋 값 id 전부 nil · 판정(id 없음 · 끔 · 스로틀 · 모르는 키) · 희귀도 → 키(칭호 · 아우라 · 펫) · 런 상태 · 환생 · 구매 · 일일 보상 · 시도 기록 · 끔이면 시도 0 · 풀 |
| `Systems/RemoteGuardTests.server.lua` | 130 | 리모트 입구 공통 문(#38) — 모양 예산 10종 사유 · 연타 통(기본 0.15초 · ClickInput · SyncRequest · 1초 1000번) · 오류 격리 · 나가면 지움 · 목록(Remotes 23 = 붙은 리모트 · SyncRequest 2 — #48 AdminRequest) · 입구 21종 흔들기(#48 관리 도구 지급 · 공지)(RemoteFuzz — 정상 대조 · 통째 15종 · 필드 하나씩 · 연타 20번 · 오류 0) · 대장간 문 없이 1초 100번 · 클릭 count 위생 |
| `Systems/DupeTests.server.lua` | 16 | 복제 점검(#38 — 가짜 프로필 · 실물 서비스) — 수령 두 번 · 수령 뒤 포기 · 실패 뒤 수령 · 환생 중 수령 · 제작 · 교환 · 강화 · 별 연달아 · 대장간 · 장비 같은 시각 연타 · 끝 스키마 통과 |
| `Data/ProfileManagerTests.server.lua` | 18 | 데이터 안전(#38 — 가짜 저장소) — 저장소 없음 · 세션 잠금 실패 · 로딩 중 나감 · 버전 오류 · 손상 → 킥 키 · 세션 닫음 · 킥 문구 en · ko · 세션 끝 경고 구분 · 서버 종료 12명 저장 기다림 · 상한 · 프로필 크기(3시간 · 최악 vs 4,194,304) · 음수 재화 → 0 · 경고(#39) |
| `Tests/AnalyticsFunnelTests.server.lua` | 25 | 분석 #38 — 한도 · 온보딩 9단계 이름 · 지난 단계 계산(줄지 않는 값 · 차례) · 처음 온 사람 · 돌아온 사람 · 중복 없음 · 곡괭이 종 수 · 코인 경제(모아 보내기 · Sink · 자원 따로) · 나가면 지움 |
| `Tests/UiKitTests.client.lua` | 53 | UI 키트(#39) — 역할 이름(role · grade · rarity · text · 모르는 이름 오류) · 스킨 기본값 = #39 이전 숫자 · UiSkin 빈 표 · 덮기 · 되돌리기 · styleText · card · skinImage · tab · gauge · toastRow · oddsRow · currencyChip · modalPanel · dim · 틀 여백(0이면 이전 식 · 두께만큼 안으로 · Panel.create) · 미리보기 게이트(flagOn · 커밋 nil · STUDIO_FLAGS) · 창 전부 예시로 만들어짐 · 등급 5종 · AssetSlots UI 칸 · 긴 문장 |
| `Tests/AutoplayLogicTests.server.lua` | 49 | 자동 플레이 봇(#43 1부) — TEST_AUTOPLAY 커밋 값 nil · STUDIO_FLAGS · 켜는 판정(꺼짐 · Studio 아님 · 모르는 구간 · 글 아님 · 프리셋 다름 · 구간 3개) · 구간 프리셋 · 목표 층 실재 · 봇 자리 반경 안 · 실패 줄 반경 밖 · 클릭 ≤ 수동 상한 · 요청 간격 · 최소 런 ≥ 실패 주기 · 진행/수령 4 · 실패 섞기 2 · 환생 · 워프 3 · 음수 3 · 가방 2(넘친 채 그대로 통과 — #43 3부) · 수령 · 실패 · 런 끝 5 · 제작 5 · 루프 상한 · 모음 2 · 봇 줄 빼기 · #44 환생 검사 3(정상 0 · 블럭스 · 펫 / 배수 · 분석 · 기구) · pre_rebirth 구간 1 · 구간 4개 · #45 글자 단위 자르기(깨진 줄 없음) 1 · 로비 초/런 1 |
| `Tests/MovementGuardTests.server.lua` | 23 | 이동 검사(#43 2부) — 정상 걷기 · 높은 레벨 달리기 · 점프 · 낙하 · 복제 흔들림 통과 / 순간이동(HOLD 동안 믿지 않음) · 3배 속도(레벨 0 · 상한 60) · 위로 순간이동 걸림 · dt 0 / 게임 순간이동 유예(옛 자리 · 새 자리 섞임) · 유예 뒤 다시 잼 · 리스폰 기준점 · 공개 sample · isTrusted · 나간 플레이어 표 안 만듦(#43 3부) / 공격 move_suspect · 줍기 건너뜀 / 설정에서 읽음 2 · #46 복제 0.15초 늦음(속도 43 — #45 봇 오탐 재현) 통과 · 레벨 0 속도를 LevelConfig에서 |
| `Tests/ArenaScaleTests.server.lua` | 10 | 아레나 · 로비 배율(#46 1부) — 배율 범위 · 배율 1.0 = 옛 배치(legacyGap) · 지금 값 = layoutAt(ArenaConfig · 블록 · 반경 · 패드 · 기구 · 대장간 · 줍기 · 흩어짐) · 실제 좌표 · 봇 실패 줄 · 로비 물체 수 = 게임 · 배율마다(지금 · 0.4 ~ 0.7) 배치 관계(블록 · 입구 · 진행 벽 · 수령 발판 반경 밖 · 발판 · 벽 안 겹침 · 통로 · 로비 겹침 · 구역 · 게이트 · 통로 ±14) · 발판 반경 규칙(옛 1.0은 어겼다) · 걷는 길이가 배율을 따름 · 블록 ≥ 캐릭터 × 1.5 |
| `Tests/SoftShutdownTests.server.lua` | 15 | 소프트 셧다운(#48 1부 — 가짜 순간이동 · 저장) — 순서(화면 → 런 포기 → 저장 끝 → 대기실) · 예약 서버 · 빈 서버 · Studio는 순간이동 안 함 · 다시 시도(1초 · Flooded 15초 · 5번) · 끝까지 실패면 다시 접속 안내 · 저장 상한 넘김 · 겹쳐 부르기 busy · 대기실 → 새 서버(예약 아님) · 대기실 판정 · 재시작 예정 지연 · 서버 종료 저장 공유(alreadyEnded) · 문장 · 값 |
| `Tests/AdminServiceTests.server.lua` | 15 | 관리 도구(#48 4부 — 가짜 deps) — 관리자 판정(주인 · 그룹 주인 · 목록) · 커밋 목록 비어 있음 · 관리자 아님 4종 답 · 관문 0 · 관문 경유 순서(재화 · 광석 · 토큰 · 곡괭이 · 펫) · 사유 admin · 로그 · 이벤트 · 갱신 · 잘못된 값 16종 · 관문 거부 · 공지 거른 글만 · 거르기 실패 · 빈 · 긴 · 제어 문자 · 상태 읽기 · 곡괭이 회수 순수 · 분석 빠짐 |
| `Tests/ServerNoticeTests.client.lua` | 7 | 서버 전체 알림(#48) — updating · restart · announce 판정 · 모양 틀림 8종 · 초 · 글 자르기 · 대기실 도착(순간이동 데이터) · 업데이트 화면(전체 · 입력 막음 · 맨 위 · 글) · 순간이동 화면 ScreenGui |
| `Tests/LowEndModeTests.client.lua` | 12 | 저사양 모드(#48 3부) — 첫 값(기기 품질 1 ~ 3 · Automatic · nil) · 가짜 읽기 · 실제 값 범위 · new 알림 · 동시 파편 100/200 · 빌림 상한 · 파편 솎기 · 코인 3/6 · 드롭 20/전부 · 끄는 연출 · 줄기만 함 · 설정 줄 localOnly |
| `Tests/AdminWindowTests.client.lua` | 7 | 관리 창(#48 4부) — payload 빠진 필드 없음 · 편의 검사 6종 · 종류 돌리기 · 결과 글 · 창 보냄 · 실패 글 · Scale만 |
| `Tests/Egg4Tests.server.lua` | 11 | 알 4(#49) — 설정(배수 · 확률 모양 · 25층 · 500만 · 알 간 규칙 · validate) · 이름 en · ko · 해금(24 잠김 · 25 열림 · 층 모름 잠김 · 블럭스 0도 층이면) · 서버 부화(잠김 · 부족 · 차감 · 지급 · 사유) · 즉시 · 트리플 · 확률표 합 100% · 0% 없음(행운 ×1 · ×2) · 안내 egg4 · 에셋 자리 |
| **합계** | **5134** | 서버 89행 3523 · 클라 49행 1611 — 2026-11-29 #50 Play 2번 실측(#49와 같음)(Studio 플래그 전부 nil · 두 번 같음). 끝 표시 줄 `[TestRunDone]`은 행이 아니다 |

※ 여덟 행 다 **헬퍼 또는 루프가 check를 여러 번 부른다.** `RebirthServiceTests`는
7개 check를 묶은 `checkUntouched`를 3번 호출하고(정적 53), `WarpServiceTests`는
3개 check를 묶은 `checkRejectedCleanly`를 거부 케이스마다 부른다. `AssetRegistryTests`
(정적 78) · `ButtonTests`(정적 22, 실측 37) · `MenuRailTests`(정적 18)는
항목 목록(색 6종·아이콘 6개)을 순회하는 루프 안에 check가 여러 개 있고, `TextScaleTests`
(정적 4, 실측 16)는 5단계 루프, `HudVisibilityTests`(정적 6)는 화면 3종 루프
안에 check가 있다. `HudLayoutTests`(정적 카운트 없음 — 처음부터 실측만 기록)는
행을 순회하는 검사 4가 루프 안에 있다(#26부터 요소 · 쌍을 순회하는 검사 1 · 2 · 3 · 7 · 8 · 10은 종류마다 check 하나 —
요소 수에 따라 개수가 흔들리지 않는다). 정적 세기에는 루프/헬퍼 안의 check가 한 번만
잡히고 런타임에는 반복 횟수만큼 돈다 — 어긋나는 것이 **정상**이다. 이 여덟 행은
실측만 믿을 것.

⚠️ **이 각주에서 옛 실측값 셋(`MenuRailTests` 58 · `HudVisibilityTests` 16 ·
`HudLayoutTests` 198)을 뺐다** (2026-09-07). 어느 Play의 값인지 확정할 수 없는
숫자였고 표 본문(59 · 31 · 381)과 어긋나 있었다. 각주가 하려는 말은 "정적 카운트와
실측이 어긋나는 것이 정상"이고 그건 숫자 없이 성립한다. **실측값은 표 본문에만
적는다** — 두 군데 적으면 반드시 어긋난다는 것이 이 절 첫 줄의 규칙이다.
남아 있는 실측값(37 · 16)은 표 본문과 일치하는 것만 확인하고 둔 것이다.
(2026-10-22: `RebirthServiceTests` 66 · `AssetRegistryTests` 130도 표 본문과 어긋나 뺐다 — 같은 이유다.)

⚠️ **역산으로 채운 칸은 합계가 맞아도 틀릴 수 있다.** `AttackConfigTests`는 한동안
합계에서 역산한 38이었고 실측은 **29**였다. 같은 시점에 `ClickServiceTests`가 38 → **47**로
늘어 있어서 두 오차가 정확히 상쇄됐고(-9 / +9), 합계 747도 행 수 18도 맞아 표가 멀쩡해 보였다.
**합계 대조는 개별 행의 오류를 잡지 못한다** — 상쇄되면 조용히 통과한다.
각 파일이 찍는 자기 줄과 눈으로 대조하는 것 말고 다른 방법이 없다.

최근 갱신: **2026-11-29 Studio Play 런타임 실측 (전량, 지시서 #50 — 제한 지역 자동 진행 줍기 되돌림 · 플래그 전부 nil Play 2번).**
138개 행 전부가 같은 개수로 찍혔다. **5134 passed / 0 failed** — 서버 3523(89행) + 클라 1611(49행). 시작 기준 Play는 #49 최종과 같았다(5134).

```
기대만   OreDropServiceTests 26(네 경우 — 보유면 제한 · 비제한 둘 다 먼 드롭) · PaidRandomPolicyTests 51(자동 진행 설명 하나)
대조     5134 − 지운 행 0 + 바뀐 행 0 + 새 행 0 = 5134(개수 그대로 · 기대 2줄만 바뀜)
```

이전 갱신(#49): **2026-11-29 Studio Play 런타임 실측 (전량, 지시서 #49 — 알 4 · 제한 지역 자동 진행 줍기 · 플래그 전부 nil Play 2번).**
138개 행 전부가 같은 개수로 찍혔다. **5134 passed / 0 failed** — 서버 3523(89행) + 클라 1611(49행). 시작 기준 Play는 #48 최종과 같았다(5120).

```
새 행    Egg4Tests 11(서버)
바뀐 행  OreDropServiceTests 25 → 26(제한 지역 줍기) · PetWindowTests 62 → 63(알 4) · PaidRandomPolicyTests 50 → 51(자동 진행 설명)
기대만   ConfigTests 103(알 4는 층) · OnboardingTipsTests 28(자리 목록 알 4 — PetConfig에서 센다)
대조     5120 − 지운 행 0 + 바뀐 행 3(+3) + 새 행 1(+11) = 5134
```

이전 갱신(#48): **2026-11-28 Studio Play 런타임 실측 (전량, 지시서 #48 — 소프트 셧다운 · 정책 재점검 고침 · 저사양 모드 · 관리 도구 · 플래그 전부 nil Play 2번).**
137개 행 전부가 같은 개수로 찍혔다. **5120 passed / 0 failed** — 서버 3511(88행) + 클라 1609(49행). 시작 기준 Play는 #46 최종과 같았다(5050).

```
새 행    SoftShutdownTests 15 · AdminServiceTests 15(서버) · ServerNoticeTests 7 · LowEndModeTests 12 · AdminWindowTests 7(클라)
바뀐 행  ForgeServiceTests 32 → 33(표 글자 합 100%) · RemoteGuardTests 120 → 130(입구 23 · 관리 흔들기 2) · AnalyticsTests 55 → 56
바뀐 행  SettingsWindowTests 19 → 20(저사양 줄) · PaidRandomPolicyTests 49 → 50(창 로벅스 칸 숨김)
기대만   RobuxShopTests 82(제한 유저 펫 창 3 → 2줄 — 정책 재점검에서 찾은 어긋남) · EconomyV2ClientTests 16(코인 검사는 기기 품질과 무관하게)
대조     5050 − 지운 행 0 + 바뀐 행 5(+1 + 10 + 1 + 1 + 1) + 새 행 5(+56) = 5120
```

이전 갱신(#46): **2026-11-27 Studio Play 런타임 실측 (전량, 지시서 #46 — 배율 0.5 · PICK_RATIO 1.40 · 이동 검사 여유 8 · 프리셋 · 플래그 전부 nil Play 2번).**
132개 행 전부가 같은 개수로 찍혔다. **5050 passed / 0 failed** — 서버 3469(86행) + 클라 1581(46행). 시작 기준 Play는 #45 최종과 같았다(5069).

```
새 행    ArenaScaleTests        10        배율 1.0 = 옛 배치 · 지금 값 = layoutAt · 배치 관계(#46 1 · 2부)
바뀐 행  ArenaServiceTests  130 → 99      바닥 장마다 8줄(장 수가 배율 · 층 수로 바뀐다 — 0.5에서 4장 → 3장) → 한 줄 · M2 2줄은 위 끝(기대만)
바뀐 행  MovementGuardTests  22 → 23      복제 0.15초 늦음 통과 1 · 레벨 0 속도 16 → LevelConfig(기대만)
바뀐 행  FormatterTests      37 → 38      1 미만 값(봇이 찾은 HUD 오류 — 코인 0.4999…)
기대만   ConfigTests            103       확정 좌표 · 폭 흔들기 · 입구 · 패드 첫/끝 열을 배치표에서(배율 1.0 숫자는 ArenaScaleTests가 박는다)
기대만   GymServiceTests · PadServiceTests   통로 24 → getLobbyCorridorHalf(14)
대조     5069 − 지운 행 0 + 바뀐 행 3(−31 + 1 + 1) + 새 행 1(+10) = 5050
```

이전 갱신(#45): **2026-11-27 Studio Play 런타임 실측 (전량, 지시서 #45 — 시뮬 걷기 · 로비 · 봇 정책 · 프리셋 다시 뽑음 · 플래그 전부 nil Play 2번).**
131개 행 전부가 같은 개수로 찍혔다. **5069 passed / 0 failed** — 서버 3488(85행) + 클라 1581(46행). 시작 기준 Play는 #44 최종과 같았다(5058).

```
바뀐 행  SuccessRateReportTests  148 → 157  걷기 · 로비(#45 1부)
바뀐 행  AutoplayLogicTests       47 → 49   글자 단위 자르기 1 · 로비 초/런 1(#45 2부)
기대만   TestPresetGateTests      47        대장간 열림을 이름이 아니라 순서로(다시 뽑은 min10은 7층 — 개수 그대로)
기대만   AutoplayLogicTests                 진행 · 수령 문턱을 AutoplayConfig.ADVANCE_TIME_SHARE에서(0.5 → 0.7 — 개수 그대로)
대조     5058 − 지운 행 0 + 바뀐 행 2(+11) + 새 행 0 = 5069
```

이전 갱신(#44): **2026-11-27 Studio Play 런타임 실측 (전량, 지시서 #44 — 환생 구간 · 잔재 정리 · 가격 · 플래그 전부 nil Play 2번 + 작업 중 2번).**
131개 행 전부가 같은 개수로 찍혔다. **5058 passed / 0 failed** — 서버 3477(85행) + 클라 1581(46행). 시작 기준 Play는 #43 최종과 같았다(5048).

```
바뀐 행  LogFoldTests         11 → 12   걷다 나는 거부 print · 이상 warn (329b3cd)
바뀐 행  AutoplayLogicTests   43 → 47   환생 검사 3 · pre_rebirth 구간 1 (91b6b8a)
바뀐 행  TestPresetGateTests  42 → 47   프리셋마다 검사 4 × pre_rebirth · pre_rebirth 검사 1 (91b6b8a)
기대만   PetV2Tests           18        Instant Craft 49 (83e497c — 개수 그대로)
대조     5048 − 지운 행 0 + 바뀐 행 3(+10) + 새 행 0 = 5058
```

이전 갱신(#43): **2026-11-27 Studio Play 런타임 실측 (전량, 지시서 #43 — 자동 플레이 봇 · 이동 검사 · 리뷰 고침 · 플래그 전부 nil Play 2번 + 작업 중 2번).**
131개 행 전부가 같은 개수로 찍혔다. **5048 passed / 0 failed** — 서버 3467(85행) + 클라 1581(46행). 끝 표시 `server 85/85 files · 3467` ·
`client 46/46 files · 1581`. 시작 기준 Play는 #42 최종과 같았다(4983).

```
새 행   AutoplayLogicTests     43   자동 플레이 봇 순수 로직 · 설정 관계 (c5f580f 42 · b8879e3 +1 가방)
새 행   MovementGuardTests     22   이동 검사 (704738b 21 · b8879e3 +1 나간 플레이어)
기대만  AttackServiceTests     92   결과 코드 목록 7 → 8개(move_suspect — 개수 그대로)
대조    4983 + 새 행 65 = 5048
```

이전 갱신: **2026-11-26 Studio Play 런타임 실측 (전량, 지시서 #42 — 이름 번역 규칙 · 정수 표시 · 운동기구 A2 · 플래그 전부 nil Play 2번 + 작업 중 1번).**
129개 행 전부가 같은 개수로 찍혔다. **4983 passed / 0 failed** — 서버 3402(83행) + 클라 1581(46행). 끝 표시 `server 83/83 files · 3402` ·
`client 46/46 files · 1581`. 시작 기준 Play는 #41 최종과 같았다(4959).

```
바뀐 행 LocaleLangTests      28 → 37   이름 키 빼고 모든 키(바꿈) · 언어마다 이름 키가 Lang에 없다 +4 · 꼴마다 키 +1 · 언어마다 이름 영어 · 문장 그 언어 +4 (e184604)
바뀐 행 FormatterTests       33 → 37   formatCount +4 (c8727d2)
바뀐 행 GymServiceTests      46 → 53   A2 +7 · 2줄 → 3줄 × 5열 · 선해금 가격 기대 고침 (80ead84)
바뀐 행 ProductServiceTests  24 → 25   선해금 12 영수증 멱등 +1 (80ead84)
바뀐 행 FeedbackTests        44 → 46   필요 환생 수 정수 +1 (c8727d2) · 기구 모델 얹기 +1 (80ead84)
바뀐 행 WindowProductTests   30 → 31   미등록 선해금 프롬프트 끔 +1 (80ead84)
기대만  ConfigTests 103 · EconomyV2Tests 50 · OnboardingTipsTests 28 · RebirthWindowTests 41 · RebirthV2WindowTests 15 — 개수 그대로
대조   서버 3381 + 9 + 4 + 7 + 1 = 3402 · 클라 1578 + 2 + 1 = 1581 · 합 4959 + 24 = 4983 · 새 행 0
```

재실측: **2026-11-26 지시서 #41 — 시작 기준 · 끝 Play 2번 모두 4959 / 0 failed(서버 83/83 3381 · 클라 46/46 1578) — 행 · 개수 그대로.**
UiFxTests "누름" 흔들림 근본 수정(기준 틀 비교 · 따로 노는 연출 설정 — 개수 59 그대로) 뒤 커서를 시험 버튼 위에 둔 Play 3번 · MCP 마우스 직후 Play 1번 0 failed.

이전 갱신: **2026-11-26 Studio Play 런타임 실측 (전량, 지시서 #40 — 다국어 확장 · 플래그 전부 nil Play 2번).**
129개 행 전부가 두 Play 모두에 같은 개수로 찍혔다. **4959 passed / 0 failed** — 서버 3381(83행) + 클라 1578(46행). 끝 표시 `server 83/83 files · 3381` ·
`client 46/46 files · 1578`. 기준은 #39 최종(서버 82/82 3353 · 클라 46/46 1578).

```
신설   LocaleLangTests          28   유럽 4개 언어 — 판별 · 키 · 자리 표시 · 줄바꿈 · en 대체 · 메뉴 8자 (26710be)
바뀐 줄 LocaleTests 39 그대로 — 기대 2줄만(es-es → en을 es로 · 모르는 TEST_LOCALE 예 fr을 ja로. fr은 이제 지원 언어)
그대로 클라 46행 전부(넘침 테스트는 그 Play 언어 — 언어별 TEST_LOCALE Play 4번에서도 넘침 0으로 맞췄다. 그 Play들은 개수에 안 쓴다)
대조   서버 3353 + 28(신설) = 3381 · 클라 1578 그대로 · 합 4931 + 28 = 4959
```

그 전 갱신: **2026-11-26 Studio Play 런타임 실측 (전량, 지시서 #39 — UI 키트 · 창 이관 · 미리보기 · 음수 재화 · 플래그 전부 nil Play 2번).**
128개 행 전부가 두 Play 모두에 같은 개수로 찍혔다. **4931 passed / 0 failed** — 서버 3353(82행) + 클라 1578(46행). 끝 표시 `server 82/82 files · 3353` ·
`client 46/46 files · 1578`. 시작 기준 Play는 #38 최종과 같았다(서버 82/82 3349 · 클라 45/45 1525).

```
신설   UiKitTests               53   키트 · 테마 · 틀 여백 · 미리보기 게이트 · UI 칸 (24078f1)
늘어남 CurrencyServiceTests 59 → 61 · ProfileManagerTests 16 → 18 (음수 재화 — a75b1f1)
그대로 기존 UI 테스트(HudLayout · Panel · Button · ValuePanel · 창 · Locale 등) 기대값을 하나도 바꾸지 않았다 — 모양 그대로
대조   서버 3349 + 4(늘어남) = 3353 · 클라 1525 + 53(신설) = 1578 · 합 4874 + 57 = 4931
```

그 전 갱신: **2026-11-25 Studio Play 런타임 실측 (전량, 지시서 #38 — 리모트 보안 · 데이터 안전 · 분석 퍼널 · 프리셋 다시 뽑음 · 플래그 전부 nil Play 2번).**
127개 행 전부가 두 Play 모두에 같은 개수로 찍혔다. **4874 passed / 0 failed** — 서버 3349(82행) + 클라 1525(45행). 끝 표시 `server 82/82 files · 3349` ·
`client 45/45 files · 1525`. 시작 기준 Play는 #37 최종과 같았다(서버 78/78 3169 · 클라 45/45 1525).

```
신설   RemoteGuardTests        120   입구 공통 문 · 입구 19종 흔들기 (bc858b9)
신설   DupeTests                16   복제 점검 (bc858b9)
신설   ProfileManagerTests      16   세션 열기 실패 · 종료 저장 · 프로필 크기 (4f652de · 84198cc)
신설   AnalyticsFunnelTests     25   온보딩 퍼널 · 코인 · 곡괭이 종 수 (2e86354)
늘어남 ProductGrantsTests +2 (상품 16종 영수증) · TestPresetGateTests +1 (새 경제 필드)
바뀜   AnalyticsTests 이름 수 5 → 6 · EconomyV2ClientTests · RebirthV2WindowTests 키 확인 방식(WARN 없이) · 프리셋 이름 floor9 → min10 등 — 개수 그대로
대조   서버 3169 + 177(신설) + 3(늘어남) = 3349 · 클라 1525 그대로 · 합 4694 + 180 = 4874
```

그 전 갱신: **2026-11-25 Studio Play 런타임 실측 (전량, 지시서 #37 — 새 경제 켜기 · 옛 경제 코드 정리 · 저장소 _v2 · 펫 · 토큰 에셋 자리 · 플래그 전부 nil Play 2번).**
123개 행 전부가 두 Play 모두에 같은 개수로 찍혔다. **4694 passed / 0 failed** — 서버 3169(78행) + 클라 1525(45행). 끝 표시 `server 78/78 files · 3169` ·
`client 45/45 files · 1525`. 시작 기준 Play는 #36 최종과 같았다(서버 80/80 3248 · 클라 45/45 1545). 파일별 가 · 나 · 다 → `HANDOFF/37/ledger.md`(세션 기록).

```
지움   EconomyCandidateReportTests  9   옛 경제 후보 도구를 지워서(가)
지움   BalanceSummaryTests         20   옛 튜닝 요약 도구를 지워서(가)
줄어듦 서버 12행 −50  가(옛 경제만 확인) · 나(플래그 꺼지면 그대로 확인) 지움 — ConfigTests −21 · EconomyV2Tests −4 · EconomyV2DecisionTests −4 ·
                     UpgradeConfigTests −4 · ShopEffectsTests −4 · PetV2Tests −5 · SuccessRateReportTests −3 · UpgradeServiceTests −1 ·
                     EquipmentServiceTests −1 · ForgeServiceTests −1 · OreDropServiceTests −1 · TestPresetGateTests −1
       (OnboardingTipsTests 28 그대로 = 나 −1 · 6단계 펫 · 토큰 자리 +1)
줄어듦 클라 6행 −22   RebirthWindowTests −12 · EconomyV2ShopTests −3 · PetV2ClientTests −3 · RebirthV2WindowTests −2 · ForgeClientTests −1 · RobuxShopTests −1
늘어남 OnboardingTipsClientTests +2  6단계 펫 모델 · 토큰 아이콘 자리(정리 때문이 아니다)
다     새 기대값으로 바꾼 줄(개수 그대로) — 환생 항 1.25^n · 코인 부화 · 상점 줄 수 · 제한 숨김 · HUD 칸 등(ledger.md)
대조   서버 3248 − 29(파일) − 51(가 · 나) + 1(6단계) = 3169 · 클라 1545 − 22 + 2 = 1525 · 합 4793 − 102 + 3 = 4694
```

그 전 갱신: **2026-11-25 Studio Play 런타임 실측 (전량, 지시서 #36 — 해금 순서 · 안내 · 에셋 자리 · 플래그 전부 끈 Play 2번).**
125개 행 전부가 두 Play 모두에 같은 개수로 찍혔다. **4793 passed / 0 failed** — 서버 3248(80행) + 클라 1545(45행). 끝 표시 `server 80/80 files · 3248` ·
`client 45/45 files · 1545`. 시작 기준 Play는 #35 최종과 같았다(서버 79/79 3220 · 클라 44/44 1530).

```
신설   OnboardingTipsTests        28    새 경제 안내 서버 · 저장 · 에셋 자리 · 불러오기 · 손 모델 틀 (ee044f2)
신설   OnboardingTipsClientTests  15    안내 줄 · 띠 · HUD 칸 · 레일 · 그림 · 드롭 · 대장간 틀 (ee044f2)
유지   나머지 123행 그대로(기존 테스트 고친 것 0)
대조   4750(서버 3220 + 클라 1530) + 신설 43 = 4793 (서버 +28 · 클라 +15)
```

그 전 갱신: **2026-11-25 Studio Play 런타임 실측 (전량, 지시서 #35 — 펫 코인 · 자동 부화 · 새 패스 자리 · 제한 지역 · 플래그 전부 끈 Play 2번).**
123개 행 전부가 두 Play 모두에 같은 개수로 찍혔다. **4750 passed / 0 failed** — 서버 3220(79행) + 클라 1530(44행). 끝 표시 `server 79/79 files · 3220` ·
`client 44/44 files · 1530`.

```
신설   PetV2Tests                23    새 경제 펫 서버 · 자동 부화 · 새 패스 · 제한 지역 · R6 (090705f)
신설   PetV2ClientTests          12    펫 창 코인 · 자동 부화 토글 · 부화 연출 · 로벅스 탭 (090705f)
유지   나머지 121행 그대로(기존 테스트 고친 것 0)
대조   4715(서버 3197 + 클라 1518) + 신설 35 = 4750 (서버 +23 · 클라 +12)
```

그 전 갱신: **2026-11-25 Studio Play 런타임 실측 (전량, 지시서 #34 — 장비 · 채굴 데미지 · 손 모델 · 흔들림 수정 · 플래그 전부 끈 Play 2번).**
121개 행 전부가 두 Play 모두에 같은 개수로 찍혔다. **4715 passed / 0 failed** — 서버 3197(78행) + 클라 1518(43행). 끝 표시 `server 78/78 files · 3197` ·
`client 43/43 files · 1518`. 시작 기준 Play(흔들림 수정 전)는 서버 77행 3167 · 클라 42행 1501 / 0으로 #33 최종과 같았다.

```
신설   EquipmentServiceTests     30    장비 서버 · 데미지 일치 · 손 모델 (b765b98)
신설   EquipmentClientTests      17    장비 창 · HUD 장비 버튼 · 상점 줄 (b765b98)
고침   UiFxTests 59               흔들림 근본 수정 — 시험 버튼 2개가 실제 입력을 듣지 않음(ButtonFx realInput) — 개수 그대로
고침   LocaleClientTests 27       흔들림 근본 수정 — F2가 폰 틀 크기 · 배치 안정을 기다리고 맞춤을 직접 부름(PowerBlock _debug.fit) — 개수 그대로
유지   나머지 117행 그대로
대조   시작 4668(서버 3167 + 클라 1501) + 신설 47 = 4715 (서버 +30 · 클라 +17)
```

그 전 갱신: **2026-11-24 Studio Play 런타임 실측 (전량, 지시서 #33 — 대장간 · 점수 표 · 플래그 전부 끈 Play 2번).**
119개 행 전부가 두 Play 모두에 같은 개수로 찍혔다. **4668 passed / 0 failed** — 서버 3167(77행) + 클라 1501(42행). 끝 표시 `server 77/77 files · 3167` ·
`client 42/42 files · 1501`. 시작 기준 Play는 서버 76행 3134 · 클라 41행 1478 / 1 failed(LocaleClientTests F2 — 폰 환생 배수 라벨 9.5px ·
코드 변화 없음 · 뒤 Play 3번은 27 / 0 — Studio 창 크기 영향으로 본다).

```
신설   ForgeServiceTests         33    대장간 서버 (56bf08a)
신설   ForgeClientTests          22    대장간 클라 · HUD 버튼 · 로비 대장간 (56bf08a)
고침   EconomyV2Tests 54          N12 — 게이지 같은 광석 5개 줄(점수 표) · 조합 줄 2(광석 9 × 5 · 점수 합) — 개수 그대로
고침   EconomyV2DecisionTests 25  N12 — 드롭 줄(광석별 표가 있으면 그 표 · 0.5 이상) — 개수 그대로
유지   나머지 115행 그대로
대조   시작 4613(서버 3134 + 클라 1479) + 신설 55 = 4668 (서버 +33 · 클라 +22)
```

그 전 갱신: **2026-11-24 Studio Play 런타임 실측 (전량, 지시서 #32 — 저장 v10 · 인벤토리 관문 · 드롭 · 줍기 · 가방 · 코인 · 4차 측정 · 플래그 전부 끈 Play 2번).**
117개 행 전부가 두 Play 모두에 같은 개수로 찍혔다. **4613 passed / 0 failed** — 서버 3134(76행) + 클라 1479(41행). 끝 표시 `server 76/76 files · 3134` ·
`client 41/41 files · 1479`. 단계 1 기준선(#31 뒤)은 서버 74행 3080 · 클라 40행 1463으로 같았다.

```
신설   EconomyV2SaveTests        28    저장 v10 · 이주 · InventoryService · 코인 (7626e06)
신설   OreDropServiceTests       26    드롭 · 줍기 · 가방 · 코인 · 대장간 · 고리 (7626e06)
신설   EconomyV2ClientTests      16    클라 표시 · HUD (7626e06)
고침   SchemaTests 62 · MigrationsTests 68   버전 줄만(VERSION · CURRENT 10 · 최신까지) — 개수 그대로(지시서 #32 허용 예외)
유지   나머지 112행 그대로
대조   시작 4543(서버 3080 + 클라 1463) + 신설 70 = 4613 (서버 +54 · 클라 +16)
```

그 전 갱신: **2026-11-24 Studio Play 런타임 실측 (전량, 지시서 #31 — 제작 연출 모델 · x2 Rebirths 빠짐 · 임시 이름 · 3차 측정 · 플래그 전부 끈 Play 2번).**
114개 행 전부가 두 Play 모두에 같은 개수로 찍혔다. **4543 passed / 0 failed** — 서버 3080(74행) + 클라 1463(40행). 끝 표시 `server 74/74 files · 3080` ·
`client 40/40 files · 1463`. 단계 1 기준선(#30 뒤)은 서버 73행 3055 · 클라 39행 1457로 같았다.

```
신설   EconomyV2DecisionTests    25    #31 결정 — 연출 + 스킵 · 대장간 조건 · 드롭 · 이름 · x2 Rebirths · 분석 (f1423a3)
신설   EconomyV2ShopTests         6    #31 상점 x2 Rebirths 줄 · 클라 이름 (f1423a3)
유지   나머지 112행 — EconomyV2Tests 54 · RebirthV2WindowTests 17 · PurchaseRequestServiceTests 38 · AnalyticsTests 55 · RobuxShopTests 83 ·
       SuccessRateReportTests 151 · LocaleTests 39 그대로
대조   시작 4512(서버 3055 + 클라 1457) + 신설 31 = 4543 (서버 +25 · 클라 +6)
```

그 전 갱신: **2026-11-24 Studio Play 런타임 실측 (전량, 지시서 #30 — 새 경제 플래그 · 환생 v2 · 2차 측정 · 플래그 전부 끈 Play 2번).**
112개 행 전부가 두 Play 모두에 같은 개수로 찍혔다. **4512 passed / 0 failed** — 서버 3055(73행) + 클라 1457(39행). 끝 표시 `server 73/73 files · 3055` ·
`client 39/39 files · 1457`. 단계 0 기준선(#29 뒤)은 서버 72행 3001 · 클라 38행 1440으로 같았다.

```
신설   EconomyV2Tests            54    새 경제 설정 · 순수 로직 · 환생 v2 (794be32)
신설   RebirthV2WindowTests      17    새 경제 환생 창 (794be32)
유지   나머지 110행 — RebirthServiceTests 71 · RebirthWindowTests 53 · UpgradeServiceTests 35 · SuccessRateReportTests 151 그대로
대조   시작 4441(서버 3001 + 클라 1440) + 신설 71 = 4512 (서버 +54 · 클라 +17)
```

그 전 갱신: **2026-11-24 Studio Play 런타임 실측 (전량, 지시서 #29 — 경제 재설계 조사 · 후보 도구 · 플래그 전부 끈 Play 2번).**
110개 행 전부가 두 Play 모두에 같은 개수로 찍혔다. **4441 passed / 0 failed** — 서버 3001(72행) + 클라 1440(38행). 끝 표시 `server 72/72 files · 3001` ·
`client 38/38 files · 1440`. 단계 0 기준선(#28 후속 뒤)은 서버 71행 2992 · 클라 38행 1440으로 같았다.

```
신설   EconomyCandidateReportTests     9    경제 후보 도구 식 (d55ad59)
유지   나머지 109행 — SuccessRateReportTests 151은 빈 고리(ECON nil)를 더해도 그대로
대조   직전 4432(서버 2992 + 클라 1440) + 신설 9 = 4441 (서버 +9 · 클라 0)
```

그 전 갱신: **2026-11-24 Studio Play 런타임 실측 (전량, 지시서 #28 후속 — 아우라 창 "×10 패스를 더하면" · 토글 글자 · 플래그 전부 끈 Play 2번).**
109개 행 전부가 두 Play 모두에 같은 개수로 찍혔다. **4432 passed / 0 failed** — 서버 2992(71행) + 클라 1440(38행). 끝 표시 `server 71/71 files · 2992` ·
`client 38/38 files · 1440`.

```
갱신   PaidRandomPolicyTests     40 →  49    아우라 더하면 · 토글 글자 +9 (90ffd25)
유지   나머지 108행
대조   직전 4423(서버 2992 + 클라 1431) + 갱신 +9 = 4432 (서버 0 · 클라 +9)
```

그 전 갱신: **2026-11-24 Studio Play 런타임 실측 (전량, 지시서 #28 — 테스트 격리 구동기 · 칭호 · 펫 창 확률 보기 · 플래그 전부 끈 Play 2번).**
109개 행 전부가 두 Play 모두에 같은 개수로 찍혔다. **4423 passed / 0 failed** — 서버 2992(71행) + 클라 1431(38행). 끝 표시 `server 71/71 files · 2992` ·
`client 38/38 files · 1431`. 단계 0(격리 수정 e74ecbd 뒤) 기준선 Play 3번도 모두 4404 / 0(서버 2992 · 클라 1412)으로 같았다.

```
갱신   PaidRandomPolicyTests     21 →  40    칭호 · 펫 확률 보기 · 상점 줄 확률 보기 +19 (2eff6a7)
유지   나머지 108행 — FxTests 78 · UiFxTests 59 · SfxTests 19는 격리 구동기로 옮겼다(개수 그대로 · e74ecbd).
       #28 단계 0 실측: 수정 전 FxTests 76/2(구동기 7절 전역 activeCount 경합 — Play 2번 재현)
대조   직전 4404(서버 2992 + 클라 1412) + 갱신 +19 = 4423 (서버 0 · 클라 +19)
```

그 전 갱신: **2026-11-20 Studio Play 런타임 실측 (전량, 지시서 #27 — 테스트 · 리포트 Studio 전용 게이트 · 유료 랜덤 상품 확률 표시 · 플래그 전부 끈 Play 2번).**
109개 행 전부가 두 Play 모두에 같은 개수로 찍혔다. **4404 passed / 0 failed** — 서버 2992(71행) + 클라 1412(38행). 끝 표시 `server 71/71 files · 2992` ·
`client 38/38 files · 1412`.

```
신설   TestGateTests                  6          (b8b4a2a)
       PaidRandomPolicyTests         21          (003b58b)
갱신   PolicyGateTests            7 → 12    가짜 제한 판정 (003b58b)
유지   나머지 106행 — 게이트 한 줄을 넣은 스크립트 112개 모두 개수 그대로(T4).
       DailyRewardWindowTests 26 · LocaleClientTests 27은 finishAll 경합을 고쳤다(개수 그대로 · a5a9c16)
대조   직전 4372(서버 2981 + 클라 1391) + 신설 27 + 갱신 +5 = 4404 (서버 +11 · 클라 +21)
```

그 전 갱신: **2026-11-20 Studio Play 런타임 실측 (전량, 지시서 #26 — 테스트 개수 고정 · 끝 표시 · 안내 띠와 토스트 자리 나누기 · 플래그 전부 끈 Play 2번).**
107개 행 전부가 두 Play 모두에 같은 개수로 찍혔다. **4372 passed / 0 failed** — 서버 2981(70행) + 클라 1391(37행). 끝 표시 `[TestRunDone] server 70/70 files · 2981` ·
`client 37/37 files · 1391`(행이 아니다). 개수 세는 방식을 바꾼 행은 "방식 변경".

```
신설   TestRunLogicTests             18          (2216a3a)
방식   HudLayoutTests           512 →  47    요소 · 쌍마다 → 종류마다 하나 · 첫 PlayerState 뒤 +1 · 터치 1개 (2216a3a · 01687b5)
변경   HudVisibilityTests        31 →  31    root 없음 = 실패 4(건너뛰지 않음) (2216a3a)
       LocaleClientTests         26 →  27    K10 대기 결과 +1 · K11 Studio 밖 건너뜀 2 (2216a3a)
갱신   FxTests                   77 →  78    UiFxTests 대기 결과 +1 (2216a3a)
       OnboardingBandTests       17 →  28    토스트 자리 나누기 +11 (a3eafb4)
유지   나머지 101행
대조   직전 4806(서버 2963 + 클라 1843) + 신설 18 + 방식 변경 −465 + 1 + 갱신 +1 + 11 = 4372 (서버 +18 · 클라 −452)
```
(#16 ~ #25의 갱신은 이 기록에 적지 않았다 — 그동안의 값은 표 본문 · 합계 줄과 각 지시서의 PENDING 블록에 있다. #26 정리에서 확인)

그 전 갱신: **2026-10-25 Studio Play 런타임 실측 (전량, 지시서 #13 — 레벨 L1 ~ L3 · 테스트 프리셋 · 리포트 동기화 · 튜닝 도구 · 리포트 · 프리셋 끈 Play).**
76개 행 전부가 한 Play에 찍혔다. **3655 passed / 0 failed** — 서버 2299(49행) + 클라 1356(27행).

```
신설   TestPresetGateTests          40          (a85cc73)
       BalanceSummaryTests           9          (bae26bd)
갱신   ConfigTests                 101 → 110    L1 · L2 경계 (4e432a4)
       SchemaTests                  48 →  49    v6 (4e432a4)
       MigrationsTests              37 →  43    v5 → v6 (4e432a4)
       UpgradeConfigTests           71 →  61    이동 속도 삭제 L3 — 노출 · 선형 · 비용 검사 한 줄씩 · S3 · 최대 속도 도달 검사 지움 (4e432a4)
       UpgradeServiceTests          35 →  34    최대 속도 도달 서버 거부 2 → moveSpeed 거부 1 (4e432a4)
       SuccessRateReportTests      138 → 151    걷기 L2 · 배수 공개 · 관측 고리 · cliffRatio · TARGETS · metrics (4e432a4 · 396e4b7 · da1a6ac)
       UpgradeShopTests             45 →  44    최대 속도 도달 2 → 이동 속도 줄 없음 2 · 문구 코드 1 뺌 (4e432a4)
       PowerBlockTests              49 →  50    레벨 바 L1 (4e432a4)
유지   나머지 66행 (PlayerStateServiceTests 57 · UpgradeRequestServiceTests 13 · PlayerStateClientTests 36 — 내용만 7키로)
대조   직전 3588(서버 2232 + 클라 1356) + 신설 49 + 갱신 +18 = 3655 (서버 +67 · 클라 0)
```

그 전 갱신: **2026-10-24 Studio Play 런타임 실측 (전량, 지시서 #12 — 펫 · ipairs 점검 · 리포트 끈 Play).** 74개 행 전부가
한 Play에 찍혔다. **3588 passed / 0 failed** — 서버 2232(47행) + 클라 1356(27행).

```
신설   PetServiceTests              67          (fcada7f)
       PetRequestServiceTests       23          (fcada7f)
       PetWindowTests               62          (474cc64)
갱신   AttackServiceTests           89 →  92    앞 항 nil (9c75bdd)
       ChallengeServiceTests        82 →  85    앞 항 nil (9c75bdd)
       RollServiceTests             25 →  28    앞 항 nil (9c75bdd)
       ConfigTests                  93 → 101    PetConfig (fcada7f)
       PlayerStateServiceTests      49 →  57    펫 요약 (fcada7f)
       UpgradeConfigTests           61 →  71    펫 슬롯 · 펫 행운 노출 (474cc64)
       SuccessRateReportTests      114 → 138    펫 E11 (63c715e)
       PlayerStateClientTests       31 →  36    펫 요약 (474cc64)
       UpgradeShopTests             41 →  45    8줄 스크롤 (474cc64)
       SettingsWindowTests          10 →  14    펫 숨기기 (474cc64)
유지   나머지 61행 (AuraRequestServiceTests 22 — 허용 키 검사를 둘로 바꿔 개수 그대로 · UpgradeServiceTests 35 — 잘못된 이름 표본 교체)
대조   직전 3364(서버 2083 + 클라 1281) + 신설 152 + 갱신 +72 = 3588 (서버 +149 · 클라 +75)
```

그 전 갱신: **2026-10-24 Studio Play 런타임 실측 (전량, 지시서 #11 — 아우라 · 확률 공개 · 블럭스 팩 제거 · 리포트 끈 Play).** 71개 행 전부가
한 Play에 찍혔다. **3364 passed / 0 failed** — 서버 2083(45행) + 클라 1281(26행).

```
신설   RollOddsTests                21          (49c7f7a)
       AuraServiceTests             38          (b2a6788)
       AuraRequestServiceTests      22          (b2a6788)
       AuraWindowTests              43          (40ac9a7)
       BlockingQueueTests           14          (40ac9a7)
       SettingsWindowTests          10          (40ac9a7)
갱신   ConfigTests                  84 →  93    블럭스 상품 금지 · AuraConfig (1771224 · b2a6788)
       SuccessRateReportTests       97 → 114    S5' · 아우라 A4 (1771224 · 81708d4)
       PlayerStateServiceTests      45 →  49    아우라 요약 (b2a6788)
       UpgradeConfigTests           58 →  61    아우라 행운 노출 (40ac9a7)
       PlayerStateClientTests       26 →  31    아우라 요약 (40ac9a7)
       UpgradeShopTests             40 →  41    행운 줄 문구 (49c7f7a)
유지   나머지 59행 (TitleWindowTests 62 — 확률 검사를 실제 등장 확률로 바꿔 개수 그대로)
대조   직전 3177(서버 1969 + 클라 1208) + 신설 148 + 갱신 +39 = 3364 (서버 +114 · 클라 +73)
```

그 전 갱신: **2026-10-24 Studio Play 런타임 실측 (전량, 지시서 #10 — 스키마 v5 · 뽑기 공통 · 타이틀 · 리포트 끈 Play).** 65개 행 전부가
한 Play에 찍혔다. **3177 passed / 0 failed** — 서버 1969(42행) + 클라 1208(23행).

```
신설   RollLogicTests               26          (55bee1f)
       RollServiceTests             25          (55bee1f)
       TitleServiceTests            52          (53a6d7b · e071e1a)
       TitleRequestServiceTests     19          (53a6d7b)
       TitleWindowTests             62          (e071e1a)
갱신   ConfigTests                  71 →  84    파생 함수 · TitleConfig validate (87d772c · 53a6d7b)
       SchemaTests                  33 →  48    v5 (87d772c)
       MigrationsTests              25 →  37    v4 → v5 (87d772c)
       UiThemeTests                 33 →  72    희귀도 색 (e071e1a)
       SuccessRateReportTests       78 →  97    칭호 S7 (473352d)
       PlayerStateServiceTests      39 →  45    칭호 요약 (53a6d7b)
       PlayerStateClientTests       20 →  26    칭호 요약 (e071e1a)
       UpgradeConfigTests           55 →  58    칭호 행운 노출 (e071e1a)
유지   나머지 52행 (UpgradeShopTests 40은 "4줄" 검사를 SHOP_ORDER 대조로 바꿔 개수 그대로)
대조   직전 2880(서버 1740 + 클라 1140) + 신설 184 + 갱신 +113 = 3177 (서버 +229 · 클라 +68)
```

그 전 갱신: **2026-10-23 Studio Play 런타임 실측 (전량, 지시서 #8 — 맵 템포 · 피드백 · 화면 정리 · 로그 접기 · 리포트 끈 Play).** 60개 행 전부가
한 Play에 찍혔다. **2880 passed / 0 failed** — 서버 1740(38행) + 클라 1140(22행).

```
신설   FeedbackTests                44          (7753095 · cc9d344)
       LogFoldTests                 11          (07d5a1f)
갱신   ArenaServiceTests           119 → 130    M3 조건 · M2 목표 시간 (2ff2484)
       PadServiceTests              31 →  36    통로 밖 · 2줄 · 열 순서 (2ff2484)
       GymServiceTests              41 →  45    통로 밖 · 반대쪽 · 공허 맨 끝 · 2줄 (2ff2484)
       SuccessRateReportTests       76 →  78    걷는 동안 클릭 스위치 (2ff2484)
       RebirthRequestServiceTests   10 →  12    total (7753095)
       UpgradeConfigTests           48 →  55    최대 속도 도달 (cc9d344)
       UpgradeServiceTests          33 →  35    최대 속도 도달 서버 거부 (cc9d344)
       HudLayoutTests              413 → 432    환생 배수 칸 등 HUD 요소 증가 (7753095 · cc9d344)
       RebirthWindowTests           47 →  52    목록 3줄 · 버려지는 양 0 (cc9d344)
       UpgradeShopTests             37 →  40    최대 속도 도달 (cc9d344)
유지   나머지 46행 (ConfigTests는 확정 좌표만 바뀜 71 그대로, PowerBlockTests 49 그대로)
```
폰(Galaxy A06 시뮬레이션) Play에서도 클라 22행 0 failed.

그 전 갱신: **2026-10-22 Studio Play 런타임 실측 (전량, 지시서 #7 — 상점 1차 · UI 결함 · 리포트 끈 Play).** 58개 행 전부가
한 Play에 찍혔다. **2765 passed / 0 failed** — 서버 1696(37행) + 클라 1069(21행).

```
신설   UpgradeConfigTests           48          (a030722)
       UpgradeServiceTests          33          (c947e8b)
       UpgradeRequestServiceTests   13          (c947e8b)
       UpgradeShopTests             37          (57f6bf7)
갱신   AttackServiceTests           73 →  89    데미지 업그레이드 · 플레이어별 펀치 주기 (c947e8b)
       ChallengeServiceTests        74 →  82    payableReward · nextReward (c947e8b)
       PlayerStateServiceTests      33 →  39    업그레이드 레벨 (c947e8b)
       PlayerStateClientTests       15 →  20    업그레이드 표 (c947e8b)
       SuccessRateReportTests       60 →  76    S5 · TEMP 후보 (92e8f67)
       RebirthWindowTests           38 →  47    상점 안내 (9fe3a7e)
       HudLayoutTests              410 → 413    구좌 가격 칸 안 (1b728d5)
       CoreScreensTests             54 →  56    다음 해금 크기 · nextReward (1b728d5 · c947e8b)
       ShopSlotsTests               34 →  36    가격 표기 (1b728d5)
       WarpWindowTests              34 →  36    행 색 (1b728d5)
유지   나머지 44행
```

그 전 갱신: **2026-10-22 Studio Play 런타임 실측 (전량, 지시서 #6 — 폰 결함 · 패드 표시 · 월드·워프 창 · 리포트 끈 Play).** 54개 행 전부가
한 Play에 찍혔다. **2565 passed / 0 failed** — 서버 1556(34행) + 클라 1009(20행).

```
신설   TouchSafeLayoutTests         13          (fd6cf4d)
       WarpRequestServiceTests      12          (f4fe428)
       WarpWindowTests              34          (f4fe428)
갱신   HudLayoutTests              407 → 410    글자 하한 · 터치 조작부 (fd6cf4d)
       CoreScreensTests             47 →  54    패드 표시 역할 (55c3b05)
       WarpServiceTests             73 →  84    W1 · W2 (f4fe428)
유지   나머지 48행 (ChallengeInfoTests는 비교 방식만 바뀜, 17 그대로 — ab66959)
```

그 전 갱신: **2026-10-22 Studio Play 런타임 실측 (전량, 환생 창 · REBIRTH_VERIFY 삭제 뒤 · 리포트 끈 Play).** 51개 행 전부가
한 Play에 찍혔다. **2485 passed / 0 failed** — 서버 1533 + 클라 952.

```
신설   PlayerStateServiceTests      33          (f28f8b0)
       PlayerStateClientTests       15          (f28f8b0)
       CoreScreensTests             47          (3229ce0)
       RebirthRequestServiceTests   10          (6e5c27d)
       RebirthWindowTests           38          (6e5c27d)
갱신   StoreTests                   32  → 30    싱글톤에 쓰지 않음 (89b4877)
유지   나머지 45행
```

그 전 갱신: **2026-10-22 Studio Play 런타임 실측 (전량, 드론 폐기 뒤 · 리포트 끈 Play).** 46개 행 전부가
한 Play에 찍혔다. **2344 passed / 0 failed** — 서버 1490 + 클라 854.

```
삭제   DroneServiceTests        32          드론 폐기 (f2014e1, 태그 drone-archive-2026-10-21)
갱신   ConfigTests              73  → 71    DroneConfig 검사 2개 삭제 (f2014e1)
       AssetRegistryTests      130  → 125   icon_drone 삭제 (8f6f59f)
유지   나머지 44행
```

직전 갱신: **2026-10-21 Studio Play 런타임 실측 (전량, 공허 훈련 구역 뒤 · 리포트 끈 Play).** 47개 행 전부가
한 Play에 찍혔다. **2383 passed / 0 failed** — 서버 1529 + 클라 854.

```
갱신   GymServiceTests          28  → 41    공허 훈련 구역 (4943356)
       SuccessRateReportTests   58  → 60    공허 구매자 (4943356)
유지   나머지 45행
```

직전 갱신: **2026-10-21 Studio Play 런타임 실측 (전량, 운동기구 뒤 · 리포트 끈 Play).** 47개 행 전부가
한 Play에 찍혔다. **2368 passed / 0 failed** — 서버 1514 + 클라 854.

```
신설   GymServiceTests          28          (cb215b3)
갱신   CurrencyServiceTests     51  → 59    lifeBlox (3fc5262)
       MigrationsTests          20  → 25    v4 (3fc5262)
       RebirthServiceTests      66  → 71    11단계 (3fc5262)
       ConfigTests              71  → 73    1·3 사다리 (3fc5262)
       SuccessRateReportTests   52  → 58    운동기구 훈련 (cb215b3)
유지   나머지 41행
```

직전 갱신: **2026-10-21 Studio Play 런타임 실측 (전량, 문턱 구간 비교 뒤 · 리포트 끈 Play).** 46개 행 전부가
한 Play에 찍혔다. **2314 passed / 0 failed** — 서버 1460 + 클라 854.

```
갱신   SuccessRateReportTests   42  → 52    문턱 구간 비교 (55cbcf0)
유지   나머지 45행
```

그 전 갱신: **2026-10-21 Studio Play 런타임 실측 (전량, 워프 비교 뒤).** 46개 행 전부가 한 Play에
찍혔다. **2304 passed / 0 failed** — 서버 1450 + 클라 854.

```
갱신   SuccessRateReportTests   28  → 42    워프 비교 (41b455c)
유지   나머지 45행
```

그 이전 갱신: **2026-10-21 Studio Play 런타임 실측 (전량, 성공률 시뮬레이터 뒤).** 46개 행 전부가 한 Play에
찍혔다. **2290 passed / 0 failed** — 서버 1436 + 클라 854.

```
신설   SuccessRateReportTests   28          (e145f36)
유지   나머지 45행
```

더 이전 갱신: **2026-10-21 Studio Play 런타임 실측 (전량, 발판 켜짐 뒤).** 45개 행 전부가 한 Play에
찍혔다. **2262 passed / 0 failed** — 서버 1408 + 클라 854.

```
신설   CashoutPadViewTests      23          (b67be37)
유지   나머지 44행 (CashoutPadServiceTests 47은 색 검사 1건 교체라 개수 같음)
```

그보다 전 갱신: **2026-10-21 Studio Play 런타임 실측 (전량, U3-10b 뒤).** 44개 행 전부가 한 Play에
찍혔다. **2239 passed / 0 failed** — 서버 1385 + 클라 854.

```
갱신   CashoutPadServiceTests   46  → 47    UiTheme 색 (ef50c2b)
       HudLayoutTests          381  → 407   검사 7·8 (fa026b1)
유지   나머지 42행
```

그보다 더 전 갱신: **2026-10-21 Studio Play 런타임 실측 (전량, 런 생명주기 4단계 뒤).** 44개 행 전부가
한 Play에 찍혔다. **2212 passed / 0 failed** — 서버 1384 + 클라 828.

```
갱신   CashoutPadServiceTests   40  → 46    층 불일치 무시 (dbd7411)
신설   EntranceGateServiceTests 25          RunDeathServiceTests      9
       (5af8110 · 70c9865)
유지   나머지 41행 (RebirthServiceTests 66은 검사 1건 교체라 개수 같음)
```

한참 전 갱신: **2026-10-21 Studio Play 런타임 실측 (전량, 3c 뒤).** 42개 행 전부가 한 Play에
찍혔다(LogService 필터 읽기 — CLAUDE.md 절대 규칙 8). **2172 passed / 0 failed** — 서버 1344 + 클라 828.

```
갱신   ArenaServiceTests        31  → 119   바닥 파생·파트 상한 분할(b5f7e18) 포함
신설   AdvanceWallViewTests     97          AdvanceWallServiceTests  26
       AdvanceWallRendererTests 62          (3c — af70b06 · d6fd191)
유지   나머지 38행
```

훨씬 전 갱신: **2026-09-06 Studio Play 런타임 실측 (전량).** 39개 행 전부가 한 Play에
찍혔다. **1899 passed / 0 failed** — 서버 1133 + 클라 766.

```
갱신   AttackServiceTests       41  → 73    낡은 원점 계약 1건을 3건으로,
                                            방향 독립 1건을 2건으로 나눔 + 경계 파생 1건
       BlockServiceTests        30  → 51
       ConfigTests              70  → 71    스테이지 N의 입구 X (5f908fb)
       LayoutTests              20  → 22
유지   나머지 35행
```

⚠️ **합계 줄이 실측으로 채워진 것은 이번이 처음이다.** 그전까지는 "전체 Play
로그가 한 번에 나올 때까지 합계를 임의로 계산하지 않는다"고 유예해 뒀고,
그 조건이 이번에 충족됐다 — 39개 행이 같은 Play에서 자기 줄을 찍었다.

⚠️ 그렇다고 **합계 대조로 개별 행을 검산하지 말 것.** 위 ⚠️ 문단(상쇄 사고)이
그대로 유효하다. 행 수와 합계가 안 맞으면 계산이 아니라 **옮겨 적기**를 다시 본다.

⚠️ 이 Play가 `733e060`(테스트 6건 수정)의 검증이기도 하다. 직전 Play의
`AttackServiceTests` 3 failed · `BlockServiceTests` 3 failed가 전부 사라졌다
(→ 4-2-a2b 절, `docs/PENDING.md` 해소 기록·함정 절).

직전 갱신: **2026-09-04 Studio Play 런타임 실측 (부분).** U3-9 격리 + 4-2-a 아레나
배치가 낳은 행들을 반영했다. 합계는 이때 재지 않아 1218로 남아 있었다.

```
갱신   ConfigTests              61  → 70    ArenaConfig.validate + 파생 검사 5건
       ChallengeServiceTests    51  → 74    스폰 복귀 8절
       StoreTests               18  → 32    Store.new() 인스턴스 격리 검사
       HudVisibilityTests       16  → 31
       HudLayoutTests          198  → 381
신설   PowerBlockTests          49          ArenaServiceTests        31
       ShopSlotsTests           34          CashoutPadServiceTests   40
       AutoToolsTests           28
유지   PadServiceTests 31 · AttackServiceTests 41 · AttackConfigTests 29
       (4-2-a 원점 이동이 이 셋을 하나도 안 깼다는 것이 확인 목적이었다)
```

⚠️ `BloxDisplayTests`(13)는 그 Play에서 **1 fail**이 났으나 개수는 그대로였다.
코드 회귀가 아니라 인셋을 두 번 재는 하네스 문제였고 `5174bdb`에서 해소됐다
(→ `docs/PENDING.md` 함정 "create 시점의 환경값과 검사 시점의 환경값").

직전 갱신: **2026-09-01 Studio Play 런타임 실측.** 1218 passed / 0 failed (33개 행).
U3(UI 뼈대 + HUD 3종) 테스트 11행 추가 — `TextScaleTests`(16) · `ScreenControllerTests`(29) ·
`StoreTests`(18) · `PanelTests`(19) · `ButtonTests`(37, 실측값) · `ValuePanelTests`(15) ·
`LayoutTests`(20) · `BloxDisplayTests`(13) · `ChallengeInfoTests`(17) · `MenuRailTests`(58, 실측값) ·
`HudVisibilityTests`(16, 실측값). 960 → 1218.

직전 갱신: 2026-08-31 Studio Play 런타임 실측. 960 passed / 0 failed (22개 행).
Phase 6 착수 산출물(UiTheme/AssetRegistry/AssetImage) 테스트 3행 추가 —
`UiThemeTests`(33) · `AssetRegistryTests`(130, 실측값) · `AssetImageTests`(16). 781 → 960.

직전 갱신: 2026-08-29 Studio Play 런타임 실측. 747 passed / 0 failed (18개 행).
`AttackConfigTests` 38 → **29**, `ClickServiceTests` 38 → **47**로 정정.
두 오차가 정확히 상쇄돼 있어(-9 / +9) 합계와 행 수는 바뀌지 않았다.

직전 갱신: 2026-08-28 실측 747 (18개 행).
4-2-e2로 `AttackConfigTests` · `AttackServiceTests` 두 행 추가, `ConfigTests` 58 → 59.

⚠️ `AttackServiceTests`가 32 → 41로 오른 것은 케이스를 늘린 게 아니라 **나눈 것**이다.
경계 검사를 float32 이웃 두 점(반경 바로 아래 = 안 / 바로 위 = 밖)으로 쪼개고 그 파생을
검증하는 3건을 붙였으며, "방향이 아니라 거리만 본다"에 섞여 있던 경계 검사를 떼어내
방향 독립성을 세 축 비교로 따로 세웠다 (→ 4-2-e2 "**[확정됨]** float32 경계").

⚠️ 합계 747은 18개 행을 더한 값이다. **총합을 찍는 스크립트는 없다** —
각 테스트 파일이 자기 줄만 찍는다. 한 행이 통째로 빠져도 로그에는 아무 흔적이 없으므로,
갱신할 때는 반드시 행 수(18)와 합계를 함께 대조할 것.

직전 갱신: 2026-08-28 실측 667 (16개 행).
4-2-e Prompt 2로 `WarpServiceTests`(73) 행 추가.

직전 갱신: 2026-08-28 실측 594 (15개 행).
4-2-e Prompt 1로 `WarpConfigTests`(31) 행 추가, `ConfigTests` 57 → 58.

⚠️ `ConfigTests`가 1 오른 것은 새 케이스를 쓴 게 아니라 `WarpConfig.validate` 한 줄이
그 파일에 들어갔기 때문이다. Config가 늘 때마다 이 행이 같이 오르는 것이 정상이다 —
새 Config를 만들고 이 행이 그대로면 `validate()`가 아무데서도 안 도는 것이다.

직전 갱신: 2026-08-27 실측 562 (14개 행).
4-2-d로 `RebirthServiceTests`(66) 행 추가, `CurrencyServiceTests` 38 → 51.

직전 갱신: 2026-08-26 실측 483 (13개 행). 4-2-d Prompt 1로 `ConfigTests` 30 → 57.

⚠️ 그때 "정적 카운트와 실측이 일치했다"고 적었는데, 그 규칙을 그대로 적용하면 안 된다.
소스의 `check(` 줄 수는 **함수 정의 줄 1개를 포함**하고 **헬퍼 호출 배수를 반영하지 않는다.**
이번에 두 행 다 그 이유로 어긋났다 — `RebirthServiceTests` 53→66(헬퍼 3회 호출),
`CurrencyServiceTests` 52→51(정의 줄). 규칙은 여전히 **실측만 표에 올린다**이다.

직전 갱신: 4-2-c Prompt 3 완료분으로 `SpeedRequestServiceTests`(32) 행을 추가해 424 → 456.

⚠️ 이 행도 정적 카운트가 어긋났다 — 소스의 `check(` 호출은 30이었고 실측은 32다.
**세 번째다.** 정적 추정값을 표에 올리지 말고, 올렸으면 다음 Play에서 반드시 갈아끼울 것.

직전 갱신: 2026-08-26 Play 실측으로 표의 전 행을 갈아끼움 (393 → 424).

이번 실측으로 드러난 어긋남:

```
ConfigTests    22 → 30   4-2-c LevelConfig 케이스 8개 (정적 카운트와 일치)
SchemaTests    31 → 33   ⚠️ 이번 작업과 무관하게 표가 2 뒤처져 있었다
SpeedServiceTests   21   신규 행 (정적 카운트와 일치)
합계          393 → 424
```

⚠️ 직전 갱신에서 예상한 합계는 422였고 실측은 424였다. 어긋난 2는
`SchemaTests`에서 나왔다 — 그때 세지 않고 08-22 값을 그대로 둔 6개 파일 중 하나다.
**세지 않은 행이 곧 어긋나는 행이다.** 다음에도 일부만 세고 나머지를 물려받지 말 것.

직전 갱신: 4-2-b 완료분 반영으로 `ClickServiceTests`(38) · `PadServiceTests`(31)
두 행을 추가해 317 → 393 (당시 정적 카운트).
그 직전: source 인자 추가 작업으로 ChallengeService 38 → 51.

자동 테스트가 없는 것:
- `Effects/ChunkBreaker` 등 클라 시각 연출 — `ChunkBreakerDemo.client.lua`로 육안 확인
- `Tests/CurveReport.server.lua` — pass/fail을 세지 않는 **리포트**다.
  커브 수치를 눈으로 검산하는 용도이고, 커브의 계약 검증은
  `WorldConfig.validate()` / `StageConfig.validate()`가 맡는다 (→ ConfigTests에 포함)

---

## Phase 0 — 환경 ✅ 완료
```
Aftman / Rojo 7.7.0 / Wally 0.3.2 / Git / VS Code
Studio 플러그인 + 동기화 검증
ProfileStore (서버 전용)
프로젝트 구조 + .gitignore
```

### 작업 시작 루틴
```
1. cd C:\privo\privo3 → rojo serve
2. Studio → Plugins → Rojo → Connect
3. code .
```

---

## Phase 1 — 기반 (코드) ✅ 완료

### 1-1. BigNum
`src/shared/BigNum.lua`

```
new / fromNumber / normalize
add / sub / mul / div / pow
compare (lt, lte, eq, gt, gte)
serialize / deserialize  ({m,e} ↔ 저장 형태)
```

**검증**: 테스트 케이스 필수
- 10^2000 곱셈 후 정밀도 유지
- 정규화 (m은 항상 1.0 ≤ m < 10)
- 0과 음수 처리
- 직렬화 왕복 일치

**결과**: `BigNumTests.server.lua` (개수 → "테스트 현황")

### 1-2. Formatter
`src/shared/Formatter.lua`

```
format(bignum) → "1.23Qa" / "4.56ab" / "7.89AB"
tier = floor(e/3)
tier 0~10  → 고정 테이블 (K M B T Qa Qi Sx Sp Oc No)
tier 11~   → 알파벳 계산
```

**검증**: 경계값 (10^32/10^33, 10^2058/10^2061)

**결과**: `FormatterTests.server.lua` (개수 → "테스트 현황")

### 1-3. Config 골격
`src/shared/Config/`
```
StageConfig / UpgradeConfig / ShopConfig
AuraConfig / TitleConfig / PetConfig / WorldConfig
```
값은 임시. 구조만 확정.

**결과**: `ConfigTests.server.lua` (개수 → "테스트 현황")

**다음**: Phase 2 — 데이터 계층

---

## Phase 2 — 데이터 계층 (코드) ✅ 완료

### 2-1. Schema + ProfileManager
```
src/server/Data/Schema.lua
src/server/Data/ProfileManager.lua
src/server/Data/Migrations.lua
```

**검증**:
- 접속 → 데이터 생성 → 나가기 → 재접속 시 복원
- BigNum 필드 왕복
- 강제 종료 시 데이터 무손실

**결과**: `SchemaTests.server.lua`, `MigrationsTests.server.lua` (개수 → "테스트 현황")

### 2-2. CurrencyService
`src/server/Systems/CurrencyService.lua`

모든 재화 증감의 단일 통로. 여기서 검증과 로깅.

**결과**: `CurrencyServiceTests.server.lua` (개수 → "테스트 현황")

---

## Phase 3 — 코어 루프 (코드 + 에셋) ✅ 완료

### 3-1. 블록 (서버) ✅ 완료
```
src/server/Systems/BlockService.lua
src/shared/BlockShuffle.lua (서버/클라 공유 파괴 순서 셔플)
```
HP 관리, 데미지 오버플로우(블록 하나를 부수고 남은 데미지가 다음 블록으로 흘러감,
DESIGN.md "2. 블록 → 데미지 오버플로우" 참고), 클리어 판정, 시드 생성

**결과**: `BlockServiceTests.server.lua`, `BlockShuffleTests.server.lua` (개수 → "테스트 현황")

### 3-2. 블록 (클라) ✅ 완료
```
src/client/Effects/ChunkBreaker.lua
src/client/Effects/ParticlePool.lua
src/client/Effects/ChunkBreakerDemo.client.lua (임시 데모, RemoteEvent 붙으면 삭제)
```
파편 상한 200, 풀링 필수, 물리 금지 — 전부 반영됨.

**결과**: 자동 테스트 없음(클라 시각 연출). `ChunkBreakerDemo.client.lua`로 Studio Play에서 육안 확인.

### 3-3. 챌린지 ✅ 완료
`src/server/Systems/ChallengeService.lua`
20초 타이머(서버 권위), 스테이지 진행, 보상 갱신, 실패 처리

**결과**: `ChallengeServiceTests.server.lua` (개수 → "테스트 현황")

### 3-4. 블록 모델 ✅ 완료 (도구)
`src/server/Tools/BlockModelGenerator.lua` — 격자 큐브 블록 모델 생성기(개발 도구).
재질 프리셋(나무/돌/철/크리스탈/용암/우주)은 임시 색상, 디자인 담당이 교체.

**검증**: 블록을 부수고 다음 스테이지로 갈 수 있다

### 3-5. 밸런싱 튜닝 — Phase 3에서 하지 않았다 (Phase 4 이후로 이월)

Phase 3 계획에는 "실제 성공률 데이터를 보고 튜닝"이 있었지만 **실제로는 안 됐다.**
현재 들어간 25층 곡선(`WorldConfig`)은 레퍼런스 실측 기반 **후보값**이다.

튜닝이 Phase 3에서 불가능했던 이유:

```
HP 곡선만으로는 "20초 안에 깰 수 있는가"를 판단할 수 없다.
성공률 p = f(플레이어 힘, 스테이지 총HP, 20초)
        └─ 이 항이 아직 없다
```

힘 성장(클릭 파워 패드 + 환생 배수)이 없으면 분자가 비어 있어서
성공률을 잴 수 없고, 성공률이 없으면 정지선(37%)이 어느 층에
걸리는지도 모른다. 곡선 규약(→ `DESIGN.md` 1. 챌린지)은 이미 만족하므로
구조는 맞지만, 수치가 맞는지는 아직 아무도 모른다.

**실측 튜닝은 Phase 4-2-f**에서 한다. 그때 볼 것:
- 층별 실제 성공률 — 정지선 37%가 몇 층에서 걸리는가
- 유저가 실제로 멈추는 층 vs 기댓값상 멈춰야 하는 층
- 25층 도달까지 걸리는 시간

**다음**: Phase 4 — 성장

---

## Phase 4 — 성장

설계(4-1)와 구현(4-2)을 나눈다. 설계가 끝나고 코드로 넘어가는 경계다.

### Phase 4-1 — 성장 설계 ✅ 완료

> #37: 아래 환생 · 상점(펀치 데미지) 줄은 옛 경제 설계 기록이다 — 지금 규칙은 `DESIGN.md` 3장 "환생" · 7장 · 16장.

```
환생        전액 소모 + 버림. floor(blox/1000)만큼 rebirths 가산.
            블럭스 → 0. 힘 → 초기화. maxStage → 초기화
rebirths    저장한다. 파생값 아님 (소모라 역산 불가)
maxStage    환생 시 리셋. 워프는 참조하지 않음. 드론 폐기 뒤로 읽는 규칙 없음 (docs/PENDING.md)
워프        전 구간 유료. 진행 상태 무관한 순수 함수
레벨        힘의 지수 기반. 레벨당 최대 이동속도 +1
커스텀스피드  저장 안 함. 접속·환생 시 최대로 리셋. 서버 검증 필수
클릭패드     월드별 세트 + 세트 내 lifeBlox(이번 생애 누적) 순차 해금 — 환생하면 다시 잠김.
            파워 2배씩 / 조건 1·3 사다리. 월드 첫 패드는 조건 0
운동기구     환생 수로 해금(환생해도 유지) + 로벅스 전용 공허. 기구 위 클릭에만 배수
월드 1       25층. 클리어 시 자동 전환.
            다음 월드 없으면 진행 벽 막힘 (정식 동작)
커브         HP 세그먼트(값은 WorldConfig — 2026-10-21 확정), 보상 고정 2.7. 정지선 37%
목표 성공률   구간별 95% / 65~85% / 40~55%
```

⚠️ 이 목록은 "무엇이 결정됐는지"의 색인이다.
   수치와 근거의 원본은 `DESIGN.md` — 여기로 복사하지 말 것.

### Phase 4-2 — 성장 구현 (코드)

착수 순서대로. 앞이 뒤의 선행 조건이다.

```
a  진입점 배선          ✅  2026-10-20 진행 벽(3c)으로 완료
a2 블록 렌더링 클라 이관 ✅
a3 입장 게이트 + 런 생명주기 ✅  2026-10-21 Play 검증 (아래 4-2-a3)
b  클릭 파워 패드        ✅
c  레벨 + 커스텀 스피드  ✅
d  RebirthService       ✅  2026-08-27 Play 검증 (잔여 1건 — 아래 참조)
e  WarpService          ✅  2026-08-28 Play 검증
e2 근접 자동 공격        ✅  2026-08-28 Play 검증 (747 passed / 0 failed)
f  실측 튜닝            ◐  시뮬레이션 기준 완료 (HP 곡선 · 운동기구 · 패드 가격). 실플레이 대기: 패드 시작 파워 · 워프 가격
```

✅ `a`는 더 이상 ◐가 아니다. 수령 발판(3b)·진행 벽(3c) 파트가 `cashout()`·`advance()`를
부르고, 입장 게이트(a3)가 `startRun()`을 부른다. 파트는 지금 코드가 세우는 임시 모양이고
디자인 담당 에셋으로 교체할 수 있다(→ `docs/UI_ASSET_SPEC.md` "5-1"). d·e(환생·워프)의
진입점은 여전히 Phase 6 UI 몫이다.

각 항목의 **[착수 전 확정]** 은 설계가 덜 끝난 부분이다. 지금은 근거가 없어
정할 수 없고, 해당 모듈 구현 직전에 정한다. 미리 찍어두면 근거 없는 수치가
코드에 박힌다.

#### 4-2-a. 진입점 배선 [선행 조건] ✅ 완료

**2026-09-04 Play 검증.** 아레나 3D 배치가 실물에서 돌았다.

```
✅ 원점 이동        패드가 스폰 구역으로 (X -380~-104). PadService/Attack 테스트 무영향
✅ ArenaConfig      좌표 정본. 1차 상수 셋(STAGE_WIDTH/GAP_WIDTH/SPAWN_X)에서 전부 파생
✅ 3a 스폰·경계     SpawnLocation + 경계 벽 + 어깨 벽
✅ 3b 수령 발판     밟으면 지급된다 — 로그 실측
                    reason=challenge_cashout_cashout_pad_stage_1, 한 줄만(디바운스 동작)
✅ 3d 스폰 복귀     수령·실패·포기(환생·런 중 사망)가 ChallengeService.endRun 하나를 지난다
                    수령 뒤 dist=399.4 관측
✅ 3c 진행 벽       걸어서 통과하면 advance — 2026-10-20 Play, 1→8층 층마다 1회·거부 0줄
                    클라 렌더 벽(막기·표시) + 서버 트리거(판정 신호) 두 파트
✅ 3a 보강 바닥     스폰 한 장 + 챌린지 구간을 파트 상한으로 나눈 여러 장, 먼 층도 바닥 위
```

**3c 결과 (2026-10-20 ~ 10-21).** 커밋 `af70b06`(계산 계층 — 크기 파생 · `AdvanceWallView` ·
`LevelConfig` 깊이 소스) → `d6fd191`(`AdvanceWallService` 트리거 · `AdvanceWallRenderer` ·
벽 중심 좌표 계약) → `b5f7e18`(바닥 분할) → `5bebdf2`(`ADVANCE_VERIFY_ENABLED` 잔재 제거 —
벽이 진입점을 대신한다). 구조와 근거는 `DESIGN.md` "1. 챌린지 > 진행 벽".
✅ 닫힌 벽 막힘은 2026-10-21 환생 직후 Play에서 관측했다(→ `docs/PENDING.md` 해소 기록). ⚠️ 최종층 벽은 **아직 관측하지 못했다** (→ `docs/PENDING.md` 미결).

✅ **선행 조건이던 4-2-a2b가 끝났다** (2026-09-05). 블록이 스테이지 중심으로 가고
서버 거리 판정도 같은 자리를 기준으로 잰다 — "통과하면 다음 블록이 정면에 있다"가
성립한다. 좌표는 `ArenaConfig.getAdvanceX()`에 이미 있다.

벽 개폐는 블록(4-2-a2)과 같은 이유로 **클라 렌더링**이다 (→ `DESIGN.md` "1. 챌린지 > 진행 벽").

관련 커밋: `c9d0698` `87e72bb` `e612268` `fde74f8` `437590f` `0504a46` `0534ea8`

수령·진행이 화면 UI 버튼이 아니라 3D 오브젝트이므로
(`DESIGN.md` "1. 챌린지 > 선택 방식"), 진입점이 서버 측 Touched/판정이 된다.

```
발판 Touched → ChallengeService.cashout(player, source)
벽 통과      → ChallengeService.advance(player)
```

- 서버 런 상태(`run.cleared`)로 판정. Touched는 신호일 뿐 권한이 아니다
- 런당 1회 처리 보장 (`run.settled` 플래그, 발판·벽 공유)
- ~~`ChunkBreakerDemo`를 대체할 서버→클라 RemoteEvent 배선~~ ✅ **완료**
  — `src/client/Net/RemoteReceiver.client.lua`가 존재하고 동작한다.
  2026-08-28 Play 로그에 `RunStateChanged` 수신이 찍혔다.
  ⚠️ 배선이 끝났다고 `ChunkBreakerDemo`가 지워지는 것은 아니다 —
  3-2에 자동 테스트가 없어 그 파일이 **클라 연출의 유일한 육안 확인 수단**이다
  (→ `docs/PENDING.md` 잔재)

⚠️ `cashout()`은 Touched 없이도 호출 가능해야 한다.
   자동 수령 게임패스와 자동 진행 모드가 나중에 직접 호출한다.

**[확정됨]** 자동 진행은 캐릭터를 이동시키지 않는다. 서버가 `advance()`를
직접 호출한다. 목표층은 유저가 지정하고 시스템은 안전선만 제시한다.
근거와 상세 → `DESIGN.md` "1. 챌린지 > 자동 진행 모드"

#### 4-2-a2. 블록 렌더링 클라 이관 ✅ 완료

블록이 전원 같은 좌표에 서서 2인 이상이면 겹치는 문제를 푼다.

**원래 "개인 구역(플레이어별 월드 공간)"으로 잡혀 있었다. 그 방향을 폐기했다.**

레퍼런스 실측에서 다른 해법이 나왔다 — 스테이지는 전원이 공유하고, 다른 플레이어의
캐릭터는 보이지만 **그가 부수는 블록은 아예 보이지 않는다.** 각자 자기 블록만 본다
(→ `DESIGN.md` "11. 레퍼런스 출처 > 측정 범위").

그래서 서버가 블록 모델을 만들지 않고 각 클라가 자기 것만 만든다. 얻은 것:

```
서버 블록 파트   30명 × 7블록 × 64큐브 = 13,440 → 0
구역 배정·칸막이·좌표 오프셋   전부 불필요
블록 좌표        원점 고정 그대로 (겹칠 대상이 없다)
4-2-a 배선       안 뜯음 (패드·수령 발판·진행 벽은 공용)
```

패드 해금 상태는 `lifetimeBlox` 기반 개인값이므로 서버가 Touched 시점에 판정한다.
파트는 한 세트뿐이라 개인 구역이 필요 없다.

- `Shared/BlockLayout.lua` 신설 — `computeLayout`이 서버에 있으면 클라가 좌표를 못 구한다.
  좌표를 전송하지 않고 양쪽이 `count` 하나로 각자 계산한다
- `Shared/BlockModelBuilder.lua` 신설 — 순수 생성 로직. 템플릿 위치가
  `ServerStorage` → `ReplicatedStorage.BlockModels`로 이동(클라는 ServerStorage를 못 본다)
- `Server/Systems/BlockSpawner.lua` 삭제 — 서버가 모델을 안 만든다
- 시드 전달은 `RunStateChanged` payload에 `seeds` 추가 (채널을 늘리지 않았다.
  근거는 `Shared/Remotes.lua`의 payload 주석)

번호를 a와 b 사이에 끼운 이유: 4-2-a에서 드러났고 4-2-b의 선행 조건이라 그 사이가
제자리인데, b~f를 밀면 다른 절의 참조(`Phase 4-2-f` 등)가 같이 어긋난다.

#### 4-2-a2b. 블록을 스테이지 중심으로 이동 ✅ 완료 (Play 검증됨)

**2026-09-05 구현.** `e2d5b4f`(계산 계층) + `cdc44a6`(판정 원점 + 렌더 셋 + 테스트).
**2026-09-06 Play 검증 완료.** 진행 벽(3c)이 없어 `Bootstrap`의
`ADVANCE_VERIFY_ENABLED`(`5f908fb` + `dfee635`)가 벽을 대신했다. 플래그는 3c 완료 뒤
`5bebdf2`에서 지웠다 — 지금은 벽이 진입점이다.

```
[Bootstrap][ADVANCE] stage=1->2 x=120.0 result=ok
[Bootstrap][ATTACK]  result=ok dist=80.1/92.8 (in)
```

⚠️ **두 줄이 함께 있어야 검증이다.** 첫 줄은 층이 바뀌었다는 것만 말하고, 판정과
렌더가 **둘 다** 따라왔다는 것은 둘째 줄의 `dist`가 말한다 — 스테이지 1 입구에서
나온 값과 같은 값이 스테이지 2 입구에서 재현됐다(같은 상대 위치이므로 같아야 한다).
한쪽만 옮겨졌을 때의 네 갈래는 `docs/PENDING.md` 해소 기록에 있다.

**같은 Play에서 테스트 6건이 fail로 나왔다.** `AttackServiceTests` 66 passed /
3 failed, `BlockServiceTests` 48 passed / 3 failed. 여섯 건 전부 **테스트 쪽**
문제였고 판정 코드는 건드리지 않았다 — `733e060`. 스테이지 1(X=0)은 전부 통과하고
오프셋이 붙는 층에서만 깨졌다: 위 ⚠️의 "1층만 보면 멀쩡해 보인다"가 게임이 아니라
테스트에서 실제로 일어난 사례다. 원인과 처리는 `docs/PENDING.md` 해소 기록·함정 절.

✅ **2026-09-06 Play에서 6건 전부 사라졌다.** `AttackServiceTests` 73 · 
`BlockServiceTests` 51로 둘 다 0 failed다(위 개수는 수정 **전** 값이다). 그 Play가
전량 실측이라 "테스트 현황"의 합계 줄도 이때 처음 실측으로 채워졌다.

```
BlockLayout.getStageOrigin(stage)     유일한 유도처. 200을 여기서만 계산한다
computeLayout(count, stage?)          그 원점을 더해 돌려준다
AttackService                         clusterOriginFor(run.stage) — 같은 함수
BlockService.buildBlockSet            stage를 좌표까지 실어보낸다
RemoteReceiver.buildModels            같은 함수로 클라 렌더
BlockModelGenerator.previewLayout     stage 선택 인자 (커맨드 바 도구라 사슬이 없다)
```

⚠️ **넷이 같은 함수를 통과하는 것이 이 작업의 전부다.** 한 곳이라도 자기 식으로
계산하면 "블록이 보이는데 안 맞는" 상태가 되고, 그 증상은 층을 옮겨야만 나타나서
1층만 보면 멀쩡해 보인다.

⚠️ 판정 반경 92.8은 안 건드렸다. `OUTER_RADIUS`가 클러스터 **중심으로부터의** 거리라
클러스터가 어디로 가든 같다 — 원점만 움직였다.

--- 이하 착수 당시 기록 ---

블록이 **어느 층이든 원점(X=0) 한 자리에** 섰다. `BlockLayout.computeLayout`이
클러스터 안의 상대 좌표만 주고 stage 오프셋을 받지 않기 때문이고,
서버(`BlockService`)도 클라(`RemoteReceiver`)도 그 값을 그대로 쓴다.

4-2-a에서 아레나가 +X로 늘어서면서 이것이 문제가 됐다. 스테이지 N의 블록 중심은
`ArenaConfig.getStageCenterX(N)` = 200×(N-1)이어야 하는데 실제로는 전부 0이다.
그래서 **진행 벽을 세워도 통과한 자리에 다음 블록이 없다** — 뒤에 있다.

```
지금    스테이지 1·2·3 블록이 전부 X=0
필요    스테이지 N 블록이 X = 200×(N-1)
```

⚠️ **"판정 좌표 = 표시 좌표" 계약이 얽힌다.** `BlockLayout.lua` 상단이 못박은
것이고, 오프셋을 한쪽에만 더하면 서버의 "가까운 블록부터" 판정이 통째로 틀어진다.
서버·클라가 **같은 함수로 같은 오프셋**을 얻어야 한다.

⚠️ `AttackService`의 거리 판정 원점도 함께 옮겨야 한다. 지금은 클러스터 중심이
원점이라는 전제로 거리를 재는데, 스테이지 3에 있으면 원점에서 400 떨어져 있다 —
그대로 두면 어느 층에서든 `out_of_range`가 된다.
판정 반경 자체(`AttackConfig.getRadius()`, 92.8)는 건드릴 일이 없다. 스테이지 폭
160의 절반보다 크다는 관계는 원점이 어디든 그대로다.

⚠️ 오프셋을 `BlockLayout.computeLayout`에 넣을지, 부르는 쪽에서 더할지는 착수 시
정한다. 그 함수에 `player` 인자를 붙이지 말라는 경고는 여전히 유효하다 —
stage는 플레이어별 값이 아니라 런 상태값이므로 그 경고와 충돌하지 않는다.

번호를 a2 뒤에 붙인 이유: 같은 "블록이 어디에 서는가" 문제의 연장이고,
4-2-a의 남은 조각(3c 진행 벽)이 이것을 기다렸다 (3c 완료 → 4-2-a 절).

#### 4-2-a3. 입장 게이트 + 런 생명주기 ✅ 완료

**2026-10-21 Play 검증.** 런이 언제 서고 언제 끝나는가를 유저 행동에 묶었다.
규칙과 근거는 `DESIGN.md` "1. 챌린지 > 런 시작".

```
✅ 입장 게이트      지나는 순간 1층 런 (EntranceGateService)      5af8110
                    걸어서 통과: start timeLeft 20.0 → 1층 클리어 때 19.8
✅ 환생 런 미시작   RebirthService 9단계(startRun) 삭제            70c9865
✅ 사망 = 포기      Humanoid.Died → abandonRun (RunDeathService)   70c9865
                    Esc 리셋: abandon 통지 1회 · 스폰 리스폰
✅ 발판 층 일치     밟은 발판 층 ≠ 런 층이면 무시                  dbd7411
                    2층 런에서 1층 발판 위: cashout 0 / 2층 발판: 1회
✅ 잔재 제거        DRONE_VERIFY_ENABLED · KEEP_RUN_ALIVE           5195114
```

`Bootstrap` `VERIFY_CHALLENGE`는 이제 `startRun`을 직접 부르지 않는다 — 캐릭터를 게이트
앞에 세우고 서버 `Humanoid:MoveTo`로 지나가게 한 뒤 게이트가 세운 런을 기다린다.
그래서 매 Play가 게이트를 저절로 검증한다(로그 "게이트가 런을 세움 = true").

#### 4-2-b. 클릭 파워 패드 ✅ 완료

힘 성장의 주 수단. 이것이 없으면 `RebirthService` 검증이 불가능하다.
`WorldConfig`에 패드 세트 필드(`clickPadSet`)를 추가했다.

**[확정됨]** 파워는 세팅 방식(누적 아님).
수치는 `ClickPadConfig.lua` / `WorldConfig.clickPadSet`,
근거는 `DESIGN.md` "클릭 파워 패드"

⚠️ 시작 파워는 근거가 약한 임시값이다. 4-2-f 튜닝 대상.
⚠️ 선행 조건 4-2-a2는 완료됐다. 블록이 클라 렌더링이 되면서 개인 구역이 불필요해졌고,
   패드도 공용 파트 한 세트로 두고 서버가 Touched 시점에 개인 해금 여부를 판정한다.

**[확정됨]** 선택 패드 저장 방식, 자동 클릭 주기
→ `DESIGN.md` "클릭 파워 패드"

**[확정됨]** 펀치 속도 → **`Shared/Config/AttackConfig.lua`** (정본이 옮겨졌다, `d153228`)

⚠️ 여기서 `DESIGN.md` "클릭 파워 패드"를 가리키지 않는다. 그 절이 펀치 속도를
수동 클릭 상한과 나란히 담고 있는 것은 **문서상의 사고이고 트랙이 다르다:**

```
수동 클릭 상한 10/sec   힘 트랙        오토마우스 방어선 (수익 모델 상수)
펀치 속도      2/sec    블록 공격 트랙  밸런스 값
```

전자는 올리면 자동 클리커 게임패스의 가치가 깎이고, 후자는 20초 안에 총HP를
깎을 수 있는지를 정한다. 성격이 정반대다.
`DESIGN.md` 본문 분리는 `4819ec8`에서 완료됐다 → `DESIGN.md` "펀치와 딜 총량"

#### 4-2-c. 레벨 + 커스텀 스피드 ✅ 완료

`WalkSpeed` 서버 권위 검증.

**[확정됨]** 레벨 = 힘의 지수 (N=1). 최대속도는 상한 클램프.
→ **2026-10-24 사람 결정 L1로 대체:** 레벨 = floor(log₂(힘)) — 힘 2배마다 +1. 이동 속도 업그레이드 삭제(L3). Phase 7 #13
수치와 근거 → `DESIGN.md` "레벨"

**진행 상태** — 완료 (2026-08-26 Play 검증). `LevelConfig` · `SpeedService` · Remotes 배선.

커스텀 스피드 채널 2개(`SpeedRequest` / `SpeedApplied`)와 수신부
`SpeedRequestService`, 클라 송신부 `SpeedInput`까지 붙었다.
값은 **절대값**이고 **세션 메모리뿐**이다 — 프로필에 저장하지 않으므로
schemaVersion을 올릴 일이 없다 (→ `DESIGN.md` "커스텀 스피드").

⚠️ UI는 없다. Phase 6에서 `SpeedInput.request()`를 부르는 입력칸이 붙는다.
그때까지 요청 경로의 관측 지점은 Bootstrap VERIFY print의 `req=` 필드다.

#### 4-2-d. RebirthService ✅ 완료

**검증**: 환생 후 배수가 정확히 적용된다.

**[확정됨]** 1000 미만 환생은 거부한다(`RebirthConfig.canRebirth`).
거부는 사유 코드 문자열을 반환하고 표시 문구는 UI가 매핑한다 —
이 규약은 4-2-e 워프의 블럭스 부족 거부에도 그대로 쓴다.

**[확정됨]** 환생 배수는 **획득량**에 곱한다(보유 힘 아님).
곱셈은 힘 지급 게이트 한 곳에서만 하고 결합은 `StrengthMultiplier.compute`가 맡는다.
근거 → `DESIGN.md` "3. 화폐와 배수"

**진행 상태** — ✅ 완료 (2026-08-27 Play 검증).
Prompt 1(순수 계층) · Prompt 2(RebirthService 본체) · Prompt 3(Bootstrap 배선).

검증 근거: **REBIRTH_VERIFY 1회 점등 — WalkSpeed 36.0 → 16.0, max와 일치. 배선 정상.**

⚠️ **2026-10-21 정정 — 환생은 런을 세우지 않는다.** 원래 마지막 단계(9)가 1층 런을
세웠으나 지웠다(`70c9865`). 환생은 진행 중 런을 버리고(3단계 → 스폰 복귀) 속도를
재적용하는 데서 끝나고, 다음 런은 입장 게이트가 세운다(4-2-a3). 같은 날 개발 계정
실제 환생 1회로 확인: 환생 뒤 런 시작 줄 0, WalkSpeed 36.0 → 16.0.

진입점(3D 파트 · Remote)은 아직 없다. 환생을 부르는 경로는 Bootstrap의
`REBIRTH_VERIFY_ENABLED` 블록 하나뿐이고, 진입점은 Phase 6 UI 또는 별도 파트
작업에서 붙인다 — 지금 만들면 디자인 담당 에셋 명세가 없어 임시 파트가 굳는다.

✅ **`StrengthMultiplier` 배선 — 해소됨.** 2026-08-28 조사에서 발견돼 같은 날
`4fceb7e`에서 배선됐다. 검증 상태의 원본은 `docs/PENDING.md`다 — 여기에 상태를 적지 않는다.

위 **[확정됨]** 계약은 그대로 유효하다 — 배수 적용 지점은 **힘 지급 게이트 한 곳**이고
결합은 `StrengthMultiplier.compute`가 맡는다.

⚠️ **교훈 — 문서가 [확정됨]으로 적은 것과 호출자가 존재하는 것은 다르다.**
`compute`는 계약대로 만들어져 있었으나 호출자가 코드 전체에 0이었다.
`SpeedService.onRebirth`가 호출자 없이 남아 있던 것과 **같은 종류의 사고**이고,
배수가 안 붙어도 힘은 멀쩡히 오르므로 **플레이로는 발견되지 않는다.**
[확정됨]을 근거로 삼을 때는 호출자가 있는지를 함께 확인할 것.

#### 4-2-e. WarpService ✅ 완료

**[확정됨]** 절대 기준 `cost(목표층)`. 현재 위치를 참조하지 않는 순수 함수다.
비용은 지수.

거리 기준을 버린 이유: 거리 기준은 "현재 위치"를 알아야 성립하는데,
워프가 진행 상태를 참조하는 순간 `maxStage`와 얽힌다. `maxStage`는 환생 시
리셋되므로(→ `DESIGN.md` "3. 화폐와 배수 > 환생"), 환생 직후에는 이미 지나온
구간이 "안 가본 구간"으로 보여 워프 비용이 헐값이 된다. 힘은 환생 배수로
세진 상태이므로 진행이 순간적으로 뚫린다.
근거 → `DESIGN.md` "3. 화폐와 배수 > 블럭스 소비처"의
"워프는 진행 상태를 참조하지 않는다" 문단

⚠️ 남은 것은 지수의 밑과 기준값이다. 이건 4-2-f 실측 튜닝 대상이라
지금 정하지 않는다 — 근거 없는 수치가 코드에 박힌다.

**진행 상태** — ✅ 3단계 전부 완료 (2026-08-28 Play 검증).

```
Prompt 1  순수 계층   8f243e2   Shared/Config/WarpConfig.lua + WarpConfigTests
Prompt 2  서비스      76223f6   Server/Systems/WarpService.lua + WarpServiceTests
Prompt 3  배선        04c9dfd   Bootstrap의 WARP_VERIFY 블록 (검증 전용)
```

검증 근거: **차감분 900 = `cost(3)` 일치, 런이 3층에 섬(`cleared=false timeLeft=20.0`).**
클라 `RunStateChanged`가 `stage=3 reward=7.29`로 따라붙었고 이 값이 `CurveReport`의
3층 보상과 일치한다 — **stage 숫자만 바꾼 것이 아니라 목표층의 진짜 런이 섰다는 증거다.**
전체 667 passed / 0 failed 유지(Bootstrap 수정이 다른 VERIFY 블록에 영향 없음).

진입점은 **아직 없다.** 워프를 부르는 경로는 Bootstrap의 `WARP_VERIFY_ENABLED` 블록
하나뿐이고, 목표층은 그 안에 하드코딩(3층)돼 있다. 3D 파트나 Remote는 만들지 않았다 —
진입점은 Phase 6 UI(텔레포트 버튼 → 스테이지 선택창)에 붙인다
(4-2-d 환생과 같은 판단이다).

✅ **2026-10-22 진입점이 붙었다 (f4fe428, 지시서 #6).** 월드·워프 창 → `WarpRequest` →
`WarpRequestService`(빈도 상한) → `WarpService.warp(player, stage, "ui")`. 서버가 다시 판정한다.
W1(런 중 거부) · W2(차감 → 목표층 입구 이동 → 런 시작)가 함께 들어갔다 — 규칙은 `DESIGN.md` "워프 실행 규칙".
Bootstrap `WARP_VERIFY_ENABLED` 블록은 같은 커밋에서 지웠다(잔재 조건 "Phase 6 UI 진입 후" 충족).

`cost(목표층)`은 수식이고 `canWarp(보유블럭스, 목표층)`이 정책이다. 범위 밖 층은
`cost`에서 값이 나오고 `canWarp`이 거부한다 — 상한은 숫자가 아니라
`StageConfig.hasStage`를 통해 `WorldConfig`에서 파생되므로 월드 2가 추가되면
코드 수정 없이 상한이 따라 올라간다.

거부 사유 3종(`invalid_stage` · `stage_out_of_range` · `insufficient_blox`)은
`WarpConfig`에 정의한다. 4-2-d와 달리 Config가 사유를 갖는 이유: 워프는 셋 중 둘이
블럭스와 무관하게 stage만 보고 판정되므로, 판정 주체와 사유 이름이 갈라지면
사유를 하나 늘릴 때 두 파일을 고쳐야 한다. Prompt 2의 `WarpService`는 재공개만 한다.

⚠️ **호출자 계약 (Prompt 2에서 지켰다).** `WarpService`는 검증되지 않은 입력에 `cost`를 직접
부르지 않는다. 반드시 `canWarp`을 먼저 통과시키고 그 반환값으로 받은 비용을 쓴다.
목표층은 Phase 6 UI에서 오고 클라가 보낸 값은 전부 검증 대상이다
(CLAUDE.md 절대 규칙 3). `cost`는 nil·소수·0·음수에 `error`를 던지지만
`canWarp`은 같은 입력을 `invalid_stage`로 접는다 —
사유 코드로 접혀야 할 것이 서버 에러가 되면 안 된다.

#### 4-2-e2. 근접 자동 공격 (AttackService) ✅ 완료

**2026-08-28 RC Play 검증 완료. 747 passed / 0 failed (18개 파일).**

검증된 것:

```
힘 → 데미지 경로    실물에서 돈다. dmg = str (5.513000e+3)
                    펀치 속도가 1회 데미지에 곱해지지 않았다 — 이중 계산 없음
timeLeft 동결       처음 관측됐다. 20.0이 아니라 17.9 / 19.9 / 19.8
                    HUGE_DAMAGE 제거로 중간 클리어가 실제로 발생했다
환생 배수           클릭 획득량에 붙는다. mult=1.000000e+1 (rebirths=9)
                    클릭 1회 배치 +80 / 2회 배치 +160 — 배치당 통과 횟수에 비례
판정 반경           동작한다. dist=4.3~6.0 (in), result=ok
배선                초기화 로그와 result 전이(ok → cleared → no_run) 확인
cashout             증가분 = 보상액 일치, 런 종료 확인
```

✅ **`result=out_of_range` 실물 관측됨** (2026-09-04, 2026-10-21 재관측 — 반경 밖 ↔ 안 전이).
**거리 폴링을 택한 근거 자체**라 남겨 둔다 — 반경이 아레나를 덮어버리면 "이름만 거리 폴링인
상시 발동"이 되고, 그것을 가르는 것은 이 로그 한 줄뿐이다 (상태 원본 → `docs/PENDING.md`).

⚠️ **이 작업은 지금까지 어느 Phase에도 배정된 적이 없다.**
4-2-b가 펀치 속도 수치만 **[확정됨]** 으로 정하고 구현 절을 만들지 않았고,
성격상 Phase 3-3(챌린지) 소관이었으나 그때 누락됐다.
2026-08-28 조사에서 4-2-f 착수 불가의 원인으로 드러나 여기에 세운다.

번호가 `e2`인 이유: 4-2-f 앞에 와야 하는데, b~f를 밀면 다른 절의 참조가
같이 어긋난다. 4-2-a2를 a와 b 사이에 끼웠던 것과 같은 처리다.

**힘 → 데미지 경로가 통째로 없다.** `ChallengeService.applyDamage`의 실호출자는
Bootstrap `VERIFY_CHALLENGE` 한 곳뿐이고 넘기는 값은 힘과 무관한 상수다.
하류(`BlockService`의 오버플로우 처리)는 완성돼 있고 **상류만 비어 있다.**

내용:

- 펀치 주기 루프 → **그 시점에 거리 판정** → `힘 × 펀치` → `ChallengeService.applyDamage`
  (순서가 뒤집힌 것은 의도다. 아래 **[확정됨]** 참고)
- `PUNCH_SPEED_BASE = 2` / `PUNCH_SPEED_MAX = 5`를 새 Config로 분리한다.
  현재 `DESIGN.md` 산문에만 있어 하드코딩 금지 규칙(CLAUDE.md "작업 방식")에 걸린다

##### [확정됨] BlockDamaged를 AttackService가 발신하지 않는다 (2026-08-28)

`ChallengeService.applyDamage`가 **이미** `notifyBlockDamaged`를 발신한다(`:284`).
클리어 판정 · `maxStage` 갱신 · `RunStateChanged` 통지도 전부 하류가 이미 한다.
`AttackService`는 "언제 얼마의 데미지를 넣을지"만 정하고 `Remotes`를 require하지도 않는다.

⚠️ **중복 발신은 파편 연출이 두 배로 도는 것으로 끝나지 않는다.**
파편 상한 200개와 오브젝트 풀링이 **실제 파괴량 기준으로** 설계돼 있어서
(CLAUDE.md 절대 규칙 4), 발신이 두 배면 풀이 예상의 절반 지점에서 마른다.
증상은 **"고층에서만 파편이 안 보인다"** 로 나타나고,
원인이 발신 중복이라는 것을 파편 코드에서는 찾을 수 없다.

⚠️ **이 절에는 2026-08-28까지 정반대의 서술이 있었다** —
"`BlockDamaged` 발신도 여기가 맡는다. 수신부와 채널 정의는 이미 있다 —
**발신자만 없는 상태다**". 사실이 아니었다. 발신자는 처음부터 있었고,
없던 것은 `applyDamage`의 **실호출자**였다.
그 문장을 근거로 작업하면 위의 이중 발신을 만들게 되므로 지웠다.
(같은 서술이 다른 절에 복제돼 있지는 않았다 — 문서 전체 검색으로 확인했다)

근거 → `DESIGN.md` "2. 블록 > 공격 방식" — 블록은 근접 시 자동으로 공격되며
클릭 입력이 아니다. **클릭은 힘 트랙 전용이다.** 두 트랙이 원래 별개라는 것이
이 절이 따로 필요한 이유다.

##### [확정됨] 발동 조건 — 거리 폴링 (2026-08-28)

**상시 발동이 아니다.** 캐릭터가 판정 반경 안에 있을 때만 데미지가 들어간다.

⚠️ **거리 체크는 펀치 시점에 수행한다. 별도 폴링 루프를 두지 않는다.**
펀치 속도 2회/초면 0.5초마다 한 번 거리를 재고, 반경 밖이면 **그 펀치를 스킵한다.**

루프를 따로 두면 `SpeedService` 폴링(1.5초)과 주기가 어긋나
**"동결 1초 < 주기 1.5초"와 같은 종류의 타이밍 함정이 다시 생긴다** —
그 함정은 4-2-e에서 워프 동결을 포기하게 만든 바로 그 문제다
(→ `docs/PENDING.md` "워프 후 1초 동결").

##### [확정됨] 판정 반경 — BlockLayout 파생, 층 무관 고정 (2026-08-28)

**층별로 변하지 않는다. 항상 고정이다.** 기준은 최대 배치(블록 16개 이중 원)의
최외곽이며, 여기에 마진을 더한다.

⚠️ **반경 값을 상수로 하드코딩하지 말 것.** `BlockLayout`에서 파생시킨다.
배치가 바뀌면 반경이 따라 움직여야 한다 — 워프 상한을 `WorldConfig`에서
파생시킨 것과 같은 원리다.

마진은 **"표준"** 수준으로 확정했다. 블록 둘레를 한 바퀴 돌아다녀도 유지되고
아레나를 벗어나면 끊기는 정도다.

⚠️ **발판·벽 최소 깊이 8 studs와 숫자가 비슷하더라도 근거가 다르다.**
그쪽은 고속 이동 시 `Touched` 관통을 막으려고 나온 값이고 근접 판정과 아무 관계가 없다.
**두 값은 별개 Config에 두고 서로 참조하지 않는다.**
발판 깊이를 바꿀 때 반경이 따라 움직이면 안 된다.

⚠️ 마진은 파워 1과 **같은 성격의 임시값**이다.
4-2-f 실측 튜닝 대상이다 — 확정값으로 취급하지 말 것.
(`bloxBase` = 1은 여기 포함되지 않는다 — 2026-08-30에 확정값으로 종료됐다. 아래 4-2-f 절 참조)

##### [확정됨] float32 경계 — 정확히 반경인 점은 런타임에 존재하지 않는다 (2026-08-28)

RC Play에서 `AttackServiceTests` 경계 케이스 2건이 실패했고, 임시 프로브로 원인을 확정했다.

```
getRadius() 원본 double   92.799999999999997
Vector3에 넣었다 뺀 값     92.800003051757812
차이                      3.05e-06
isInRange(잰 거리)        false
isInRange(반경 double)    true      ← 판정 함수에는 결함이 없다
```

**Roblox `Vector3` 성분은 float32이고 `AttackConfig.getRadius()`는 float64다.**
반경을 `Vector3`에 넣으면 float32 격자로 올림되어 반경보다 커진다.
즉 **테스트가 런타임에서 표현 불가능한 점을 찍고 있었다** — 코드 결함이 아니었다.
해법은 경계를 **float32 이웃 두 점**(반경 바로 아래 = 안 / 바로 위 = 밖)으로 재정의하는 것.
런타임이 도달 가능한 가장 가까운 두 점이라 "경계는 이하" 계약은 그대로 검증된다.

⚠️ **4-2-f에서 걸릴 함정 — 범인은 마진이 아니라 `OUTER_RING_MULT`다.**
`BLOCK_SPAN × 3.8 = 60.8`의 `.8`이 이진수로 떨어지지 않아 **마진 배율을 무엇으로 바꿔도
반경에 `.8`이 남는다.** 이웃값을 상수로 적었다면 마진을 튜닝할 때마다 이 테스트가
이유 없이 색을 바꿨을 것이다. `getRadius()`에서 파생시켰으므로 **이제 그런 일은 없다.**

⚠️ 검토했으나 택하지 않은 것 — 다시 제안하지 말 것:
제곱 비교(순서를 보존하므로 이 실패를 못 고친다) · 경계를 피하고 안/밖만 재기(검증 축소) ·
`isInRange`에 ε 허용치(`AttackConfig` 상단이 경계하는 "부동소수가 판정을 정하는 자리"를
코드로 들이는 것) · `OUTER_RING_MULT` 조정(테스트를 위해 게임 밸런스를 바꾸는 것).

##### [확정됨] Config 위치 — AttackConfig 신설 (2026-08-28)

펀치 속도와 반경 마진은 **`Shared/Config/AttackConfig.lua`를 신설해** 그곳에 둔다.

⚠️ **`ClickPadConfig`에 얹지 않는다. 두 값은 트랙이 다르다:**

```
수동 클릭 상한 10/sec   힘 트랙       오토마우스 방어선 (밸런스 값이 아니다)
펀치 속도      2/sec    블록 공격 트랙  밸런스 값
```

`DESIGN.md`에서 둘이 나란히 적혀 있는 것은 **문서상의 사고다.**
그 배치를 코드가 따라가면 트랙 구분이 코드에서도 흐려진다.

##### [확정됨] 기존 파일 경계 (2026-08-28)

**`ChallengeService`는 열지 않는다.** `AttackService`가 런 시작·종료를 통지받는 대신
**자기가 런 상태를 읽는다.** `applyDamage` 때문에 어차피 `ChallengeService`를
require하므로 의존이 늘지 않고, Play 검증이 끝난 파일을 건드리지 않아도 된다.

**Bootstrap `VERIFY_CHALLENGE`는 `HUGE_DAMAGE`만 제거하고 런은 유지한다.**
블록을 세우는 것까지만 하고 데미지는 `AttackService`에 맡긴다.

```
통째로 끄면   기존 진입점 검증이 관측 밖으로 나간다
그대로 두면   한 프레임에 전 블록이 사라져 새 공격 경로가 도는지 보이지 않는다
```

이 변경이 `docs/PENDING.md`의 **`timeLeft` 동결 확인**을 비로소 검증 가능하게 만든다.

##### 구현 결과 (2026-08-28)

```
4fceb7e  StrengthMultiplier 배선 (4-2-d 잔여)
d153228  AttackConfig 순수 계층 + BlockLayout.OUTER_RADIUS 노출
0c389d0  AttackService + Bootstrap 배선
```

**판정 반경 92.8 studs (층 무관 고정).** 전부 파생이며 상수로 적힌 곳이 없다:

```
최외곽 링 중심   60.8 = BLOCK_SPAN(16) × OUTER_RING_MULT(3.8)
블록 바깥면      68.8 = 60.8 + BLOCK_SPAN/2      ← 반경 기준점
마진             24.0 = BLOCK_SPAN × 1.5
판정 반경        92.8 = 68.8 + 24.0
```

기준점이 중심이 아니라 **바깥면**인 이유: 마진 값이 "블록 표면에서 걸어나갈 수 있는
거리"로 곧이곧대로 읽혀야 한다. 중심 기준이면 Config에 적힌 24와 실제 여유 16이
`BLOCK_SPAN/2` 만큼 어긋나고, 이 값은 4-2-f에서 손으로 만질 값이라 만질 때마다 암산이 낀다.

⚠️ **마진 배율을 1.0으로 내리지 말 것.** 반경이 84.8이 되어 패드 1 근접 모서리(84.8)와
**정확히 같아진다** — 부동소수 비교가 게임 판정을 정하는 자리가 된다.

**실측 거리** (원점 = 블록 클러스터 중심):

```
패드 1   중심  88.8   근접 모서리  84.8   ← 반경 안. 24개 중 유일
패드 2   중심 100.8   근접 모서리  96.8   ← 여기부터 밖
패드 24  중심 364.8   근접 모서리 360.8
```

패드 24개 중 **23개가 반경 밖이다.** 이것이 마진 1.5를 고른 근거다 — 반경이 아레나를
통째로 덮으면 나갈 일이 없어서 **이름만 거리 폴링인 상시 발동**이 된다.
패드 1만 안인 것은 자연스럽다: `basePower`이고 해금 조건이 0이라
"아무것도 고르지 않은 상태"이므로 거기 서 있는 동안 딜이 유지되는 쪽이 맞다.

⚠️ 위 실측은 수령 발판 · 진행 벽 · 스폰 지점 · 물리적 아레나 경계가 **놓이기 전**의 것이다.
그것들은 이제 전부 배치됐다(4-2-a ✅). 배율을 만질 일이 생기면 배율만 만지지 말고
지금 배치에서 실측부터 다시 낼 것.

**구조:**

- **클러스터 원점은 월드 원점 `(0,0,0)`이며 스테이지·월드와 무관하다.**
  `BlockLayout`의 `ring()`이 원점 중심으로 좌표를 만들고, `BlockService`가 그 좌표에
  오프셋을 더하지 않고 그대로 블록 위치로 쓴다.
- **루프는 서버 단일 루프다.** `SpeedService`의 주기 검사와 같은 구조를 따랐다 —
  플레이어마다 `task.spawn`을 걸면 나갈 때 각각 멈춰야 하고 한 번 놓치면 코루틴이 남는다.
- **런 상태는 `ChallengeService.getRunState(player)`로 읽는다.** 이미 있던 공개
  함수라 **`ChallengeService`를 열지 않았다** (Play 검증이 끝난 파일이다).
- **`BlockLayout.OUTER_RADIUS`를 노출했다.** `GROUND_Y_OFFSET`과 같은 이유다 —
  쓰는 쪽이 `BLOCK_SPAN × OUTER_RING_MULT`를 자기 파일에서 다시 계산하면
  최외곽 계산 방식을 바꿨을 때 그쪽만 옛 식으로 남는다.
- **`AttackConfig`의 값은 전부 raw number다.** 반경은 `Vector3`가 float이라 BigNum을
  넣을 수 없고, 펀치 속도는 상한 5가 못박혀 커질 수 없다. BigNum이 되는 지점은
  `힘 × 펀치 데미지`이고 그건 `AttackService`의 몫이다.

**데미지 정의 — 1펀치당 `힘 × 1회분`이다. 초당 환산이 아니다.**

⚠️ **펀치 속도는 주기를 정할 뿐 1회 데미지에 곱해지지 않는다.** 초당 총 데미지가
`힘 × 펀치속도`가 되는 것은 그 횟수만큼 불리는 결과다. 여기서 한 번 더 곱하면
**이중 계산**이 되어 실제 DPS가 속도의 **제곱**에 비례하고, 4-2-f 성공률 계산이
통째로 틀어진다. `AttackServiceTests`가 이 회귀를 잡는다 — 그 케이스를 지우지 말 것.

**`HUGE_DAMAGE` 제거.** 선언·사용 각 1곳뿐이었고 둘 다 없앴다.
`VERIFY_CHALLENGE`는 런을 세우고(2026-10-21부터는 입장 게이트가 세운다) 블록 개수를 찍은 뒤
3초 기다렸다가 클리어 여부를 본다.
통째로 끄지 않은 이유는 런 진입·`getSnapshot`·`cashout` 검증이 관측 밖으로 나가기
때문이고, 그대로 두지 않은 이유는 한 프레임에 전 블록이 사라져 새 공격 경로가 도는지
보이지 않기 때문이다. ⚠️ 캐릭터가 반경 밖이면 **클리어 실패로 빠지는 것이 정상이다.**

**Bootstrap `[ATTACK]` 관측 print** (상시 유지. `req=`·`last=`와 같은 성격):

```
[Bootstrap][ATTACK] <이름> result=ok dist=12.3/92.8 (in) dmg=5.00e3 mult=5 str=5.00e3
```

결과 코드가 바뀔 때만 찍는다 — 초당 2회를 그대로 찍으면 다른 로그가 묻힌다.
RC에서 "딜이 안 들어간다"의 후보 넷을 이 한 줄이 가른다:

```
mult= 이 1인데 환생을 했다   → StrengthMultiplier 경로
result=out_of_range          → 캐릭터가 멀리 있다 (정상일 수 있다)
줄 자체가 안 찍힌다          → AttackService.init 배선
result=no_changes            → 하류가 거부했다
```

서비스와 배선이 한 커밋에 있어 **되돌릴 단위가 없었기 때문에** 당시 배선 전체를
`ATTACK_WIRING_ENABLED`(기본 `true`)로 감쌌다. RC 검증으로 존재 이유가 사라져
`d276e95`에서 **플래그와 분기만** 제거했고 배선 자체는 남아 있다.
(왜 감쌌는가는 다음 미검증 레이어를 어떻게 다룰지의 근거가 된다)

#### 4-2-f. 실측 튜닝

✅ **착수 가능 (2026-08-28).** 성공률 `p = f(힘, 총HP, 20초)`의 `f`가 채워졌고
**실물에서 도는 것까지 확인됐다.**

```
클릭 → 힘        ✅ ClickService
힘 → 데미지      ✅ AttackService (4-2-e2. Play 검증 완료)
데미지 → 블록    ✅ BlockService (오버플로우 포함)
```

⚠️ Phase 3-5가 여기로 이월된 이유는 "힘 항이 비어 있다"였고, 그 뒤 4-2-e2 조사에서
"힘을 데미지로 바꾸는 함수가 없다"로 한 번 바뀌었다. **두 조건 모두 해소됐다** —
`dmg = str`이 Play 로그에 찍혔고 중간 클리어(`timeLeft` 동결)가 실제로 발생했다.

✅ 4-2-e2로 두 조건 모두 해소됐고, `bloxBase` = 1도 확정값으로 종료됐다(아래) — 남는 미결 없음.

⚠️ **측정 전에 힘을 초기화할 것.** 힘이 프로필에 누적돼 있으면 1층이 0.1초에 끝난다
(2026-08-28 관측: `str=5513`, `timeLeft=19.8`). 이전 세션의 클릭이 측정값을 오염시킨다
(→ `docs/PENDING.md`).

성공률 데이터를 보고 HP/보상 커브를 조정한다.
Phase 4-1의 수치는 레퍼런스 기반 후보값이다 (→ Phase 3-5에서 이월된 작업).

✅ **[착수 전 확정] 해소 — `bloxBase` = 1은 확정값이다. 튜닝 축에서 제외한다** (2026-08-30).

검증: `ClickPadConfig` 의 층별 보상과 패드 해금 조건이 둘 다
`bloxBase`에 선형이라(`reward(stage) = bloxBase × f(stage)`,
`padUnlock(index) = bloxBase × g(index)`), 비율에서 `bloxBase`가
정확히 약분된다 — "`bloxBase`를 올리면 패드가 일찍 열린다"는 성립하지 않는다.
직접 채널이 약분되므로 실효 손잡이가 아니라 **단위 기준점**이다.

근거와 관계 서술 → `DESIGN.md` "4-2-f 튜닝 지도 > bloxBase — 보상의 기준점".
상태 원본은 `docs/PENDING.md` 해소 기록. 수치는 여기로 복사하지 말 것.

✅ **[우선순위 3] 종료 — `BLOX_PER_REBIRTH` = 1000 확정. 튜닝 대상에서 제외한다** (2026-08-30).

`StandardPathReport` BLOX_PER_REBIRTH 스윕(기준값의 0.25 / 0.5 / 1 / 2 / 4배 ×
클릭률 3종, 15개 조합) 실측 결과 두 가지를 확정했다:

1. **단가는 후반 환생 리듬을 바꾸지 못한다.** 마지막 세 번의 환생 간격이 다섯 배수
   전부에서 0.6~1.0분으로 수렴했다. 단가가 실효를 갖는 곳은 초반 페이싱(첫 환생
   시각·25층 총 소요)뿐이다 — 0.25배는 첫 환생이 2.5~3.2분으로 너무 일러 결단의
   무게가 없고, 4배는 25층 도달이 91~118분으로 월드2 없는 현재 구조에서 이탈
   구간이다. 기준값(1배)은 첫 환생 4.3~5.4분 / 25층 도달 45~58분으로 그 사이다.
2. **패드 개수 미결도 함께 종료됐다.** 스윕 전 구간(0.25~4배)에서 25층 첫 도달
   시점 패드가 21~23 사이에서만 나왔다 — 24는 어떤 단가로도 나오지 않는다.
   즉 "25층 이후 남는 패드가 4개"라는 서술은 틀렸고, 실측대로 **2개(23·24)**가
   맞다. 이 결론은 환생 단가를 조정해도 바뀌지 않는 구조적 결론이다.

근거와 서술 수정 → `DESIGN.md` "4-2-f 튜닝 지도 > 조정 대상과 원본 위치" 표,
"클릭 파워 패드 > 세트는 월드1 통과용이 아니다". 상태 원본은 `docs/PENDING.md`
해소 기록. 수치는 여기로 복사하지 말 것.

⚠️ 후반 환생 간격(0.6~1.0분)이 그 자체로 새 미결이다 — `docs/PENDING.md` "미결" 참조.

✅ **[우선순위 4] 종료 — `WarpConfig` TEMP 두 값 중 BASE만 100 → 10으로 조정.
RATIO(3.0)는 유지. ⚠️ 최종 확정이 아니다** (2026-08-30).

`WarpConversionReport` 실측(층별 워프 비용을 그 층 보상·환생 단가·`StandardPathReport`
실측 벌이 속도로 환산) 결과, BASE = 100은 어느 층이든 100판 이상이라는 바닥을 깔아
워프를 사치품이 아니라 사실상 못 쓰는 사문으로 만들고 있었다. 10으로 내리면
판어치가 10(1층) → 125(25층)로 내려와 사치품이되 도달 가능한 자리가 된다.
RATIO는 정상 진행 하한(보상 성장률 2.7) 위이고 25층 누적 12.5배가 "후반이
상대적으로 비싸진다"는 의도를 이미 만들고 있어 건드리지 않았다.

⚠️ **TEMP 접두어는 유지한다.** 이번 결정은 "사문을 벗어난 자리"이지 `bloxBase`·
`BLOX_PER_REBIRTH`처럼 튜닝 축에서 제외되는 최종 확정이 아니다.

근거와 서술 → `DESIGN.md` "4-2-f 튜닝 지도 > 워프 비용 두 값", 수치 원본은
`WarpConfig.lua` 상단 주석. 상태 원본은 `docs/PENDING.md` 해소 기록.

⚠️ **BASE를 내려도 워프는 환생과의 지갑 경쟁에서 구조적으로 진다** — 이번 실측이
새로 드러낸 미결이다. 환생은 절대 단가, 워프는 지수라 같은 지갑에서 후반으로
갈수록 환생이 무조건 이긴다. TEMP 두 값 튜닝으로는 못 고친다
(→ `docs/PENDING.md` "미결").

✅ **패드 시작 파워(`clickPadSet.basePower`) 1 → 2. ⚠️ 최종 확정이 아니다** (2026-08-30).

`StandardPathReport` 파워 스윕(기준값의 0.5/1/2/5/10배 × 클릭률 3종, 15개 조합)
실측 결과다. 1배는 1층 소요 7.0초로 방치형 첫인상 구간에서 너무 느렸고, 2배는
1층 5.0초 / 여유배수 15.73으로 튜토리얼 층으로 넉넉했다. 5배·10배는 반대로
무너진다 — 10배는 1층 2.1초 / 25층 18.4분이지만 도달 시점 패드가 21로 내려가
후반 성장 목표(패드 23·24)가 사라진다. 2배가 유지하는 것: 25층 41.1분, 도달
시점 패드 22(1배와 동일), 17층 여유배수 1.1~1.3.

⚠️ **이 판단은 시간 축이지 성공률 검증이 아니다.** 17층 여유배수가 배수와
무관하게 1.1~2.6으로 흩어져 단조성이 없었다 — 표준 플레이어가 정지선 규칙으로
늘 한계층에 붙어 있어 파워가 세져도 같은 성공률에 더 빨리 도착할 뿐이기
때문이다. 목표 성공률(1~8층 95% / 9~16층 65~85% / 17~25층 40~55%)에 실제로
드는지는 확률적 플레이어 모델이 없어 확인하지 못했다. TEMP 접두어를 유지한다.

근거와 서술 → `DESIGN.md` "4-2-f 튜닝 지도 > 패드 파워", 수치 원본은
`WorldConfig.lua` 상단 주석. 상태 원본은 `docs/PENDING.md`
"basePower 2는 시간 축 판단이다"(신규 미결).

◐ **확률적 플레이어 성공률 시뮬레이터 (2026-10-21 `e145f36`).** `SuccessRateReport` —
위 "basePower 2는 시간 축 판단" 미결이 기다리던 확률 모델이다. 사람 결정 모델로 처음 돌린
결과, 성공률은 HP 곡선보다 **진행 판단 규칙**에 더 크게 움직였다. 규칙이 정해져야 HP 곡선을
볼 수 있다. 규칙은 같은 날 사람 결정(남은 시간 50~90%)으로 정해졌고, 그 규칙으로 HP 곡선 후보
4종을 돌렸다.

✅ **HP 곡선 확정 (2026-10-21 `efaade6`) — 2.8 / 3.8 / 6.0.** 측정 기준 플레이어에서 전 층이
목표 성공률 ±10%p 안에 든다. 수치·후보 비교 원본은 `docs/PENDING.md` 해소 기록 "4-2-f HP 곡선",
곡선 값 원본은 `WorldConfig`. 남은 4-2-f: basePower(TEMP) 실플레이 재확인 · 워프 TEMP 값.

✅ **패드 리셋 + 운동기구 (2026-10-21 `3fc5262` · `cb215b3`, 사람 결정).** 패드는 이번 생애 블럭스
(`lifeBlox`)로 열려 환생하면 다시 잠긴다. 가격은 1·3 단위. 운동기구 8개는 환생 수로 열리고 기구 위
클릭에만 배수(`GymConfig` TEMP, 로벅스 선해금은 Phase 8). 9번 공허 훈련 구역은 로벅스 전용 ×100(`4943356`).
첫 기구는 첫 환생에 열리고 뒤로 갈수록 간격이 길어진다(`eddf85b` · `d07ef1e`, 지금 11.9분 → 58.5분).
25층 첫 진입은 46.7 → 75분으로 늦어졌다가 패드 가격 1/3(`b5c3c50`, 사람 결정)로 61.9분 (95.8 / 73.2 / 47.8%).
시간 축 리포트 재측정은 `docs/PENDING.md` 미결.

**착수 전에 읽을 것 → `DESIGN.md` "4-2-f 튜닝 지도".**
조정 대상이 서로 어떻게 물려 있는지(한쪽만 만지면 무엇이 조용히 어긋나는지)와
**Play에서 무엇을 재야 하는지**가 거기 있다. 측정의 선후 관계도 그 절에 있다 —
4-2-e2 Play 검증 전의 성공률은 측정값이 아니다.

---

## Phase 5 — 드론 — 폐기 (2026-10-21 사람 결정)

드론(maxStage 기반 자동 채집 · 오프라인 정산)은 2026-08-31 코드 완료 · Play 검증까지 갔지만 **폐기했다.**

```
이유   구현 부담이 크고, 이 장르에서 열심인 유저는 잠수를 태우므로 오프라인 수입의 중요도가 낮다
보관   git 태그 drone-archive-2026-10-21 (지우기 직전 상태)
삭제   f2014e1 (코드) · 8f6f59f (UI — 메뉴 레일 드론 → 워프, icon_drone)
저장   프로필 drones 필드는 다음 스키마 변경 때 정리 (571a960)
```

되살린다면 오프라인 수입이 아닌 다른 용도로 재설계한다 — 근거와 기록은 `DESIGN.md` "5. 드론".
"능동 플레이가 드론보다 분당 20~60배" 규약도 함께 폐기됐다.

---

## Phase 6 — UI (코드 + 에셋)
```
[코드]   프레임 구조, 버튼 로직, 데이터 바인딩
[수동]   이미지, 색상, 아이콘
```

화면 목록과 각 화면의 구성은 `docs/UI.md` "1. 화면 목록" 참조.

개수를 여기에 적지 않는다. 원본이 늘거나 줄 때마다 어긋난다
(실제로 8 → 26 → 29로 두 번 어긋났고, 레벨·커스텀 스피드 추가로 또 바뀔 예정).
CLAUDE.md "문서" 절의 수치 복사 금지 규칙과 같은 이유다.

에셋 제작 규격은 `docs/UI_ASSET_SPEC.md`, 인계 절차와 검증 관문은
`docs/UI_HANDOFF.md` 참조. 검증 관문 G1은 **Phase 6 착수 조건**이다.

UI 작업은 자체 단계(U0~U8)로 코드 Phase와 독립 진행한다 — `docs/UI.md` "UI Phase" 참조.

코드 Phase 6은 `docs/UI.md` "UI Phase"의 U3~U8과 같은 작업이다. U2(에셋 제작)만
디자인 담당 몫이고, 배치는 전부 코드 담당이다 — 파이프라인이 "배치는 전부 코드로
한다"이므로 U3부터가 코드 진입 지점이다. 위 "코드 Phase와 독립 진행한다"는
U2 vs 코드 Phase 4~5 얘기였고, Phase 6에서 둘이 합류한다.

착수 조건 G1은 2026-08-23에 통과했다.

진행: 에셋 단일 교체점(`UiTheme`/`AssetRegistry`/`AssetImage`/`TextScale` — 에셋
부재 상태에서 U3를 시작하기 위한 것. 미도착 에셋은 역할색 Frame으로 대체된다) →
UI 뼈대(`ScreenController`/`Store`/`Panel`/`Button`/`ValuePanel`) →
HUD 3종(`BloxDisplay`/`ChallengeInfo`/`MenuRail`) 배치 — **여기까지 Play 검증 완료.**

U3-5(힘·레벨·속도 블록, `PowerBlock`) · U3-6(로벅스 구좌 `ShopSlots` + 자동 클리커
토글/자동 진행 버튼 `AutoTools`) · U3-7(토글 밝기 채널 정정)로 남은 HUD 4종의
코드가 전부 붙어 **HUD 7종 전체가 코드로는 완성됐다.**
✅ **2026-10-21 Play로 확인했다** — U3-8 순서표 1~8 · 10번 통과, 11번(메뉴 타일 크기)은 사람 결정으로 유지,
8번에서 나온 우하단 겹침은 U3-10b(`fa026b1`)로 고쳤다. 남은 것은 9번(모바일 해상도에서 토글 구분 —
MCP로 기기 해상도를 바꿀 수 없다) 하나다(→ `docs/PENDING.md` "다음 Play 검증 순서 (U3-8)").

```
상태 (2026-10-22, 지시서 #6 뒤)
U0 · U1   완료
U2        G1 통과(2026-08-23). ✅ 1월 UI는 템플릿 방식(#41 희준 결정) — G2 · G4는 미리보기 · 테스트로 대체, 스킨 관문(docs/UI.md "UI 키트")
          · 관문 언어는 en · ko + LONG(#42 희준 결정 — 유럽 4개 언어 화면 확인은 1월 말)
U3        완료 — HUD 7종 · Play 확인 · U3-10b · 모바일 9번(Galaxy A06 시뮬레이션) 통과,
          HUD가 서버 값을 보인다(PlayerState 채널, f28f8b0). G4(세이프존)는 G1~G3 뒤
          폰 결함 수정(fd6cf4d) — 점프 버튼 자리 비키기 · 글자 하한 11px. 패드 표시 3장(55c3b05)
U4        완료 — 로딩 · 클리어 안내 · 실패 · 3D 안내 4종(3229ce0). 걸어서 1→8층 한 판 확인
환생 창   완료 — 메뉴 "환생" → 작은 창, 두 번 누름 확인, 서버 재판정(6e5c27d). 실제 환생은 아직 안 해 봤다
          (개발 계정 블럭스 부족 + 사람 승인 필요)
워프 창   완료 — 메뉴 "워프" → 작은 창, 층 목록 · 두 번 누름 확인 · 서버 재판정 · W1/W2(f4fe428).
          Play에서 1층 워프 1회 실행(32 → 22 블럭스, 1층 입구로 이동, 런 시작)
U5        업그레이드 1차 4종 완료(지시서 #7) — UpgradeConfig 정리(a030722) · UpgradeService + 효과 4종(c947e8b) ·
          시뮬레이터 S5 + TEMP 조정(92e8f67) · 상점 창(57f6bf7) · 환생 창 상점 안내(9fe3a7e).
          Play에서 이동 속도 1회 구매(165.49 → 65.49 블럭스, Lv 1, 최대 속도 20 → 21). 로벅스 구매 · 힘 배수 계단은 Phase 8
          남은 UI 결함 3건(구좌 가격 · 다음 해금 패드 · 워프 창 행 색, 1b728d5)
U6        타이틀 창 · 토스트 · 머리 위 칭호(지시서 #10, e071e1a). 아우라 #11 · 펫 #12
첫 직접 플레이 피드백(지시서 #8, 2026-10-23)
          맵 템포(2ff2484) — 로비 재배치(패드 · 기구 통로 옆 2줄), 스테이지 폭 148 · 띠 24, 기본 이동 속도 16 → 32
            스폰 → 게이트 3.9초 · 층 → 진행 벽 5.4초(이론, 목표 4 · 5). 성공률 17~25층 53.8 → 60.8%(±10%p 안 — 조정 안 함, Phase 7 S6과 같이)
          피드백(7753095) — 클릭 +숫자 팝업 · HUD 환생 배수 · 환생 안내 · 운동기구 3D 표시
          화면 정리(cc9d344) — 속도 줄 · 레벨 바 숫자 · 환생 창 목록 · 버려지는 양 0 · 최대 속도 도달 · 패드 · 기구 본체 색
          로그 접기(07d5a1f)
```

✅ **사람이 처음부터 끝까지 한 판 할 수 있는 지점 도달(2026-10-23 직접 플레이 확인).** 두 번째 직접 플레이에서
새 템포 · 환생 체감 모두 좋았고 기구 1 배수 ×1.2는 그대로 확정됐다(`docs/PENDING.md` "실플레이로 볼 것 > 직접 플레이 기록").

✅ **Phase 7 완료(2026-10-25, 지시서 #10 ~ #14)** — HP 곡선은 지금 값 유지(K1) · 뽑기 한도 폐기(K2) · 이후 조정은 사람이 직접(K3 · D2).

Phase 8 코드는 #18로 끝났다(2026-10-31). 남은 화면 착수 전 조사 완료(#19, 2026-10-31 — 읽기만): 없는 화면 5 · 불일치 12 ·
결정 G6 · S16 · H5 → `docs/PENDING.md` "Phase 6 남은 화면 착수 전 결정"(해소 기록 #20).

✅ **Phase 6 남은 화면 완료 — 지시서 #20(2026-11-01, 커밋 b262cc0 .. 이 문서 커밋).** 일일 보상(7일 출석표 · 리미티드 펫 Dawn Phoenix / 새벽불사조) ·
코드 입력(RELEASE TEMP) · 첫 접속 안내(띠 + 3D 빛기둥 · 분석 이벤트) · RewardService · 스키마 v8 · 안전층 여유 S15. 화면 목록 36 전부 코드에 있다(`docs/UI.md`).
실물 확인에서 3건을 찾아 고쳤다(안내 중 자동 등장 · 코드 창 "Label" · 안내 띠가 창 X를 덮음 — 2e5f5a4). Phase 6에 남은 것은 G2 · U8 폴리시(크래프팅 연출 포함)와
에셋 도착 뒤 교체다. 사람 쪽: 보상표 · 리미티드 m · 코드 목록 튜닝(`docs/TUNING.md`), Phase 9 코드 목록 · 알릴 곳.

✅ **출시 전 필수 2건 — 지시서 #27(2026-11-20):** 테스트 · 리포트가 게시 서버 · 클라에서 돌지 않는다(Shared/TestGate · 첫 실행 줄 · tools/check_test_gate.py 위반 0) · 유료 랜덤 상품 점검(docs/POLICY_CHECK.md — 아우라 창 확률 보기 · 행운 상품 줄 배수 숫자 · 가짜 제한 판정 플래그). 커밋 a5a9c16 · b8b4a2a · 003b58b. 게임 수치 · 판정 로직 · 확률 값은 그대로.

✅ **작은 정리 — 지시서 #26(2026-11-20):** 테스트 개수 고정(같은 코드면 Play마다 행 · 개수가 같다 — 연속 3번 증명) · 끝 표시 `[TestRunDone]` · 안내 띠와 토스트 자리 나누기(#20 알려진 것) · PENDING 정리(사람 할 일 · 나중 목록). 커밋 2216a3a · 01687b5 · a3eafb4. 게임 수치 · 동작은 그대로.

✅ **U8 폴리시 코드 완료 — 지시서 #25(2026-11-12 사람 결정, 커밋 70a4fcd · 586fd5b · 5169c91).** 화면 연출 6종(창 열기 · 닫기 · 결과 모달 · 블럭스 올라가기 · 레벨업 · 환생 ·
크래프팅) · 설정 "연출 줄이기" · 효과음 구조(키 12개 · 설정 "효과음") · 스키마 v9. 소리 ID는 사람(`docs/TUNING.md` "소리 넣는 법"),
게임 아이콘 · 썸네일은 Phase 9 출시 체크리스트. 규칙 원본 `docs/UI.md` "UI 효과" · "효과음".

지시서 #20 계획(사람 결정 P1 ~ P4 · D1 ~ D5 · C1 ~ C6 · O1 ~ O5 · R1 ~ R3 · S15 · T1)
```
단계 0  기준선 Play(93행 4271 / 0 failed)
단계 1  문서 — DESIGN 9장 무료 요소 · 6장 리미티드 · 1장 S15 · 10장 v8 / UI.md 화면 목록 36 · 차단층 큐 / PENDING 해소 기록
단계 2  자동 진행 안전층 여유(S15) — 따로 커밋
단계 3  스키마 v8 + RewardService(R1 · R2)
단계 4  일일 보상 서버 — DayClock · DailyRewardConfig · 리미티드 펫 · DailyService · 요청 채널 · PlayerState 요약
단계 5  코드 입력 서버 — CodesConfig · CodeService · 요청 채널
단계 6  첫 접속 안내 서버 — 단계 판정 · 저장 · 건너뛰기 · 완료 보상 · 분석 이벤트
단계 7  UI — 일일 보상 창 · HUD 아이콘 · 코드 입력 창 · 안내 띠 · 3D 빛기둥
단계 8  실물 확인(Mock 프리셋 · TEST_DAY_OFFSET) · 단계 9 마무리
```
리더보드는 출시 후 · 크래프팅 연출은 U8(P2). 화면 목록은 `docs/UI.md`(36 — R3). G2 확인(에셋 도착 시)은 그와 별개로 기다린다.

⚠️ 이 단계가 전체에서 가장 오래 걸린다

---

## Phase 7 — 뽑기 (코드 + 에셋) ✅ 완료 (2026-10-25)

✅ **완료 — 지시서 #10 ~ #14, 커밋 87d772c .. #14 문서 커밋.** 칭호 · 아우라 · 펫 · 확률 공개 · 레벨 L1 ~ L3 · 테스트 프리셋 · 튜닝 도구.
마무리 결정(2026-10-25 사람, #14): **K1** HP 곡선 2.8 / 3.8 / 6.0 유지(#13 후보 미채택 — 직접 플레이 floor9 · floor17 근거, 17~25층은
Phase 9 비공개 테스트에서 다시) · **K2** 뽑기 한도 "뽑기 없음 기준선 × 0.9" 폐기 · **K3** 세부 스탯 · 플레이 경험 조정은 사람이 직접(D2)
```
RollLogic    — 순수 판정(순차 확률, 난수 함수 주입). 시뮬레이터도 쓴다
RollService  — 서버 RNG 소유 · 테스트 주입 · 행운 체인 조립 · 결과 코드
AuraService  — 팩별 테이블
TitleService — 자동 롤 서버 단일 루프
PetService   — 크래프팅, 장착, 저장 공간
```

⚠️ 자동 롤: 서버 단일 루프가 간격마다 1회씩. 롤당 RemoteEvent 금지 — 신규 획득만 알린다.
   저장(S11): 고정 주기 저장 루프는 두지 않는다. ProfileStore 자동 저장에 맡기고 **새 id를 처음 얻었을 때만** `Profile:Save()`
   (규칙 원본 `DESIGN.md` "6. 뽑기 3종 > 공통")

진행: **#10 완료(2026-10-24)** — 87d772c 스키마 v5 · 55bee1f RollLogic/RollService · 53a6d7b 타이틀 서버 · e071e1a 타이틀 UI ·
473352d 시뮬레이터 S7(칭호 배수 시작값 그대로).
**#11 완료(2026-10-24)** — 1771224 블럭스 팩 삭제 · S5' · 49c7f7a 확률 공개(RollOdds) · b2a6788 아우라 서버 · 40ac9a7 아우라 UI ·
81708d4 시뮬레이터 A4 + m 조정(M2) · 13e51d6 토스트 print 삭제. 다음 #12 펫.
**#12 완료(2026-10-24)** — 9c75bdd ipairs 점검(남은 구멍 없음 · 회귀 테스트) · fcada7f 펫 서버 · 474cc64 펫 UI · 상점 8줄 ·
63c715e 시뮬레이터 E11 + CRAFT_FACTOR 2.5 → 2.2(권한). 다음 #13 HP 재보정.
**#13 완료(2026-10-25)** — 4e432a4 레벨 L1 · L2 · 이동 속도 삭제 L3 · 스키마 v6 · a85cc73 테스트 프리셋(Mock) ·
396e4b7 StandardPathReport 동기화 · da1a6ac HP 후보 측정 도구(채택 안 함) · bae26bd BALANCE_SUMMARY.
**#14 완료(2026-10-25)** — 문서만: K1 HP 유지 · K2 뽑기 한도 폐기 · K3 Phase 7 완료 · HP 후보 주석 "미채택, B4 유지".
**D2(2026-10-24 사람 결정):** Phase 7이 끝나면 세부 스탯 · 플레이 경험 조정은 사람(희준)이 직접 맡는다.
#13부터 Claude는 측정 · 후보 보고까지만 하고 채택은 사람이 한다.

계획 (2026-10-24 사람 결정 S1 — 규칙은 `DESIGN.md` 3 · 6 · 10장)
```
#10  공통 기반 + 타이틀
     스키마 v5(pets.slots · storage · rolling.unlockedAuraPacks · drones 삭제, 파생 함수) · WorldConfig 월드 1 팩 1~3
     RollLogic · RollService · TitleConfig 재작성 · TitleService(수동 · 자동 롤, 장착) · 요청 채널
     배수 연결(StrengthMultiplier · payableReward) · PlayerState titles · 머리 위 칭호
     UI: 타이틀 창 · 레일 "칭호"(임시) · 토스트 · 희귀도 색 · 상점 titleLuck
     시뮬레이터 S7 타이틀 모델
#11  아우라 + 확률 공개 + 블럭스 팩 제거 (2026-10-24 사람 결정 A1~A11 · P1~P4 · S5')
     2 블럭스 팩 삭제(P1) · 시뮬레이터 S5' 1차 4종 고정 · 새 기준선 B1
     3 RollLogic.distribution 실제 등장 확률 · 표시 % 합 100(P3) · 칭호 창 · 상점 행운 문구
     4 AuraConfig 재작성(m 하나 A1 · G4 · 롤 시계) · AuraService · AuraRequest · SettingsRequest · 배수 두 자리 · PlayerState auras
     5 아우라 큰 창 · 범용 차단층 큐 + 결과 모달(런 중 토스트) · 설정 창 · 파티클 · 상점 auraLuck · 레일 "아우라" 복귀
     6 시뮬레이터 A4(환생 직전 20%) · m 조정 권한 · 7 실물 검증
#12  펫 (2026-10-24 사람 결정 E1~E11 · D1 · D2)
     2 배수 결합 코드 ipairs nil 구멍 전수 점검 (펫 항보다 먼저)
     3 PetConfig 재작성(E1 비용 100 / 100K / 100M · E2 m 하나 · E4 강화 4단계 · CRAFT_FACTOR · 롤 시계 · G4 같은 규칙 validate)
       PetService(hatch · equip · unequip · equipBest · craft · release) · PetRequest · 배수 E3(StrengthMultiplier 한 자리)
       SettingsRequest hideOtherPets · PlayerState pets · 프로필 크기(펫 150 + 칭호 · 아우라 전부)
     4 펫 큰 창 · 결과 연출(차단층 큐 재사용) · 펫 추적 렌더러(E9) · 설정 둘째 토글 · 상점 8줄(petSlots · petLuck)
     5 시뮬레이터 E11(아우라 20% → 펫 15% → 환생 → S5') · 권한: 펫 m · CRAFT_FACTOR만
     6 실물 검증 · "사람 직접 플레이 점검 목록"
#13  레벨 공식 + 테스트 프리셋 + HP 후보 측정 + 튜닝 도구 (2026-10-24 사람 결정 L1~L4 · D2)
     1 문서 · 2 레벨 = floor(log₂(힘)) · 최대 속도 = 32 + 레벨 · 상점 이동 속도 삭제 · 스키마 v6
     3 Studio 전용 테스트 프리셋(Mock 프로필 — 실제 데이터를 건드리지 않는다) · 25층 · 최종층 벽 관측
     4 StandardPathReport에 S7 · A4 · E11 · L1 · L3 · 17층 절벽 재판정
     5 HP 곡선 후보 측정 — **채택하지 않는다**(D2: 사람 채택). 6 BALANCE_SUMMARY · docs/TUNING.md
     (`docs/PENDING.md` "Phase 7 뒤 — 세부 스탯 · 플레이 경험 조정은 사람이 직접 맡는다")
Phase 8  롤 상품(아우라 전용) · 행운 게임패스 · 3x 부화 · 슬롯 · 저장 공간 게임패스
```

착수 전 조사(2026-10-24, 지시서 #9 — 읽기만): Config 3종 · Schema 필드 · 상품 정의 · 비노출 업그레이드는 있고,
행운 체인 · 순차 판정 · 서비스 4종 · 자동 롤 배치 · 명시 저장 주기 · 화면은 없다.
착수는 사람 결정 뒤 — `docs/PENDING.md` "미결 > Phase 7 착수 전 결정".

---

## Phase 8 — 수익화 (코드 + 대시보드)
```
[코드]      GamepassService / ProductService / AdService / PlusService
[대시보드]  게임패스·개발자 상품 생성 및 가격 설정
```

⚠️ ProcessReceipt 멱등성. 가장 버그가 잦은 지점.
⚠️ 힘 배수 계단은 최고 단계만 적용

착수 전 조사 완료(#15, 2026-10-25 — 읽기만): 불일치 14 · 결정 G12 · S21 · D6 → 2026-10-25 사람 결정(`docs/PENDING.md` "Phase 8 — 결정 완료").

계획 (2026-10-25 사람 결정 — 규칙은 `DESIGN.md` "9. 수익화")
```
#16  구매 기반 + 게임패스 효과 + 상점 로벅스 탭
     2 ShopConfig 재작성(게임패스 13 · 계단 10 · 개발자 상품 16) · ShopSlotConfig · GymConfig 키 참조 · 스키마 v7
     3 MarketplaceGateway(가짜로 바꿔 끼움) · GamepassService(S1 · 가짜 소유) · ProductService(S2 · S3) · PolicyGate(S13) · 구매 요청 채널
     4 게임패스 효과(S4 · S5 · S6 · S17 · S18 · 공허 OR) · 부스트 엔진(S7) · 자동 클리커(S8)
     5 상점 탭(업그레이드 / 로벅스) · HUD 구좌 구매 요청 · 부스트 남은 시간 · 자동 클리커 잠김 · RobuxSlot 삭제
     6 실물 검증(가짜 소유) · 7 docs/DASHBOARD_PRODUCTS.md
#17  개발자 상품 지급(포션 보관함 · 켜기 · 롤 충전 · 운동기구 선해금) · 창별 상품 버튼 · Roblox Plus
     (2026-10-30 지시서 — 대시보드 등록 완료 뒤. 규칙 DESIGN 9장 "구매 규칙 · 지급 · 사용")
     1 글꼴 BuilderSansBold(F1) · 환생 배수 라벨 폰(F2)  2 문서
     3 ID 39 · 가격 · R1 · R2 · 가격 확인(WARN만)  4 지급 16 · PotionRequest · 롤 쓰기 · 선해금 중복
     5 창별 버튼 · Plus(플래그 끔)  6 가짜 게이트웨이 실물  7 사람 테스트 구매(Studio)  8 마무리
#18  자동 진행 모드 + 상품 이름 맞추기(2026-10-31 지시서 — Phase 8 마지막. 규칙 DESIGN "1. 챌린지 > 자동 진행 모드" AA0 ~ AA13)
     1 문서  2 이름 3개(N1)  3 서버(AutoAdvanceService · 안전층 · 채널 · PlayerState)  4 UI(설정 창 · HUD 세 상태 · 상태 줄)
     5 실물(floor9 Mock + 가짜 소유)  6 튜닝 요약 자동 진행 줄(AA14)  7 마무리
출시 후  게임패스 번들 · 워프 팩 · 보상형 광고
```

다국어 기반 (2026-10-25 사람 결정 — Phase 8 사이에 끼운다. 규칙 `DESIGN.md` "12. 언어" · 절차 `docs/LOCALIZATION.md`)
```
#L1  클라우드 세션 — Strings · Locale · 화면 문장 전부 키로 · CSV 내보내기 · 정적 검사. 브랜치 l10n-base(merge 안 함)
#L2  집 PC — Play 실측 · TEST_LOCALE en · ko · 폰 · 폰트 선택 → master merge
```

**다국어 기반 완료 (#L2, 2026-10-29 ~ 30).** master merge `5166170`(--no-ff, l10n-base는 남긴다). #L2 커밋: `1a17676` #16 대조 정정 ·
`d1b1175` · `6d9756f` 표 · `1095d84` K10 AutoLocalize 끔 · K11 TEST_LOCALE 신호 대기 · `434033c` 폰 알림층 맞춤(토스트 폰 예외 · 환생 안내 줄).
테스트 서버 57행 2536 · 클라 29행 1477 / 0 failed(플래그 전부 끈 Play — l10n-base 최종과 master merge 뒤가 행 · 개수 같다).
언어별 확인(TEST_LOCALE en · ko, PC): HUD · 3D 안내 · 창 7 · 상점 두 탭 — 그 언어가 아닌 글자 0 · "?" 0 · [Locale] WARN 0 · 넘침 0 ·
최소 12.4px. 알림층은 폰 틀 테스트로 두 언어 다. 폰 실물(기기 에뮬레이터)과 폰트 고르기는 사람 몫(`docs/PENDING.md` "다국어 — #L2 뒤")

**#18 완료 (2026-10-31) — Phase 8 코드 끝.** 자동 진행 모드(AutoAdvanceService 단일 루프 · 안전층 AutoAdvanceLogic · 설정 창 · HUD 세 상태 ·
상태 줄 · 워프 · 환생 auto_active) · 상품 영어 이름 3개(N1 — 대시보드 39개 이름 일치) · 튜닝 요약 자동 진행 줄(AA14).
코드 `a77fadb` · `2fbfca5` · `c5a3629` · `c5afb9a` · `314f2bd`. 테스트 서버 62행 2692 · 클라 31행 1579 / 0 failed(플래그 전부 끈 Play —
#18 시작 61행 2634 · 30행 1539). 실물: floor9 Mock + 가짜 소유로 1 ~ 7 확인(`docs/PENDING.md` "#18 단계 5 실측").
Phase 8에 남은 것(코드 아님): 보상형 광고는 출시 후 · Roblox Plus 켜기는 Phase 9 · 실서버 게임패스 구매 확인은 Phase 9(다른 계정).

**#17 완료 (2026-10-30 ~ 31).** 글꼴 BuilderSansBold(F1) · 환생 배수 라벨 폰 한 줄(F2) · 대시보드 ID 39 · 계단 가격 · R1 · R2 ·
가격 대조(39 일치, WARN만) · G-OWN(Studio 실제 소유 무시) · 개발자 상품 지급 16 · 포션 켜기 · 롤 쓰기 · 선해금 중복 거부 · 창별 상품 버튼
(상점 포션 묶음 · 아우라 · 펫 · 칭호 · 운동기구 프롬프트) · Roblox Plus(플래그 끔) · 가짜 영수증 TEST_RECEIPTS.
코드 `2ae6546` · `704ab85` · `67b21dd` · `2352184` · `2ca5465` · `b58aed6` · `9709c79` · `5084437` · `9ca7e14`. 테스트 서버 61행 2634 · 클라 30행 1539 /
0 failed(플래그 전부 끈 Play — #17 시작 57행 2536 · 29행 1477). 실물: Mock 프리셋 + 가짜 영수증으로 포션 → 힘 ×2 · 럭키 롤 · 선해금 확인,
사람 Studio 테스트 구매(Power Potion — 모의 표시 · 잔액 그대로 · 실제 ProcessReceipt). 남은 것은 `docs/PENDING.md` "Phase 8 — #17".

**#16 완료 (2026-10-25).** 커밋 `b86837d` docs · `8575793` ShopConfig · v7 · `2d79ffd` 구매 기반 · `80a9c70` · `c5dac72` 효과 · 부스트 · 자동 클리커 ·
`8380fe2` 상점 UI · `935c7f8` 실물 관측. 테스트 서버 56행 2497 · 클라 28행 1456 / 0 failed(가짜 소유 · 프리셋 끈 Play).
가짜 소유 Play(프리셋 floor9 Mock — 실제 프로필 무변경)에서 효과 값 전후 대조 · 자동 클리커 3.5초 106회(초당 30). 상품 ID는 전부 0 —
등록 절차와 목록은 `docs/DASHBOARD_PRODUCTS.md`(사람 몫). 남은 것은 `docs/PENDING.md` "Phase 8 — #16 뒤 남은 것".

**검증**: 테스트 구매 → 지급 확인 → 재접속 후 유지 확인
- ⚠️ Studio 테스트 구매는 공식 문서에서 확인 못 함(#15 · #16) — 실제 프롬프트는 MCP로 누르지 않는다. 대시보드 등록 뒤 사람이 판단한다

---

## 경제 재설계 (출시 전) — #29 ~ #37 ✅ 새 경제 켬 (2026-11-25)

방향: 블록 → 광석(바닥 드롭 · 걸어서 줍기 · 런 가방) → 곡괭이 제작 · 강화(펀치 데미지 업그레이드 자리) · 환생 1번 +1 · 비용 점증 · 25층까지 10 ~ 20회.
조사 결과(바뀌는 곳 · 후보 8 · 비교 줄 20 · 결정 G 16 · S 7 · H 6) → `docs/PENDING.md` "경제 재설계 착수 전 결정". 에셋 규격 초안 → `docs/UI_ASSET_SPEC.md` "6".
측정 도구: `Tools/EconomyReport`(Studio 전용 — #37에서 EconomyV2Report 이름을 바꿨다. 옛 `EconomyCandidateReport`는 지웠다).

결정(2026-11-24 사람 결정 — 지시서 #30) → `DESIGN.md` "16. 경제 재설계". 해소 · 남음 · 새 미결 → `docs/PENDING.md` "4. 지시서 #30 결정 반영".
#30 ~ #36은 플래그 `ECONOMY_V2` 뒤에서 만들었고, #37에서 플래그와 옛 경제 경로를 지웠다 — 새 경제가 유일한 경제다.

단계(지시서 계획 — 2026-11-24 #32에서 다시 적음):
```
1   #30  플래그 · 환생 v2 · 2차 측정 ✅   → 773e84d · 794be32 · 1aa4dfe — 묶음 A · B · C(docs/TUNING.md 7)
1b  #31  제작 연출 모델 · x2 Rebirths 삭제 · 임시 이름 · 3차 측정 ✅   → b0b3bc6 · f1423a3 · 3e1c0ad — R1 · R2 · R3(TUNING 8)
2   #32  결정 반영 · 저장 v10(광석 · 장비 종류별 · 토큰 · 코인 · 대장간 열림) · InventoryService · 광석 드롭 · 줍기 · 가방 ·
         코인 획득 · 대장간 열림(8층) · 임시 도형 · HUD 코인 · 가방 칸 · 4차 측정(곡괭이 얻는 시점 3시간에 퍼뜨리기) ✅
         → ef1f97d docs · 7626e06 코드 · db1a8b3 4차 도구 — 추천 S2(TUNING 9) · TEMP는 R1(PENDING N12)
3   #33  대장간: 제작 · 확률 공개 창 · 토큰 교환소 · 자동 제작(연출 + 스킵) · 점수 표 · 드롭 0.5 이상 · 등급별 강화 비용 · 5차 측정 ✅
         → 3fdced7 docs · 56bf08a 코드 · 3cd3034 5차 도구 · TEMP V4(TUNING 10) — 못 맞춘 기준 10종 · 14종(경계) · 24→25(PENDING N15 ~ N17)
4   #34  곡괭이 장착 · 목록 · 강화 · 별 · 펀치 데미지 업그레이드 대체 · 손에 든 곡괭이 · 흔들리는 테스트 근본 수정 ✅
         → cf3fecc docs · b765b98 코드 — PENDING 13
5   #35  펫 코인 전환 · 연출 생략(제작 · 부화) · 새 상품 코드(큰 가방 · 제작 연출 생략 · 트리플 제작 · 부화 연출 생략) ✅
         → 310aa10 docs · 090705f 코드 — PENDING 15 · 새 패스 ID는 사람 등록 대기
6   #36  첫 접속 안내 개편 · 에셋 주문서 ✅
         → 5d39315 docs · ee044f2 코드 — 해금 순서 · 안내 7개 · 에셋 교체 방식 · docs/ASSET_ORDER.md · PENDING 17
7   #37  새 경제 켜기 · 옛 코드 정리(x2 Rebirths 코드 삭제 · 펀치 데미지 업그레이드 등) · 전체 점검 · 켠 상태 테스트 기준선 ·
         기존 환생 수 처리(출시 초기화 — PENDING N4) ✅
         → 061c391 docs · 452cb38 정리 · 1f0a475 저장소 _v2 · 689185b 펫 · 토큰 자리 · 마무리 docs — 4694 / 0 · V4 재측정 #33과 같음 ·
           en 1 ~ 12층 · ko 창 5개 · 제한 숨김 Play(HANDOFF/37)
```

이미 끝난 단계 중 다시 손본 것(새 경제 때문에 — #37 기준 상태):
```
Phase 4 성장      환생 v2 ✅(#37부터 유일 — 비용 1000 × 4^n · 항 1.25^n) · 상점 ✅(펀치 데미지 → 곡괭이 #34 · 줄 삭제 #37) ·
                  운동기구 해금 ✅ v2 TEMP 값만(#37) — 기구 개편(N3)은 사람 결정으로 남음
Phase 7 뽑기      펫 재화 블럭스 → 코인 ✅(#35 · 블럭스 경로 삭제 #37)
Phase 8 수익화    x2 Rebirths 코드 삭제 ✅(#37) · 대시보드 판매 중지 ✅(#51 API) · 새 상품 4개 대시보드 등록 ✅(#51 API)
Phase 6 UI        새 화면: 대장간 · 토큰 교환소 · 확률표 · 가방 · 곡괭이 목록(#33 · #34 — 처음은 임시 도형 · 기존 컴포넌트)
```

사람 작업(새 경제):
```
곡괭이 15종 · 광석 10종 모델 · 아이콘 · 토큰 아이콘(AI 가능 — 업로드 · ID는 사람, 설정의 에셋 자리에 넣는다)
제작 · 부화 연출 애니메이션 · 채굴 · 코인 이펙트
✅ 새 상품 4개 등록(#51 API) · ✅ 운동기구 개편 결정(N3 — #42)
✅ x2 Rebirths 판매 중지(#51 API) · 게임 아바타 R15 고정 여부 확인(휘두르기 · 손 모델) · ✅ 계정 요건 = 게시 수수료(2026-11-30 · 1월 말 냄 — 체크리스트 31)
```

일정 이정표(2026-11-24 기준):
```
~ 12/13          코드 기반(희준은 지시서 · 보고 전달 — 시험 전 3주)
12/14 ~ 12/18    작업 없음
12/18 ~          시각 요소 시작(Astra 합류 · 모델링 시작)
1월 초부터 약 2주  모델링 · UI(템플릿 방식 — 스킨 1벌 · 미리보기 관문 · AI UI 그림 허용) · 맵 · 펫 · 광석 · 애니메이션 · 번역 GPT 교차 검토
1월 마지막 주     출시 준비 재개(계정 점검 · 심사)
2월               정리 · 플레이 테스트 1주
2월 말            출시
```

---

## Phase 9 — 출시 준비 [대부분 수동]
```
[수동]  게임 아이콘, 썸네일  ← CTR 결정. 절대 대충 금지
[수동]  게임 설명, 태그
[코드]  RateLimiter, Validator (익스플로잇 방어) → ✅ #38 RemoteGuard(입구 공통 문 — 모양 · 연타 · 오류 격리) + 채널마다 검사 그대로 · docs/REMOTES.md
[코드]  ✅ #38 복제 점검(DupeTests) · 데이터 안전(세션 열기 실패 · 종료 저장 · 영수증 16종 · 프로필 크기 0.30%)
[코드]  ✅ #38 성능 측정(PerfReport 12명 1.82 ms/초 · 네트워크 약 4 KB/초/명) · 상한 TUNING 11절 — 실제 12명 · 폰은 사람
[코드]  ✅ #38 테스트 프리셋 새 경제로(fresh · min10 · min30 · hour1 · hour2 · hour3)
[코드]  ✅ #39 UI 키트 · 스킨 한 표(Config/UiSkin) · 창 이관(모양 그대로) · UI 미리보기(TEST_UI_PREVIEW) — 1월 UI 템플릿 준비(docs/UI.md "UI 키트")
[코드]  ✅ #39 음수 재화 조이기 — CurrencyService 결과 음수 거부 · 불러올 때 0 + 경고(Schema.validate는 그대로)
[코드]  ✅ #40 다국어 확장 — es · pt(브라질) · fr · de 528키씩(AI 번역 · 원어민 검수 전 — docs/LOCALIZATION.md 6절)
[코드]  ✅ #41 언어별 화면 확인(4개 언어 · 35장 — 별대장간 곡괭이 이름 줄임 · 미리보기 예시 실제 문장) · UiFxTests 흔들림 근본 수정
[코드]  ✅ #41 EconomyReport "gym" 모드 — 운동기구 선택지 측정(docs/GYM_OPTIONS.md · 결정은 희준)
[결정]  ✅ #41 1월 UI = 템플릿 방식(희준) — G2 · G4 대체 · 스킨 관문 · AI UI 그림 허용(docs/UI.md "UI 키트")
[결정]  ✅ #42 이름 번역 규칙(희준) — UI 확정 전 고유 이름은 en · ko만 · 스킨 관문 언어 en · ko + LONG · 운동기구 A2
[코드]  ✅ #42 이름 키 102개 4개 언어에서 지움(NameKeys.lua 한 곳 · check_strings 예외) · 정수 표시(Formatter.formatCount) ·
        운동기구 A2(12기구 · 3줄 × 5열 · 선해금 12종 — 9 ~ 12 ID nil · 모델 자리 13 · EconomyReport A2 값 같음)
[코드]  ✅ #43 자동 플레이 봇(TEST_AUTOPLAY — fresh · min30 · hour2 · 실제 경로 · 서버 검사 · 창 11개) · 이동 검사(MovementGuard —
        순간이동 · 스피드핵이면 줍기 · 공격 틱 무시 · 킥 없음 · 봇 오탐 0) · 전체 리뷰(고침 2 · 남긴 것 PENDING "#43 남은 것") ·
        EconomyReport "types"(유형 11줄 — docs/TUNING.md 12절)
[수동]  ✅ #43 사람이 정할 것 4 — #44에서 해소(즉시 제작 49 R$ · 잔재 VERIFY 지움 · 걷다 나는 거부 print · pre_rebirth 프리셋 · 봇 환생 구간)
[코드]  ✅ #44 봇 환생 구간(pre_rebirth — 환생 실제 경로 · 앞뒤 검사) · 잔재 정리 · 봇 vs 시뮬 측정(EconomyReport "botcompare" — TUNING 14)
[수동]  #44 사람이 정할 것 2 — 실제 25층 시간 대응(시뮬 + 걷기 190분) · 자동 진행과 무과금의 실제 차이(PENDING "#44 남은 것")
[수동]  ✅ #42 대시보드 선해금 새 4개 등록 · 기존 7개 가격 바꾸기 — #51 Open Cloud API로 처리(2026-11-29 · docs/DASHBOARD_PRODUCTS.md 7절)
[코드]  ✅ #51 상품 API 도구(tools/roblox_products.py · products.json) · 새 8개 ID 반영 · ID nil 규칙 테스트를 가짜 표로 · [ShopPriceCheck] 46개 일치
[코드]  ✅ #52 대시보드 설명 37개 채움 · 상품 개수 테스트를 ShopConfig에서 셈 · 테스트 5134 그대로
[코드]  ✅ #53 x2 Blox 설명(대시보드만 "All Blox rewards are doubled.") · 고리 오류 줄 = 테스트 가짜 고리 → 고침 · Play 2번 게임 경고 · 오류 0 · 5134
[수동]  #42 4개 언어 이름 번역 · 화면 확인 — 1월 말(UI · 이름 확정 뒤 · NameKeys.ENGLISH_ONLY 끄기 — docs/LOCALIZATION.md "이름 번역 규칙")
[수동]  #40 번역 — 원어민 검수는 출시 전 필수 아님(#41 희준): 1월 GPT 교차 검토 · 2월 테스터 의견 · 출시 뒤 많은 언어부터 · 상품 번역은 체크리스트 35
[코드]  Analytics (D1/D7/D30 리텐션 측정) → 경제 · 커스텀 이벤트 래퍼(#23 A1 ~ A5 — DESIGN 14장) + ✅ #38 온보딩 퍼널 9단계 · 코인 · pickaxe_kinds(14-2). 리텐션 차트는 대시보드 몫
[수동]  비공개 테스트 → 밸런싱 조정
```

착수 전 조사 완료(#22, 2026-11-01 — 읽기만, 브랜치 p9-survey): 위험 높음 1 · 중간 3 · 낮음 6 · 결정 G5 · S11 · H12 → `docs/PENDING.md` "Phase 9 착수 전 결정".
합침: #23 단계 1(2026-11-06, master merge `9dd8db6`).

조사가 찾은 빠진 항목 (#22 조사 5 → #23에서 넣음)
```
[코드]  저장소 환경 분리 studio · beta · live (#23 E1 ~ E6 — DESIGN 10장) — 개발 데이터 정리(R1 · R4)를 대신한다
[코드]  근처 확인 — Touched 4곳(#23 N1 ~ N3 — DESIGN 13장) — 위치 검사(R2)
[수동]  공개 요건 — 계정 2일 · 연령 확인 · 2단계 인증 · 신원 확인 · 설문 · 평가 · 구독 또는 수수료(H-B 모든 연령)
[수동]  서버 최대 인원 12(H-C — 대시보드)
[수동]  실서버 구매 확인 — 제작자가 아닌 계정(beta에서 개발자 상품은 strengthPotion만 — #23 E5)
[수동]  현지화 켜기 — 클라우드 표 · 자동 번역(S8 · S10 출시 뒤)
[수동]  Roblox Plus 권유 켜기(S9 — 비공개 테스트에서)
[수동]  장르 · 서브장르 — 3개월에 한 번만 바꿀 수 있다
[수동]  상품 아이콘 · 상품 한국어 이름(대시보드)
[수동]  #38 실물 확인 — 나눠 옮김(#39): 12명 서버 · 저사양 폰 → PENDING "2월 플레이 테스트 확인 목록" · PlayerCharacterDestroyBehavior →
        PENDING "사람 할 일"(R15 줄) · 분석 대시보드 → 아래 출시 체크리스트 33
```

### 출시 체크리스트

(지시서 #23 단계 7, 2026-11-06. 순서 = 오래 걸리는 것(계정 요건 · 평가) → 에셋 → 비공개 테스트 → 출시 당일.
항목마다 **누가 · 어디서 · 끝났다는 증거**. 공식 문서로 확인하지 못한 것은 "확인 필요". 결정 근거는 DESIGN 15장(H-A · H-B · H-C) · `docs/PENDING.md` "Phase 9 착수 전 결정".
공식 문서: publish-games-and-places(2026-11-06 다시 읽음) · experience-icons · thumbnails · experience-genres · descriptions · event-types — URL은 PENDING 같은 절)

**A. 오래 걸리는 것 — 지금 시작**
1. 계정 요건(H1) — 사람 · 로블록스 계정 설정(Account Info · Security) ·
   증거: 계정 2일 이상 · 연령 확인(얼굴 추정 또는 신분증) · 2단계 인증 켬 · 신원 확인(18세 미만 얼굴 추정 / 18세 이상 정부 신분증) 화면 캡처
2. 모든 연령 공개 조건(H3 · H-B) — 사람 · Roblox Plus/Premium 2개월 **연속** 유지 **또는** 공개 수수료 1,000 로벅스
   (60일 동안 참여 25명 · 모더레이션 없음이면 환불. 선택 사항: 빠른 심사 50,000 로벅스 — 90일 · 같은 조건 환불) ·
   증거: 구독 시작일(2개월 뒤가 공개 가능일) 또는 수수료 결제 기록. **구독이면 2개월이 걸리므로 가장 먼저**
3. 성숙도 · 준수 설문 **전체**(H2) — 사람 · Creator Dashboard 경험 설정의 설문 · 증거: 결과 등급 Minimal / Mild / Moderate 중 하나 화면 캡처
4. Kids · Select 평가(H3) — 사람 · 대시보드(신청 위치 **확인 필요**) · 증거: 평가 통과 표시
5. 장르 · 서브장르(H2) — 사람 · 대시보드 Experience Information · **3개월에 한 번만 바꿀 수 있다 — 신중히** · 증거: 설정 화면 캡처

**B. 에셋 · 페이지**
6. 아이콘(H4) — 사람(제작 지환 · 희준) · 대시보드 아이콘 · 정사각 512×512 이상 · 로케일마다 하나 · 증거: 모더레이션 통과 표시
7. 썸네일 · 영상(H4) — 사람 · 대시보드 썸네일 · 16:9 1920×1080 · 이미지 + 영상 합쳐 10개 · 영상은 실제 게임 화면만(목소리 · 가사 음악 · 광고 문구 금지) ·
   검토 · 거절 포함 월 3회 업로드 한도 · 영상 길이 · 용량 제한 **확인 필요** · 증거: 승인된 목록
8. 게임 이름 · 설명 en · ko · 기기 표기(H5) — 사람(문장) · CC(초안 · Strings 용어집 대조 가능) · 대시보드 Experience Information + 현지화(이름 · 설명 번역 자리) ·
   기기 지원 설정 화면 **확인 필요** · 증거: en · ko 페이지 캡처
9. 상품 아이콘 · 상품 한국어 이름(H9) — 사람 · 대시보드 Monetization(Passes · Developer Products) + 현지화 · 증거: 39개 아이콘 교체 · ko 이름(`docs/DASHBOARD_PRODUCTS.md` 목록 대조)
10. 서버 최대 인원 12(H-C · H8) — 사람 · 대시보드 플레이스 설정(서버 크기) · 증거: 설정 캡처 + 비공개 테스트 서버에서 `Players.MaxPlayers` = 12(개발자 콘솔 읽기)

**C. 비공개 테스트 (beta — `DataConfig.DATA_ENV = "beta"`, 출시 때 진행은 초기화된다 H-A)**
11. 테스트 방식(H6) — 사람 · Publish settings › Manage Audience — 셋을 비교해 고른다(추천은 적지 않는다):
    조기 테스터(최대 10명 · 비슷한 나이 친구 · 신뢰 친구 예외 · 미리 보기 워터마크) / Playtest 탭(Edit · Playtest 권한 유저 + 조기 테스터) /
    Public 탭 친구만(친구 + Playtest 대상) · 증거: 고른 설정 캡처
12. 테스터 모집 — 사람 · 증거: 명단 · 접속 기록
13. 실서버 구매 확인(H7) — 사람(제작자가 **아닌** 계정) · 게임패스 1개 + Power Potion(`strengthPotion` — beta 허용 목록) 1개 ·
    비공개 상태에서 실제로 팔리는지 **확인 필요**(공식 문서 서술 없음) · 증거: 서버 로그 `[ProductService] 영수증 … → PurchaseGranted` · 게임패스 효과 · 다른 개발자 상품은 `beta_disabled` 문구
14. 분석 이벤트 수신(A1 ~ A5) — 사람 · 대시보드 Analytics › Events(View Events) · 증거: economy(Blox) · custom 5종 이름 · 퍼널이 보인다(차트는 보통 24시간 뒤)
15. 근처 확인 거부 0(N1) — 사람 · CC(원인 분석) · 개발자 콘솔 Server 로그 `[Proximity] 거부` · 증거: 테스트 세션 동안 거부 0 또는 site · dist 기록(`docs/TUNING.md`)
16. Roblox Plus 권유 켜기(S9) — CC(`PLUS_PROMPT_ENABLED = true` 한 줄 커밋) · 사람(실제 계정에서 한 번 뜨는지) · 증거: 커밋 해시 · 프롬프트 캡처
17. 성능 · 서버 종료 저장(S4 · S7) — 사람(측정) · CC(측정 방법 · 로그 읽기) · 개발자 콘솔 · MicroProfiler · 서버 종료 · 증거: 12명 근처에서 프레임 · 메모리 기록 ·
    종료 때 `[ProfileManager] BindToClose 타임아웃` WARN 없음
18. 17 ~ 25층 성공률 실데이터(G1) — 사람(플레이) · CC(집계 · 조정 제안) · 분석 floor_first_clear + 서버 로그 · 증거: 구간 성공률 표(DESIGN 목표 성공률과 대조)
19. 폰 코드 입력 키보드(H12) — 사람 · 실제 폰 · 증거: 코드 창에서 입력 · 확인 성공
20. 코드 목록 · 알릴 곳(G2) — 사람(결정) · CC(`CodesConfig` 반영 · RELEASE TEMP 정리) · 증거: 커밋 해시 · 알릴 곳 목록
21. 출시 가격 최종 확인(G5) — 사람 · 대시보드 상품 39개 · `ShopConfig` 가격과 대조 · 증거: 대조 표(`docs/DASHBOARD_PRODUCTS.md`)
22. 추천 목록에서 빼고 시작할지(H11) — 사람(결정) · Manage Audience › Advanced Settings 추천 제외 토글 · 증거: 결정 기록

28. 테스트 스크립트가 게시 서버에서 안 돈다(#27 T1) — 사람 · 비공개 테스트 **첫날** 개발자 콘솔 Server · Client 로그 · 증거: `passed, … failed` 요약 줄 · `[TestRunDone]` 줄이 하나도 없다(있으면 TestGate가 빠진 파일 — `tools/check_test_gate.py`) (28 · 29는 #27에서 덧붙였다 — 앞 번호를 참조하는 곳이 있어 다시 매기지 않는다)
29. 유료 랜덤 정책 표 최신(#27) — CC · 새 유료 상품을 만들면 `docs/POLICY_CHECK.md` 2절에 한 줄 · `PaidRandomPolicyTests`에 검사 · 출시 전 공식 문서를 다시 읽고 1절 날짜 갱신 · 증거: 표 갱신 커밋

30. ✅ 2026-11-29 #51 API로 판매 중지(isForSale = false · 다시 읽기 확인). x2 Rebirths 판매 중지(#31 G14) — 사람 · 대시보드 Monetization › Passes(판매 중지 위치는 그때 확인 — 공식 passes 페이지에 서술 없음) ·
    #37에서 코드를 지웠다 — 지금 바로 · 증거: 대시보드에서 2054058093이 판매 중이 아닌 화면 캡처 · `docs/DASHBOARD_PRODUCTS.md` 4절 표시

31. 계정 요건(#33 갱신 — Roblox Kids and Select 문서 기준, 2026-11-24 확인 · #54 결정 2026-11-30) — 사람 ·
    **게시 수수료 1,000 로벅스(1월 말 출시 준비 때 · 90일 뒤 환불)** — 희준 결정, 구독(2개월 기다림)은 안 한다 → "12/20 전 결정" 마감 없앰.
    16세 미만에게 공개하려면 전부 필요: 신원 확인(18세 미만 얼굴 나이 추정 · 18세 이상 정부 신분증) · 2단계 인증 ·
    콘텐츠 설문 Minimal · Mild · Moderate(9+) 등급 · Premium(또는 Plus) 구독 2개월 연속 또는 환불되는 게시 수수료.
    공개 직후에는 연령 확인된 16세 이상에게만 열리고, 이 유저들의 플레이가 60일 안에 100회 쌓여야 16세 미만에게 열린다.
    수수료: 게시 수수료(1,000 로벅스 — 공식 문서엔 금액 없음, Creator Hub 표시 기준 · 낼 때 결제 화면에서 확인) · 한 번 낸다 · 게임이 대상이 된 지 90일 뒤
    (대상이 안 되면 결제 90일 뒤) 자동 환불 · 심각한 규칙 위반으로 영구 삭제되면 환불 없음.
    순서(1월 말): ① 로벅스 1,200 구매(800 + 400 묶음) → ② 신원 확인 · 2단계 인증 → ③ 게시 수수료 →
    ④ 콘텐츠 설문(docs/LAUNCH_QUESTIONNAIRE.md) + 호주 IARC(2027-01-26부터) · 증거: A-1 캡처 · 수수료 영수증 · 설문 결과 등급
32. 비공개 테스터 모집(#32 일정) — 사람 · 1월 중(C-12와 같은 일 — 시작 시점을 당긴다) · 증거: 명단
33. 분석 대시보드 확인(#38 → #39 옮김) — 사람 · 출시 뒤 Analytics › Funnels · Economy · Custom ·
    증거: 온보딩 퍼널 9단계 · 이름 붙은 퍼널 FirstGuide · 경제 자원 Blox · Coins · 커스텀 pickaxe_kinds가 보이는 화면(차트는 보통 24시간 뒤 — DESIGN 14-2)
34. 게임 이름 · 설명 번역(#41) — 사람 · 1월 말 · ko · es · pt · fr · de · Creator Hub 현지화 메뉴(검색 · 추천 노출) · 증거: 언어별 화면 캡처
35. 게임패스 · 개발자 상품 이름 · 설명 번역(#41 · 선택) — 사람 · 1월 말 · 문장은 Lang/<코드>.lua shop.* (docs/LOCALIZATION.md 3절) · 증거: 대시보드 캡처
    (#42: 상품 이름은 36 뒤에 — 지금 4개 언어 이름 문장이 없다)
36. 4개 언어 고유 이름 번역 · 화면 확인(#42 이름 번역 규칙) — CC + 사람 · 1월 말 UI · 이름 확정 뒤 · NameKeys.ENGLISH_ONLY = false →
    Lang 4개 파일에 이름 키 · TEST_LOCALE 언어마다 Play(넘침 0) + 미리보기 LONG · 증거: check_strings 0 failed · 언어별 스크린샷
37. ✅ 2026-11-29 #51 API로 처리(새 4개 ID · 가격 7개 · [ShopPriceCheck] 다름 0 · 기구 9 ~ 12 프롬프트 켜짐). 운동기구 선해금 상품(#42) — 사람 · 시험 뒤 · 새 4개(Gym 9 ~ 12 Unlock) 등록 → ID · 기존 7개 가격 바꾸기 · 증거: 서버 시작 로그
    `[ShopPriceCheck]` mismatch 0 · Gym 9 ~ 12 프롬프트가 켜짐

**D. 출시 당일**
23. `DATA_ENV = "live"` 한 줄 커밋 — CC · `Shared/Config/DataConfig` · 증거: 커밋 해시 · DataConfigTests 통과 · 실서버 로그 `[Data] env=live store=PlayerData_live_v2`(#37 — 저장소 이름 _v2)
24. 게시(Publish) — 사람 · Studio(Rojo 연결 확인 뒤) · 증거: 플레이스 버전 번호
25. 추천 목록 토글 — 사람 · 22번 결정대로 · 증거: 설정 캡처
26. 공개 — 사람 · Manage Audience › Public(모든 연령 — 1 ~ 4번이 끝나야 열린다) · 증거: 공개 상태 캡처 · 하루 첫 공개 5개 한도 안
27. 대시보드 오류 보고 확인 시작(S11 — 주 1회) — 사람 · 대시보드 오류 보고(Error Report · Crashes — 메뉴 이름 **확인 필요**) · 증거: 첫 주 확인 기록(`docs/PENDING.md`)

---

# 자동/수동 구분

## Claude Code가 하는 것
모든 `.lua` 파일, 모듈 구조, Config, 리팩토링, Git

## 코드 담당이 하는 것
```
모든 .lua (Claude Code로 처리)
Rojo / Wally 관리
Git
Roblox 대시보드 설정
밸런싱 수치 조정
```

## 디자인 담당이 하는 것
```
3D 모델링 (블록, 펫, 운동기구, 맵)
UI 이미지 / 색상 / 아이콘
이펙트 감각 튜닝
게임 아이콘 · 썸네일
사운드
```

## 공동
```
플레이 테스트 ("재미있나?" 판단)
밸런싱 판단
```

비중: **코드 30~40% / 에셋·UI 60~70%**

## 에셋 조달 방법
```
Creator Store 무료 에셋  — 펫, 이펙트, 운동기구
블록                     — Studio에서 직접 (정육면체라 쉬움)
아이콘 · 3D · 애니메이션 · 이펙트 텍스처 — AI 사용 가능(2026-11-24 사람 결정 — 업로드 · ID · 최종 확인은 사람 ·
                           알려진 게임 · 캐릭터 모양을 따라 하지 않는다. docs/UI.md "파이프라인")
고품질 모델              — Discord 커미션 (로벅스)
```

---

# 출시 후

목표는 "3만 로벅스 출금"이 아니라 **"출시하고 리텐션 데이터 읽기"**.

```
Analytics에서 D1 / D7 / D30 확인
→ 어느 지점에서 이탈하는지 파악
→ 가설 세우고 설계 변경
→ 데이터로 검증
```

이 사이클 자체가 두 번째 게임을 다르게 만든다.
