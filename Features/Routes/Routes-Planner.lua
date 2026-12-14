local _, ns = ...

--[[
	Routes, every client: planning the route a few milliseconds a frame, and when to plan it again: the
	quest log or Questie's data changing, the player walking into a blob or far from where it was planned,
	a new zone, a landing, the end of a fight. Nothing plans on a flight path or in combat
]]

local routes = ns.routes
local Notify = routes.Notify

local QUEST_LOG_DELAY = 1 -- Seconds after the quest log settles before checking whether the route changed
local CHECK_INTERVAL = 2 -- Seconds between checks for Questie's quest data changing
local GROUP_SETTLE_DELAY = 5 -- Seconds after someone joins or leaves the group before Questie's data replans
local REPLAN_DISTANCE = 400 -- Yards the player moves from where the route was planned before it's planned again
local REPLAN_INTERVAL = 30 -- Seconds at least between plans for moving
local KEEP_SLACK = 1.1 -- A plan for moving keeps the waypoint ahead first unless that makes the route this many times as long
local EMPTY_HOLD = 5 -- Seconds after the quest log changes that an empty plan is checked once more before it's drawn
--[[
	Planning takes a share of each frame, not a fixed time: 4 milliseconds at 60 frames a second,
	and less on a faster screen, which a fixed 4 would slow to half its frame rate while a plan runs
]]
local FRAME_SHARE = 0.25 -- Of the last frame's length
local MIN_BUDGET = 1 -- Milliseconds of planning a frame at least
local MAX_BUDGET = 4 -- And at most
--[[
	Clicks on the world map's markers (an ignore, an unignore, an add, a zone reset) don't plan at once: the
	route is planned once the clicks have stopped for REROUTE_DELAY, so marker after marker can be clicked
	with no plan or redraw in between. The markers stay as they are till then, and the map shows Rerouting
	while that plan runs (Routes-Map-Reroute.lua)
]]
local REROUTE_DELAY = 2 -- Seconds after the last map marker click before planning, so nothing redraws between clicks

--------------------------------------------------------------------------------
-- Planning, a few milliseconds a frame
--------------------------------------------------------------------------------

local planner = CreateFrame("Frame")
planner:Hide()
local job, sliceStarted, replanQueued
local holdTimer -- Counting down REROUTE_DELAY after a click on a map marker; nothing plans while it runs
local heldPlan = false -- A plan asked for while held, made once the hold ends
local rerouting = false -- The plan underway, or queued after it, is the one a map click asked for
local budget = MAX_BUDGET -- Milliseconds this frame's slice may take
local onTaxi = false -- On a flight path: nothing is planned until the player lands
-- Next plan only for moving on (KeepFirst): nil none asked, true every ask since was for moving, false once any other was
local keepFirstNext

