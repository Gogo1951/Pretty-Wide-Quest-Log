local _, ns = ...

--[[
	Zone Info's zone menu: the groups it adds to the zone picker the zone's name over the docked map opens
	(Questie-Map.lua). Where the player is, the zones of the quests in the log, the zones with the most
	quests to pick up, and every zone by continent, each continent's zones with their quests to pick up now
	by color. Picking one puts the map and Zone Info there (questMap.browseMapID) until Back to Quest, or
	until another quest is picked in the log
]]

local data = ns.zoneInfoData
local EMPTY = {}

--------------------------------------------------------------------------------
-- The zone lists
--------------------------------------------------------------------------------

-- The zones the quests in the log are filed under, A to Z
function data.LogZones()
	local QuestieDB = data.QuestieDatabase()
	local found, zones = {}, {}
	if not (QuestieDB and ns.routes) then
		return zones
	end
	for questID in pairs(ns.routes.QuestLog()) do
		local sort = data.QueryQuest(QuestieDB, questID, "zoneOrSort")
		local zone = type(sort) == "number" and sort > 0 and data.ZoneOf(data.UiMapOfArea(sort))
		if zone and not found[zone] then
			found[zone] = true
			zones[#zones + 1] = zone
		end
	end
	table.sort(zones, function(a, b)
		return (data.ZoneName(a) or "") < (data.ZoneName(b) or "")
	end)
	return zones
end

--[[
	The zones with the most quests the character could pick up now, filed there, most first: Questie's own
	level, faction and class filters already chose them, so this is where there's work for the character
]]
function data.AvailableZones(most)
	local QuestieDB, available = data.QuestieDatabase(), data.AvailableQuestIDs()
	local zones = {}
	if not (QuestieDB and available) then
		return zones
	end
	local helpers = ns.routes and ns.routes.pickUpHelpers
	local counts = {}
	for questID in pairs(available) do
		local sort = data.QueryQuest(QuestieDB, questID, "zoneOrSort")
		local gray = helpers and helpers.IsGray(QuestieDB, questID)
		local zone = not gray
			and not data.IsHidden(questID)
			and type(sort) == "number"
			and sort > 0
			and data.ZoneOf(data.UiMapOfArea(sort))
		if zone then
			counts[zone] = (counts[zone] or 0) + 1
		end
	end
	for zone in pairs(counts) do
		zones[#zones + 1] = zone
	end
	table.sort(zones, function(a, b)
		if counts[a] ~= counts[b] then
			return counts[a] > counts[b]
		end
		return (data.ZoneName(a) or "") < (data.ZoneName(b) or "")
	end)
	for index = #zones, (most or #zones) + 1, -1 do
		zones[index] = nil
	end
	return zones, counts
end

--[[
	Every continent the client has, each { mapID, name, zones }, its zones A to Z, the continents too.
	Worked out once: the maps don't change in a session
]]
local continents

function data.Continents()
	if continents then
		return continents
	end
	continents = {}
	local seen, zoneSeen = {}, {}
	for _, root in ipairs(ns.WORLD_ROOT_MAP_IDS) do -- The Cosmic map, holding Outland, and Azeroth
		for _, info in ipairs(C_Map.GetMapChildrenInfo(root, Enum.UIMapType.Continent, true) or EMPTY) do
			if not seen[info.mapID] then
				seen[info.mapID] = true
				local entry = { mapID = info.mapID, name = info.name, zones = {} }
				for _, child in ipairs(C_Map.GetMapChildrenInfo(info.mapID, Enum.UIMapType.Zone, false) or EMPTY) do
					if not zoneSeen[child.mapID] and child.name and child.name ~= "" then
						zoneSeen[child.mapID] = true
						entry.zones[#entry.zones + 1] = { mapID = child.mapID, name = child.name }
					end
				end
				table.sort(entry.zones, function(a, b)
					return a.name < b.name
				end)
				if #entry.zones > 0 then
					continents[#continents + 1] = entry
				end
			end
		end
	end
	table.sort(continents, function(a, b)
		return a.name < b.name
	end)
	return continents
end

--[[
	How many quests the character could pick up now are filed in each zone, by the color the game gives
	them (on WoW Forever its own rating where it gives one, else their level's): zone mapID to { gray, green, yellow, red }, orange counted with red. Only quests the
	character is high enough to take, never ones coming up at a later level. Empty before Questie has its
	available quests
]]
function data.AvailableByColor()
	local QuestieDB, available = data.QuestieDatabase(), data.AvailableQuestIDs()
	local byZone = {}
	if not (QuestieDB and available) then
		return byZone
	end
	local colors = QuestDifficultyColors or EMPTY
	local player = UnitLevel("player")
	for questID in pairs(available) do
		local required = tonumber(data.QueryQuest(QuestieDB, questID, "requiredLevel")) or 0
		local sort = data.QueryQuest(QuestieDB, questID, "zoneOrSort")
		local zone = required <= player
			and not data.IsHidden(questID)
			and type(sort) == "number"
			and sort > 0
			and data.ZoneOf(data.UiMapOfArea(sort))
		if zone then
			local counts = byZone[zone]
			if not counts then
				counts = { gray = 0, green = 0, yellow = 0, red = 0 }
				byZone[zone] = counts
			end
			-- WoW Forever's own rating where the game gives one (ns.QuestGameColor), else by level
			local color = ns.QuestGameColor(questID) or GetQuestDifficultyColor(data.QuestLevel(QuestieDB, questID))
			local bucket = (color == colors.trivial and "gray")
				or (color == colors.standard and "green")
				or (color == colors.difficult and "yellow")
				or "red"
			counts[bucket] = counts[bucket] + 1
		end
	end
	return byZone
end

ns.AddWideQuestLogPart(function()
	local L = ns.L
	local questMap = ns.questMap
	local zoneInfo = ns.zoneInfo

	local AVAILABLE_ZONES_LISTED = 8

	--------------------------------------------------------------------------------
	-- Looking at another zone
	--------------------------------------------------------------------------------

	-- One of the quest's own zones is no look elsewhere: the map just moves to it (Questie-Map.lua)
	local function Browse(mapID)
		if questMap.PickQuestZone and questMap.PickQuestZone(mapID) then
			return
		end
		questMap.browseMapID = mapID
		questMap.FollowQuest() -- Puts the map on it (Questie-Map.lua), which tells Zone-Info.lua
		zoneInfo.SetZone(mapID)
	end

	-- Back to the selected quest's zone. Called from Questie-Map.lua as another quest is picked, so it only clears
	function questMap.EndBrowse()
		questMap.browseMapID = nil
	end

	--[[
		A zone's quests to pick up now, by color (data.AvailableByColor), at the right of its row in the
		continents' flyouts: the gray, green, yellow and red counts, each in its color, a color with none left
		out. Nothing for a zone with none
	]]
	local COUNT_COLORS = { "gray", "green", "yellow", "red" }
	local COUNT_DIFFICULTY = { gray = "trivial", green = "standard", yellow = "difficult", red = "impossible" }

	local function ColorCounts(counts)
		if not counts then
			return nil
		end
		local colors, parts = QuestDifficultyColors or {}, {}
		for _, name in ipairs(COUNT_COLORS) do
			local color = colors[COUNT_DIFFICULTY[name]]
			if counts[name] > 0 and color then
				parts[#parts + 1] =
					format("|cff%02x%02x%02x%d|r", color.r * 255, color.g * 255, color.b * 255, counts[name])
			end
		end
		return #parts > 0 and table.concat(parts, "  ") or nil
	end

	-- Zone Info's groups in the map's zone menu (Questie-Map.lua): adds to entries and flyouts; Choice makes a zone's row
	function questMap.ZoneInfoMenuEntries(entries, flyouts, Choice)
		local function Add(entry)
			entries[#entries + 1] = entry
		end
		local function Zone(mapID, label, count)
			return Choice(label or data.ZoneName(mapID) or tostring(mapID), mapID == zoneInfo.ShownZone(), function()
				Browse(mapID)
			end, count)
		end

		local playerZone = data.PlayerZone()
		if playerZone then
			Add({ kind = "section", left = L["ZONE_INFO_MENU_HERE"] })
			Add(Zone(playerZone))
		end
		local logZones = data.LogZones()
		if #logZones > 0 then
			Add({ kind = "section", left = L["ZONE_INFO_MENU_LOG"] })
			for _, mapID in ipairs(logZones) do
				Add(Zone(mapID))
			end
		end
		local availableZones, counts = data.AvailableZones(AVAILABLE_ZONES_LISTED)
		if #availableZones > 0 then
			Add({ kind = "section", left = L["ZONE_INFO_MENU_AVAILABLE"] })
			for _, mapID in ipairs(availableZones) do
				Add(Zone(mapID, nil, tostring(counts[mapID])))
			end
		end
		Add({ kind = "spacer" })
		Add({ kind = "separator" })
		for _, continent in ipairs(data.Continents()) do
			local key = "continent" .. continent.mapID
			Add({ kind = "section", left = continent.name, submenu = key })
			flyouts[key] = function()
				local rows = {}
				local byColor = data.AvailableByColor()
				for _, zone in ipairs(continent.zones) do
					rows[#rows + 1] = Zone(zone.mapID, zone.name, ColorCounts(byColor[zone.mapID]))
				end
				return rows
			end
		end
	end
end)
