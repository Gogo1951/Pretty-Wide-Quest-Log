local _, ns = ...

--[[
	Every client: the dungeon or zone the player is in, and which of their quests belong to it, from the quest
	log and Questie. A dungeon is known by Questie's area IDs for it, a zone by its map: a spawn counts there
	when its area's map is the zone or inside it, never a dungeon inside it
]]

--------------------------------------------------------------------------------
-- The Dungeon
--------------------------------------------------------------------------------

local INSTANCE_TYPES = { party = true, raid = true }

local function QuestieZoneDB()
	local zoneDB = ns.ImportQuestieModule("ZoneDB")
	return zoneDB and type(zoneDB.instanceIdToAreaId) == "table" and zoneDB or nil
end

--[[
	The dungeon the player is in, or nil outside one: its name, a key that's the same for every instance
	of it (the game's instance ID, so it never depends on Questie), the zone IDs its quest data uses (Questie
	files some dungeons' quests under a second ID) and the names its quest log header can carry
]]
local function CurrentDungeon()
	local instanceName, instanceType, _, _, _, _, _, instanceID = GetInstanceInfo()
	if not INSTANCE_TYPES[instanceType] then
		return nil
	end
	-- Either name can be empty while the zone loads, and an empty one names nothing
	local zoneName = GetRealZoneText()
	zoneName = zoneName ~= "" and zoneName or nil
	instanceName = instanceName ~= "" and instanceName or nil
	local dungeon = { name = zoneName or instanceName, areaIDs = {}, names = {} }
	if zoneName then
		dungeon.names[zoneName] = true
	end
	if instanceName then
		dungeon.names[instanceName] = true
	end

	local zoneDB = QuestieZoneDB()
	local areaID = zoneDB and zoneDB.instanceIdToAreaId[instanceID]
	if areaID then
		dungeon.areaIDs[areaID] = true
		local found, dungeons = pcall(zoneDB.GetDungeons, zoneDB)
		local entry = found and type(dungeons) == "table" and dungeons[areaID]
		if entry and type(entry[2]) == "table" then
			for _, alternativeID in ipairs(entry[2]) do
				dungeon.areaIDs[alternativeID] = true
			end
		end
		for zoneID in pairs(dungeon.areaIDs) do
			local areaName = C_Map.GetAreaInfo(zoneID)
			if areaName and areaName ~= "" then
				dungeon.names[areaName] = true
				dungeon.name = dungeon.name or areaName
			end
		end
	end
	dungeon.name = dungeon.name or ""
	dungeon.key = instanceID
	return dungeon
end

--------------------------------------------------------------------------------
-- The Zone
--------------------------------------------------------------------------------

local function QuestieAreaLookup()
	local zoneDB = ns.ImportQuestieModule("ZoneDB")
	return zoneDB and type(zoneDB.GetUiMapIdByAreaId) == "function" and zoneDB or nil
end

--[[
	The zone the player is in outside a dungeon, shaped as a dungeon is, or nil inside one or where the
	client won't say: its name, its map as the key, the names its quest log header can carry, and the
	map spawns are placed by (zoneMapID)
]]
-- Shaped as a dungeon, so ns.ZoneQuests can be ns.DungeonQuests
function ns.CurrentZone()
	local _, instanceType = GetInstanceInfo()
	if INSTANCE_TYPES[instanceType] or not ns.routes then
		return nil
	end
	local mapID = ns.routes.PlayerZone()
	if not (ns.IsReadable(mapID) and mapID) then
		return nil
	end
	local zoneName = GetRealZoneText()
	zoneName = zoneName ~= "" and zoneName or nil
	local info = C_Map.GetMapInfo(mapID)
	local mapName = info and info.name ~= "" and info.name or nil
	local zone = { name = zoneName or mapName or "", key = mapID, zoneMapID = mapID, areaIDs = {}, names = {} }
	if zoneName then
		zone.names[zoneName] = true
	end
	if mapName then
		zone.names[mapName] = true
	end
	return zone
end

--[[
	Whether an area ID from Questie's database is in the dungeon or zone: one of the dungeon's own, or for
	a zone, an area whose map is the zone or inside it and isn't a dungeon's. Maps are kept by area, as
	this is asked per spawn
]]
local areaMaps = {}
local function AreaHas(area, areaID)
	if area.areaIDs[areaID] then
		return true
	end
	local zone, routes = area.zoneMapID, ns.routes
	if not (zone and routes and type(areaID) == "number" and areaID > 0) then
		return false
	end
	local mapID = areaMaps[areaID]
	if mapID == nil then
		local zoneDB = QuestieAreaLookup()
		local found, value = false, nil
		if zoneDB then
			found, value = pcall(zoneDB.GetUiMapIdByAreaId, zoneDB, areaID)
		end
		mapID = found and type(value) == "number" and value or false
		areaMaps[areaID] = mapID
	end
	return mapID and routes.IsInZone(mapID, zone) and not routes.IsInstanceMap(mapID) or false
end

--------------------------------------------------------------------------------
-- Questie
--------------------------------------------------------------------------------

local questieDB -- Questie's quest database once imported, as Quest-Chain-Data.lua keeps it

local function Query(queryName, id, field)
	questieDB = questieDB or ns.ImportQuestieModule("QuestieDB")
	local query = questieDB and questieDB[queryName]
	if type(query) ~= "function" or not id then
		return nil
	end
	local found, value = pcall(query, id, field)
	return found and value or nil
end

local function SpawnsIn(spawns, dungeon)
	if type(spawns) ~= "table" then
		return false
	end
	if not dungeon.zoneMapID then
		for areaID in pairs(dungeon.areaIDs) do
			if spawns[areaID] then
				return true
			end
		end
		return false
	end
	for areaID, list in pairs(spawns) do
		if type(list) == "table" and next(list) ~= nil and AreaHas(dungeon, areaID) then
			return true
		end
	end
	return false
end

local function NpcIn(npcID, dungeon)
	return SpawnsIn(Query("QueryNPCSingle", npcID, "spawns"), dungeon)
end

local function ObjectIn(objectID, dungeon)
	return SpawnsIn(Query("QueryObjectSingle", objectID, "spawns"), dungeon)
end

-- Questie's own list of items with too many sources to show (cloth, herbs, leather): Wool Cloth drops in every dungeon
local function TooManySources(itemID)
	local corrections = ns.ImportQuestieModule("QuestieCorrections")
	local blacklist = corrections and corrections.questItemBlacklist
	return type(blacklist) == "table" and blacklist[itemID] and true or false
end

local function ItemIn(itemID, dungeon)
	if TooManySources(itemID) then
		return false
	end
	for _, npcID in pairs(Query("QueryItemSingle", itemID, "npcDrops") or {}) do
		if NpcIn(npcID, dungeon) then
			return true
		end
	end
	for _, objectID in pairs(Query("QueryItemSingle", itemID, "objectDrops") or {}) do
		if ObjectIn(objectID, dungeon) then
			return true
		end
	end
	return false
end

local REFERENCE_CHECKS = { monster = NpcIn, object = ObjectIn, item = ItemIn }

-- Questie's "Crafting" area (Craftsman's Writs): never a dungeon's quests, though their potions drop in some
local CRAFTING_AREA = 16941

