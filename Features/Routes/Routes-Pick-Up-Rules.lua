local _, ns = ...

--[[
	Routes: the rules for which quests to pick up nearby count, and how: Questie's lookups for a quest's
	givers, items and drops, its level and zone checks, and what the Quests panel's settings do with it
	(Handling). Routes-Pick-Ups.lua builds the pick-up nodes from them
]]
local routes = ns.routes

local AddSpawns = routes.AddSpawns
local NewPoints = routes.NewPoints
local Cluster = routes.Cluster

-- What the settings do with a quest to pick up: on the route, a marker on the map only, or nothing
local ROUTE, MAP, OFF = "route", "map", "off"

-- Questie's set of available quests, quest ID to true; nil where Questie doesn't have one
local function AvailableQuestIDs()
	local AvailableQuests = ns.ImportQuestieModule("AvailableQuests")
	local available = AvailableQuests and AvailableQuests.__availableQuests
	return type(available) == "table" and available or nil
end

local function QueryQuest(QuestieDB, questID, field)
	local ok, value = pcall(QuestieDB.QueryQuestSingle, questID, field)
	return ok and value or nil
end

local function ItemSources(QuestieDB, itemID)
	local query = QuestieDB.QueryItemSingle
	if type(query) ~= "function" then
		return nil
	end
	local okObjects, objects = pcall(query, itemID, "objectDrops")
	objects = okObjects and type(objects) == "table" and objects or {}
	local okNPCs, npcs = pcall(query, itemID, "npcDrops")
	npcs = okNPCs and type(npcs) == "table" and npcs or {}
	return npcs, objects
end

--[[
	The one thing an item comes from, as "npc" or "object" and its ID, or nil: an item dropped by a single
	named creature (Hoof of Lakota'mani, from Lakota'mani) starts its quest at that creature, however many
	places it spawns or walks, and one looted from a single object (the Dirt-stained Map, lying on the
	ground in Mulgore) starts it at that object. One that several creatures or objects give could come from
	anywhere, so it isn't a place to walk to
]]
local function SoleSource(QuestieDB, itemID)
	local npcs, objects = ItemSources(QuestieDB, itemID)
	if not npcs or #npcs + #objects ~= 1 then
		return nil
	end
	if #npcs == 1 then
		return "npc", npcs[1]
	end
	return "object", objects[1]
end

--[[
	Whether a quest is started by an item that more than one kind of creature or object drops (Captain
	Sander's Hidden Treasure, on Westfall's coast): it could start anywhere they are, so Questie's own icons
	on each of them are the only place it shows (Routes-Map-Questie-Icons.lua)
]]
local function IsManySourceDrop(QuestieDB, questID)
	local startedBy = QueryQuest(QuestieDB, questID, "startedBy")
	if type(startedBy) ~= "table" or type(startedBy[3]) ~= "table" then
		return false
	end
	for _, itemID in ipairs(startedBy[3]) do
		local npcs, objects = ItemSources(QuestieDB, itemID)
		if npcs and #npcs + #objects > 1 then
			return true
		end
	end
	return false
end

