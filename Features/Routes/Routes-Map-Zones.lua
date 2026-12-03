local _, ns = ...

--[[
	Routes: one level-colored disc per zone on a continent's or the world's map (Routes-Map.lua), as a marker
	per quest piles up past reading. It counts what routes.ZonePickUps draws, placed by ZoneAt as a zone's map
	places its markers, so a disc never counts a quest its zone's map has no marker for
]]

local routes = ns.routes
local L = ns.L

local ROW_INDENT = " " -- A row a space in from its heading, as a stop's menu has them
local OBJECTIVE_LIMIT = 5 -- Objectives listed before the rest are counted, in gray, as "And 3 more..."

-- Level colors in menu order, each with its label and QuestDifficultyColors key
local COLORS = {
	{ key = "red", label = "ROUTES_ZONE_AVAILABLE_RED", difficulty = "impossible" },
	{ key = "orange", label = "ROUTES_ZONE_AVAILABLE_ORANGE", difficulty = "verydifficult" },
	{ key = "yellow", label = "ROUTES_ZONE_AVAILABLE_YELLOW", difficulty = "difficult" },
	{ key = "green", label = "ROUTES_ZONE_AVAILABLE_GREEN", difficulty = "standard" },
	{ key = "gray", label = "ROUTES_ZONE_AVAILABLE_GRAY", difficulty = "trivial" },
}
local TIE_ORDER = { "yellow", "green", "orange", "red", "gray" }

-- Levels above the player's a quest is red or orange from, and below it is still yellow
local RED_FROM, ORANGE_FROM, YELLOW_BELOW = 5, 3, 2

-- Quest tags (routes.QuestTagKind) that make a quest a group's, a dungeon's or a raid's, never counted
local GROUP_TAGS = { ELITE = true, GROUP = true, DUNGEON = true, RAID = true }

-- Quests drawn as discs or zone map pick-ups; their Questie ! icons hide there (Routes-Map-Questie-Icons.lua)
routes.zoneDiscQuests = {}

-- A disc whose zone has only group, dungeon and raid quests: the dungeon marker's ring blue
local GROUP_COLOR = "group"

-- A level color's red, green and blue, from the client's quest difficulty colors; the group color's blue
function routes.ZoneColorRGB(key)
	if key == GROUP_COLOR then
		return ns.GetColorRGB("ROUTE_DUNGEON_RING")
	end
	for _, color in ipairs(COLORS) do
		if color.key == key then
			local difficulty = QuestDifficultyColors and QuestDifficultyColors[color.difficulty]
			if difficulty then
				return difficulty.r, difficulty.g, difficulty.b
			end
		end
	end
	return ns.GetColorRGB("TITLE")
end

--------------------------------------------------------------------------------
-- Which zones a quest is in
--------------------------------------------------------------------------------

-- A quest's givers as blobs by world instance, kept by quest ID: spawns don't move
local starterBlobs = {}

local function NoYield() end

local function StarterWorldBlobs(QuestieDB, questID)
	local cached = starterBlobs[questID]
	if not cached then
		local byInstance = {}
		routes.pickUpHelpers.ForEachStarter(QuestieDB, questID, function(spawns, name)
			routes.AddWorldSpawns(byInstance, spawns, name, NoYield)
		end)
		cached = {}
		for instance, points in pairs(byInstance) do
			cached[instance] = routes.Cluster(points, NoYield)
		end
		starterBlobs[questID] = cached
	end
	return cached
end

-- Must match how a zone's map picks its markers (IsInMapZone, Routes-Map.lua): a city counts as its zone
local function ZoneAt(x, y, instance)
	local data = ns.zoneInfoData
	if not (data and x) then
		return nil
	end
	for _, continent in ipairs(data.Continents()) do
		local position = routes.MapPosition(continent.mapID, x, y, instance)
		if routes.IsOnMap(position) then
			local info = C_Map.GetMapInfoAtPosition(continent.mapID, position.x, position.y)
			local zone = info and info.mapID ~= continent.mapID and data.ZoneOf(info.mapID)
			return zone and routes.ZoneOf(zone) or nil
		end
	end
	return nil
end

-- Zones a quest's givers stand in, kept by quest ID; nothing kept till HereBeDragons can place them
local questZones = {}