-- The Argent Dawn's Craftsman's Writs, which Questie files under Eastern Plaguelands: never a dungeon's quests either
local ARGENT_DAWN_WRITS = {
	[9142] = true, -- Craftsman's Writ
	[9178] = true, -- Craftsman's Writ - Dense Weightstone
	[9179] = true, -- Craftsman's Writ - Imperial Plate Chest
	[9181] = true, -- Craftsman's Writ - Volcanic Hammer
	[9182] = true, -- Craftsman's Writ - Huge Thorium Battleaxe
	[9183] = true, -- Craftsman's Writ - Radiant Circlet
	[9184] = true, -- Craftsman's Writ - Wicked Leather Headband
	[9185] = true, -- Craftsman's Writ - Rugged Armor Kit
	[9186] = true, -- Craftsman's Writ - Wicked Leather Belt
	[9187] = true, -- Craftsman's Writ - Runic Leather Pants
	[9188] = true, -- Craftsman's Writ - Brightcloth Pants
	[9190] = true, -- Craftsman's Writ - Runecloth Boots
	[9191] = true, -- Craftsman's Writ - Runecloth Bag
	[9194] = true, -- Craftsman's Writ - Runecloth Robe
	[9195] = true, -- Craftsman's Writ - Goblin Sapper Charge
	[9196] = true, -- Craftsman's Writ - Thorium Grenade
	[9197] = true, -- Craftsman's Writ - Gnomish Battle Chicken
	[9198] = true, -- Craftsman's Writ - Thorium Tube
	[9200] = true, -- Craftsman's Writ - Major Mana Potion
	[9201] = true, -- Craftsman's Writ - Greater Arcane Protection Potion
	[9202] = true, -- Craftsman's Writ - Major Healing Potion
	[9203] = true, -- Craftsman's Writ - Flask of Petrification
	[9204] = true, -- Craftsman's Writ - Stonescale Eel
	[9205] = true, -- Craftsman's Writ - Plated Armorfish
	[9206] = true, -- Craftsman's Writ - Lightning Eel
}

-- Questie's objectives list creatures, objects and items in its first three slots
local OBJECTIVE_CHECKS = { NpcIn, ObjectIn, ItemIn }

