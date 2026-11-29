# privo3 — Roblox 방치형 블록 파괴 게임

문서 갱신: 2026-11-29 (지시서 #51 — 상품 Open Cloud API 도구 · 새 8개 등록) · 2026-11-29 (지시서 #50 — 제한 지역 자동 진행 줍기 되돌림 · 알 4 해금 25층 클리어 확정)

## 개요
힘을 키워 거대 블록을 부수고, 20초 챌린지로 블럭스를 획득하는
방치형 + 푸시-유어-럭 하이브리드 게임.

챌린지 클리어 후의 두 선택 — **수령과 진행은 둘 다 3D 오브젝트다.**
발판을 밟으면 수령, 벽을 통과하면 진행. 화면 UI 버튼이 아니다.
(`DESIGN.md` "1. 챌린지 > 선택 방식")

## 팀
- 2인 프로젝트. Claude 계정 공유
- 코드 담당 (희준) — 이 CLAUDE.md 기준 Claude Code와 실제로 대화하며 구현을 진행하는 쪽
- 디자인 담당 (지환) — PNG 에셋, 3D 파트(발판·벽·블록·펫), 이펙트·사운드, 배치 명세
- **PNG · 3D 파트 제작: 지환 · 희준** (2026-10-22 사람 결정 — 지환이 바빠 희준도 만든다).
  업로드 · 에셋 ID · 코드 배치는 여전히 희준 혼자다
- **AI 사용**(2026-11-24 사람 결정 — 지시서 #29 · #41에서 UI 그림 추가): 3D 모델 · 애니메이션 · 이펙트 텍스처 · 아이콘 · UI 그림(틀 · 버튼 · 판 등)에 AI 사용 가능, 업로드 · ID · 최종 확인은 사람.
  알려진 게임 · 캐릭터 모양을 따라 하지 않는다(저작권). 조건 문장 → `docs/UI_ASSET_SPEC.md` "6-0"

⚠️ **UI 배치는 코드 담당이 한다.** 디자인 담당은 Studio 안에서 UI를 조립하지 않는다.
디자인 산출물은 PNG + 3D 파트 + "이건 여기, 이 크기로" 명세까지고,
로블록스 업로드 · 에셋 ID 관리 · 코드 배치는 전부 코드 담당이다.
디자인 담당은 Rojo / Git / VS Code를 쓰지 않는다.
(`docs/UI.md` "파이프라인 > 역할 경계")

UI 작업은 자체 단계(U0~U8)로 코드 Phase와 독립 진행한다.
디자인 담당은 Phase 4~5 완료를 기다리지 않는다.

## 기술 스택
- Roblox / Luau
- Rojo 7.7.0 — 파일 ↔ Studio 동기화
- Wally 0.3.2 — 패키지 관리
- ProfileStore (lm-loleris/profilestore@1.0.3, 서버 전용)
- Roblox Studio 내장 MCP 서버 (Roblox_Studio) — 관측·Play 전용. 규칙은 절대 규칙 8. 등록은 PC마다 local 범위

## 디렉토리
```
src/shared/     → ReplicatedStorage.Shared    (공용)
src/server/     → ServerScriptService.Server  (서버 전용)
src/client/     → StarterPlayerScripts.Client (클라 전용)
ServerPackages/ → Wally 패키지 (직접 수정 금지)
```

## 파일명 규칙
- `Name.server.lua` → Script (서버)
- `Name.client.lua` → LocalScript (클라이언트)
- `Name.lua`        → ModuleScript (모듈)

## 문서

| 파일 | 무엇의 기준인가 |
|---|---|
| `DESIGN.md` | 게임 설계. 코어 루프, 밸런싱, 수익화, 데이터 스키마 · 운영(17 — 소프트 셧다운 · 관리 도구 · 저사양 모드) |
| `ROADMAP.md` | 개발 단계(Phase 0~9)와 완료 상태 |
| `docs/UI.md` | UI 설계. 화면 목록, 세이프존, 색·글자·버튼·패널·아이콘 규칙 |
| `docs/UI_ASSET_SPEC.md` | 디자인 담당용 에셋 제작 규격 (크기, 9-slice, hex) |
| `docs/UI_HANDOFF.md` | 인계 절차, 배치 명세 템플릿, 검증 관문 G1~G4 |
| `docs/PENDING.md` | 전달 대기 · 미결 · 잔재의 누적 큐 |
| `docs/DASHBOARD_PRODUCTS.md` | 대시보드에 만들 로벅스 상품 목록 · 등록 절차 · ID 넣는 자리 (가격 원본은 `ShopConfig` · 이름 · 설명 원본은 `Strings`) · API 도구(7절 — `tools/roblox_products.py`: `tools/products.json`에 한 줄 → 비교 → `--apply`. 키는 환경 변수 `ROBLOX_API_KEY`만 · 60일 안 쓰면 만료) |
| `docs/TUNING.md` | 사람이 혼자 값을 바꾸고 결과를 읽는 순서 · 손잡이 목록 · 테스트 프리셋 사용법 · 플레이어 유형별 측정(12) · 자동 플레이 봇 읽는 법 · 지난 결과(13) · 걷기 · 로비 넣은 새 기준(15) · 배율(블록 · 맵 크기) 후보 · 지금 기준 · 배율 바꾸는 법(16 — 15절은 배율 1.0 값) · 코인 남음 원인 · 선택지(17) |
| `docs/LOCALIZATION.md` | 다국어 구조(Strings + 유럽 4개 언어 Lang 파일 → CSV → 로블록스 현지화 표) · 새 문장(6개 언어) · 이름 번역 규칙(고유 이름 en · ko만 — 꼴 목록 `Localization/NameKeys.lua` · 다시 켜는 법) · 새 언어 추가 순서 · 언어별 용어집 · 검수 상태 (언어 결정 원본은 `DESIGN.md` "12. 언어") |
| `docs/ASSET_ORDER.md` | 새 경제 에셋 주문서(곡괭이 · 광석 · 연출 · 이펙트 · 대장간 · 펫 · 토큰 · 맵) — 크기 · 개수 · 우선순위 · 넣는 법(교체 방식 원본은 `DESIGN.md` 16장) · 자리 목록 원본은 `Shared/AssetSlots` |
| `docs/POLICY_CHECK.md` | 유료 랜덤 상품(행운 · 롤 충전) 정책 점검 — 공식 요구 · 상품 × 화면 점검표 · 남은 위험 · 다시 볼 순서 (상품을 새로 만들면 표에 한 줄) · 새 경제 뒤 재점검(0절 — #48) |
| `docs/LAUNCH_QUESTIONNAIRE.md` | 콘텐츠 등급 설문 답안 초안(#48) — 항목별 답 · 근거 · 예상 등급 · "Moderate(9+) 이하" 요건 · 출시 준비 때 할 일 (게임이 바뀌면 그 줄을 고친다) |
| `docs/GYM_OPTIONS.md` | 운동기구 개편 선택지(지시서 #41) — ✅ A2 채택(#42). 고를 때의 비교 기록 · 선택지별 측정 · 다시 재는 법(EconomyReport gym 모드). 지금 규칙 원본은 `DESIGN.md` "운동기구" |
| `docs/REMOTES.md` | 클라 → 서버 리모트 목록 · 입구마다 검사 · 연타 상한 · 실패 응답 · 공통 문 RemoteGuard 규칙 (새 입구를 만들면 표에 한 줄) · 이동 검사 MovementGuard(5절 — 캐릭터를 옮기는 서버 코드는 markTeleport) |

⚠️ **화면 개수 · 색값 · 규격 수치를 이 문서로 복사하지 말 것.**
원본 한 곳만 고치면 되도록 참조로 둔다. 복사본은 반드시 어긋난다 —
실제로 화면 개수가 8 → 26 → 29로 두 번 어긋났다.

⚠️ `HANDOFF/` 는 `.gitignore` 대상이라 커밋 이력에 없다.
**세션 로그 전용**이며 여러 날짜 파일이 쌓이므로
**반드시 가장 최근 날짜 파일만 읽는다.** 과거 파일은 기록용이다.

⚠️ **세션을 넘어 살아야 하는 것(전달 대기 · 미결 · 잔재)은 `HANDOFF/`에 두지 말 것.**
`docs/PENDING.md`로 간다. 추적되지 않는 곳에 두면 폴더가 사라질 때 복구할 수 없다.
지환 전달 목록은 U2 진입까지 몇 주를 살아남아야 한다.

---

# 절대 규칙

## 1. BigNum 필수
게임 수치는 10^2000 이상까지 커진다. Luau number는 2^53(약 9e15)에서
정수 정밀도가 깨지고 1e308에서 inf가 된다.

- 모든 게임 수치는 `Shared/BigNum.lua`를 통해서만 다룬다
- 저장은 반드시 `{m = 가수, e = 지수}` 형태
- raw number를 프로필에 저장 금지 (inf 저장 시 프로필 영구 손상)
- 가수는 항상 1.0 ≤ m < 10 으로 정규화

### 정밀도 계약 (실측)
`BigNum.add()`로 두 값을 합쳤다가 큰 쪽을 다시 `sub()`로 빼서 작은 쪽을 복원할 때,
두 값의 지수 차이(diff = |큰 쪽 지수 - 작은 쪽 지수|)에 따라 보장되는 정밀도가 다르다:

| diff | 보장 범위 |
|---|---|
| ≤ 3 | 정확히 일치 (실측 100%) |
| 4~10 | 근사치. diff 1당 오차 약 10배씩 증가 (diff=4 최악 ~4e-8, diff=10 최악 ~4e-2) |
| 11~12 | 불안정 구간 — 0으로 소실되거나 예측 불가능하게 큰 오차, 혼재 |
| ≥ 13 | 확정적으로 0 소실 (정상 동작) |

비슷한 크기끼리 빼서 작은 결과가 나오는 연산(cancellation)에서 오차가 증폭되므로,
재화 비교와 정확한 0 판정이 필요한 곳은 `BigNum.lua` 상단 표를 확인할 것.

## 2. CurrencyService 단일 게이트
모든 재화 증감은 `Server/Systems/CurrencyService.lua`만 통과한다.
`profile.blox`를 직접 수정하는 코드를 절대 작성하지 말 것.
이유: 재화 누수 추적과 검증을 한 지점으로 좁힌다.
예외 하나: Studio 전용 테스트 프리셋(`Server/Data/TestPresetGate`)은 세션을 열기 **전에** ProfileStore **Mock** 템플릿으로 상태를 만든다 — 런타임 증감이 아니고 실제 데이터에 닿지 않는다(지시서 #13).

## 3. 서버 권위
- 챌린지 타이머: 서버 `os.clock()` 기준. 클라 시간 신뢰 금지
- 수령·진행 진입점: 발판 Touched → `ChallengeService.cashout()`,
  벽 통과 → `ChallengeService.advance()`.
  **Touched는 신호일 뿐 권한이 아니다.** 클리어 여부와 보상액은
  기존대로 서버 런 상태(`run.cleared`)로 판정한다
- 자동 진행 모드는 벽을 쓰지 않고 서버가 `advance()`를 직접 호출한다.
  판정은 함수 안에 있으므로 호출자가 늘어도 진입점은 하나다
- Touched는 연타·재접촉으로 중복 발화한다. 런당 1회 처리 보장(디바운스) 필수
- 뽑기 롤: 100% 서버 판정. 클라는 애니메이션만 재생
- 오프라인 계산: 서버 `os.time()` 기준. 기기 시계 조작 방지
- 이동속도: `WalkSpeed`는 클라가 바꿔도 복제된다. RemoteEvent 검증만으로
  부족하므로 서버가 `min(요청값, 레벨 기반 최대값)`을 세팅하고 주기 검사한다.
  레벨은 힘에서 파생되므로 최대값도 서버가 계산한다.
  **그 최대값 자체에도 상한이 있다** — 발판 깊이에서 유도된다 (→ `DESIGN.md` "레벨")
- 블록 데미지는 **근접 자동 공격**이며 서버 단일 루프가 판정한다. 거리 판정은
  펀치 시점에 수행하고 **별도 폴링 루프를 두지 않는다** — 루프를 따로 두면 주기가
  어긋나 타이밍 함정이 생긴다. 판정 반경은 상수가 아니라 `BlockLayout`에서 파생된다.
  근거 → `ROADMAP.md` 4-2-e2, `Shared/Config/AttackConfig.lua` 상단
- 클라가 보낸 값은 전부 검증 대상
- 클라 → 서버 입구는 전부 `Server/Systems/RemoteGuard.connect`로 붙인다(모양 예산 · 연타 통 · 오류 격리 · 나가면 지움 — 지시서 #38).
  `OnServerEvent:Connect`를 직접 쓰지 않는다. RemoteFunction · InvokeClient는 쓰지 않는다(서버가 클라 응답을 기다리다 멈춘다).
  목록 · 입구마다 검사 → `docs/REMOTES.md` · 새 입구는 `RemoteGuardTests` 목록 · 흔들기에 한 줄

## 4. 파편·파티클은 클라이언트 전용
- 파편을 서버에 생성 금지 (복제 비용 폭발)
- 물리 시뮬레이션 금지. `Anchored = true` + 수동 낙하 애니메이션
- 동시 파편 상한 200개, 오브젝트 풀링 필수
- 아우라·펫 파티클도 클라 전용
- 서버는 블록 HP만 관리. 큐브 개수는 클라가 HP 비율로 역산

## 5. 게임패스 소유 상태 저장 금지
프로필에 저장하지 말 것. 매 세션 `MarketplaceService`로 확인 후
메모리 캐시만. (환불 시 영구 지급 방지)

## 6. ProcessReceipt 멱등성
동일 영수증이 재전달될 수 있다. 반드시 멱등하게 구현.
처리 실패 시 `NotProcessedYet` 반환하여 재시도 유도.
지급 후 저장 실패 시 롤백 필요.

## 7. schemaVersion
프로필 템플릿에 `schemaVersion` 유지. 로드 시 버전 비교 후
`Migrations.lua`를 태우는 구조.

## 8. Studio MCP는 관측과 Play에만 쓴다
`Roblox_Studio` MCP 서버는 쓰기 도구도 제공하지만, 쓰기는 Rojo 단방향 동기화와 충돌하고
이 플레이스는 Team Create라 변경이 디자인 담당 쪽에도 즉시 퍼진다.

허용 도구:
```
get_studio_state, start_stop_play, get_console_output, screen_capture,
script_read, script_search, script_grep, search_game_tree, inspect_instance,
list_roblox_studios, character_navigation, user_keyboard_input, user_mouse_input
```

금지 도구:
```
multi_edit
execute_luau (datamodel_type = Edit)
generate_mesh, generate_material, generate_procedural_model,
insert_asset, upload_image, store_image
```
- `multi_edit` — 스크립트 편집. Rojo가 덮어쓰고, Team Create라 디자인 담당 쪽에도
  즉시 퍼진다. 스크립트 수정은 언제나 파일 → Rojo 경로로만 한다
- `execute_luau` (`datamodel_type = Edit`) — 플레이스 자체를 바꾼다. 위와 같은 이유
- 에셋 생성·업로드 도구 — 에셋 업로드와 ID 관리는 코드 담당의 수동 작업이고
  기록 지점은 `AssetConfig`다

### Play 중 execute_luau (datamodel_type = Server 또는 Client)
**읽기만 허용한다.** Play를 멈추면 인스턴스 변경은 사라지지만 프로필은 사라지지 않는다 —
Studio Play에서도 ProfileStore는 실제로 저장된다.

- 재화·힘·maxStage·lifetimeBlox·rebirths를 바꾸는 호출, 서비스의 상태 변경 함수 호출은 금지
- 이유 1: 절대 규칙 2 CurrencyService 단일 게이트를 우회하는 길이 된다
- 이유 2: `docs/PENDING.md`가 경고한 측정 오염(힘 누적, maxStage 오염)을 한 줄로 다시 만든다
- 측정 전 초기화처럼 상태 변경이 꼭 필요한 경우는 그때마다 사람의 명시적 결정을 받는다

### 여러 Studio 창
모든 호출은 `studio_id`로 대상을 지정한다. 먼저 `list_roblox_studios`로
privo3 플레이스의 ID를 확인하고 그 ID만 쓴다.

### 테스트 개수 실측 — LogService 필터 읽기
Play 중 `execute_luau`를 Server와 Client 데이터 모델에서 각각 실행해
`LogService:GetLogHistory()`를 읽고, `"%d+ passed, %d+ failed"` 패턴의 줄만 걸러 받는다.
위 "Play 중 execute_luau" 소절의 읽기 전용 조건 안에 드는 사용이다.
**읽기 코드는 매번 새로 쓰지 않고 아래 전문을 그대로 쓴다.**
```luau
local h = game:GetService("LogService"):GetLogHistory()
local out = { tostring(#h) }
if h[1] then table.insert(out, h[1].timestamp .. " " .. h[1].message) end
for _, e in h do
  if string.find(e.message, "%d+ passed, %d+ failed") then
    table.insert(out, e.timestamp .. " " .. e.message)
  end
end
return table.concat(out, "\n")
```
반환값은 첫 줄이 전체 로그 항목 수, 둘째 줄이 첫 항목, 그 뒤가 요약 줄이다.
맨 뒤에 **끝 표시 줄** `[TestRunDone] server n/n files · N passed, M failed`(클라는 `client`)이 같은 필터에 걸려 함께 온다
(2026-11-20 지시서 #26 — `Shared/TestRunLogic`, Studio 전용). 그 쪽 `*Tests` 스크립트의 요약 줄이 다 찍히면(또는 90초 상한) 한 번 찍는다.

판정:
- `ROADMAP.md` "테스트 현황" 표의 `.server` 행 전부가 Server 결과에서,
  `.client` 행 전부가 Client 결과에서 잡혀야 한다
- **개수가 아니라 행 집합으로 대조한다.** 빠진 행이 하나라도 있으면 통과로 치지 않고 보고한다
- 이 문서에 행 수를 적지 않는다. 원본은 ROADMAP 표다 ("문서" 절의 수치 복사 금지와 같은 이유)
- 찍히는 순서는 Play마다 다르다. 순서로 대조하지 않는다
  (2026-10-19 실측: 서버 첫 요약이 한 Play에서는 `RebirthServiceTests`, 다른 Play에서는 `WarpConfigTests`)
- 같은 파일의 요약 줄이 두 번 잡히면 그것도 보고한다
- `[TestRunDone]` 줄은 **테스트 행이 아니다** — 행 집합 대조에서 뺀다. 그 줄의 파일 수 · 합계를 행 합과 맞춰 본다(어긋나면 보고).
  끝 표시는 줄을 계속 모아 두므로 보관량 상한으로 앞쪽 요약 줄이 밀려도 그 줄의 합계는 그대로다. 빠진 파일 · 두 번 찍힌 파일은
  따로 warn 줄(`[TestRunDone] … 안 찍힌 파일` · `두 번 이상 찍힌 파일`)로 남는다 — 필터에 안 걸리므로 의심되면 `get_console_output`으로 본다
- 개수는 실행 순서 · 타이밍 · 기기와 상관없이 같아야 한다(지시서 #26). 요소 수만큼 늘어나는 검사는 "전부 통과" 하나로 묶고,
  건너뛰는 자리도 같은 수로 세고, 기다리는 검사는 상한을 넘으면 실패 1개로 센다
- 이렇게 얻은 개수는 Play 실측으로 인정한다. `ROADMAP.md` "테스트 현황"의 실측 규칙은 그대로다

⚠️ **`GetLogHistory`도 보관량에 상한이 있다.** 출력이 많으면 앞쪽(테스트 요약 줄)이 밀려난다
(2026-10-21 실측: `DroneRateReport`를 켠 Play에서 서버 행이 23개만 잡혔다).
- 리포트 플래그(Bootstrap의 `*_REPORT_ENABLED`, `Enabled`를 켠 리포트 스크립트)를 켠 Play에서는 개수를 세지 않는다.
  개수는 플래그를 끈 별도 Play에서 센다
- 행이 빠지면 회귀로 판단하기 전에, 그 Play에서 출력이 많은 플래그가 켜져 있었는지부터 본다

기다리기: 행 집합이 다 모이거나 양쪽 `[TestRunDone]` 줄이 보이거나 90초가 지날 때까지 몇 초 간격으로 다시 읽는다.
"빨리 읽어서 잘리기 전에 잡는" 방식이 아니라 조건이 찰 때까지 기다리는 방식이라
늦게 읽어도 결과가 같다.

**`get_console_output`은 개수 실측에 쓰지 않는다.**
- 이유: 출력 앞부분을 길이 제한으로 자른다. 2026-10-19 실측에서 368줄 중 173줄만 돌아왔고
  타임스탬프·출처 표기가 없었다. 테스트 요약 줄은 Play 맨 앞에 찍히므로 정확히 잘리는 쪽에 걸린다
- 쓰는 곳: 출력 꼬리 관측 (Bootstrap 검증 줄 등)
- `[TRUNCATED DUE TO LENGTH LIMIT]`이 보이면 앞부분은 없는 것으로 다룬다.
  보이지 않는 줄을 "안 찍혔다"로 판단하지 않는다

### 자동 플레이 봇 — 게임 전체 점검 (지시서 #43)
모델 · UI를 갈아 끼운 뒤나 테스트 전에 쓴다. Bootstrap `TEST_AUTOPLAY`에 구간 이름(`"fresh"` · `"min30"` · `"hour2"` · `"pre_rebirth"`(환생 길 — #44) —
`Shared/Config/AutoplayConfig`)을 적고 Play하면 그 구간의 Mock 프리셋으로 시작해 클라 봇이 실제 경로로 논다(걷기 · 리모트 · 창).
`TEST_PRESET`은 nil로 둔다. 구간마다 몇 분(상한 `limitSec`) 뒤 `[AUTOPLAY] ===== 서버 끝 … 서버 검사 통과|실패 N` ·
`… 클라 끝 …` 줄이 찍힌다(경고 · 오류 · 음수 · 가방 · 제작 · 서버 루프 · 창 11개). 켠 Play로 테스트 개수를 세지 않는다(플래그 줄이 실패한다).
커밋 전에 `TEST_AUTOPLAY = nil`. 읽는 법 · 지난 결과 → `docs/TUNING.md` "13. 자동 플레이 봇"

### Rojo 연결 확인은 MCP로 대신하지 않는다
Rojo 플러그인 창의 Connect 상태는 MCP로 읽을 수 없고,
"Rojo 연결 성공!"(Hello:1) 로그는 미연결에서도 찍힌다 (`docs/PENDING.md` 함정 절).
로그를 연결 증거로 쓰지 않는다.

- **세션 시작에 한 번, 사람이 Connect 상태를 눈으로 확인한다**
- 그 뒤로는 **파일을 바꿀 때마다 Play 전에** `script_read`(또는 `script_grep`)로
  바꾼 줄이 Studio에 들어왔는지 확인한다. 반영은 수 초 늦을 수 있다 —
  안 보이면 기다렸다 다시 읽는다 (2026-10-21 실측: 마지막 편집 하나가 수십 초 늦게 들어왔다)
- 재시작 정황(`list_roblox_studios`의 studio_id가 바뀜, 편집이 계속 안 들어옴 등)이
  보이면 다시 사람에게 Connect 확인을 받는다

---

# 금지 사항

- ❌ 안티-AFK 스크립트 (VirtualUser 입력 시뮬레이션) — ToS 위반
- ❌ raw number를 DataStore에 저장
- ❌ 게임패스 소유 여부 저장
- ❌ 서버에 파편/파티클 생성
- ❌ 물리 기반 파편
- ❌ 자동 롤 시 매 롤마다 프로필 저장 (쓰기 한도 초과)
- ❌ 자동 롤 시 롤 1회당 RemoteEvent (배치 처리할 것)
- ❌ 반복 루프에서 `Instance.new` (풀링할 것)
- ❌ Studio에서 스크립트 직접 편집 (Rojo가 덮어씀)
- ❌ MCP multi_edit로 스크립트 수정 (Studio 직접 편집과 같다. 파일 → Rojo로만)
- ❌ MCP execute_luau를 Edit 데이터 모델에서 실행, 또는 Play 중 프로필 상태를 바꾸는 호출 (절대 규칙 8)
- ❌ 힘 배수 게임패스 중첩 적용 (최고 단계만 적용)
- ❌ 클릭 입력으로 블록에 데미지를 넣는 것 (클릭은 힘 트랙 전용. 블록은 근접 자동 공격)
- ❌ 펀치 속도를 1회 데미지에 곱하는 것 (이중 계산 — 실제 DPS가 속도의 제곱이 된다.
     `AttackServiceTests`가 이 회귀를 잡는다)
- ❌ 판정 반경을 상수로 하드코딩 (`BlockLayout`에서 파생시킬 것)
- ❌ 수령·진행을 화면 UI 버튼으로 구현 (3D 발판·벽 방식)
- ❌ UI 크기·위치에 Offset 사용 (Scale만. Offset은 폰에서 깨짐)
- ❌ 화면 문장을 코드에 직접 쓰는 것 (`Shared/Localization/Strings` 키로만 — `Locale.t(키)`. `docs/LOCALIZATION.md`)
- ❌ UI 확정 전에 고유 이름(광석 · 곡괭이 · 펫 · 알 · 칭호 · 아우라 · 토큰 · 상품 · 구역)을 es · pt · fr · de Lang 파일에 넣는 것
     (en · ko만 — 그 언어에서는 영어 이름이 보인다. 이름 키 목록 · 끄는 법 `docs/LOCALIZATION.md` "이름 번역 규칙" — 지시서 #42)
- ❌ 화면 코드에서 글자 외곽선 · 테두리 · 둥글기 · 막 · 판을 손으로 만들거나 색 · 두께 · 투명도 숫자를 쓰는 것
     (`Client/UI/Components/Kit` 함수 · `UiTheme.Skin`만 — 1월 템플릿이 스킨 한 파일로 전부 바꾼다. `docs/UI.md` "UI 키트")
- ❌ 블럭스 · 코인 · 광석 · 토큰을 로벅스로 파는 상품 (뽑기 3종 · 곡괭이 제작이 유료 랜덤 아이템이 된다 — DESIGN 9장 · 16장)
- ❌ 디자인 담당 PC의 `C:\privo\privo3-assets`에 Rojo 연결
     (PNG 보관 폴더이며 프로젝트가 아니다. 연결하면 Team Create 스크립트 전멸)

---

# 작업 방식

- 한 번에 하나의 모듈만 작업
- 새 모듈은 테스트 케이스를 함께 제시
- 기존 파일 수정 시 무엇을 왜 바꾸는지 먼저 설명
- 확신 없으면 추측하지 말고 질문
- 밸런싱 수치는 전부 `Shared/Config/`로 분리. 하드코딩 금지
- 새 테스트(*Tests) · 리포트(*Report) 파일을 만들면 첫 실행 줄에 TestGate 게이트를 두고 `python -I tools/check_test_gate.py`를 돌린다(위반 0 — 지시서 #27 T2)