local function QuestZones(QuestieDB, questID)
	local cached = questZones[questID]
	if cached then
		return cached
	end
	cached = {}
	if not routes.HereBeDragons() then
		return cached
	end
	local seen = {}
	for instance, blobs in pairs(StarterWorldBlobs(QuestieDB, questID)) do
		for _, blob in ipairs(blobs) do
			local zone = ZoneAt(blob.x, blob.y, instance)
			if zone and not seen[zone] then
				seen[zone] = true
				cached[#cached + 1] = zone
			end
		end
	end
	questZones[questID] = cached
	return cached
end

routes.ZoneAt = ZoneAt -- For the zone a right-click on another zone's marker is for (Routes-Map-Clicks.lua)

--[[
	Only then does Zone Info's + plan the route and the signature count it (Zone-Info-Data.lua,
	Routes-Pick-Ups.lua). Yes while its givers can't be placed yet
]]
function routes.HasGiverHere(questID)
	local QuestieDB = ns.ImportQuestieModule("QuestieDB")
	if not (QuestieDB and routes.HereBeDragons()) then
		return true
	end
	for _, zone in ipairs(QuestZones(QuestieDB, questID)) do
		if routes.IsChangeHere(zone) then
			return true
		end
	end
	return false
end

-- The zone a camp stands in (ZoneAt), kept on the camp: camps are made anew with each plan
local function CampZone(camp)
	if camp.discZone == nil then
		camp.discZone = ZoneAt(camp.x, camp.y, camp.instance) or false
	end
	return camp.discZone or nil
end

-- Whether a map is the one given or lies inside it, its parents followed up
local function IsUnder(zoneID, mapID)
	local seen = {}
	while zoneID and zoneID > 0 and not seen[zoneID] do
		if zoneID == mapID then
			return true
		end
		seen[zoneID] = true
		local info = C_Map.GetMapInfo(zoneID)
		zoneID = info and info.parentMapID
	end
	return false
end

local function ZoneCenter(zoneID, mapID)
	if not IsUnder(zoneID, mapID) then
		return nil
	end
	local minX, maxX, minY, maxY = C_Map.GetMapRectOnMap(zoneID, mapID)
	if not (minX and maxX and minY and maxY and maxX > minX and maxY > minY) then
		return nil
	end
	local center = { x = (minX + maxX) / 2, y = (minY + maxY) / 2 }
	return routes.IsOnMap(center) and center or nil
end

-- The continent a map is on, its parents followed up, or nothing above the continents
function routes.ContinentOf(mapID)
	local info = mapID and C_Map.GetMapInfo(mapID)
	while info do
		if info.mapType == Enum.UIMapType.Continent then
			return mapID
		end
		if info.mapType < Enum.UIMapType.Continent or not (info.parentMapID and info.parentMapID > 0) then
			return nil
		end
		mapID = info.parentMapID
		info = C_Map.GetMapInfo(mapID)
	end
end

--------------------------------------------------------------------------------
-- Each zone's quests
--------------------------------------------------------------------------------

-- A quest's level color: gray past Questie's green range, else by how far its level is from the player's
local function ColorOf(QuestieDB, questID)
	local helpers = routes.pickUpHelpers
	if helpers.IsGray(QuestieDB, questID) then
		return "gray"
	end
	local info = helpers.QuestInfo(QuestieDB, questID)
	local above = (tonumber(info.level) or UnitLevel("player")) - UnitLevel("player")
	if above >= RED_FROM then
		return "red"
	elseif above >= ORANGE_FROM then
		return "orange"
	elseif above >= -YELLOW_BELOW then
		return "yellow"
	end
	return "green"
end

-- For pick-up markers on zone maps and the minimap (routes.TaskColor), matching the disc's count
function routes.QuestColorKey(questID)
	local QuestieDB = ns.ImportQuestieModule("QuestieDB")
	if not (QuestieDB and routes.pickUpHelpers and questID) then
		return nil
	end
	return ColorOf(QuestieDB, questID)
end

-- The color most of a zone's quests have, a tie going to the one nearest the player's level
local function MostCommon(counts)
	local best
	for _, key in ipairs(TIE_ORDER) do
		if counts[key] > 0 and (not best or counts[key] > counts[best]) then
			best = key
		end
	end
	return best
end

