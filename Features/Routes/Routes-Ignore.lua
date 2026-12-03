local _, ns = ...

--[[
	Routes: the ignore list. The player's own are saved for the character until the zone is reset; a party
	member's, and a member switched off, last only while they're in the group
]]

local routes = ns.routes

local L = ns.L

--------------------------------------------------------------------------------
-- Skipping
--------------------------------------------------------------------------------

local ignoredCount = 0 -- How many tasks have been ignored, for each one's place in the list

--[[
	A party member's task keys: objective :p<i>, turn-in :pt, and from Routes-Chains.lua a follow-up's
	pick-up :pp, objectives :pf<i> and turn-in :pft. A new party key form goes here too, or it gets saved
]]
local PARTY_KEYS = { ":p%d+$", ":pt$", ":pp$", ":pf%d+$", ":pft$" }
local PARTY_FOLLOW_UP_KEYS = { ":pp$", ":pf%d+$", ":pft$" }

local function MatchesAny(key, patterns)
	for _, pattern in ipairs(patterns) do
		if key:find(pattern) then
			return true
		end
	end
	return false
end

local function IsPartyKey(key)
	return MatchesAny(key, PARTY_KEYS)
end

-- The player's own ignores, saved for the character, by task key, each as routes.skipped has it
local function Saved()
	return ns.db and ns.db.char.routesIgnored
end