--[[
	The one creature a quest can only be started from, as its ID, or nil: no NPC or object gives it, and every
	item that starts it drops from that creature alone (Fizsprocket's Notes, from Supervisor Fizsprocket)
]]
local function SoleDropper(QuestieDB, questID)
	local startedBy = QueryQuest(QuestieDB, questID, "startedBy")
	if type(startedBy) ~= "table" or type(startedBy[3]) ~= "table" then
		return nil
	end
	for index = 1, 2 do
		if type(startedBy[index]) == "table" and #startedBy[index] > 0 then
			return nil
		end
	end
	local dropper
	for _, itemID in ipairs(startedBy[3]) do
		local kind, id = SoleSource(QuestieDB, itemID)
		if kind ~= "npc" or (dropper and dropper ~= id) then
			return nil
		end
		dropper = id
	end
	return dropper
end

--[[
	Calls add(spawns, name) for every NPC and object that starts the quest, as Questie's database has them,
	and the creature or object an item that starts it comes from, when it comes from only one (SoleSource)
]]
local function ForEachStarter(QuestieDB, questID, add)
	local startedBy = QueryQuest(QuestieDB, questID, "startedBy")
	if type(startedBy) ~= "table" then
		return
	end
	local NPC, Object = QuestieDB.QueryNPCSingle, QuestieDB.QueryObjectSingle
	local function Add(query, id)
		local okSpawns, spawns = pcall(query, id, "spawns")
		local okName, name = pcall(query, id, "name")
		if okSpawns then
			add(spawns, okName and name or nil)
		end
	end
	-- startedBy is { NPCs, objects, items }
	for index, query in pairs({ [1] = NPC, [2] = Object }) do
		local ids = startedBy[index]
		if type(query) == "function" and type(ids) == "table" then
			for _, id in ipairs(ids) do
				Add(query, id)
			end
		end
	end
	if type(startedBy[3]) == "table" then
		local byKind = { npc = NPC, object = Object }
		for _, itemID in ipairs(startedBy[3]) do
			local kind, id = SoleSource(QuestieDB, itemID)
			local query = kind and byKind[kind]
			if type(query) == "function" then
				Add(query, id)
			end
		end
	end
end

--[[
	A quest giver's blobs, worked out once for the zone they were worked out in: spawns don't move. A plain
	table by quest ID, emptied when the planner moves to another zone
]]
local starterCache = {}
local startersZone -- The zone the cached givers were worked out in

local function StarterBlobs(QuestieDB, questID, start, yield)
	if start.zone ~= startersZone then
		startersZone = start.zone
		wipe(starterCache) -- A new zone: the last one's givers go, so they don't pile up over a session
	end
	local cached = starterCache[questID]
	if cached and cached.zone == start.zone and cached.city == start.city and cached.instance == start.instance then
		return cached.blobs
	end
	local points = NewPoints()
	ForEachStarter(QuestieDB, questID, function(spawns, name)
		AddSpawns(points, spawns, name, start, yield, true)
	end)
	local blobs = Cluster(points, yield)
	starterCache[questID] = { zone = start.zone, city = start.city, instance = start.instance, blobs = blobs }
	return blobs
end

local function InRange(blobs, start, range)
	local near = {}
	for _, blob in ipairs(blobs) do
		local dx, dy = blob.x - start.x, blob.y - start.y
		if dx * dx + dy * dy <= range * range then
			near[#near + 1] = blob
		end
	end
	return near
end

-- Whether the player has the quest already, or has done it: Questie's available set can lag a moment behind
local function IsTakenOrDone(questID, log)
	if log[questID] then
		return true
	end
	local complete = Questie and Questie.db and Questie.db.char and Questie.db.char.complete
	if type(complete) == "table" and complete[questID] then
		return true
	end
	if C_QuestLog and type(C_QuestLog.IsOnQuest) == "function" then
		local ok, on = pcall(C_QuestLog.IsOnQuest, questID)
		if ok and on == true then
			return true
		end
	end
	return false
end

--------------------------------------------------------------------------------
-- What counts
--------------------------------------------------------------------------------

-- Questie's level for a quest, its -1 being a quest at the player's own level
local function QuestLevel(QuestieDB, questID)
	local level = QueryQuest(QuestieDB, questID, "questLevel")
	if level == -1 or type(level) ~= "number" then
		return UnitLevel("player")
	end
	return level
end

--[[
	Whether a quest is gray, for Zone Info and the Questie map: the game's own rating where it gives one
	(ns.QuestGameColor, WoW Forever), else more than Questie's green range below the player
	(QuestieCompat.GetQuestGreenRange, the client's own on each game). The route goes by IsOutsideLevels
]]
local function IsGray(QuestieDB, questID)
	local gameColor = ns.QuestGameColor(questID)
	if gameColor then
		return gameColor == (QuestDifficultyColors and QuestDifficultyColors.trivial)
	end
	local below = UnitLevel("player") - QuestLevel(QuestieDB, questID)
	local QuestieCompat = ns.ImportQuestieModule("QuestieCompat")
	local ok, range = false, nil
	if QuestieCompat and type(QuestieCompat.GetQuestGreenRange) == "function" then
		ok, range = pcall(QuestieCompat.GetQuestGreenRange)
	end
	return ok and type(range) == "number" and below > range or false
end

--[[
	Whether a quest is outside the levels the route picks up: "high", and the player level it comes within
	them at, where its level is more than Highest Quest Level (highestQuestLevel, whose 0 is Your Level)
	above the player's; "low" where it's more than Lowest Quest Level (lowestQuestLevel) below, whose 0 is
	No Limit: gray quests too, for completionists; else false. Levels, not colors: what the colors mean
	differs from game to game. A quest at the player's own level whatever it is (Questie's -1) never is
]]
local function IsOutsideLevels(QuestieDB, questID, settings)
	local level = QueryQuest(QuestieDB, questID, "questLevel")
	if type(level) ~= "number" or level == -1 then
		return false
	end
	local player = UnitLevel("player")
	local above = tonumber(settings.highestQuestLevel) or 3
	local below = tonumber(settings.lowestQuestLevel) or 6
	if level > player + above then
		return "high", level - above
	end
	if below > 0 and level < player - below then
		return "low"
	end
	return false
end

--[[
	Whether a Questie spawn table ({ [areaID] = { { x, y }, ... } }) has a spawn in the zone, and whether it
	has any spawn at all: a place Questie doesn't know never counts as another zone
]]
local function SpawnsInZone(spawns, zone)
	local ZoneDB = ns.ImportQuestieModule("ZoneDB")
	if type(spawns) ~= "table" or not (ZoneDB and ZoneDB.GetUiMapIdByAreaId) then
		return false, false
	end
	local known = false
	for areaID, list in pairs(spawns) do
		if type(list) == "table" and #list > 0 then
			known = true
			local mapID = ZoneDB:GetUiMapIdByAreaId(areaID)
			if mapID and routes.IsInZone(mapID, zone) then
				return true, true
			end
		end
	end
	return false, known
end

local function Spawns(query, id)
	if type(query) ~= "function" then
		return nil
	end
	local ok, spawns = pcall(query, id, "spawns")
	return ok and spawns or nil
end

--[[
	The places each thing a quest needs can be done, as lists of spawn tables: each creature, object and
	item objective (an item where it drops), each kill credit, each child quest's finisher, the area to
	reach, and the turn-in, but for objectivesOnly
]]
local function Needs(QuestieDB, questID, objectivesOnly)
	local needs = {}
	local NPC, Object = QuestieDB.QueryNPCSingle, QuestieDB.QueryObjectSingle
	local objectives = QueryQuest(QuestieDB, questID, "objectives")
	if type(objectives) == "table" then
		for _, entry in ipairs(type(objectives[1]) == "table" and objectives[1] or {}) do
			needs[#needs + 1] = { Spawns(NPC, entry[1]) }
		end
		for _, entry in ipairs(type(objectives[2]) == "table" and objectives[2] or {}) do
			needs[#needs + 1] = { Spawns(Object, entry[1]) }
		end
		for _, entry in ipairs(type(objectives[3]) == "table" and objectives[3] or {}) do
			local lists = {}
			local item = QuestieDB.QueryItemSingle
			if type(item) == "function" then
				local okNPCs, npcs = pcall(item, entry[1], "npcDrops")
				for _, id in ipairs(okNPCs and type(npcs) == "table" and npcs or {}) do
					lists[#lists + 1] = Spawns(NPC, id)
				end
				local okObjects, objects = pcall(item, entry[1], "objectDrops")
				for _, id in ipairs(okObjects and type(objects) == "table" and objects or {}) do
					lists[#lists + 1] = Spawns(Object, id)
				end
			end
			needs[#needs + 1] = lists
		end
		for _, entry in ipairs(type(objectives[5]) == "table" and objectives[5] or {}) do
			local lists = {}
			for _, id in ipairs(type(entry[1]) == "table" and entry[1] or {}) do
				lists[#lists + 1] = Spawns(NPC, id)
			end
			needs[#needs + 1] = lists
		end
	end
	-- Each item it needs that's no objective of its own, where it drops (Routes-Quest-Plans.lua's SourceItemSpecs)
	for _, spec in ipairs(routes.SourceItemSpecs(QuestieDB, questID)) do
		local lists = {}
		for _, source in ipairs(spec.sources) do
			lists[#lists + 1] = source[1]
		end
		needs[#needs + 1] = lists
	end
	--[[
		Each step Questie keeps as a quest of its own under this one, at the NPC or object that finishes it:
		The Warsong Reports' updates, an item each from a scout in Ashenvale, which no creature drops
	]]
	local children = QueryQuest(QuestieDB, questID, "childQuests")
	for _, childID in ipairs(type(children) == "table" and children or {}) do
		local childFinishers = QueryQuest(QuestieDB, childID, "finishedBy")
		if type(childFinishers) == "table" then
			local lists = {}
			for _, id in ipairs(type(childFinishers[1]) == "table" and childFinishers[1] or {}) do
				lists[#lists + 1] = Spawns(NPC, id)
			end
			for _, id in ipairs(type(childFinishers[2]) == "table" and childFinishers[2] or {}) do
				lists[#lists + 1] = Spawns(Object, id)
			end
			needs[#needs + 1] = lists
		end
	end
	local trigger = QueryQuest(QuestieDB, questID, "triggerEnd")
	if type(trigger) == "table" and type(trigger[2]) == "table" then
		needs[#needs + 1] = { trigger[2] }
	end
	local finishedBy = not objectivesOnly and QueryQuest(QuestieDB, questID, "finishedBy")
	if type(finishedBy) == "table" then
		local lists = {}
		for _, id in ipairs(type(finishedBy[1]) == "table" and finishedBy[1] or {}) do
			lists[#lists + 1] = Spawns(NPC, id)
		end
		for _, id in ipairs(type(finishedBy[2]) == "table" and finishedBy[2] or {}) do
			lists[#lists + 1] = Spawns(Object, id)
		end
		needs[#needs + 1] = lists
	end
	return needs
end

--[[
	Whether something the quest needs, an objective or its turn-in, is only in other zones than this one;
	with objectivesOnly, an objective (a capital step's turn-in can be in the city, Routes-Capitals.lua).
	Questie's spawns don't move, so it's worked out once a quest and zone
]]
local elsewhereCache = {}

local function IsElsewhere(QuestieDB, questID, zone, yield, objectivesOnly)
	local byZone = elsewhereCache[zone]
	if not byZone then
		--[[
			A new zone: older answers go, so they don't pile up over a session. Two are kept, as in a capital
			the zone the player came from is asked too (Routes-Capitals.lua)
		]]
		if routes.CountEntries(elsewhereCache) >= 2 then
			wipe(elsewhereCache)
		end
		byZone = {}
		elsewhereCache[zone] = byZone
	end
	local cacheKey = objectivesOnly and questID .. ":objectives" or questID
	if byZone[cacheKey] ~= nil then
		return byZone[cacheKey]
	end
	local elsewhere = false
	for _, lists in ipairs(Needs(QuestieDB, questID, objectivesOnly)) do
		local here, known = false, false
		for _, spawns in pairs(lists) do
			local inZone, has = SpawnsInZone(spawns, zone)
			known = known or has
			if inZone then
				here = true
				break
			end
		end
		if known and not here then
			elsewhere = true
			break
		end
		yield()
	end
	byZone[cacheKey] = elsewhere
	return elsewhere
end

--[[
	Quest Types, by the kind of the quest's tag (routes.QuestTagKind): its
	setting, and whether it's an instance's, whose objectives are inside, so never count as another zone's
]]
local QUEST_TYPES = {
	ELITE = { setting = "pickUpElite" },
	GROUP = { setting = "pickUpElite" },
	PVP = { setting = "pickUpPvP" },
	DUNGEON = { setting = "pickUpDungeon", instance = true },
	RAID = { setting = "pickUpRaid", instance = true },
}

--[[
	Whether a quest to pick up is of a kind unchecked under Quest Types, which leaves it off the route and the
	map. Never one the player chose: put on the route from its marker (routes.added) or with Zone Info's +
]]
local function IsUnchecked(questID, settings)
	local data = ns.zoneInfoData
	if routes.added[questID .. ":pickUp"] or (data and data.IsWanted(questID)) then
		return false
	end
	local questType = QUEST_TYPES[routes.QuestTagKind(questID) or ""]
	if questType and not settings[questType.setting] then
		return true
	end
	return not settings.pickUpEscort and routes.IsEscort(questID) == true
end

--[[
	What the settings do with a quest to pick up: ROUTE; OFF where its kind is unchecked under Quest Types; or
	MAP and "elsewhere", the reason in the map marker's tooltip, where it leads to another zone and those are
	unchecked. A dungeon or raid quest checked is on the
	route, its pick-up only (Routes-Nodes.lua leaves an instance's objectives off). One the player put on
	the route with a right-click on its marker (routes.added) is on it, till the zone is reset
]]
local function Handling(QuestieDB, questID, zone, settings, yield)
	if routes.added[questID .. ":pickUp"] then
		return ROUTE, nil
	end
	if IsUnchecked(questID, settings) then
		return OFF, nil
	end
	local questType = QUEST_TYPES[routes.QuestTagKind(questID) or ""]
	if
		not settings.pickUpOtherZone
		and not (questType and questType.instance)
		and IsElsewhere(QuestieDB, questID, zone, yield)
		and not routes.IsCapitalStep(QuestieDB, questID, zone, yield) -- A trip to a capital and back (Routes-Capitals.lua)
	then
		return MAP, "elsewhere"
	end
	return ROUTE, nil
end

-- { name, level } for the arrow's title line, and the name
local function QuestInfo(QuestieDB, questID)
	local name = QueryQuest(QuestieDB, questID, "name") or tostring(questID)
	return { name = name, level = QuestLevel(QuestieDB, questID) }, name
end

-- What the pick-up nodes (Routes-Pick-Ups.lua), the chains, the map's markers and Zone Info read from here
routes.pickUpHelpers = {
	AvailableQuestIDs = AvailableQuestIDs,
	ForEachStarter = ForEachStarter,
	QueryQuest = QueryQuest,
	QuestInfo = QuestInfo,
	StarterBlobs = StarterBlobs,
	InRange = InRange,
	IsTakenOrDone = IsTakenOrDone,
	IsGray = IsGray,
	IsOutsideLevels = IsOutsideLevels,
	IsElsewhere = IsElsewhere,
	IsUnchecked = IsUnchecked,
	-- Whether a quest has anything to do but its turn-in (Routes-Capitals.lua)
	HasObjectives = function(QuestieDB, questID)
		return #Needs(QuestieDB, questID, true) > 0
	end,
	IsManySourceDrop = IsManySourceDrop,
	SoleDropper = SoleDropper,
	Handling = Handling,
	ROUTE = ROUTE,
	MAP = MAP,
	OFF = OFF,
}