--[[
	Each zone on a continent's or the world's map with any quest to pick up: { zoneID, name, position, color,
	counts, groupCount, objectives }, at the zone's middle. counts by level color (COLORS); groupCount the
	group, dungeon and raid quests, counted apart (GROUP_TAGS); color the most common, or GROUP_COLOR;
	objectives the player's objectives still to do there, from camps (Routes-Camps.lua)
]]
function routes.ZoneGroups(mapID, camps)
	local byZone, groups = {}, {}
	local discQuests = {}
	routes.zoneDiscQuests = discQuests -- The quests a disc counts, whose Questie ! icons hide on these maps
	local function Group(zoneID)
		local group = byZone[zoneID]
		if group == nil then
			local position = ZoneCenter(zoneID, mapID)
			if position then
				local info = C_Map.GetMapInfo(zoneID)
				group = {
					zoneID = zoneID,
					name = info and info.name or "",
					position = position,
					counts = {},
					groupCount = 0,
				}
				group.objectives, group.seen = {}, {}
				for _, color in ipairs(COLORS) do
					group.counts[color.key] = 0
				end
				groups[#groups + 1] = group
			end
			byZone[zoneID] = group or false
		end
		return group or nil
	end

	local helpers = routes.pickUpHelpers
	local QuestieDB = ns.ImportQuestieModule("QuestieDB")
	local available = helpers and helpers.AvailableQuestIDs()
	if available and QuestieDB then
		local log, settings, plans = routes.QuestLog(), routes.Settings(), routes.PlansPickUps()
		for questID, shown in pairs(available) do
			if shown and not helpers.IsTakenOrDone(questID, log) then
				local zones = QuestZones(QuestieDB, questID)
				-- As a zone's map draws them (routes.ZonePickUps), less the group, dungeon and raid quests
				if
					plans
					and helpers.IsOutsideLevels(QuestieDB, questID, settings) ~= "low"
					and not GROUP_TAGS[routes.QuestTagKind(questID) or ""]
				then
					local color = ColorOf(QuestieDB, questID)
					for _, zone in ipairs(zones) do
						local group = Group(zone)
						if group then
							group.counts[color] = group.counts[color] + 1
							discQuests[questID] = true
						end
					end
				elseif plans and helpers.IsOutsideLevels(QuestieDB, questID, settings) ~= "low" then
					-- A group, dungeon or raid quest: its own blue row in the menu, the disc's color left alone
					for _, zone in ipairs(zones) do
						local group = Group(zone)
						if group then
							group.groupCount = group.groupCount + 1
						end
					end
				end
			end
		end
	end

	-- A zone with nothing to pick up has no disc, so only those already found list objectives
	for _, group in ipairs(groups) do
		group.color = MostCommon(group.counts) or (group.groupCount > 0 and GROUP_COLOR) or nil
	end
	for _, camp in ipairs(camps) do
		local task = camp.tasks[1]
		local objective = task and task.objective
		if objective and not task.party and not task.predicted and routes.IsTaskLeft(task) then
			local group = byZone[CampZone(camp) or 0]
			if group and not group.seen[objective] then
				group.seen[objective] = true
				table.insert(group.objectives, task)
			end
		end
	end

	local withDisc = {}
	for _, group in ipairs(groups) do
		if group.color then
			group.seen = nil
			withDisc[#withDisc + 1] = group
		end
	end
	return withDisc
end

--------------------------------------------------------------------------------
-- Pick-ups on a zone's map
--------------------------------------------------------------------------------

--[[
	Pick-ups on a zone's map the route has no marker for (have: keys already marked), as camps. Off the
	route's zone each is off route ("zone") till a right-click adds it (routes.AddPickUp, kept to that zone by
	homeZone). On the route's zone the ones left have their giver filed under another zone (Routes-Blobs.lua's
	AddSpawns): no right-click, as the route couldn't take them
]]
function routes.ZonePickUps(mapID, have, routeZone)
	local camps, quests = {}, {}
	routes.zoneDiscQuests = quests
	local helpers = routes.pickUpHelpers
	local zone = routes.ZoneOf(mapID) -- A city's map counts as its zone's, as the route does
	local QuestieDB = ns.ImportQuestieModule("QuestieDB")
	local available = helpers and helpers.AvailableQuestIDs()
	if not (zone and QuestieDB and available and routes.PlansPickUps()) then
		return camps
	end
	local log, settings = routes.QuestLog(), routes.Settings()
	for questID, shown in pairs(available) do
		local key = questID .. ":pickUp"
		if shown and not have[key] and not helpers.IsTakenOrDone(questID, log) then
			local inZone = false
			for _, starterZone in ipairs(QuestZones(QuestieDB, questID)) do
				inZone = inZone or routes.IsInZone(starterZone, zone)
			end
			if inZone and helpers.IsOutsideLevels(QuestieDB, questID, settings) ~= "low" then
				local info, name = helpers.QuestInfo(QuestieDB, questID)
				local task = {
					key = key,
					kind = "pickUp",
					questID = questID,
					questName = name,
					quest = info,
					ready = true,
					escort = routes.IsEscort(questID) or nil,
				}
				if routeZone then
					task.offRoute, task.unplanned = "unplanned", true -- No reason line (Routes-Map-Tooltip.lua)
				else
					task.offRoute = not routes.added[key] and "zone" or nil
					task.homeZone, task.elsewhere = zone, true
				end
				for instance, blobs in pairs(StarterWorldBlobs(QuestieDB, questID)) do
					for _, blob in ipairs(blobs) do
						camps[#camps + 1] = {
							x = blob.x,
							y = blob.y,
							instance = instance,
							radius = blob.radius,
							count = blob.count,
							names = blob.names,
							area = routes.IsArea(blob),
							camp = true,
							tasks = { task }, -- The one task, not a copy, so a right-click's change shows on every camp
						}
					end
				end
				quests[questID] = true
			end
		end
	end
	return camps
