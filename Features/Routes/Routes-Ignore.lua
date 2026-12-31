local _, ns = ...

--[[
	Routes: the ignore list. Objectives, turn-ins and party members left out of the route from the Quest
	Arrow's menu or a right-click on a map marker. The player's own are saved for the character and last
	until the zone they were ignored in is reset (a middle-click on the Quest Arrow). A party member's
	objective, and a member switched off, are for that group only: gone once the member leaves it
]]

local routes = ns.routes

local L = ns.L

--------------------------------------------------------------------------------
-- Skipping
--------------------------------------------------------------------------------

local ignoredCount = 0 -- How many tasks have been ignored, for each one's place in the list

--[[
	A party member's task, for a quest the player doesn't have: an objective (questID:p<index>), its turn-in
	(questID:pt), or one planned ahead from their turn-ins (Routes-Chains.lua): a follow-up's pick-up
	(questID:pp), objectives (questID:pf<index>) and turn-in (questID:pft). A new party key form goes here
	too, or it gets saved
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
	Whether a change kept by a zone is the route's: the player's zone, a city in it or a zone linked to it
	(routes.IsInZone), or no zone given. A change for another zone, made on its map, isn't planned till the
	player gets there, when the new zone plans the route anyway, and the route's signature leaves it out
	(routes.Signature) so nothing plans it meanwhile
]]
local function IsHere(zone)
	local here = CurrentZone()
	return zone == nil or zone == here or routes.IsInZone(zone, here)
end
routes.IsChangeHere = IsHere

--[[
	Puts one task on the ignore list, as the Quest Arrow's menu lists it, with the zone it's for: the one the
	player is in, or zone, for one ignored on another zone's map. A party member's also keeps who has its
	quest, so it goes once they've all left the group; the player's own is saved
]]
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

-- A quest's own pick-up no longer ignored, as Zone Info puts it on the route (Zone-Info-Data.lua)
function routes.ForgetIgnoredPickUp(questID)
	Forget(questID .. ":pickUp")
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

--[[
	Puts a map-only pick-up (one too far off, too high a level or leading to another zone) on the route, a right-click on its map marker, until the zone it was added in is reset. One in another zone
	(task.homeZone, Routes-Map-Zones.lua) goes on the route once the player is there, and resetting that
	zone takes it off
]]
function routes.AddPickUp(task)
	if not (task and task.kind == "pickUp" and task.key) then
		return
	end
	Forget(task.key) -- One ignored earlier would stay off the route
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

-- Takes a pick-up put on the route back off it, back to the map only, a right-click on its map marker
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

-- What ignoring a world map waypoint prints, naming what it ignored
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
		if task.kind == "flightPath" or task.kind == "fly" or task.kind == "hearth" or task.kind == "exit" then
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

-- What a task is called in chat and the Quest Arrow's menu: its objective, "Wayward Weapons Turn-In", "Devrak Flight Path", "Flight to Camp Taurajo", "Hearth to Orgrimmar" or "Way to Durotar"
function routes.TaskLabel(task)
	if task.kind == "turnIn" then
		return string.format(L["ROUTES_MENU_TURN_IN"], task.questName or "")
	elseif task.kind == "pickUp" then
		return string.format(L["ROUTES_MENU_PICK_UP"], task.questName or "")
	elseif task.kind == "flightPath" then
		return routes.FlightPathLabel(task)
	elseif task.kind == "fly" then
		return routes.FlightLabel(task)
	elseif task.kind == "hearth" then
		return routes.TaskText(task)
	elseif task.kind == "exit" then
		return routes.ExitLabel(task)
	end
	return task.objective and routes.ObjectiveName(task.objective) or ""
end

--[[
	What ignoring an objective or turn-in prints. A party
	member's lasts while they're in the group, the player's own until the zone is reset
]]
function routes.BuildIgnoredMessage(label, questID, questName, party)
	return string.format(
		L[party and "ROUTES_IGNORED_PARTY" or "ROUTES_IGNORED"],
		label,
		routes.QuestLink(questID, questName)
	)
end

