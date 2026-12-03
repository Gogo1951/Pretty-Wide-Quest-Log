local _, ns = ...

--[[
	Routes: undiscovered flight paths as "flightPath" nodes. No call says which paths a character has away
	from a flight master, and one with old paths would be sent to every master, so a continent adds none until
	a lined-up flight map there was read (routesFlightMapSeen); a new character counts as seen everywhere
]]

local routes = ns.routes
local L = ns.L

local AddSpawns = routes.AddSpawns
local NewPoints = routes.NewPoints
local Cluster = routes.Cluster
local Candidates = routes.Candidates

routes.FLIGHT_ICON = "Interface\\Minimap\\tracking\\flightmaster"

local MATCH_REACH = 150 -- Yards from where the flight map puts a flight path that its flight master can stand
local NEW_CHARACTER_LEVEL = 10 -- At or below, a character first seen is taken to have no flight paths
-- No flight path to discover: the druids' Moonglade masters, Bunthen Plainswind, Silva Fil'naveth
local NOT_FLIGHT_PATHS = ns.NOT_FLIGHT_PATH_NPC_IDS

local function NoYield() end

--------------------------------------------------------------------------------
-- What the character knows
--------------------------------------------------------------------------------

local function Saved()
	return ns.db and ns.db.char
end

function routes.IsFlightMasterKnown(npcID)
	local saved = Saved()
	return saved ~= nil and type(saved.routesFlightMasters) == "table" and saved.routesFlightMasters[npcID] == true
end

-- By HereBeDragons instance, plus all for a new character
local function Seen()
	local saved = Saved()
	return saved and type(saved.routesFlightMapSeen) == "table" and saved.routesFlightMapSeen or nil
end

-- With no instance given, the one the player is on
local function IsTracked(instance)
	local seen = Seen()
	if not seen then
		return false
	end
	if instance == nil then
		instance = select(3, routes.PlayerPosition())
	end
	return seen.all == true or (instance ~= nil and seen[instance] == true)
end
routes.IsFlightTracked = IsTracked

function routes.KnownFlightCount()
	local saved = Saved()
	return saved and type(saved.routesFlightMasters) == "table" and routes.CountEntries(saved.routesFlightMasters) or 0
end

-- A new character has no old flight paths, so the route can send it to its first flight master at once
routes.OnLogin(function()
	local seen = Seen()
	if seen and next(seen) == nil and UnitLevel("player") <= NEW_CHARACTER_LEVEL then
		seen.all = true
	end
end)

local function MarkKnown(npcIDs)
	local saved = Saved()
	if not (saved and type(saved.routesFlightMasters) == "table") then
		return
	end
	local changed = false
	for npcID in pairs(npcIDs) do
		if not saved.routesFlightMasters[npcID] then
			saved.routesFlightMasters[npcID] = true
			changed = true
		end
	end
	if changed then
		routes.RequestPlan()
	end
end

local function TalkingTo()
	for _, unit in ipairs({ "npc", "target" }) do
		local guid = UnitGUID(unit)
		if ns.IsReadable(guid) and type(guid) == "string" then
			local kind, _, _, _, _, npcID = strsplit("-", guid)
			if kind == "Creature" and tonumber(npcID) then
				return tonumber(npcID)
			end
		end
	end
end

--------------------------------------------------------------------------------
-- Flight masters, from Questie's database
--------------------------------------------------------------------------------

local function IsFriendly(QuestieDB, friendlyTo)
	if type(QuestieDB.IsFriendlyToPlayer) == "function" then
		local ok, friendly = pcall(QuestieDB.IsFriendlyToPlayer, friendlyTo)
		return ok and friendly == true
	end
	local faction = UnitFactionGroup("player")
	return friendlyTo == nil
		or friendlyTo == "AH"
		or (friendlyTo == "H" and faction == "Horde")
		or (friendlyTo == "A" and faction == "Alliance")
end

-- Worked out once, as a faction doesn't change; nothing kept while Questie has no townsfolk list yet
local flightMasters