end

--------------------------------------------------------------------------------
-- A zone's menu
--------------------------------------------------------------------------------

-- Lowest quest level first, then A to Z
local function ByLevel(a, b)
	local levelA, levelB = tonumber(a.quest and a.quest.level) or 0, tonumber(b.quest and b.quest.level) or 0
	if levelA ~= levelB then
		return levelA < levelB
	end
	return routes.ObjectiveName(a.objective) < routes.ObjectiveName(b.objective)
end

--[[
	No click row: the disc's own click opens the zone's map; opening it from add-on code leaves the map's pins
	blocked in combat for the session
]]
function routes.ZoneMenuEntries(group)
	local rows = routes.MapMenuRows()
	rows:Add({ kind = "header", left = group.name, right = L["ADDON_SHORT_NAME"], rightColor = "MUTED" })
	rows:Add({ kind = "spacer" })
	local textRed, textGreen, textBlue = ns.GetColorRGB("TEXT")
	local valueRed, valueGreen, valueBlue = ns.GetColorRGB("VALUE")
	-- Group, dungeon and raid quests first, in the dungeon ring blue, as Questie's ! for them is hidden
	local groupCount = group.groupCount or 0
	if groupCount > 0 then
		local groupRed, groupGreen, groupBlue = ns.GetColorRGB("ROUTE_DUNGEON_RING")
		rows:AddDoubleLine(
			ROW_INDENT .. L["ROUTES_ZONE_AVAILABLE_GROUP"],
			tostring(groupCount),
			groupRed,
			groupGreen,
			groupBlue,
			valueRed,
			valueGreen,
			valueBlue
		)
	end
	for _, color in ipairs(COLORS) do
		local count = group.counts[color.key] or 0
		if count > 0 then
			local red, green, blue = routes.ZoneColorRGB(color.key)
			rows:AddDoubleLine(
				ROW_INDENT .. L[color.label],
				tostring(count),
				red,
				green,
				blue,
				valueRed,
				valueGreen,
				valueBlue
			)
		end
	end
	local objectives = group.objectives
	if #objectives > 0 then
		rows:AddSection(L["ROUTES_ZONE_OBJECTIVES"])
		table.sort(objectives, ByLevel)
		for index = 1, math.min(#objectives, OBJECTIVE_LIMIT) do
			local objective = objectives[index].objective
			local name = ROW_INDENT .. routes.ObjectiveName(objective)
			if objective.Needed then
				local count = routes.CountText(objective.Collected, objective.Needed)
				rows:AddDoubleLine(name, count, textRed, textGreen, textBlue, valueRed, valueGreen, valueBlue)
			else
				rows:AddLine(name, textRed, textGreen, textBlue)
			end
		end
		if #objectives > OBJECTIVE_LIMIT then
			local more = L["ROUTES_ZONE_MORE"]:format(#objectives - OBJECTIVE_LIMIT)
			rows:AddLine(ROW_INDENT .. more, ns.GetColorRGB("MUTED"))
		end
	end
	return rows.entries
end
