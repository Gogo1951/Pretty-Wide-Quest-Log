local _, ns = ...

--[[
	Routes: flight paths the player hasn't discovered, as objectives on the route, with Undiscovered
	Flight Paths (showFlightPaths) on. Every flight master of the player's faction in the zone whose flight path
	the character doesn't have is a node of kind "flightPath", at the flight master, as a turn-in is at its
	NPC.

	Which flight paths a character has is kept for the character (ns.db.char.routesFlightMasters, by the
	flight master's NPC ID): no call says it away from a flight master. Opening a flight map marks the
	flight master the player is talking to, and every other flight path the map shows as known, each
	matched to the Questie flight master standing within MATCH_REACH of where the map puts it. The map's
	places are only trusted once the flight master the player stands at lines up with the player: a client
	whose flight map is drawn differently from its world map marks only that one. "New flight path
	discovered" marks the flight master the player is talking to as well.

	A character that had flight paths before this was tracked would be sent to every flight master, so on
	each continent no flight path is put on the route until a flight map there has been read: one Questie
	could match and that lined up (routesFlightMapSeen, by HereBeDragons instance). A flight map shows only
	its own continent's flight paths. A character at NEW_CHARACTER_LEVEL or below when first seen is taken
	to have none anywhere (routesFlightMapSeen.all), so a new one is sent to its first flight master
	straight away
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
--[[
	Flight masters that are no flight path to discover: the druids' own to Moonglade, Bunthen Plainswind in
	Thunder Bluff and Silva Fil'naveth in Rut'theran Village
]]
local NOT_FLIGHT_PATHS = ns.NOT_FLIGHT_PATH_NPC_IDS

local function NoYield() end

--------------------------------------------------------------------------------
-- What the character knows
--------------------------------------------------------------------------------

local function Saved()
	return ns.db and ns.db.char
end

-- Whether the character has the flight master's flight path, as far as has been seen
function routes.IsFlightMasterKnown(npcID)
	local saved = Saved()
	return saved ~= nil and type(saved.routesFlightMasters) == "table" and saved.routesFlightMasters[npcID] == true
end

-- The continents whose flight map the character has read, by HereBeDragons instance, and all for a new character
local function Seen()
	local saved = Saved()
	return saved and type(saved.routesFlightMapSeen) == "table" and saved.routesFlightMapSeen or nil
end

--[[
	Whether the character's flight paths are tracked on a continent: its flight map read, or a new
	character. With no instance given, the one the player is on
]]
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

-- How many flight masters the character is known to have, for the signature and Routes Context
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

--[[
	The flight masters of the player's faction, each { npcID, name, spawns }, from Questie's townsfolk list,
	which it builds before it starts. Worked out once for the player's faction and again when it changes, as a
	Pandaren's does on Mists; nothing is kept while Questie has no list yet, so the next plan asks again
]]
local flightMasters
local flightMastersFaction

local function FlightMasters()
	local faction = UnitFactionGroup("player")
	if flightMasters and faction ~= flightMastersFaction then
		flightMasters = nil
	end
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
	flightMasters, flightMastersFaction = list, faction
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

-- Where the flight map puts a flight path, 0-1 across the map it's drawn on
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

--[[
	What the last flight map said, for Routes Context: how many flight paths it showed as known, how many
	of them were matched to a flight master, and whether its places lined up with the world's
]]
routes.lastFlightMap = nil

--[[
	The flight paths a flight map shows as known (Current or Reachable), each matched to its flight master
	where the map's places line up: the one the player stands at must fall within MATCH_REACH of them, as a
	client whose flight map is drawn unlike its world map would mark the wrong masters.
	Returns the continent's instance when the map was read, lined up and Questie had flight masters to
	match, so it can count as seen; nothing when it couldn't be read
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

--------------------------------------------------------------------------------
-- How long flights take
--------------------------------------------------------------------------------

--[[
	Each flight the player takes is timed, from take-off to landing, and kept for every character
	(ns.db.global.routesFlownSeconds, by the flight master flown from, then the one landed at), so the route
	weighs a flight by how long it really takes rather than by its length (Routes-Solver.lua). The flight
	master flown from is the one whose flight map was open within TAKE_OFF_WINDOW of take-off, the one landed
	at the one standing within MATCH_REACH of where the player lands. A flight shorter than MIN_FLOWN or
	longer than MAX_FLOWN is no flight to keep: a dismount, or a landing missed while the route was off
]]
local TAKE_OFF_WINDOW = 120
local MIN_FLOWN = 5
local MAX_FLOWN = 3600

local flightMapAt, flightMapNpcID -- When a flight map last opened, and at whose flight master
local takeOffAt, takeOffNpcID -- The flight under way, while timed

local function FlownSeconds()
	local saved = ns.db and ns.db.global
	return saved and type(saved.routesFlownSeconds) == "table" and saved.routesFlownSeconds or nil
end

-- The seconds each flight from the flight master has taken, by the one landed at, or nil with none timed
function routes.FlownFrom(npcID)
	local flown = FlownSeconds()
	local from = flown and flown[npcID]
	return type(from) == "table" and from or nil
end

-- Taking off or landing, from the planner's watch on the flight path (Routes-Planner.lua)
function routes.NoteTaxi(onTaxi)
	local now = GetTime()
	if onTaxi then
		local fresh = flightMapAt and now - flightMapAt <= TAKE_OFF_WINDOW
		takeOffAt, takeOffNpcID = fresh and now or nil, fresh and flightMapNpcID or nil
		flightMapAt, flightMapNpcID = nil, nil
		return
	end
	local from, seconds = takeOffNpcID, takeOffAt and now - takeOffAt
	takeOffAt, takeOffNpcID = nil, nil
	if not (from and seconds and seconds >= MIN_FLOWN and seconds <= MAX_FLOWN) then
		return
	end
	local x, y, instance = routes.PlayerPosition()
	local landed = x and FlightMasterAt(x, y, instance)
	local flown = FlownSeconds()
	if not (landed and landed.npcID ~= from and flown) then
		return
	end
	if type(flown[from]) ~= "table" then
		flown[from] = {}
	end
	flown[from][landed.npcID] = math.floor(seconds + 0.5)
end

-- For Routes Context: the flight master whose flight map last opened and when, and the flight being timed
function routes.FlightTimingState()
	return flightMapNpcID, flightMapAt, takeOffNpcID, takeOffAt
end

-- Core's EVENTS: a flight map opened, at a flight master
function routes:OnTaximapOpened()
	local talkingTo = TalkingTo()
	flightMapAt, flightMapNpcID = talkingTo and GetTime() or nil, talkingTo
	local saved = Saved()
	if not saved then
		return
	end
	local known = {}
	local npcID = talkingTo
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

-- Core's EVENTS: "New flight path discovered!", said while talking to its flight master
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

--[[
	Adds a "flightPath" node to nodes for every flight master of the player's faction in the zone whose
	flight path the character doesn't have, and the player hasn't ignored. Each is
	{ key, kind, npcID, flightMaster, candidates, blobs, ready }, flightMaster its name
]]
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

--[[
	What the flight map calls each flight path, by flight master NPC ID ("Camp Taurajo"), kept once found:
	C_TaxiMap.GetTaxiNodesForMap names the zone's flight paths anywhere, and each is matched to the flight
	master standing within MATCH_REACH of where it puts it. The part before a comma, as the flight map adds
	the zone ("Camp Taurajo, The Barrens")
]]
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
		if x and type(node.name) == "string" and not node.name:match("^[zZ][zZ]") then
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

--[[
	The flight masters of the player's faction in the zone, each { x, y, npcID, name, place, known, flown }, for the
	route to fly from (Routes-Solver.lua), or nil where there aren't two or none is known. known: the
	character has its flight path, so the route can fly to it too. One not known can still be flown from, as
	talking to it discovers it, but not one whose flight path the player ignored. place is what the flight
	map calls the flight path, or the flight master's name where it can't be found. A known one in a capital
	the route goes to (start.capitals, Routes-Capitals.lua) counts too, its place the city's name
]]
function routes.KnownFlights(start, yield)
	if start.corpse then
		return nil -- A ghost runs back to the corpse; the plan after it lives again flies
	end
	local flights, anyKnown = {}, false
	for _, master in ipairs(FlightMasters()) do
		local known = routes.IsFlightMasterKnown(master.npcID)
		if known or not routes.skipped["flight:" .. master.npcID] then
			local blob = FlightMasterBlobs(master, start, yield)[1]
			local capital -- One in a capital the route goes to, known only (Routes-Capitals.lua)
			if not blob and known and start.capitals then
				blob, capital = routes.CapitalFlightSpot(master.spawns, start, yield)
			end
			if blob then
				flights[#flights + 1] = {
					x = blob.x,
					y = blob.y,
					npcID = master.npcID,
					name = master.name or "",
					known = known,
					capital = capital,
					flown = routes.FlownFrom(master.npcID), -- Seconds timed to the ones landed at, or nil
				}
				anyKnown = anyKnown or known
			end
		end
	end
	if #flights < 2 or not anyKnown then
		return nil
	end
	NamePlaces(flights, start)
	for _, flight in ipairs(flights) do
		flight.place = flight.capital and routes.CapitalName(flight.capital) or placeNames[flight.npcID] or flight.name
	end
	return flights
end

--[[
	The fly waypoints the player ignored (routes.AddFlightStops' "fly:from:to" keys), as flight master NPC
	ID to a set of the ones to fly to, for the solver to walk those legs instead; nil with none
]]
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

--[[
	The stops with a fly waypoint before each one the plan flies to (ns.routesSolver.FlightLeg): at the
	flight master to fly from, the leg after it drawn from the one it lands at. Not one the player ignored,
	nor one to the Hearth waypoint, which the Hearthstone takes them to (Routes-Hearth.lua)
]]
function routes.AddFlightStops(stops, start)
	if not start.flights then
		return stops
	end
	local withFlights, previous = {}, start
	for _, stop in ipairs(stops) do
		local from, to
		if not stop.hearth then
			from, to = ns.routesSolver.FlightLeg(previous, stop)
		end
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

--[[
	The waypoint the player was flown to: its tasks' keys, each to its place (routes.BlobKey), from landing
	where the route's first flight goes until the route sends them somewhere else or they take off again. The
	plan made on landing starts fresh, so it can order the route another way and fly straight on; the player
	came here for this waypoint, so it goes first instead of a second flight (KeepLandedFor)
]]
local landedFor

function routes.ForgetLandedFor()
	landedFor = nil
end

-- Landed: routes.stops is still the route from before the flight, as nothing plans in the air
function routes.NoteLandedFor()
	landedFor = nil
	local x, y, instance = routes.PlayerPosition()
	if not x then
		return
	end
	for index, stop in ipairs(routes.stops or {}) do
		local landing, after = stop.landing, routes.stops[index + 1]
		if landing then
			local dx, dy = landing.x - x, landing.y - y
			if after and stop.instance == instance and dx * dx + dy * dy <= MATCH_REACH * MATCH_REACH then
				landedFor = {}
				for _, task in ipairs(after.tasks) do
					local point = task.key and routes.IsTaskLeft(task) and routes.TaskPoint(task)
					if point then
						landedFor[task.key] = routes.BlobKey(point)
					end
				end
			end
			return -- Only the first flight: a later one isn't the one the route sent the player on
		end
	end
end

-- The place a node was planned at (a routes.BlobKey), from its candidates, else its blobs; nil when it's in neither
local function PlannedCandidate(node, place)
	for _, list in ipairs({ node.candidates, node.blobs or {} }) do
		for _, point in ipairs(list) do
			if routes.BlobKey(point) == place then
				return point
			end
		end
	end
end

--[[
	The solved route, or, where it would set out on a flight or hearth before the waypoint the player was just flown to
	(landedFor), the route solved again with that waypoint first, at the place it was planned. Whatever goes
	first anyway (a camp the player is in, a timed or escort quest) still does (routes.KeepFirstNodes)
]]
function routes.KeepLandedFor(start, engaged, solved, yield)
	if not landedFor then
		return solved
	end
	local first
	local points = {}
	for _, node in ipairs(solved) do
		if not node.hidden then
			first = first or node
			points[#points + 1] = routes.TaskPoint(node)
		end
	end
	local Solver = ns.routesSolver
	local flies = first and (Solver.FlightLeg(start, points[1]) or Solver.HearthLeg(start, points) == 1) -- To another camp of the same objective too
	if first and not flies and landedFor[first.key] then
		return solved
	end
	local keep = flies and routes.KeepFirstNodes(solved, start, engaged, landedFor)
	if not keep then
		landedFor = nil -- Done, or the route goes on from here on foot
		return solved
	end
	local snapshot = Solver.Snapshot(solved)
	for _, node in ipairs(keep) do
		local point = PlannedCandidate(node, landedFor[node.key])
		if point then
			point.penalty = 0
			node.candidates = { point }
		end
	end
	routes.PutFirst(solved, keep)
	return (Solver.Solve(start, solved, yield, snapshot))
end

--[[
	The fly waypoint back from a capital (routes.WayBack): from its flight master, whose flight path talking to
	it discovers, to the known one of the trip's zone, or of a city in it, nearest a place there. Nothing with
	none known there
]]
function routes.FlightBackStop(city, trip, place, key, start, yield)
	local inCity = { instance = trip.instance, capitals = { [city] = true } }
	local inZone = { instance = trip.instance, capitals = {} }
	for other, zone in pairs(ns.CITY_ZONE_MAP_IDS or {}) do
		inZone.capitals[other] = zone == trip.zone or nil
	end
	local from, to, toSquared
	for _, master in ipairs(FlightMasters()) do
		local known = routes.IsFlightMasterKnown(master.npcID)
		local spot = not from
			and (known or not routes.skipped["flight:" .. master.npcID])
			and routes.CapitalFlightSpot(master.spawns, inCity, yield)
		if spot then
			from = { x = spot.x, y = spot.y, npcID = master.npcID, name = master.name or "" }
		elseif known then
			local blob, capital = FlightMasterBlobs(master, trip, yield)[1], nil
			if not blob then
				blob, capital = routes.CapitalFlightSpot(master.spawns, inZone, yield)
			end
			if blob then
				local dx, dy = blob.x - place.x, blob.y - place.y
				local squared = dx * dx + dy * dy
				if not toSquared or squared < toSquared then
					to = { x = blob.x, y = blob.y, npcID = master.npcID, name = master.name or "", capital = capital }
					toSquared = squared
				end
			end
		end
	end
	if not (from and to) then
		return nil
	end
	NamePlaces({ to }, trip)
	to.place = to.capital and routes.CapitalName(to.capital) or placeNames[to.npcID] or to.name
	return FlightStop(from, to, key, start)
end

-- What a fly waypoint is called on the Quest Arrow's menu and in chat: "Flight to Camp Taurajo"
function routes.FlightLabel(task)
	return string.format(L["ROUTES_MENU_FLY"], task.destination or "")
end

-- What flying adds to the route's signature: how many flight paths the character has
function routes.FlyingSignature()
	return "fly:" .. tostring(routes.KnownFlightCount())
end

--[[
	What flight paths add to the route's signature: the setting, whether they're tracked yet on this
	continent, how many the character has, and how many flight masters Questie lists, so the route is
	planned again as any changes
]]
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

-- What a flight path is called on the Quest Arrow's menu and in chat: "Devrak Flight Path"
function routes.FlightPathLabel(task)
	return string.format(L["ROUTES_MENU_FLIGHT_PATH"], task.flightMaster or "")
end