local function FlightMasters()
	if flightMasters then
		return flightMasters
	end
	local Townsfolk = ns.ImportQuestieModule("Townsfolk")
	local QuestieDB = ns.ImportQuestieModule("QuestieDB")
	local ids = Townsfolk and type(Townsfolk.townsfolk) == "table" and Townsfolk.townsfolk["Flight Master"]
	if type(ids) ~= "table" or #ids == 0 or not (QuestieDB and type(QuestieDB.QueryNPCSingle) == "function") then
		return {}
	end
	local list = {}
	for _, npcID in ipairs(ids) do
		if not NOT_FLIGHT_PATHS[npcID] then
			local okFaction, friendlyTo = pcall(QuestieDB.QueryNPCSingle, npcID, "friendlyToFaction")
			local okSpawns, spawns = pcall(QuestieDB.QueryNPCSingle, npcID, "spawns")
			if okFaction and okSpawns and type(spawns) == "table" and IsFriendly(QuestieDB, friendlyTo) then
				local okName, name = pcall(QuestieDB.QueryNPCSingle, npcID, "name")
				list[#list + 1] = { npcID = npcID, name = okName and name or nil, spawns = spawns }
			end
		end
	end
	flightMasters = list
	return list
end
routes.FlightMasters = FlightMasters -- For Routes Context

local function Places(master)
	if not master.places then
		master.places = {}
		routes.AddWorldSpawns(master.places, master.spawns, master.name, NoYield)
	end
	return master.places
end

local function FlightMasterAt(x, y, instance)
	local nearest, nearestSquared = nil, MATCH_REACH * MATCH_REACH
	for _, master in ipairs(FlightMasters()) do
		local points = Places(master)[instance]
		if points then
			for i = 1, points.count do
				local dx, dy = points.x[i] - x, points.y[i] - y
				local squared = dx * dx + dy * dy
				if squared <= nearestSquared then
					nearest, nearestSquared = master, squared
				end
			end
		end
	end
	return nearest
end

--------------------------------------------------------------------------------
-- The flight map
--------------------------------------------------------------------------------

local function TaxiMapID()
	if type(GetTaxiMapID) == "function" then
		local ok, mapID = pcall(GetTaxiMapID)
		if ok and type(mapID) == "number" and mapID > 0 then
			return mapID
		end
	end
	local mapID = C_Map.GetBestMapForUnit("player")
	local info = mapID and C_Map.GetMapInfo(mapID)
	while info and info.mapType and info.mapType > Enum.UIMapType.Continent and (info.parentMapID or 0) > 0 do
		mapID = info.parentMapID
		info = C_Map.GetMapInfo(mapID)
	end
	return mapID
end

-- 0-1 across the map it's drawn on
local function NodePosition(node)
	local position = node.position
	if type(position) == "table" and type(position.x) == "number" and type(position.y) == "number" then
		return position.x, position.y
	end
	if node.slotIndex and type(TaxiNodePosition) == "function" then
		local ok, x, y = pcall(TaxiNodePosition, node.slotIndex)
		if ok and type(x) == "number" and type(y) == "number" then
			return x, y
		end
	end
end

-- For Routes Context
routes.lastFlightMap = nil

--[[
	A client whose flight map is drawn unlike its world map would mark the wrong masters, so places count only
	once the master the player stands at lines up; returns the instance only then, so the continent counts as seen
]]
local function ReadFlightMap(known)
	local hereBeDragons = routes.HereBeDragons()
	local mapID = TaxiMapID()
	if not (hereBeDragons and mapID and C_TaxiMap and type(C_TaxiMap.GetAllTaxiNodes) == "function") then
		return
	end
	local ok, nodes = pcall(C_TaxiMap.GetAllTaxiNodes, mapID)
	if not (ok and type(nodes) == "table") then
		return
	end
	local states = Enum.FlightPathState or {}
	local current, unreachable = states.Current or 0, states.Unreachable or 2
	local places, linedUp = {}, false
	local playerX, playerY, playerInstance = routes.PlayerPosition()
	for _, node in ipairs(nodes) do
		local x, y = NodePosition(node)
		if node.state ~= unreachable and x then
			local worldX, worldY, instance = hereBeDragons:GetWorldCoordinatesFromZone(x, y, mapID)
			if worldX then
				places[#places + 1] = { x = worldX, y = worldY, instance = instance }
				if node.state == current and playerX and instance == playerInstance then
					local dx, dy = worldX - playerX, worldY - playerY
					linedUp = dx * dx + dy * dy <= MATCH_REACH * MATCH_REACH
				end
			end
		end
	end
	local matched = 0
	if linedUp then
		for _, place in ipairs(places) do
			local master = FlightMasterAt(place.x, place.y, place.instance)
			if master and not known[master.npcID] then
				known[master.npcID] = true
				matched = matched + 1
			end
		end
	end
	routes.lastFlightMap = { shown = #places, matched = matched, linedUp = linedUp, mapID = mapID }
	if linedUp and #FlightMasters() > 0 then
		return playerInstance
	end
end

-- Core's EVENTS
function routes:OnTaximapOpened()
	local saved = Saved()
	if not saved then
		return
	end
	local known = {}
	local npcID = TalkingTo()
	if npcID then
		known[npcID] = true
	end
	local instance = ReadFlightMap(known)
	local seen = Seen()
	if instance and seen and not seen[instance] then
		seen[instance] = true
		routes.RequestPlan()
	end
	MarkKnown(known)
end

-- Core's EVENTS; said while talking to the new flight path's master
function routes:OnUiInfoMessage(_, message)
	if ERR_NEWTAXIPATH and message == ERR_NEWTAXIPATH then
		local npcID = TalkingTo()
		if npcID then
			MarkKnown({ [npcID] = true })
		end
	end
end

--------------------------------------------------------------------------------
-- Nodes
--------------------------------------------------------------------------------

local function FlightMasterBlobs(master, start, yield)
	local cached = master.blobs
	if cached and cached.zone == start.zone and cached.city == start.city and cached.instance == start.instance then
		return cached.blobs
	end
	local points = NewPoints()
	AddSpawns(points, master.spawns, master.name, start, yield, true)
	local blobs = Cluster(points, yield)
	master.blobs = { zone = start.zone, city = start.city, instance = start.instance, blobs = blobs }
	return blobs
end

-- flightMaster is the master's name
function routes.AddFlightPathNodes(nodes, start, yield)
	if not routes.Settings().showFlightPaths or not IsTracked(start.instance) then
		return
	end
	local skipped = routes.skipped
	for _, master in ipairs(FlightMasters()) do
		local key = "flight:" .. master.npcID
		if not skipped[key] and not routes.IsFlightMasterKnown(master.npcID) then
			local blobs = FlightMasterBlobs(master, start, yield)
			if #blobs > 0 then
				nodes[#nodes + 1] = {
					key = key,
					kind = "flightPath",
					npcID = master.npcID,
					flightMaster = master.name or "",
					candidates = Candidates(blobs, start, false),
					blobs = blobs,
					ready = true,
				}
			end
		end
		yield()
	end
end

--------------------------------------------------------------------------------
-- Flying
--------------------------------------------------------------------------------

-- By flight master NPC ID, the flight map's name before the comma ("Camp Taurajo, The Barrens")
local placeNames = {}

local function NamePlaces(flights, start)
	local missing = false
	for _, flight in ipairs(flights) do
		missing = missing or placeNames[flight.npcID] == nil
	end
	local hereBeDragons = routes.HereBeDragons()
	if not (missing and hereBeDragons and C_TaxiMap and type(C_TaxiMap.GetTaxiNodesForMap) == "function") then
		return
	end
	local ok, nodes = pcall(C_TaxiMap.GetTaxiNodesForMap, start.zone)
	if not (ok and type(nodes) == "table") then
		return
	end
	for _, node in ipairs(nodes) do
		local x, y = NodePosition(node)
		local worldX, worldY, instance
		-- "zz" marks a retired flight path the game still lists ("zzOLDPowderfuse Port"), never a real name
		if x and type(node.name) == "string" and not node.name:lower():match("^zz") then
			worldX, worldY, instance = hereBeDragons:GetWorldCoordinatesFromZone(x, y, start.zone)
		end
		if worldX and instance == start.instance then
			local nearest, nearestSquared = nil, MATCH_REACH * MATCH_REACH
			for _, flight in ipairs(flights) do
				local dx, dy = flight.x - worldX, flight.y - worldY
				local squared = dx * dx + dy * dy
				if squared <= nearestSquared then
					nearest, nearestSquared = flight, squared
				end
			end
			if nearest then
				placeNames[nearest.npcID] = node.name:match("^([^,]+)") or node.name
			end
		end
	end
end

-- For Routes-Solver.lua. An unknown master can still be flown from, as talking to it discovers it
function routes.KnownFlights(start, yield)
	if start.corpse then
		return nil -- A ghost runs back to the corpse; the plan after it lives again flies
	end
	local flights, anyKnown = {}, false
	for _, master in ipairs(FlightMasters()) do
		local known = routes.IsFlightMasterKnown(master.npcID)
		if known or not routes.skipped["flight:" .. master.npcID] then
			local blob = FlightMasterBlobs(master, start, yield)[1]
			if blob then
				flights[#flights + 1] =
					{ x = blob.x, y = blob.y, npcID = master.npcID, name = master.name or "", known = known }
				anyKnown = anyKnown or known
			end
		end
	end
	if #flights < 2 or not anyKnown then
		return nil
	end
	NamePlaces(flights, start)
	for _, flight in ipairs(flights) do
		flight.place = placeNames[flight.npcID] or flight.name
	end
	return flights
end

-- Ignored "fly:from:to" keys as from to a set of to, so the solver walks those legs
function routes.SkippedFlights()
	local skipped
	for key in pairs(routes.skipped) do
		local from, to = key:match("^fly:(%d+):(%d+)$")
		if from then
			skipped = skipped or {}
			from, to = tonumber(from), tonumber(to)
			skipped[from] = skipped[from] or {}
			skipped[from][to] = true
		end
	end
	return skipped
end

local function FlightStop(from, to, key, start)
	local point = { x = from.x, y = from.y, radius = routes.MIN_STOP_RADIUS, count = 1, names = { from.name } }
	return {
		x = from.x,
		y = from.y,
		instance = start.instance,
		radius = point.radius,
		names = { from.name },
		mapID = start.zone,
		area = false,
		landing = { x = to.x, y = to.y }, -- Where the line on the map picks up again (Routes-Map.lua)
		tasks = {
			{
				key = key,
				kind = "fly",
				npcID = from.npcID,
				flightMaster = from.name,
				destination = to.place,
				candidates = { point },
				choice = 1,
				ready = true,
			},
		},
	}
end

-- A fly waypoint before each stop the plan flies to
function routes.AddFlightStops(stops, start)
	if not start.flights then
		return stops
	end
	local withFlights, previous = {}, start
	for _, stop in ipairs(stops) do
		local from, to = ns.routesSolver.FlightLeg(previous, stop)
		if from then
			local key = "fly:" .. from.npcID .. ":" .. to.npcID
			if not routes.skipped[key] then
				withFlights[#withFlights + 1] = FlightStop(from, to, key, start)
			end
		end
		withFlights[#withFlights + 1] = stop
		previous = stop
	end
	return withFlights
end

function routes.FlightLabel(task)
	return string.format(L["ROUTES_MENU_FLY"], task.destination or "")
end

function routes.FlyingSignature()
	return "fly:" .. tostring(routes.KnownFlightCount())
end

function routes.FlightPathSignature()
	if not routes.Settings().showFlightPaths then
		return "no-flights"
	end
	return table.concat({
		"flights",
		IsTracked() and "tracked" or "untracked",
		tostring(routes.KnownFlightCount()),
		tostring(#FlightMasters()),
	}, ":")
end

function routes.FlightPathLabel(task)
	return string.format(L["ROUTES_MENU_FLIGHT_PATH"], task.flightMaster or "")
end