--[[
	Leaves one objective or turn-in out of the route, from the Quest Arrow's menu or a right-click; zone, for
	one right-clicked on another zone's map, planned once the player gets there
]]
function routes.IgnoreTask(task, zone)
	if not (task and task.key) or task.kind == "corpse" then
		return
	end
	task = task.pickUpNode or task -- One of a quest not taken yet goes with its pick-up, and says so
	Ignore(task, zone)
	if task.kind == "flightPath" or task.kind == "fly" or task.kind == "hearth" or task.kind == "exit" then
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

-- The quest's tasks on the route, each as routes.stops has it
function routes.QuestTasksOnRoute(questID)
	local tasks = {}
	for _, stop in ipairs(routes.stops or {}) do
		for _, task in ipairs(stop.tasks) do
			if task.questID == questID and task.key and task.kind ~= "corpse" then
				tasks[#tasks + 1] = task
			end
		end
	end
	return tasks
end

-- Keys of the quest's ignores Reset This Zone would put back, in ignore order (routes.IgnoredTasks)
function routes.IgnoredQuestKeys(questID)
	local keys = {}
	for _, ignored in ipairs(routes.IgnoredTasks()) do
		local entry = routes.skipped[ignored.key]
		if entry and entry.questID == questID then
			keys[#keys + 1] = ignored.key
		end
	end
	return keys
end

-- Leaves every task the route has for the quest off it, from the quest log's menu, said once for the quest
function routes.IgnoreQuest(questID, questName)
	local tasks = routes.QuestTasksOnRoute(questID)
	if #tasks == 0 then
		return
	end
	for _, task in ipairs(tasks) do
		Ignore(task)
	end
	routes.Print(routes.BuildSkippedMessage({ routes.QuestLink(questID, questName or tasks[1].questName) }))
	routes.RequestPlan()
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
	The ignore list as the Quest Arrow's menu shows it, in the order they were ignored: each { key, label }.
	Only those ignored in the zone the player is in, the ones Reset This Zone would put back, and of those
	only the ones still in play: a quest the player or the party still has, so a quest turned in or dropped
	leaves it; a pick-up of a quest not yet taken or done; a party follow-up while someone it's for is in the
	group (PruneGroupIgnores drops it once they've all gone); flight paths not yet discovered; and fly
	waypoints, the Hearth waypoint, a cave's entrance and the way back from a capital, until the zone is reset
]]
function routes.IgnoredTasks()
	local log = routes.IsQuestieReady() and routes.QuestLog() or {}
	local partyLog
	local list = {}
	for key, entry in pairs(routes.skipped) do
		local held = entry.questID ~= nil and log[entry.questID]
		if not IsHere(entry.zone) then
			held = false
		elseif
			key:find("^fly:")
			or key:find("^hearth:")
			or key:find("^exit:")
			or key:find("^cave:")
			or key:find("^back:")
		then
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

--[[
	Resets the zone the player is in, a middle-click on the Quest Arrow or a map marker: every objective
	and turn-in ignored here back on the route, saved or a party member's, every pick-up added here back to
	the map only, as it is by default, and no camp held first for having been in it, so only one the player
	stands in now goes first again. Other zones' ignores, and party members switched off, stay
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
	A quest turned in or dropped takes its saved ignores with it, so they don't pile up. An ignored pick-up
	stays when the quest is dropped, as it's back to one that could be picked up, and goes once it's turned
	in; an added pick-up the same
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

-- A party member's name, as routes.UnitFullName gives it, in their class color for a printed line
local function PrintedMember(name)
	for index = 1, GetNumSubgroupMembers() do
		local unit = "party" .. index
		if routes.UnitFullName(unit) == name then
			local _, classFile = UnitClass(unit)
			return ns.PrintedName(name, ns.IsReadable(classFile) and classFile or nil)
		end
	end
	return name
end

-- Leaves a party member's quests out of the route, or takes them back in, from the Quest Arrow's menu
function routes.SetMemberIgnored(name, ignored)
	routes.ignoredMembers[name] = ignored or nil
	local key = ignored and "ROUTES_MEMBER_IGNORED" or "ROUTES_MEMBER_INCLUDED"
	routes.Print(string.format(L[key], PrintedMember(name)))
	routes.RequestPlan()
end

--[[
	A member leaving the group takes the ignores that were for them: their objectives switch back on, and a
	party objective goes once everyone who had its quest is gone. Said in chat, by name, only when something
	was ignored and the route or arrow is on. Nothing while a member's name is still unknown, so a roster still loading clears nothing
]]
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
	if changed and routes.IsWanted() then
		table.sort(gone)
		routes.Print(string.format(L["ROUTES_MEMBER_LEFT_CLEARED"], table.concat(gone, L["LIST_SEPARATOR"])))
		routes.RequestPlan()
	end
end

-- Leaving the group takes every ignore that was for it, said in chat only while the route or arrow is on; the player's own stay
function routes:OnGroupLeft()
	local had = next(routes.ignoredMembers) ~= nil
	routes.ignoredMembers = {}
	for key in pairs(routes.skipped) do
		if IsPartyKey(key) then
			routes.skipped[key], had = nil, true
		end
	end
	if had and routes.IsWanted() then
		routes.Print(L["ROUTES_GROUP_LEFT_CLEARED"])
		routes.RequestPlan()
	end
end

--[[
	The partyQuests setting, as the Quest Arrow's menu switches it, planned again at once. Options sets it
	through routes.SetSetting
]]
function routes.SetPartyQuests(on)
	routes.SetSetting("partyQuests", on)
	routes.RequestPlan()
end

--------------------------------------------------------------------------------
-- Hidden quests
--------------------------------------------------------------------------------

--[[
	Quests to pick up hidden from a quest giver's menu on the docked map (Questie-Map.lua), saved for the
	character, quest ID to the zone it was hidden in (a city's its zone's, routes.ZoneOf). A hidden quest's
	giver marker, Questie's ! for it on the world map and its pick-up on the route all go, until Restore
	Hidden Quests on either map brings back the zone's
]]
local function SavedHidden()
	return ns.db and ns.db.char.hiddenQuests
end

function routes.IsQuestHidden(questID)
	local hidden = SavedHidden()
	return hidden ~= nil and questID ~= nil and hidden[questID] ~= nil
end

-- How many quests are hidden in the zone a map is of, a city's counting as its zone's
function routes.HiddenQuestCount(mapID)
	local zone = mapID and routes.ZoneOf(mapID)
	local count = 0
	for _, hiddenZone in pairs(zone and SavedHidden() or {}) do
		if hiddenZone == zone then
			count = count + 1
		end
	end
	return count
end

-- Each map, Zone Info's lists (Zone-Info.lua) and the route drawn again with the change
local function OnHiddenChanged()
	if ns.questMap and ns.questMap.RequestRefresh then
		ns.questMap.RequestRefresh()
	end
	if ns.zoneInfo and ns.zoneInfo.built then
		ns.zoneInfo.RequestRefresh()
	end
	if WorldMapFrame and WorldMapFrame:IsShown() then
		routes.RedrawRouteMap()
	end
	routes.RequestPlan()
end

-- Hides a quest to pick up, its giver standing on the map mapID
function routes.HideQuest(questID, mapID)
	local hidden, zone = SavedHidden(), mapID and routes.ZoneOf(mapID)
	if not (hidden and questID and zone) then
		return
	end
	hidden[questID] = zone
	OnHiddenChanged()
end

--[[
	A hidden quest picked up after all is hidden no more (routes:OnQuestAccepted, Routes-Planner.lua). Taking
	it already replans the route and redraws Zone Info, so only the docked map's Restore row is looked at again
]]
function routes.UnhideQuest(questID)
	local hidden = SavedHidden()
	if hidden and questID and hidden[questID] ~= nil then
		hidden[questID] = nil
		if ns.questMap and ns.questMap.RequestRefresh then
			ns.questMap.RequestRefresh()
		end
	end
end

-- Brings back every quest hidden in the zone a map is of
function routes.RestoreHiddenQuests(mapID)
	local hidden, zone = SavedHidden(), mapID and routes.ZoneOf(mapID)
	if not (hidden and zone) then
		return
	end
	for questID, hiddenZone in pairs(hidden) do
		if hiddenZone == zone then
			hidden[questID] = nil
		end
	end
	OnHiddenChanged()
end