--[[
	Whether Questie places the quest, or any of its objectives, in the dungeon: the quest filed under the
	dungeon, a creature, object or item it asks for found there, or a spot to explore there. This is what
	catches class quests and others filed under another zone
]]
local function QuestieQuestIn(questID, dungeon)
	if next(dungeon.areaIDs) == nil and not (dungeon.zoneMapID and QuestieAreaLookup()) then
		return false
	end
	local zoneOrSort = Query("QueryQuestSingle", questID, "zoneOrSort")
	if zoneOrSort == CRAFTING_AREA or ARGENT_DAWN_WRITS[questID] then
		return false
	end
	if zoneOrSort and AreaHas(dungeon, zoneOrSort) then
		return true
	end

	-- Questie's own reads walk these lists with pairs, as they can have gaps
	local objectives = Query("QueryQuestSingle", questID, "objectives") or {}
	for index, check in ipairs(OBJECTIVE_CHECKS) do
		for _, objective in pairs(objectives[index] or {}) do
			if type(objective) == "table" and check(objective[1], dungeon) then
				return true
			end
		end
	end
	for _, killCredit in pairs(objectives[5] or {}) do
		if type(killCredit) == "table" then
			if NpcIn(killCredit[2], dungeon) then
				return true
			end
			for _, npcID in pairs(killCredit[1] or {}) do
				if NpcIn(npcID, dungeon) then
					return true
				end
			end
		end
	end

	local triggerEnd = Query("QueryQuestSingle", questID, "triggerEnd")
	if type(triggerEnd) == "table" and SpawnsIn(triggerEnd[2], dungeon) then
		return true
	end
	for _, extra in pairs(Query("QueryQuestSingle", questID, "extraObjectives") or {}) do
		if type(extra) == "table" then
			if SpawnsIn(extra[1], dungeon) then
				return true
			end
			for _, reference in pairs(extra[5] or {}) do
				local check = type(reference) == "table" and REFERENCE_CHECKS[reference[1]]
				if check and check(reference[2], dungeon) then
					return true
				end
			end
		end
	end
	for _, itemID in pairs(Query("QueryQuestSingle", questID, "requiredSourceItems") or {}) do
		if ItemIn(itemID, dungeon) then
			return true
		end
	end
	return false
end

-- Whoever takes the quest back, a creature or an object, stands in the dungeon
local function QuestieTurnInIn(questID, dungeon)
	if next(dungeon.areaIDs) == nil and not (dungeon.zoneMapID and QuestieAreaLookup()) then
		return false
	end
	local finishedBy = Query("QueryQuestSingle", questID, "finishedBy")
	if type(finishedBy) ~= "table" then
		return false
	end
	for _, npcID in pairs(type(finishedBy[1]) == "table" and finishedBy[1] or {}) do
		if NpcIn(npcID, dungeon) then
			return true
		end
	end
	for _, objectID in pairs(type(finishedBy[2]) == "table" and finishedBy[2] or {}) do
		if ObjectIn(objectID, dungeon) then
			return true
		end
	end
	return false
end

--[[
	Whether Questie lists the quest under a world event (a holiday or the Darkmoon Faire). These are
	never a dungeon's own quests, though Questie can still place one there
]]
local function IsEventQuest(questID)
	local questieEvent = ns.ImportQuestieModule("QuestieEvent")
	if not (questieEvent and type(questieEvent.IsEventQuest) == "function") then
		return false
	end
	local found, isEvent = pcall(questieEvent.IsEventQuest, questID)
	return found and isEvent == true
end

--------------------------------------------------------------------------------
-- The Dungeon's Quests
--------------------------------------------------------------------------------

--[[
	The quests in the log for the dungeon, in quest log order (ns.LogQuests): those listed under its
	header, and those Questie places there, leaving out world event quests. Without Questie, the header
	alone decides. Each is marked with what placed it, for the Sharing Context report
]]
function ns.DungeonQuests(dungeon)
	local quests = {}
	for _, quest in ipairs(ns.LogQuests()) do
		if not IsEventQuest(quest.questID) then
			if dungeon.names[quest.zoneTitle or ""] then
				quest.matchedBy = "header"
			elseif QuestieQuestIn(quest.questID, dungeon) then
				quest.matchedBy = "Questie"
			end
		end
		if quest.matchedBy then
			quests[#quests + 1] = quest
		end
	end
	return quests
end

-- The same for a zone (ns.CurrentZone): those under its header, and those with objectives Questie places in it
ns.ZoneQuests = ns.DungeonQuests

-- For Dungeon-Quests.lua and the Sharing Context report
ns.CurrentDungeon = CurrentDungeon

-- For the missed dungeon quests line (Dungeon-Missed-Quests.lua): whether Questie places a quest in the dungeon
ns.QuestieQuestIn = QuestieQuestIn
ns.IsEventQuest = IsEventQuest

-- For Dungeon Objectives (Routes-Arrow.lua): a finished quest stays listed while its turn-in is in the dungeon
ns.QuestieTurnInIn = QuestieTurnInIn

--[[
	The names the current dungeon's quest log header can carry, nil outside one, for the current-zone mark
	(Quest-Sort.lua). The quest list asks for every header on every repaint, so the names are kept until
	the instance, the zone text or whether Questie's zone data is there changes
]]
local dungeonNamesKey, dungeonNames
function ns.CurrentDungeonNames()
	local _, instanceType, _, _, _, _, _, instanceID = GetInstanceInfo()
	if not INSTANCE_TYPES[instanceType] then
		return nil
	end
	local key = tostring(instanceID) .. "|" .. GetRealZoneText() .. "|" .. tostring(QuestieZoneDB() ~= nil)
	if key ~= dungeonNamesKey then
		local dungeon = CurrentDungeon()
		dungeonNamesKey, dungeonNames = key, dungeon and dungeon.names
	end
	return dungeonNames
end