--[[
	The quest IDs in a quest log, listed first: on Questie before 12.6.3 the log is Questie's own table, which
	can change while a plan's yield waits, and a pairs walk can't take that
]]
function routes.LoggedQuestIDs(log)
	local questIDs = {}
	for questID in pairs(log) do
		questIDs[#questIDs + 1] = questID
	end
	return questIDs
end

-- Drops a plan underway and any asked for after it, so it can't put back what was just cleared or reset
function routes.CancelPlan()
	job, replanQueued, rerouting, keepFirstNext = nil, nil, false, nil
	planner:Hide()
end

-- Whether the plan a click on a map marker asked for is underway, for the map's Rerouting bar
function routes.IsRerouting()
	return rerouting and job ~= nil
end

function routes.IsOnTaxi()
	return onTaxi
end

local function Yield()
	if debugprofilestop() - sliceStarted > budget then
		coroutine.yield()
	end
end

--[[
	The route as drawn: the solved order without the turn-ins planned but hidden (Plan Ahead
	off, Routes-Nodes.lua), which still shaped it, so it heads back where the quests are handed in last
]]
local function Shown(order)
	local shown = {}
	for _, node in ipairs(order) do
		if not node.hidden then
			shown[#shown + 1] = node
		end
	end
	return shown
end

--[[
	The last plan's solved order, hidden turn-ins and all (Solver.Snapshot), with the zone and instance it was
	planned in. The next plan there starts from it (Solver.Solve), so a replan after an objective or a quest
	taken costs a fraction of a fresh one and keeps the route as it was where nothing changed. A new zone or a
	landing starts from that zone's saved route (SavedStart) where it still matches; only a zone reset starts
	fresh
]]
local lastSolve

--[[
	The last route in each zone the character planned one in, kept over a logout (routesWarmStarts), so the
	first plan on coming back starts from it as a replan does from lastSolve. Only where most of the nodes
	are the ones it had (SAVED_MATCH): played through offline, a plan started from the zone's own route with
	the same quests walked under 1% more for a third to a sixth of the time, but one started from a route
	whose quests were mostly done since walked 4% more on average, so that one starts fresh. Kept for the
	same Questie version only, as its data sets the nodes, and for MAX_SAVED_ZONES zones, the oldest dropped
]]
local SAVED_MATCH = 0.7 -- Share of this plan's nodes the saved route must have
local MAX_SAVED_ZONES = 10
local freshStart = false -- A zone reset: the next plan starts fresh, not from a saved route

local function QuestieVersion()
	return C_AddOns.GetAddOnMetadata("Questie", "Version") or "?"
end

local function SavedKey(start)
	return tostring(start.zone) .. ":" .. tostring(start.instance or 0)
end

local function SavedStart(start, nodes)
	local saved = ns.db.char.routesWarmStarts
	local entry = type(saved) == "table" and saved[SavedKey(start)]
	if
		type(entry) ~= "table"
		or entry.questie ~= QuestieVersion()
		or type(entry.keys) ~= "table"
		or type(entry.points) ~= "table"
	then
		return nil
	end
	local total, known = 0, 0
	for _, node in ipairs(nodes) do
		if node.key and node.candidates and #node.candidates > 0 then
			total = total + 1
			if entry.points[node.key] then
				known = known + 1
			end
		end
	end
	if total == 0 or known < total * SAVED_MATCH then
		return nil
	end
	return entry
end

local function SaveStart(snapshot)
	if type(ns.db.char.routesWarmStarts) ~= "table" then
		ns.db.char.routesWarmStarts = {}
	end
	local saved = ns.db.char.routesWarmStarts
	-- at counts up with each save, the newest highest, so the oldest is the one to drop
	local newest = 0
	for _, entry in pairs(saved) do
		newest = math.max(newest, type(entry) == "table" and tonumber(entry.at) or 0)
	end
	local key = SavedKey(snapshot)
	saved[key] = { questie = QuestieVersion(), keys = snapshot.keys, points = snapshot.points, at = newest + 1 }
	local count, oldestKey, oldestAt = 0, nil, math.huge
	for savedKey, entry in pairs(saved) do
		count = count + 1
		local at = type(entry) == "table" and tonumber(entry.at) or 0
		if at < oldestAt then
			oldestKey, oldestAt = savedKey, at
		end
	end
	if count > MAX_SAVED_ZONES and oldestKey then
		saved[oldestKey] = nil
	end
end

function routes.ForgetLastSolve()
	lastSolve = nil
	freshStart = true
end

--[[
	A plan only for moving on keeps the waypoint ahead first unless that costs over KEEP_SLACK times as much,
	so walking toward a waypoint never swaps it for another a few yards better
]]
local function KeepFirst(start, engaged, solved, cost)
	local keep = routes.KeepFirstNodes(solved, start, engaged)
	if not keep then
		return solved
	end
	for _, node in ipairs(solved) do
		if not node.hidden then
			for _, kept in ipairs(keep) do
				if kept == node then
					return solved -- Still first
				end
			end
			break
		end
	end
	local choices, requires = {}, {}
	for _, node in ipairs(solved) do
		choices[node], requires[node] = node.choice, node.requires or false
	end
	routes.PutFirst(solved, keep)
	local Solver = ns.routesSolver
	local held, heldCost = Solver.Solve(start, solved, Yield, Solver.Snapshot(solved))
	if heldCost <= cost * KEEP_SLACK then
		return held
	end
	for node, choice in pairs(choices) do
		node.choice, node.requires = choice, requires[node] or nil
	end
	return solved
end

--[[
	The route keeps to the player's side of a city's walls, so an empty one in Thunder Bluff says nothing of Mulgore.
	Whether the zone's other side, out or in any of its cities, still has something to route. Leaves the player's
	side's map-only pick-ups in place for the camps, which each side's BuildNodes replaces
]]
local CITY_ZONES = ns.CITY_ZONE_MAP_IDS or {}

local function LeftOtherSide(start)
	local mapOnly = routes.mapOnlyPickUps
	local sides = {}
	if start.city then
		sides[1] = false
	end
	for city, zone in pairs(CITY_ZONES) do
		if zone == start.zone and city ~= start.city then
			sides[#sides + 1] = city
		end
	end
	for _, side in ipairs(sides) do
		local nodes = routes.BuildNodes(Yield, side)
		if nodes and #nodes > 0 then
			routes.mapOnlyPickUps = mapOnly
			return true
		end
	end
	routes.mapOnlyPickUps = mapOnly
	return false
end

local function Plan(keepFirst)
	local nodes, start, engaged = routes.BuildNodes(Yield)
	if not nodes then
		return nil
	end
	local previous = lastSolve and lastSolve.zone == start.zone and lastSolve.instance == start.instance and lastSolve
		or nil
	if not previous and not freshStart then
		previous = SavedStart(start, nodes)
	end
	start.flights = routes.KnownFlights(start, Yield) -- Flight paths as shortcuts (Routes-Flights.lua)
	start.skippedFlights = routes.SkippedFlights() -- Fly waypoints the player ignored, walked instead
	local solved, cost = routes.SolveForFocus(start, nodes, Yield, previous) -- By What to Route's Route Focus (Routes-Focus.lua)
	if keepFirst then
		solved = KeepFirst(start, engaged, solved, cost)
	end
	local snapshot = ns.routesSolver.Snapshot(solved)
	snapshot.zone, snapshot.instance = start.zone, start.instance
	local order = Shown(solved)
	routes.BringTurnInsForward(order, start)
	-- No gate waypoints (routes.AddCityExitStops): spawns keep to the player's side of city walls (Routes-Blobs.lua's AddSpawns)
	local stops = routes.AddFlightStops(routes.MakeStops(order, start), start)
	local elsewhere = #stops == 0 and LeftOtherSide(start)
	return stops, start, nodes, engaged, routes.BuildCamps(Yield), snapshot, elsewhere
end

--[[
	An empty plan just after the quest log changed, while the route drawn still has a turn-in for a quest
	that's in the game's log and not ignored, is held once: the route drawn stays and it's planned again
	CHECK_INTERVAL later, which draws whatever that plan finds. Why: turning in a quest, Questie can update
	its log a moment behind the game, and a plan read from it meanwhile finds nothing to turn in, so the
	Quest Arrow would hide and come back a plan later. A turn-in handed in or ignored, a new zone or a
	route with nothing left to do here still empties it at once
]]
local questLogChangedAt = -math.huge
local heldEmpty = false

local function HasTurnInLeft(stops)
	for _, stop in ipairs(stops or {}) do
		for _, task in ipairs(stop.tasks or {}) do
			if
				task.kind == "turnIn"
				and task.questID
				and not routes.skipped[task.key]
				and routes.IsOnQuest(task.questID)
			then
				return true
			end
		end
	end
	return false
end

local function HoldEmpty(stops, start)
	local drawn = routes.start
	local hold = #stops == 0
		and not heldEmpty
		and GetTime() - questLogChangedAt <= EMPTY_HOLD
		and drawn ~= nil
		and start ~= nil
		and drawn.zone == start.zone
		and drawn.instance == start.instance
		and HasTurnInLeft(routes.stops)
	heldEmpty = hold
	if hold then
		C_Timer.After(CHECK_INTERVAL, routes.RequestPlan)
	end
	return hold
end

--[[
	The zone of the last plan with somewhere to go. A plan of that same zone with nowhere left says once in chat
	that the zone is done, so an arrow that goes away reads as finished, not broken. Arriving in a zone with
	nothing to do says nothing
]]
local routedZone

local function SayZoneDone(zone)
	local info = zone and C_Map.GetMapInfo(zone)
	if info and info.name then
		ns:PrintMessage(string.format(ns.L["ROUTES_ZONE_DONE"], info.name))
	end
end

-- Nothing plans in combat (the watcher drops a plan underway as the fight starts); this covers the frame between
planner:SetScript("OnUpdate", function(self, elapsed)
	if InCombatLockdown() then
		return
	end
	budget = math.min(MAX_BUDGET, math.max(MIN_BUDGET, elapsed * 1000 * FRAME_SHARE))
	sliceStarted = debugprofilestop()
	local ok, stops, start, nodes, engaged, camps, snapshot, elsewhere = coroutine.resume(job)
	if coroutine.status(job) ~= "dead" then
		return
	end
	self:Hide()
	job = nil
	if not ok then
		geterrorhandler()(stops)
	elseif stops and not HoldEmpty(stops, start) then
		local zone = start and start.zone
		-- Still routing the zone while its other side of a city's walls has work left (LeftOtherSide)
		local finished = #stops == 0 and not elsewhere and zone ~= nil and zone == routedZone
		routedZone = (#stops > 0 or elsewhere) and zone or nil
		-- Together, so the watcher never compares a new plan's pins with the old plan's nodes
		routes.stops, routes.start, routes.nodes, routes.engaged = stops, start, nodes, engaged
		routes.camps = camps
		if snapshot then
			lastSolve, freshStart = snapshot, false
			SaveStart(snapshot)
		end
		Notify()
		if finished then
			SayZoneDone(zone)
		end
	end
	if replanQueued then
		replanQueued = nil
		routes.RequestPlan(keepFirstNext) -- Whether the asks it held were all for moving on
	end
	if not job then
		rerouting = false
	end
end)

-- The route never changes mid-fight: an ask in combat plans once it ends
local planAfterCombat = false

--[[
	Plans the route again, now or as soon as the plan underway is done; on a flight path, once it lands; in
	combat, once the fight ends. The route never changes mid-fight: the arrow keeps turning toward the stop it
	has, and a skip or reset asked for in combat is planned once it's over
]]
-- keepFirst: asked for only because the player moved on, so the waypoint ahead stays first (KeepFirst)
function routes.RequestPlan(keepFirst)
	if onTaxi or not routes.IsWanted() then
		return
	end
	keepFirstNext = keepFirst == true and keepFirstNext ~= false
	if InCombatLockdown() then
		planAfterCombat = true
		return
	end
	if holdTimer then
		heldPlan = true
		return
	end
	if job then
		replanQueued = true
		return
	end
	routes.signature = routes.Signature()
	local keep = keepFirstNext
	keepFirstNext = nil
	job = coroutine.create(function()
		return Plan(keep)
	end)
	planner:Show()
end

-- Ends the wait after the map clicks: the plan they asked for, and any other asked for meanwhile, starts now
function routes.ReleasePlanHold()
	if not holdTimer then
		return
	end
	holdTimer:Cancel()
	holdTimer = nil
	if heldPlan then
		heldPlan = false
		routes.RequestPlan(keepFirstNext)
		rerouting = job ~= nil
		if rerouting then
			routes.ShowRerouting() -- Routes-Map-Reroute.lua
		end
	end
end

--[[
	A click on a map marker: what it changed is planned REROUTE_DELAY after the last such click. A plan
	underway is dropped and made again after the wait, so it can't redraw the map between clicks either
]]
function routes.HoldPlanForMapClick()
	if holdTimer then
		holdTimer:Cancel()
	end
	if job or replanQueued then
		heldPlan = true
		routes.CancelPlan()
	end
	holdTimer = C_Timer.NewTimer(REROUTE_DELAY, routes.ReleasePlanHold)
end

--[[
	On a flight path with no markers yet, as after logging in mid-flight: each objective's markers alone,
	so the map has them in place of Questie's icons. The route is left as it is, undrawn, until the landing
	plans it from there
]]
local function PlanCamps()
	return routes.stops, routes.start, routes.nodes, routes.engaged, routes.BuildCamps(Yield)
end

local function RequestCamps()
	if job or holdTimer or InCombatLockdown() or not routes.IsWanted() then
		return
	end
	job = coroutine.create(PlanCamps)
	planner:Show()
end

--------------------------------------------------------------------------------
-- When to plan again
--------------------------------------------------------------------------------

local function PlayerMovedFar()
	local start = routes.start
	if not start then
		return true
	elseif start.corpse then
		return false -- A ghost's route sets out from the corpse, which stays put
	end
	local x, y, instance = routes.PlayerPosition()
	if not x then
		return false
	elseif instance ~= start.instance then
		return true
	end
	local dx, dy = x - start.x, y - start.y
	return dx * dx + dy * dy > REPLAN_DISTANCE * REPLAN_DISTANCE
end

local checkElapsed, sincePlan = 0, 0

-- A new zone or continent, or a landing: the old route may not be on it, so it's planned from here
local function OnNewArea()
	routes.CancelPlan()
	routes.ResetHeading(true) -- Routes-Heading.lua
	routes.start = nil
	lastSolve = nil
	checkElapsed = CHECK_INTERVAL
	sincePlan = REPLAN_INTERVAL
end

--[[
	Taking off drops any plan underway, as it would set out from where the flight began, and none starts in
	the air. Landing plans from where the player came down. Listeners hear either way (the arrow hides while
	flying)
]]
local function SetOnTaxi(now)
	if now == onTaxi then
		return
	end
	onTaxi = now
	if now then
		routes.ResetHeading(true)
		job, replanQueued, keepFirstNext = nil, nil, nil
		planner:Hide()
	else
		OnNewArea()
	end
	Notify()
end

--[[
	Combat freezes the route: a plan underway is dropped, as it would set out from where the fight began,
	and nothing is checked or planned until it ends. Then it's checked at once, and planned if a plan was
	dropped or asked for meanwhile. Nothing is said in chat either way
]]
local inCombat = false
local function SetInCombat(now)
	if now == inCombat then
		return
	end
	inCombat = now
	if now then
		routes.ResetHeading(false) -- A fight's steps say nothing of where the player is heading
		if job or replanQueued then
			planAfterCombat = true
		end
		job, replanQueued, rerouting = nil, nil, false
		planner:Hide()
	else
		checkElapsed = CHECK_INTERVAL
		if planAfterCombat then
			planAfterCombat = false
			routes.RequestPlan(keepFirstNext)
		end
	end
end

--[[
	Questie's data comes in pieces, most of all a party's quest logs as someone joins, so a change to it
	plans only once it has held still for a whole check: settling is the changed signature seen at the
	last check. Someone joining or leaving holds it off GROUP_SETTLE_DELAY seconds more (groupSettleUntil),
	while their quest log arrives
]]
local settling
local groupSettleUntil, groupSize = 0, nil

--[[
	A quest picked up or turned in plans as soon as Questie's log has caught up, without the settle, so the
	arrow doesn't point the old way for seconds. A plan underway is dropped: it read the log from before
]]
local QUEST_CATCH_UP = 2 -- Seconds a pick-up or turn-in waits at most for Questie's log before it plans anyway
local questChanges = {} -- questID = true picked up, false turned in, until Questie's log shows it
local questChangedAt = 0

-- QUEST_ACCEPTED has the quest ID last: after the quest log index on clients that send one
local function LastArgument(...)
	return (select(select("#", ...), ...))
end

function routes.PlanForQuestChange(questID, inLog)
	if type(questID) ~= "number" then
		return
	end
	questChanges[questID] = inLog
	questChangedAt = GetTime()
end

function routes:OnQuestAccepted(...)
	local questID = LastArgument(...)
	routes.UnhideQuest(questID) -- One hidden from a giver's menu, picked up after all (Routes-Ignore.lua)
	routes.PlanForQuestChange(questID, true)
end

local function QuestieCaughtUp()
	local log = routes.QuestLog()
	for questID, inLog in pairs(questChanges) do
		if (log[questID] ~= nil) ~= inLog then
			return false
		end
	end
	return true
end

local function PlanQuestChange()
	if not QuestieCaughtUp() and GetTime() - questChangedAt < QUEST_CATCH_UP then
		return
	end
	wipe(questChanges)
	if job then
		job, replanQueued = nil, nil
		planner:Hide()
	end
	sincePlan, settling = 0, nil
	routes.RequestPlan()
end

--[[
	Every CHECK_INTERVAL: plans again when what's in the log has changed in a way that moves the route (a
	quest picked up, dropped or done, an objective done, Questie having placed an objective's spawns) and
	settled, when the player has walked into or out of one of the route's blobs (routes.PinEngaged), when
	the player's heading changes (routes.NoteHeading), and every REPLAN_INTERVAL when the player has moved
	far from where the route was planned. Every frame, whether the player is on a flight path, which no
	event says reliably (PLAYER_CONTROL_LOST comes before UnitOnTaxi turns true, and for fears and stuns
	too), and, as that check runs anyway, whether they're in combat. On a flight path nothing is planned,
	but a check with no markers yet builds them (RequestCamps). It runs only while something shows the
	route (routes.IsWanted), from login on (UpdateWatcher)
]]
local watcher = CreateFrame("Frame")
watcher:Hide()

local function UpdateWatcher()
	local wanted = routes.IsWanted()
	if not wanted then
		onTaxi, inCombat = false, false
	end
	watcher:SetShown(wanted)
end
routes.UpdateWatcher = UpdateWatcher -- For the settings (Routes-Core.lua)
routes.OnLogin(UpdateWatcher) -- First of the login handlers, as this file loads right after Routes-Core.lua

watcher:SetScript("OnUpdate", function(_, elapsed)
	SetOnTaxi(UnitOnTaxi("player") and true or false)
	SetInCombat(InCombatLockdown() and true or false)
	if inCombat then
		return
	end
	if next(questChanges) and not onTaxi and routes.IsWanted() and routes.IsQuestieReady() then
		PlanQuestChange()
	end
	checkElapsed, sincePlan = checkElapsed + elapsed, sincePlan + elapsed
	if checkElapsed < CHECK_INTERVAL then
		return
	end
	checkElapsed = 0
	if not (routes.IsWanted() and routes.IsQuestieReady()) then
		return
	elseif onTaxi then
		if #routes.camps == 0 then
			RequestCamps()
		end
		return
	end
	routes.NoteProgress()
	local headed = routes.NoteHeading() -- Routes-Heading.lua
	local walkedIn = routes.nodes and routes.EngagedSignature(routes.nodes) ~= routes.PinnedSignature()
	local signature = routes.Signature()
	local changed = signature ~= routes.signature
	local settled = changed and signature == settling and GetTime() >= groupSettleUntil
	settling = changed and signature or nil
	if settled or walkedIn or headed then
		sincePlan, settling = 0, nil
		routes.RequestPlan()
	elseif sincePlan >= REPLAN_INTERVAL and PlayerMovedFar() then
		sincePlan, settling = 0, nil
		routes.RequestPlan(true)
	end
end)

--[[
	Someone joined or left: their quest log takes Questie a few seconds to share. One who left takes the
	ignores that were for them (Routes-Ignore.lua)
]]
function routes:OnGroupRosterUpdate()
	local size = GetNumGroupMembers()
	if size ~= groupSize then
		groupSize = size
		groupSettleUntil = GetTime() + GROUP_SETTLE_DELAY
	end
	routes.PruneGroupIgnores()
end

-- Some time after the quest log last changed, so Questie has caught up
local questLogTimer
local function OnQuestLogUpdate()
	questLogChangedAt = GetTime()
	if questLogTimer then
		questLogTimer:Cancel()
	end
	questLogTimer = C_Timer.NewTimer(QUEST_LOG_DELAY, function()
		questLogTimer = nil
		routes.ForgetQuestTags()
		checkElapsed = CHECK_INTERVAL
	end)
end

-- Events arrive through Core's dispatcher (Core.lua's EVENTS, owner "routes")

function routes:OnQuestLogUpdate()
	OnQuestLogUpdate()
end

-- A ghost's route runs back to the corpse first
local function CheckSoon()
	checkElapsed = CHECK_INTERVAL
end
routes.OnPlayerDead = CheckSoon
routes.OnPlayerAlive = CheckSoon -- Released to a ghost, or resurrected before releasing
routes.OnPlayerUnghost = CheckSoon

routes.OnPlayerEnteringWorld = OnNewArea
routes.OnZoneChangedNewArea = OnNewArea