-- The zone ignores are kept by, and reset by: the one the player is in (0 where the client won't say)
local function CurrentZone()
	return routes.PlayerZone() or 0
end

--[[
	A change for another zone, made on its map, isn't planned till the player gets there, and routes.Signature
	leaves it out so nothing plans it meanwhile
]]
local function IsHere(zone)
	local here = CurrentZone()
	return zone == nil or zone == here or routes.IsInZone(zone, here)
end
routes.IsChangeHere = IsHere

-- A party member's keeps who has its quest, so it goes once they've all left the group; the player's own is saved
local function Ignore(task, zone)
	-- A planned objective or turn-in of a quest not taken yet goes with its pick-up (Routes-Chains.lua)
	task = task.pickUpNode or task
	if routes.skipped[task.key] then
		return
	end
	ignoredCount = ignoredCount + 1
	local entry = {
		label = routes.TaskLabel(task),
		questID = task.questID,
		npcID = task.npcID, -- A flight path's flight master, which has no quest
		order = ignoredCount,
		zone = zone or CurrentZone(),
	}
	if IsPartyKey(task.key) then
		-- Who has the quest, or for a follow-up planned ahead, the quest it follows (holdersOf)
		entry.holders = routes.PartyQuestHolders(task.holdersOf or task.questID)
	elseif Saved() then
		Saved()[task.key] = entry
	end
	routes.skipped[task.key] = entry
end

local function Forget(key)
	routes.skipped[key] = nil
	if Saved() then
		Saved()[key] = nil
	end
end

-- The map-only pick-ups the player put on the route, saved for the character, by task key
local function SavedAdded()
	return ns.db and ns.db.char.routesAdded
end

-- The saved ignores and added pick-ups back at login, ahead of the first plan
routes.OnLogin(function()
	for key, entry in pairs(Saved() or {}) do
		if type(key) == "string" and type(entry) == "table" and not IsPartyKey(key) then
			routes.skipped[key] = entry
			ignoredCount = math.max(ignoredCount, tonumber(entry.order) or 0)
		end
	end
	for key, entry in pairs(SavedAdded() or {}) do
		if type(key) == "string" and type(entry) == "table" then
			routes.added[key] = entry
		end
	end
end)

-- One in another zone (task.homeZone, Routes-Map-Zones.lua) joins the route once the player is there
function routes.AddPickUp(task)
	if not (task and task.kind == "pickUp" and task.key) then
		return
	end
	local entry = { questID = task.questID, zone = task.homeZone or CurrentZone() }
	routes.added[task.key] = entry
	if SavedAdded() then
		SavedAdded()[task.key] = entry
	end
	routes.Print(string.format(L["ROUTES_ADDED"], routes.QuestLink(task.questID, task.questName)))
	if IsHere(entry.zone) then
		routes.RequestPlan()
	end
end

local function ForgetAdded(key)
	routes.added[key] = nil
	if SavedAdded() then
		SavedAdded()[key] = nil
	end
end

function routes.RemovePickUp(task)
	local entry = task and task.key and routes.added[task.key]
	if not entry then
		return
	end
	ForgetAdded(task.key)
	routes.Print(string.format(L["ROUTES_REMOVED"], routes.QuestLink(task.questID, task.questName)))
	if IsHere(entry.zone) then
		routes.RequestPlan()
	end
end

-- The Maps & Objectives panel's Example draws it too
function routes.BuildSkippedMessage(names)
	return string.format(L["ROUTES_SKIPPED"], table.concat(names, L["LIST_SEPARATOR"]))
end

-- Leaves the stop's tasks out of the route until the zone is reset (a right-click on a world map waypoint)
function routes.SkipStop(stop)
	if not stop then
		return
	end
	local names, seen = {}, {}
	for _, task in ipairs(stop.tasks) do
		if task.kind == "flightPath" or task.kind == "fly" or task.kind == "exit" then
			Ignore(task)
			names[#names + 1] = routes.TaskLabel(task)
		elseif task.kind ~= "corpse" then
			Ignore(task)
			if not seen[task.questID] then
				seen[task.questID] = true
				names[#names + 1] = routes.QuestLink(task.questID, task.questName)
			end
		end
	end
	if #names == 0 then
		return -- Nothing to skip: the way back to the player's corpse
	end
	if #names == 1 then
		routes.Print(routes.BuildSkippedMessage(names))
	else
		-- A list reads as a heading, then one line each
		routes.Print(L["ROUTES_SKIPPED_LIST"])
		for _, name in ipairs(names) do
			routes.Print(name)
		end
	end
	routes.RequestPlan()
end

-- What a task is called in chat and the Quest Arrow's menu: its objective, "Wayward Weapons Turn-In", "Devrak Flight Path", "Flight to Camp Taurajo" or "Way to Durotar"
function routes.TaskLabel(task)
	if task.kind == "turnIn" then
		return string.format(L["ROUTES_MENU_TURN_IN"], task.questName or "")
	elseif task.kind == "pickUp" then
		return string.format(L["ROUTES_MENU_PICK_UP"], task.questName or "")
	elseif task.kind == "flightPath" then
		return routes.FlightPathLabel(task)
	elseif task.kind == "fly" then
		return routes.FlightLabel(task)
	elseif task.kind == "exit" then
		return routes.ExitLabel(task)
	end
	return task.objective and routes.ObjectiveName(task.objective) or ""
end

-- The Quest Arrow panel's Example draws it too
function routes.BuildIgnoredMessage(label, questID, questName, party)
	return string.format(
		L[party and "ROUTES_IGNORED_PARTY" or "ROUTES_IGNORED"],
		label,
		routes.QuestLink(questID, questName)
	)
end

-- zone: for one right-clicked on another zone's map, planned once the player gets there
function routes.IgnoreTask(task, zone)
	if not (task and task.key) or task.kind == "corpse" then
		return
	end
	task = task.pickUpNode or task -- One of a quest not taken yet goes with its pick-up, and says so
	Ignore(task, zone)
	if task.kind == "flightPath" or task.kind == "fly" or task.kind == "exit" then
		-- No quest to name: "Ignoring Devrak Flight Path until you reset the zone."
		routes.Print(routes.BuildSkippedMessage({ routes.TaskLabel(task) }))
	else
		routes.Print(
			routes.BuildIgnoredMessage(routes.TaskLabel(task), task.questID, task.questName, IsPartyKey(task.key))
		)
	end
	if IsHere(zone) then
		routes.RequestPlan()
	end
end

-- Puts one ignored objective or turn-in back on the route, from the Quest Arrow's menu
function routes.UnignoreTask(key)
	local entry = routes.skipped[key]
	if not entry then
		return
	end
	Forget(key)
	routes.Print(string.format(L["ROUTES_UNIGNORED"], entry.label))
	if IsHere(entry.zone) then
		routes.RequestPlan()
	end
end

--[[
	For the Quest Arrow's menu, in ignore order: only those Reset This Zone would put back, and still in play.
	A party follow-up stays while someone it's for is in the group (PruneGroupIgnores drops it)
]]
function routes.IgnoredTasks()
	local log = routes.IsQuestieReady() and routes.QuestLog() or {}
	local partyLog
	local list = {}
	for key, entry in pairs(routes.skipped) do
		local held = entry.questID ~= nil and log[entry.questID]
		if not IsHere(entry.zone) then
			held = false
		elseif key:find("^fly:") or key:find("^exit:") then
			held = true
		elseif entry.npcID then
			held = not routes.IsFlightMasterKnown(entry.npcID)
		elseif MatchesAny(key, PARTY_FOLLOW_UP_KEYS) then
			held = true
		elseif IsPartyKey(key) then
			partyLog = partyLog or routes.PartyProgress(log)
			held = partyLog[entry.questID]
		elseif key:find(":pickUp$") and entry.questID then
			held = not routes.pickUpHelpers.IsTakenOrDone(entry.questID, log)
		end
		if held then
			list[#list + 1] = { key = key, label = entry.label, order = entry.order }
		end
	end
	table.sort(list, function(a, b)
		return a.order < b.order
	end)
	return list
end

-- Reset This Zone's tooltip: the ignores it puts back, and the added quests it takes off when there are any
function routes.ZoneResetTip()
	local ignored, added = 0, 0
	for _, entry in pairs(routes.skipped) do
		if IsHere(entry.zone) then
			ignored = ignored + 1
		end
	end
	for _, entry in pairs(routes.added) do
		if IsHere(entry.zone) then
			added = added + 1
		end
	end
	local info = C_Map.GetMapInfo(CurrentZone())
	local zone = info and info.name or ""
	local objectives = ignored == 1 and L["ROUTES_RESET_ZONE_OBJECTIVES_ONE"]
		or L["ROUTES_RESET_ZONE_OBJECTIVES"]:format(ignored)
	if added == 0 then
		return L["ROUTES_RESET_ZONE_TIP"]:format(objectives, zone)
	end
	local quests = added == 1 and L["ROUTES_RESET_ZONE_QUESTS_ONE"] or L["ROUTES_RESET_ZONE_QUESTS"]:format(added)
	return L["ROUTES_RESET_ZONE_TIP_ADDED"]:format(objectives, zone, quests)
end

--[[
	Middle-click: this zone's ignores and added pick-ups cleared, and no camp held first for having been in
	it. Other zones' ignores, and party members switched off, stay
]]
function routes.ResetZone()
	for key, entry in pairs(routes.skipped) do
		if IsHere(entry.zone) then
			Forget(key)
		end
	end
	for key, entry in pairs(routes.added) do
		if IsHere(entry.zone) then
			ForgetAdded(key)
		end
	end
	routes.engaged = nil
	routes.worked = {}
	routes.Print(L["ROUTES_ZONE_RESET"])
	routes.CancelPlan() -- A plan underway was made with the old lists and would put them back
	routes.ForgetLastSolve() -- And the route is planned fresh, not from the one it had
	routes.RequestPlan()
end

--[[
	Saved ignores go with their quest, so they don't pile up. An ignored or added pick-up stays when the
	quest is dropped, as it could be picked up again, and goes once it's turned in
]]
local function ForgetQuest(questID, turnedIn)
	if type(questID) ~= "number" then
		return
	end
	for key, entry in pairs(routes.skipped) do
		if entry.questID == questID and not IsPartyKey(key) and (turnedIn or not key:find(":pickUp$")) then
			Forget(key)
		end
	end
	if turnedIn then
		ForgetAdded(questID .. ":pickUp")
	end
end

function routes:OnQuestRemoved(questID)
	ForgetQuest(questID, false)
end

function routes:OnQuestTurnedIn(questID)
	ForgetQuest(questID, true)
	routes.PlanForQuestChange(questID, false) -- Planned at once (Routes-Planner.lua)
end

-- Leaves a party member's quests out of the route, or takes them back in, from the Quest Arrow's menu
function routes.SetMemberIgnored(name, ignored)
	routes.ignoredMembers[name] = ignored or nil
	routes.Print(string.format(L[ignored and "ROUTES_MEMBER_IGNORED" or "ROUTES_MEMBER_INCLUDED"], name))
	routes.RequestPlan()
end

-- Nothing while a member's name is still unknown, so a roster still loading clears nothing
function routes.PruneGroupIgnores()
	local names = routes.GroupNames()
	if not names then
		return
	end
	local gone, changed = {}, false
	for name in pairs(routes.ignoredMembers) do
		if not names[Ambiguate(name, "short")] then
			routes.ignoredMembers[name] = nil
			gone[#gone + 1], changed = name, true
		end
	end
	for key, entry in pairs(routes.skipped) do
		if IsPartyKey(key) then
			local holders, stays = entry.holders or {}, false
			for _, holder in ipairs(holders) do
				stays = stays or names[holder] == true
			end
			if not stays then
				routes.skipped[key], changed = nil, true
				for _, holder in ipairs(holders) do
					if not tContains(gone, holder) then
						gone[#gone + 1] = holder
					end
				end
			end
		end
	end
	if changed then
		table.sort(gone)
		routes.Print(string.format(L["ROUTES_MEMBER_LEFT_CLEARED"], table.concat(gone, L["LIST_SEPARATOR"])))
		routes.RequestPlan()
	end
end

-- Leaving the group takes every ignore that was for it; the player's own stay
function routes:OnGroupLeft()
	local had = next(routes.ignoredMembers) ~= nil
	routes.ignoredMembers = {}
	for key in pairs(routes.skipped) do
		if IsPartyKey(key) then
			routes.skipped[key], had = nil, true
		end
	end
	if had then
		routes.Print(L["ROUTES_GROUP_LEFT_CLEARED"])
		routes.RequestPlan()
	end
end

-- The Quest Arrow menu's switch, planned again at once; Options sets it through routes.SetSetting
function routes.SetPartyQuests(on)
	routes.SetSetting("partyQuests", on)
	routes.RequestPlan()
end
