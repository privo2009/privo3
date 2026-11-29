--!strict
-- 챌린지 루프(스테이지 진입 → 20초 타이머 → 클리어/실패) 오케스트레이션. DESIGN.md "1. 챌린지" 기준.
--
-- 절대 원칙:
--   - 보상은 누적이 아니라 갱신이다. 스테이지를 클리어할 때마다 currentReward를 덮어쓴다.
--     실패하면 런 자체를 버려서(0 지급) 이전 스테이지 보상도 함께 사라진다 (푸시-유어-럭)
--   - 타이머는 서버 os.clock() 기준. 클라가 보낸 시간은 절대 신뢰하지 않는다
--   - run 상태(stage/currentReward/startedAt)는 메모리에만 존재한다. 프로필에 저장하지 않는다
--     (강제 종료로 진행 중이던 런의 보상을 지키는 익스플로잇 방지)
--   - 블럭스 지급은 CurrencyService.add만 통과한다. profile.blox를 직접 건드리지 않는다
--   - 클리어 시 profile.Data.progress.maxStage를 그 스테이지가 더 클 때만 갱신한다
--
-- BlockService와의 관계: ChallengeService가 상위, BlockService가 하위.
--   - 스테이지 진입 → BlockService.enterStage
--   - 데미지 판정 → BlockService.applyDamage로 위임
--   - 클리어 판정 → BlockService.isCleared
--   BlockService는 ChallengeService를 몰라야 한다 (역방향 require 금지).
--
-- 시간 계산/보상 갱신/maxStage 갱신은 Player 없이 동작하는 순수 함수로 분리했고,
-- ChallengeService._pure로 노출해서 ChallengeServiceTests.server.lua가 직접 검증한다.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local BigNum = require(ReplicatedStorage.Shared.BigNum)
local StageConfig = require(ReplicatedStorage.Shared.Config.StageConfig)
local ProfileManager = require(script.Parent.Parent.Data.ProfileManager)
local Schema = require(script.Parent.Parent.Data.Schema)
local CurrencyService = require(script.Parent.CurrencyService)
-- 거부 로그 접기(지시서 #8). 판정은 바꾸지 않는다 — 같은 플레이어 · 같은 사유의 반복 warn만 접는다.
local LogFold = require(script.Parent.LogFold)
local Analytics = require(script.Parent.Analytics)
local rejectLog = LogFold.new(LogFold.WINDOW_SEC, os.clock, function(message: string)
	warn(message)
end)
-- 정상 플레이로 나는 거부(지시서 #44 — #38 "출력 창 경고 0"): 클리어 전에 진행 벽 · 수령 발판을 밟거나 25층(마지막 층)에서 닫힌 진행 벽에
-- 닿는 것은 사람이 그냥 걷다가도 난다 — 접는 것은 같고 warn 대신 print. 판정은 그대로(거부). "런 없음" · "지급 거부"는 이상이라 warn으로 남긴다
local TOUCH_REASONS: { [string]: boolean } = { advance_not_cleared = true, advance_final = true, cashout_not_cleared = true }
local function rejectLevel(reasonKey: string): string
	return if TOUCH_REASONS[reasonKey] then "print" else "warn"
end
local touchLog = LogFold.new(LogFold.WINDOW_SEC, os.clock, function(message: string)
	print(message)
end)
local function rejectFolded(player: Player, reasonKey: string, message: string)
	local folder = if rejectLevel(reasonKey) == "print" then touchLog else rejectLog
	folder.log(tostring(player.UserId) .. "|" .. reasonKey, message)
end
-- 블럭스 획득량 업그레이드 효과 (지시서 #7). 식은 UpgradeConfig, 레벨은 UpgradeService가 안다.
local UpgradeService = require(script.Parent.UpgradeService)
-- 장착 칭호 블럭스 배수 (지시서 #10 S4). TitleService는 이 파일을 require하지 않는다(순환 없음).
local TitleService = require(script.Parent.TitleService)
-- 로벅스 효과(지시서 #16 S5 · S14): 2배 블럭스 게임패스.
local ShopEffects = require(script.Parent.ShopEffects)
local BlockService = require(script.Parent.BlockService)
-- 스폰 복귀. 좌표도 파트도 ArenaService가 소유한다 — 여기서 SPAWN_X를 다시 읽지 않는다.
local ArenaService = require(script.Parent.ArenaService)
local GameTypes = require(ReplicatedStorage.Shared.GameTypes)
local Remotes = require(ReplicatedStorage.Shared.Remotes)

type BigNumber = BigNum.BigNumber
type BlockChange = BlockService.BlockChange

export type RunState = {
	stage: number,
	currentReward: BigNumber,
	startedAt: number, -- os.clock() 기준
	cleared: boolean, -- true면 타이머 정지, advance/cashout 가능
	frozenTimeLeft: number?, -- cleared된 순간의 남은 시간 스냅샷 (타이머 정지 표시용)
}

-- 정의는 Shared/GameTypes.lua 한 곳에 있다. RemoteEvent로 클라에 건너가는 타입이라
-- 서버·클라가 같은 정의를 봐야 한다. 여기서는 별칭만 두고 기존 이름을 유지한다
-- (ChallengeService.RunStateView로 참조하던 코드는 손대지 않아도 된다).
-- 반면 위의 RunState는 서버 메모리 전용이라 옮기지 않았다 — startedAt 같은 필드는
-- 클라에 줄 이유가 없고, 공유하면 실수로 실릴 여지만 생긴다.
export type RunStateView = GameTypes.RunStateView

local ChallengeService = {}

-- ===== 순수 로직 (Player 의존 없음) =====================================================

-- 새 스테이지의 런 상태를 만든다. reward는 그대로 대입(덮어쓰기)한다 — 이전 stage의
-- currentReward와 합산하지 않는다. advance()도 이 함수를 재사용해서 "갱신이지 누적이 아님"을
-- 자연스럽게 보장한다.
local function buildRun(stage: number, reward: BigNumber, now: number): RunState
	return {
		stage = stage,
		currentReward = reward,
		startedAt = now,
		cleared = false,
		frozenTimeLeft = nil,
	}
end

local function computeTimeLeft(startedAt: number, now: number, durationSec: number): number
	return math.max(0, durationSec - (now - startedAt))
end

local function isExpired(startedAt: number, now: number, durationSec: number): boolean
	return (now - startedAt) >= durationSec
end

-- clearedStage가 currentMaxStage보다 클 때만 갱신한다 (환생 등으로 되돌아간 스테이지를
-- 다시 클리어해도 maxStage가 내려가지 않도록).
local function computeNewMaxStage(currentMaxStage: number, clearedStage: number): number
	return math.max(currentMaxStage, clearedStage)
end

-- 계정 전체에서 처음 깬 층인가(지시서 #23 A3 — 분석 floor_first_clear). maxStage는 환생 때 1로 돌아가 같은 층이 다시 "처음"이 되므로
-- 환생에도 줄지 않는 stats.bestRunDepth와 비교한다. (처음인가, 새 기록)
local function firstClear(bestRunDepth: any, clearedStage: number): (boolean, number)
	local best = if type(bestRunDepth) == "number" and bestRunDepth == bestRunDepth then bestRunDepth else 0
	if clearedStage > best then
		return true, clearedStage
	end
	return false, best
end

-- 런이 클리어된 채로 끝났으면 그 보상을, 실패(타임아웃/이탈)로 끝났으면 0을 반환한다.
-- 실제 실패 경로는 이 함수를 호출하지 않고 런을 그냥 버리지만(=0 지급), 그 설계를
-- 하나의 순수 함수로도 확인할 수 있도록 노출해둔다.
local function resolveRunOutcome(run: RunState, cleared: boolean): BigNumber
	if cleared then
		return run.currentReward
	end
	return BigNum.new(0, 0)
end

-- 진행 벽이 열리는 조건. 클리어했고, 갈 다음 층이 실재해야 한다.
-- nextStageExists를 인자로 받는 이유: 이 판정을 StageConfig 조회와 분리해두면
-- "다음 월드가 있는 경우"를 월드 주입 없이도 순수 함수로 검증할 수 있다.
local function canAdvanceFrom(run: RunState, nextStageExists: boolean): boolean
	return run.cleared and nextStageExists
end

-- 수령 발판이 활성화되는 조건. 진행 벽이 막혀도 이쪽은 영향받지 않는다 —
-- 최종 층에서 "수령만 가능"이 성립하는 근거가 이 독립성이다.
local function canCashout(run: RunState): boolean
	return run.cleared
end

-- ===== 블럭스 획득량 업그레이드 (지시서 #7 S4) =============================================
--
-- **블럭스 계통에서 업그레이드를 곱하는 지점은 이 함수 하나다.** 수령 지급(cashout)과 클라 노출(buildView의
-- reward · nextReward)이 둘 다 이 함수를 부른다 — 보이는 값과 받는 값이 같은 식에서 나온다.
-- run.currentReward에는 곱하지 않은 층 보상(StageConfig.getBloxReward)이 그대로 있다. 배수는 지급 · 표시 순간에 곱한다 —
-- 런 도중 업그레이드를 사면 그 런의 수령액부터 오른다.
-- 배수 = UpgradeConfig.getEffect("bloxGain", 레벨) = 1 + 증가량 × 레벨 (S1). 0레벨이면 1이라 예전과 같다.
-- ===== 블럭스 계통 결합 (S4, 2026-10-24 사람 결정 — 지시서 #10) ===================================
--
-- 블럭스 계통 배수는 **이 함수 한 곳에서** 곱한다: 블럭스 획득 업그레이드 × 칭호 블럭스 배수
-- × 2배 블럭스 게임패스(passMult — 지시서 #16. 승리 포션은 폐기). 그 결과 하나를 payableReward가 보상에 곱한다.
-- 각 출처는 여기서 **한 번만** 곱한다 — 두 자리에서 곱하면 그 출처만 제곱이 된다(ChallengeServiceTests "한 번만").
-- 깨진 값(nil · nan · 1 미만 · inf)은 1 — 배수가 보상을 깎지 않는다.
export type BloxSources = { bloxGain: number?, titleMult: number?, passMult: number? }

local function factorOr1(v: any): number
	if type(v) ~= "number" or v ~= v or v < 1 or v == math.huge then
		return 1
	end
	return v
end

local function combineBloxMultiplier(sources: BloxSources): number
	return factorOr1(sources.bloxGain) * factorOr1(sources.titleMult) * factorOr1(sources.passMult)
end
-- 시뮬레이터(SuccessRateReport)도 이 함수를 부른다 — 결합 식을 두 곳에 두지 않는다.
ChallengeService.combineBloxMultiplier = combineBloxMultiplier

local function payableReward(baseReward: BigNumber, bloxMultiplier: number): BigNumber
	if bloxMultiplier == 1 then
		return BigNum.new(baseReward.m, baseReward.e)
	end
	return BigNum.mul(baseReward, BigNum.fromNumber(bloxMultiplier))
end

-- 호출 경로 식별용. advance/cashout은 지금은 발판·벽만 호출하지만, 자동 수령 게임패스(Phase 8)와
-- 자동 진행 모드가 나중에 같은 함수를 직접 호출한다. 그때 "이 거부가 어디서 났나"를 로그만 보고
-- 알 수 있어야 호출부를 역추적하지 않는다. 선택 인자이므로 안 넘기면 "unknown"이다.
-- 빈 문자열까지 unknown으로 접는 이유: CurrencyService의 reason은 비어 있으면 안 되는데,
-- "challenge_cashout_"로 끝나는 reason은 assert를 통과하면서 로그만 망가뜨린다.
local function normalizeSource(source: string?): string
	if type(source) == "string" and #source > 0 then
		return source
	end
	return "unknown"
end

-- 테스트 전용 통로. 공개 API 계약이 아니므로 이 밖에서는 쓰지 말 것.
ChallengeService._pure = {
	buildRun = buildRun,
	computeTimeLeft = computeTimeLeft,
	isExpired = isExpired,
	computeNewMaxStage = computeNewMaxStage,
	firstClear = firstClear,
	resolveRunOutcome = resolveRunOutcome,
	canAdvanceFrom = canAdvanceFrom,
	canCashout = canCashout,
	normalizeSource = normalizeSource,
	payableReward = payableReward,
	combineBloxMultiplier = combineBloxMultiplier,
	rejectLevel = rejectLevel,
}

-- ===== 공개 API (Player 상태 보관) ======================================================

local runs: { [Player]: RunState } = {}

-- 바깥 세계로 나가는 이음매. 지금은 스폰 복귀 하나뿐이다.
--
-- 왜 직접 부르지 않고 여기를 거치는가: 이 서비스는 싱글턴이고 runs 상태를 들고 있어서
-- 테스트가 자기 인스턴스를 가질 수 없다. 그렇다고 복귀를 검증 못 하게 두면, 종료 경로
-- 셋 중 하나에서 복귀가 빠져도 아무 데도 안 걸린다 — 실물 Play에서만 보이는 종류의
-- 고장이다. 이 필드 하나를 갈아끼울 수 있게 두면 호출 여부·호출 순서를 잴 수 있다.
-- (RebirthService/WarpService가 deps 테이블로 같은 문제를 푼 것과 같은 방식이다)
--
-- ⚠️ 테스트가 바꾼 뒤 반드시 되돌릴 것. 안 되돌리면 그 뒤의 실물 종료가 전부
-- 가짜 함수를 탄다.
ChallengeService._deps = {
	returnToSpawn = ArenaService.returnToSpawn,
	-- 경제 고리 오류 알림(#53). 테스트가 "던지는 고리"를 잴 때 바꿔 끼워 줄을 받는다 — 출력 창에 테스트 경고가 남지 않게
	warnHook = function(message: string)
		warn(message)
	end,
}

-- 경제 고리(지시서 #32). Bootstrap이 OreDropService를 건다(테스트 · 고리 없는 서버는 nil — 그대로 돈다). 고리는 판정에 끼어들지 않는다(런 · 보상 · 타이머는 그대로) — 드롭 · 가방 · 코인 · 대장간 열림만 따라 한다.
-- 고리가 던져도 런은 그대로 간다(pcall · warn). ⚠️ 고리는 yield하지 않는다.
export type EconomyHooks = {
	onStageEnter: (Player, number, string) -> (), -- (플레이어, 층, "start" · "advance")
	onBlocksDestroyed: (Player, number, { Vector3 }) -> (), -- (플레이어, 층, 깨진 블록 자리)
	onRunEnded: (Player, string) -> (), -- (플레이어, endRun 사유 "cashout" · "timeout" · "abandon")
}
ChallengeService.economyHooks = nil :: EconomyHooks?

local function callHook(name: string, ...)
	local hooks = ChallengeService.economyHooks :: any
	if hooks == nil then
		return
	end
	local args = table.pack(...)
	local ok, err = pcall(function()
		hooks[name](table.unpack(args, 1, args.n))
	end)
	if not ok then
		ChallengeService._deps.warnHook(string.format("[ChallengeService] 새 경제 고리 %s 오류(런은 그대로): %s", name, tostring(err)))
	end
end

Players.PlayerRemoving:Connect(function(player: Player)
	-- 여기서는 통지하지 않는다. 나가는 중인 클라에 보낼 것이 없다.
	runs[player] = nil
end)

-- ===== 클라 통지 ========================================================================
--
-- 발신은 이 세 함수로만 나간다. 판정에는 일절 관여하지 않는다 — 이미 확정된 상태를
-- 알리기만 하는 계층이다. 채널 정의는 Shared/Remotes.lua.
--
-- 인스턴스를 로드 시점에 만드는 이유: 클라는 WaitForChild로 기다리는데, 첫 발화까지
-- 생성을 미루면 그때까지 클라가 멈춰 있는다. ChallengeService는 Bootstrap이 서버 시작 시
-- require하므로 여기서 만들면 클라가 붙기 전에 준비된다.
local channels = Remotes.getServer()

-- ChallengeServiceTests는 { Name, UserId }만 있는 가짜 Player 테이블로 이 API들을 굴린다
-- (그 파일 상단 주석 참고). FireClient는 진짜 Player 인스턴스만 받으므로 검사 없이 부르면
-- 기존 테스트가 통째로 터진다. 테스트용 우회라기보다 "통지는 실제 접속자에게만 의미가
-- 있다"는 사실을 그대로 쓴 것이다.
local function isRealPlayer(player: Player): boolean
	return typeof(player) == "Instance" and player:IsA("Player")
end

-- 런 상태의 클라 노출본. getRunState()와 이 함수가 같은 것을 만든다 — 통지 payload와
-- 조회 결과가 어긋나지 않도록 계산을 한곳에 뒀다.
-- bloxMultiplier: 그 플레이어의 블럭스 획득량 배수(bloxMultiplierOf). reward · nextReward는 payableReward를 거친다.
local function buildView(run: RunState, bloxMultiplier: number): RunStateView
	local timeLeft: number
	if run.cleared then
		timeLeft = run.frozenTimeLeft or 0
	else
		timeLeft = computeTimeLeft(run.startedAt, os.clock(), StageConfig.CHALLENGE_TIMER_SEC)
	end

	local nextExists = StageConfig.hasStage(run.stage + 1)
	return {
		stage = run.stage,
		reward = payableReward(run.currentReward, bloxMultiplier),
		nextReward = if nextExists then payableReward(StageConfig.getBloxReward(run.stage + 1), bloxMultiplier) else BigNum.new(0, 0),
		timeLeft = timeLeft,
		cleared = run.cleared,
		canAdvance = canAdvanceFrom(run, nextExists),
	}
end

local function bloxMultiplierOf(player: Player): number
	return combineBloxMultiplier({
		bloxGain = UpgradeService.getEffect(player, "bloxGain"),
		titleMult = TitleService.getMult(player),
		passMult = ShopEffects.blox(player),
	})
end

-- active=false는 "이 런은 끝났고 state는 끝나는 순간의 스냅샷"이라는 뜻이다.
-- nil을 보낼 수 없어서 이렇게 표현한다 (근거는 Remotes.lua의 RunStateChangedPayload 주석).
-- seeds: 이번 전이로 새 블록 세트가 생겼으면 그 시드 목록, 아니면 빈 배열.
-- 클라가 블록 모델을 직접 만들기 때문에 필요하다 (4-2-a2). 빈 배열을 쓰는 이유와
-- 채널을 따로 파지 않은 이유는 Remotes.lua의 RunStateChangedPayload 주석에 있다.
-- 런 전이를 듣는 쪽(첫 접속 안내 신호 — 지시서 #20 O2). 듣기만 한다(판정에 끼어들지 않는다) — task.spawn으로 떼어 부른다.
local runListeners: { (Player, string, number) -> () } = {}
function ChallengeService.onRunEvent(callback: (player: Player, reason: string, stage: number) -> ())
	table.insert(runListeners, callback)
end

local function notifyRunState(player: Player, run: RunState, active: boolean, reason: string, seeds: { number }?)
	if not isRealPlayer(player) then
		return
	end
	for _, callback in ipairs(runListeners) do
		task.spawn(callback, player, reason, run.stage)
	end

	local payload: Remotes.RunStateChangedPayload = {
		active = active,
		reason = reason,
		state = buildView(run, bloxMultiplierOf(player)),
		seeds = seeds or {},
	}
	channels.runStateChanged:FireClient(player, payload)
end

-- 스냅샷에서 시드만 뽑아 배열로 만든다. 순서는 블록 index 순서 그대로다 — 클라가
-- computeLayout(count)으로 만든 좌표 배열과 같은 순서로 맞물려야 한다.
local function seedsOf(snapshot: { BlockService.BlockSnapshotEntry }): { number }
	local seeds: { number } = {}
	for i, entry in ipairs(snapshot) do
		seeds[i] = entry.seed
	end
	return seeds
end

-- 고빈도 채널. 서버는 블록 HP만 보낸다 — 큐브 개수는 클라가 HP 비율로 역산한다
-- (CLAUDE.md "4. 파편·파티클은 클라이언트 전용").
local function notifyBlockDamaged(player: Player, changes: { BlockChange })
	if not isRealPlayer(player) then
		return
	end
	if #changes == 0 then
		-- 데미지가 거부되면 BlockService가 빈 배열을 준다. 바뀐 게 없으니 보내지 않는다 —
		-- 초당 여러 번 나가는 채널이라 빈 발화를 흘려보낼 이유가 없다.
		return
	end

	channels.blockDamaged:FireClient(player, changes)
end

-- ===== 런 종료 단일 지점 ===============================================================
--
-- 런이 끝나는 길은 셋이다: 수령 성공 / 시간 초과 / 이탈(환생). 셋 다 여기를 지난다.
--
-- ⚠️ **모으는 것이 요점이다.** 종료 처리가 갈라져 있으면 나중에 자동 수령
-- 게임패스(Phase 8)나 자동 진행이 그중 하나만 부르게 되고, 그때 빠지는 것은
-- 눈에 안 보이는 쪽(스폰 복귀)이다 — 증상이 "가끔 아레나 한가운데 남아 있다"로만
-- 나타난다. 종료 처리를 여기 밖에 새로 쓰지 말 것.
-- (수령 발판이 "런당 1회"를 자기가 기억하지 않고 이 파일에 맡긴 것과 같은 이유)
--
-- ⚠️ 순서가 계약이다: 런 제거 → 통지 → 스폰 복귀.
-- 이동이 앞에 오면 중간에 실패했을 때 캐릭터만 돌아가고 보상이 안 나간 상태가 된다.
-- 그래서 복귀는 항상 맨 끝이고, 복귀가 실패해도 위 둘을 되돌리지 않는다.
--
-- ⚠️ advance()는 여기를 지나지 않는다. 층이 바뀌는 것은 종료가 아니다 —
-- 유저는 아레나 안에 그대로 있어야 한다.
local function endRun(player: Player, run: RunState, reason: string)
	runs[player] = nil
	notifyRunState(player, run, false, reason)
	callHook("onRunEnded", player, reason) -- 경제 고리: 수령이면 가방 → 인벤토리, 아니면 가방을 잃는다

	-- ⚠️ pcall로 감싼다. ArenaService.returnToSpawn은 자기 안에서 이미 실패를 접지만,
	-- 여기서 한 겹 더 두는 것은 그 함수를 믿기 위해서가 아니라 **이 지점의 계약**이기
	-- 때문이다: 위 두 줄이 끝난 시점에 보상은 이미 지급됐고 통지도 나갔다. 복귀가
	-- 무슨 이유로든 터지면 되돌릴 방법이 없으므로, 종료는 무조건 완주해야 한다.
	-- (이음매를 갈아끼운 코드가 던져도 마찬가지다 — 그래서 함수 밖이 아니라 여기다)
	local ok, err = pcall(ChallengeService._deps.returnToSpawn, player)
	if not ok then
		warn(string.format("[ChallengeService] 스폰 복귀 중 예외 - reason=%s, %s", reason, tostring(err)))
	end
end

local function failRun(player: Player, run: RunState)
	-- 시간 초과는 정상 게임 흐름이다 — print(출력 창 경고 0 · #38)
	print(string.format("[ChallengeService] %s(%d) 챌린지 실패(시간 초과) - stage=%d, reward=%s 소멸", player.Name, player.UserId, run.stage, BigNum.tostring(run.currentReward)))
	endRun(player, run, "timeout")
end

-- 테스트 전용 통로. 실패 경로는 Heartbeat 루프 안에만 있어서, 그냥 두면 검증하려고
-- 20초를 기다려야 한다. 그 대기는 서버 시작을 20초 붙잡는 값이라 넣을 수 없다.
-- ⚠️ 공개 API가 아니다. 실물 코드에서 부르지 말 것 — 만료 판정을 건너뛰고 런을 죽인다.
ChallengeService._failRun = failRun

-- 만료 검사 루프. 20초 타이머라 프레임 단위 정밀도가 필요 없으므로 일정 간격으로만 스캔한다.
local EXPIRY_CHECK_INTERVAL_SEC = 0.5
local timeSinceLastCheck = 0

RunService.Heartbeat:Connect(function(dt: number)
	timeSinceLastCheck += dt
	if timeSinceLastCheck < EXPIRY_CHECK_INTERVAL_SEC then
		return
	end
	timeSinceLastCheck = 0

	local now = os.clock()
	for player, run in pairs(runs) do
		if not run.cleared and isExpired(run.startedAt, now, StageConfig.CHALLENGE_TIMER_SEC) then
			failRun(player, run)
		end
	end
end)

-- 스테이지(기본 1)부터 런을 시작한다. 기존 런이 있었다면 덮어쓴다.
function ChallengeService.startRun(player: Player, stage: number?): boolean
	local targetStage = stage or 1
	assert(type(targetStage) == "number" and targetStage >= 1, "ChallengeService.startRun: stage는 1 이상이어야 함")

	local reward = StageConfig.getBloxReward(targetStage)
	local run = buildRun(targetStage, reward, os.clock())
	runs[player] = run

	-- 블록 세트를 먼저 만들고 그 시드를 통지에 실어 보낸다. 클라는 이 통지를 받고서야
	-- 모델을 세우므로(4-2-a2), 시드가 같은 payload에 있어야 첫 타격 전에 모델이 선다.
	local snapshot = BlockService.enterStage(player, targetStage)

	notifyRunState(player, run, true, "start", seedsOf(snapshot))
	callHook("onStageEnter", player, targetStage, "start")

	return true
end

-- 데미지를 BlockService에 위임하고, 이번 타격으로 클리어됐으면 타이머를 멈추고 maxStage를 갱신한다.
function ChallengeService.applyDamage(player: Player, originPosition: Vector3, damage: BigNumber): { BlockChange }?
	local run = runs[player]
	if run == nil then
		rejectFolded(player, "applyDamage_no_run", string.format("[ChallengeService] applyDamage 실패: %s(%d) 활성 런 없음", player.Name, player.UserId))
		return nil
	end

	if run.cleared then
		-- 이미 클리어해서 advance/cashout 결정 대기 중. 추가 타격은 의미 없으니 무시.
		return nil
	end

	local changes = BlockService.applyDamage(player, originPosition, damage)
	if changes == nil then
		return nil
	end

	-- 클리어 통지보다 먼저 보낸다. 마지막 블록이 부서지는 연출이 끝나기 전에 "클리어됐다"가
	-- 도착하면 클라에서 순서가 뒤집혀 보인다.
	notifyBlockDamaged(player, changes)

	-- 경제 고리: 이번 타격에 깨진 블록 자리 → 드롭 · 코인. 고리가 없으면 스냅샷도 읽지 않는다
	if ChallengeService.economyHooks ~= nil then
		local snapshot = BlockService.getSnapshot(player)
		if snapshot ~= nil then
			local positions: { Vector3 } = {}
			for _, change in ipairs(changes) do
				if change.destroyed then
					for _, entry in ipairs(snapshot) do
						if entry.index == change.index then
							table.insert(positions, entry.position)
							break
						end
					end
				end
			end
			if #positions > 0 then
				callHook("onBlocksDestroyed", player, run.stage, positions)
			end
		end
	end

	if BlockService.isCleared(player) then
		run.cleared = true
		run.frozenTimeLeft = computeTimeLeft(run.startedAt, os.clock(), StageConfig.CHALLENGE_TIMER_SEC)

		-- ⚠️ progress.maxStage를 대입하는 두 지점 중 하나다. 나머지 하나는 이 파일 아래쪽의
		-- resetMaxStage()이고, 그쪽이 환생용 되돌리기다. 한쪽만 고치면 "올라가긴 하는데
		-- 안 내려간다"(또는 그 반대)가 되므로 둘을 함께 볼 것.
		local profile = ProfileManager.get(player)
		if profile ~= nil then
			profile.Data.progress.maxStage = computeNewMaxStage(profile.Data.progress.maxStage, run.stage)
			-- 처음 깬 층 — 계정당 층마다 한 번(분석 A3). stats는 이 파일만 쓴다(bestRunDepth — DESIGN 10장 스키마 주석)
			local stats = profile.Data.stats
			if type(stats) == "table" then
				local isFirst, best = firstClear(stats.bestRunDepth, run.stage)
				if isFirst then
					stats.bestRunDepth = best
					Analytics.floorFirstClear(player, run.stage)
				end
			end
		end

		-- 타이머가 멈추고 수령·진행 선택이 열리는 전이다. 클라가 반드시 알아야 한다.
		notifyRunState(player, run, true, "cleared")
	end

	return changes
end

-- 클리어 상태에서만 다음 스테이지로 넘어간다. reward는 새 스테이지 값으로 덮어쓴다(누적 아님).
--
-- 현재 정의된 마지막 층에서는 진행 벽이 열리지 않으므로 여기서 정상 거부한다.
-- StageConfig.getWorld는 없는 월드에 assert로 터지는데, 그건 "있어선 안 될 상태"를 잡는
-- 장치지 유저가 25층을 깬 정상 상황을 다룰 자리가 아니다. 터뜨리지 않고 false를 돌려준다.
function ChallengeService.advance(player: Player, source: string?): boolean
	local src = normalizeSource(source)
	local run = runs[player]
	if run == nil then
		rejectFolded(player, "advance_no_run", string.format("[ChallengeService] advance 실패: %s(%d) 활성 런 없음 (source=%s)", player.Name, player.UserId, src))
		return false
	end

	if not run.cleared then
		rejectFolded(player, "advance_not_cleared", string.format("[ChallengeService] advance 거부: %s(%d) 아직 클리어 안 됨 (stage=%d, source=%s)", player.Name, player.UserId, run.stage, src))
		return false
	end

	local nextStage = run.stage + 1

	if not canAdvanceFrom(run, StageConfig.hasStage(nextStage)) then
		-- 에러가 아니라 설계된 종착점이다. WorldConfig에 다음 월드가 추가되면 저절로 풀린다.
		rejectFolded(player, "advance_final", string.format("[ChallengeService] advance 거부: %s(%d) 최종 층 도달 (stage=%d, source=%s) - 스테이지 %d를 담당하는 월드가 WorldConfig에 없음. 진행 벽 비활성, 수령만 가능", player.Name, player.UserId, run.stage, src, nextStage))
		return false
	end

	local nextReward = StageConfig.getBloxReward(nextStage)
	local nextRun = buildRun(nextStage, nextReward, os.clock())
	runs[player] = nextRun

	local snapshot = BlockService.enterStage(player, nextStage)

	-- 성공 로그를 추가한 이유: 거부만 로깅하면 자동 진행 모드가 붙었을 때 "몇 층에서 몇 층으로,
	-- 어느 경로로 넘어갔는가"가 아무 데도 안 남는다. 자동 진행은 벽 통과 없이 서버가 연속으로
	-- 호출하므로 유저 조작이라는 육안 단서조차 없어서, 층이 튀거나 멈춘 버그를 재현 없이는
	-- 못 쫓는다. 층 전환 1회당 한 줄이라 수동 진행(20초에 1회)에서는 부담이 없고, 자동 진행에서
	-- 과하면 이 줄만 지우면 된다 — 판정에는 관여하지 않는다.
	print(string.format("[ChallengeService] advance: %s(%d) stage %d -> %d (source=%s)", player.Name, player.UserId, run.stage, nextStage, src))

	-- 새 층의 런이 시작된 것이므로 startRun과 같은 성격의 전이다.
	notifyRunState(player, nextRun, true, "advance", seedsOf(snapshot))
	callHook("onStageEnter", player, nextStage, "advance")

	return true
end

-- 클리어 상태에서만 보상을 지급하고 런을 끝낸다.
function ChallengeService.cashout(player: Player, source: string?): (boolean, BigNumber?)
	local src = normalizeSource(source)
	local run = runs[player]
	if run == nil then
		rejectFolded(player, "cashout_no_run", string.format("[ChallengeService] cashout 실패: %s(%d) 활성 런 없음 (source=%s)", player.Name, player.UserId, src))
		return false, nil
	end

	-- 진행 벽이 막힌 최종 층에서도 이 게이트는 그대로 통과한다. 수령은 벽 상태와 무관하다.
	if not canCashout(run) then
		rejectFolded(player, "cashout_not_cleared", string.format("[ChallengeService] cashout 거부: %s(%d) 아직 클리어 안 됨 (stage=%d, source=%s)", player.Name, player.UserId, run.stage, src))
		return false, nil
	end

	-- 블럭스 획득량 배수는 여기서 한 번(payableReward). 화면에 보인 수령액(buildView)과 같은 식이다.
	local reward = payableReward(run.currentReward, bloxMultiplierOf(player))
	-- reason에 경로를 박아두면 재화 로그(CurrencyService)만 봐도 발판 수령인지 자동 수령인지
	-- 갈라진다. 재화 누수 추적은 CurrencyService 로그 한 곳에서 하기로 했으므로(CLAUDE.md 2번),
	-- 그쪽에 경로가 남아야 한다.
	local ok = CurrencyService.add(player, "blox", reward, "challenge_cashout_" .. src)
	if not ok then
		-- CurrencyService가 이미 거부 사유를 로깅했다. 런은 유지해서(날리지 않고) 재시도 가능하게 둔다.
		rejectFolded(player, "cashout_pay_rejected", string.format("[ChallengeService] cashout 실패: %s(%d) 지급 거부됨 (stage=%d, source=%s) - 런 유지, 재시도 가능", player.Name, player.UserId, run.stage, src))
		return false, nil
	end

	-- 런이 사라졌음을 알리고 캐릭터를 스폰으로 되돌린다. run은 아직 손에 있으므로
	-- 끝나는 순간의 스냅샷을 그대로 싣는다.
	--
	-- ⚠️ **지급이 끝난 뒤다.** 위 add가 거부되면 여기까지 오지 않고 런도 그대로 남는다 —
	-- 그래서 "캐릭터만 스폰에 있고 보상은 안 나간" 상태가 생기지 않는다.
	-- 실패 경로(위 두 거부, 지급 거부)에서는 통지도 복귀도 하지 않는다. 런이 그대로
	-- 남아 있어서 상태가 전이되지 않았고, 클라가 다시 그릴 것도 없다.
	endRun(player, run, "cashout")
	return true, reward
end

-- 이탈/포기 처리. 실패와 동일하게 런을 그냥 버린다 (보상 0, 패널티 없음).
--
-- ⚠️ 여기도 스폰으로 되돌린다. 이 함수의 정의가 "실패와 동일"이고, 실제 호출자는
-- 환생(RebirthService)이다 — 환생은 스테이지를 1로 되돌리므로 아레나 한가운데
-- 남아 있는 쪽이 오히려 어긋난다. 종료 경로 셋 중 하나만 빼면 그 예외가 곧
-- endRun을 모아둔 이유를 무너뜨린다.
function ChallengeService.abandonRun(player: Player): boolean
	local run = runs[player]
	if run == nil then
		return false
	end
	endRun(player, run, "abandon")
	return true
end

-- ===== 진행도 되돌리기 창구 ===========================================================
--
-- ⚠️ 이 절의 함수들은 **환생을 모른다.** 이름에 rebirth를 넣지 말 것 — 이 서비스는
-- "챌린지 진행도를 시작 지점으로 되돌린다"까지만 알고, 왜 되돌리는지는 호출자 몫이다.
-- 여기 있는 이유는 소유 때문이다: progress.* 를 쓰는 코드가 이 파일뿐이라, 밖에서
-- 직접 대입하면 대입 지점이 흩어져서 "어디서 바뀌었나"를 추적할 수 없게 된다.
--
-- ⚠️ 둘 다 yield하지 않는다. 호출자(환생)가 재화를 읽고 차감하는 사이에 이 함수들을
-- 부르는데, 여기서 한 번이라도 yield하면 그 사이 cashout이 끼어들어 차감액이 어긋난다.
-- 프로필 저장·task.wait을 여기에 넣지 말 것.
--
-- 초기값은 Schema.new()에서 가져온다. 1을 적어두면 템플릿을 바꿨을 때 여기만 옛 값으로
-- 남는다 — 되돌리기가 "시작 상태로"가 아니라 "1로"가 되는 순간 의미가 갈린다.
-- ⚠️ getTemplate()이 아니라 new()를 쓴다. getTemplate()은 단일 원본을 그대로 주므로
--    거기서 꺼낸 값을 프로필에 넣으면 템플릿과 참조를 공유하게 된다.

-- maxStage를 시작 상태로 되돌린다. 프로필이 없으면 false.
function ChallengeService.resetMaxStage(player: Player): boolean
	local profile = ProfileManager.get(player)
	if profile == nil then
		return false
	end

	profile.Data.progress.maxStage = Schema.new().progress.maxStage
	return true
end

-- currentWorld를 시작 상태로 되돌린다. 프로필이 없으면 false.
--
-- ⚠️ unlockedWorlds는 건드리지 않는다. 그건 영구 진행이다 — 되돌리면 이미 연 월드를
-- 다시 열어야 하고, Schema.validate의 "unlockedWorlds >= currentWorld"도 깨진다.
--
-- ⚠️ 지금은 실질적으로 no-op이다. currentWorld를 쓰는 코드가 아직 없어서 값이 항상 1이다.
-- 그래도 두는 이유: 스테이지가 1로 돌아가는데 currentWorld만 남으면 시작 힘으로 상위 월드
-- 스펙을 상대하게 된다. 월드 2가 생기는 순간 실재하는 사고이고, 그때 이 호출이 빠져 있으면
-- 증상이 "환생하면 게임이 안 된다"로 나타나 원인을 찾기 어렵다.
function ChallengeService.resetCurrentWorld(player: Player): boolean
	local profile = ProfileManager.get(player)
	if profile == nil then
		return false
	end

	profile.Data.progress.currentWorld = Schema.new().progress.currentWorld
	return true
end

function ChallengeService.getRunState(player: Player): RunStateView?
	local run = runs[player]
	if run == nil then
		return nil
	end

	return buildView(run, bloxMultiplierOf(player))
end

-- 런이 없을 때 sync로 보내는 자리 채움 view. active=false와 함께 가므로 수신부는 내용을 읽지
-- 않는다 — nil을 보낼 수 없어서 채운다(Remotes.lua RunStateChangedPayload 주석).
local function idleView(): RunStateView
	return {
		stage = 1,
		reward = BigNum.new(0, 0),
		nextReward = BigNum.new(0, 0),
		timeLeft = StageConfig.CHALLENGE_TIMER_SEC,
		cleared = false,
		canAdvance = false,
	}
end

-- 지금 런 상태를 이 플레이어에게 한 번 다시 보낸다 (reason = "sync", Phase 6 지시서 #5).
-- 접속 직후 · 리스폰 직후 · 클라가 SyncRequest를 보냈을 때 PlayerStateService가 부른다.
-- 런이 있으면 지금 블록 세트의 시드까지 실어 보낸다 — 클라가 그 층 블록을 다시 세울 수 있게.
-- 런이 없으면 active=false로 보낸다 — 진행 벽 · 수령 발판이 "런 없음" 모습으로 맞춰진다.
-- 상태를 바꾸지 않는다(읽기 + 통지).
function ChallengeService.syncRunState(player: Player)
	if not isRealPlayer(player) then
		return
	end
	local run = runs[player]
	if run == nil then
		local payload: Remotes.RunStateChangedPayload = {
			active = false,
			reason = "sync",
			state = idleView(),
			seeds = {},
		}
		channels.runStateChanged:FireClient(player, payload)
		return
	end
	local snapshot = BlockService.getSnapshot(player)
	notifyRunState(player, run, true, "sync", if snapshot ~= nil then seedsOf(snapshot) else {})
end

return ChallengeService
