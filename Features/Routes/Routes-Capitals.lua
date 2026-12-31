local _, ns = ...

--[[
	Routes: capital steps, with All Quests in Zone. A quest whose objectives are all in the zone, but whose giver or
	turn-in is only in one of the faction's capitals, is a clean trip there and back: Rilli Greasygob, taken
	in the Barrens and turned in at Rilli in Orgrimmar, and the Samophlange Manual she then gives, whose
	pages drop in the Barrens and which goes back to her. The route plans such a step as any other, its
	capital end at the NPC in the city, flown to where that's quicker. Anything that sends the player to
	more than one place is left out: a step with a giver in one capital and a turn-in in another, one with
	nothing in the zone at all, or one in a capital across the sea.

	A quest given in a capital is only a step while the player is there anyway: a quest before it is
	turned in at that same capital (the Manual, after Rilli Greasygob). One that starts a chain in a
	capital, like Zor Lonetree's, would send the player there for its own sake, so it isn't.

	Inside the capital the route keeps to the city's walls, as in any city (Routes-Blobs.lua's AddSpawns),
	with the steps given there for the zone the player came from on it too (routes.IsCapitalErrand). With
	nothing left to do there, one waypoint leads back to that zone (routes.WayBack)
]]

local routes = ns.routes

local CITY_ZONES = ns.CITY_ZONE_MAP_IDS or {}

--------------------------------------------------------------------------------
-- Which quests are capital steps
--------------------------------------------------------------------------------

-- The continent a map is on (its HereBeDragons instance), cached once HereBeDragons answers
local continentOf = {}

local function Continent(mapID)
	local found = continentOf[mapID]
	if found ~= nil then
		return found or nil
	end
	local hereBeDragons = routes.HereBeDragons()
	if not hereBeDragons then
		return nil
	end
	local _, _, instance = hereBeDragons:GetWorldCoordinatesFromZone(0.5, 0.5, mapID)
	continentOf[mapID] = instance or false
	return instance
end

-- A capital of another zone than this one, on the zone's continent: a map ID, or nil
local function OtherCapital(mapID, zone)
	local city = mapID and routes.CityOf(mapID)
	if city and CITY_ZONES[city] ~= zone and Continent(city) ~= nil and Continent(city) == Continent(zone) then
		return city
	end
	return nil
end

--[[
	Where the NPCs and objects of a quest's startedBy or finishedBy ({ NPC IDs, object IDs }) stand: "here"
	when any is in the zone, the capital's map ID when every one is in that one capital, and nil anywhere
	else, a second capital included
]]
local function PlaceOf(QuestieDB, part, zone)
	local ZoneDB = ns.ImportQuestieModule("ZoneDB")
	if type(part) ~= "table" or not (ZoneDB and ZoneDB.GetUiMapIdByAreaId) then
		return nil
	end
	local capital, elsewhere = nil, false
	for index, query in pairs({ [1] = QuestieDB.QueryNPCSingle, [2] = QuestieDB.QueryObjectSingle }) do
		local ids = part[index]
		if type(query) == "function" and type(ids) == "table" then
			for _, id in ipairs(ids) do
				local ok, spawns = pcall(query, id, "spawns")
				for areaID, list in pairs(ok and type(spawns) == "table" and spawns or {}) do
					if type(list) == "table" and #list > 0 then
						local mapID = ZoneDB:GetUiMapIdByAreaId(areaID)
						if mapID and routes.IsInZone(mapID, zone) then
							return "here"
						end
						local city = OtherCapital(mapID, zone)
						if city and (capital == nil or capital == city) then
							capital = city
						else
							elsewhere = true
						end
					end
				end
			end
		end
	end
	return not elsewhere and capital or nil
end

local function QueryQuest(QuestieDB, questID, field)
	local ok, value = pcall(QuestieDB.QueryQuestSingle, questID, field)
	return ok and value or nil
end

-- Whether a quest before this one is turned in at the capital: the player is there anyway
local function FollowsInto(QuestieDB, questID, capital, zone)
	local before = {}
	local single = QueryQuest(QuestieDB, questID, "preQuestSingle")
	for _, id in ipairs(type(single) == "table" and single or {}) do
		before[#before + 1] = id
	end
	local group = QueryQuest(QuestieDB, questID, "preQuestGroup")
	for _, id in ipairs(type(group) == "table" and group or {}) do
		before[#before + 1] = math.abs(id)
	end
	for _, id in ipairs(before) do
		if PlaceOf(QuestieDB, QueryQuest(QuestieDB, id, "finishedBy"), zone) == capital then
			return true
		end
	end
	return false
end

--[[
	The capital a quest is a clean step to from the zone, its map ID, or nil: objectives all in the zone,
	giver and turn-in each in the zone or that one capital, and a giver there only after a quest turned in
	there. Questie's data doesn't move, so it's worked out once a quest and zone
]]
local stepCache = {}

local function CapitalOfStep(QuestieDB, questID, zone, yield)
	local byZone = stepCache[zone]
	if not byZone then
		-- A new zone: older answers go. Two are kept: in a capital, its own and the one the player came from
		if routes.CountEntries(stepCache) >= 2 then
			wipe(stepCache)
		end
		byZone = {}
		stepCache[zone] = byZone
	end
	local cached = byZone[questID]
	if cached ~= nil then
		return cached or nil
	end
	local helpers = routes.pickUpHelpers
	local capital = false
	if not helpers.IsElsewhere(QuestieDB, questID, zone, yield, true) then
		local startedBy = QueryQuest(QuestieDB, questID, "startedBy")
		local giver = PlaceOf(QuestieDB, startedBy, zone)
		local turnIn = PlaceOf(QuestieDB, QueryQuest(QuestieDB, questID, "finishedBy"), zone)
		local away = giver ~= "here" and giver or turnIn ~= "here" and turnIn or nil
		local clean = giver ~= nil
			and turnIn ~= nil
			and away ~= nil
			and (giver == "here" or giver == away)
			and (turnIn == "here" or turnIn == away)
		-- Something to do in the zone: a giver or turn-in here, or an objective
		if clean and giver ~= "here" and turnIn ~= "here" then
			clean = helpers.HasObjectives(QuestieDB, questID)
		end
		if clean and giver ~= "here" then
			clean = FollowsInto(QuestieDB, questID, away, zone)
		end
		capital = clean and away or false
	end
	byZone[questID] = capital
	return capital or nil
end

-- Whether a quest is a capital step from the zone, with All Quests in Zone (the pick-up rules' Handling, chains)
function routes.IsCapitalStep(QuestieDB, questID, zone, yield)
	return routes.PlansZone() and CapitalOfStep(QuestieDB, questID, zone, yield) ~= nil
end

--[[
	The zone of the last plan made outside a city's walls, the one a player in a capital came from, whose
	steps given there go on the route and which the route leads back to; the capitals that plan went to; and
	the ones the player has been in since. Saved for the character (char.routesTrip, { zone, capitals, reached }),
	so a reload in the capital keeps the trip
]]
local function Trip()
	return ns.db and ns.db.char.routesTrip
end

-- Walking to a capital the trip goes to crosses the zone around it, which is no new trip until the capital is reached
local function IsOnTheWay(trip, zone)
	local reached = trip.reached or {}
	for capital in pairs(trip.capitals or {}) do
		if CITY_ZONES[capital] == zone and not reached[capital] then
			return true
		end
	end
	return false
end

function routes.NoteTripZone(start)
	local trip = Trip()
	if not trip then
		return
	end
	if start.city then
		if trip.capitals and trip.capitals[start.city] then
			trip.reached = trip.reached or {}
			trip.reached[start.city] = true
		end
	elseif trip.zone == start.zone then
		trip.reached = nil
	elseif not IsOnTheWay(trip, start.zone) then
		trip.zone, trip.capitals, trip.reached = start.zone, nil, nil
	end
end

-- For the way back, and Routes Context (Diagnostics/Manifests.lua)
function routes.TripZone()
	local trip = Trip()
	return trip and trip.zone
end

--[[
	Whether a quest given here in a capital is a step for the zone the player came from: taken now, as the
	route won't be back. Not for the capital's own zone
]]
function routes.IsCapitalErrand(QuestieDB, questID, start, yield)
	local tripZone = routes.TripZone()
	if not (routes.PlansZone() and start.city and tripZone and tripZone ~= start.zone) then
		return false
	end
	return CapitalOfStep(QuestieDB, questID, tripZone, yield) == start.city
end

--------------------------------------------------------------------------------
-- Where in the capital
--------------------------------------------------------------------------------

--[[
	The capital's spawns of a startedBy or finishedBy as blobs, each with its capital (blob.capital), for a
	plan made outside a city's walls. Empty inside one, as the route keeps to its walls
]]
local function CapitalBlobs(QuestieDB, part, capital, start, yield)
	local points = routes.NewPoints()
	if start.city or start.otherSide or type(part) ~= "table" then
		return routes.Cluster(points, yield)
	end
	for index, query in pairs({ [1] = QuestieDB.QueryNPCSingle, [2] = QuestieDB.QueryObjectSingle }) do
		local ids = part[index]
		if type(query) == "function" and type(ids) == "table" then
			for _, id in ipairs(ids) do
				local okSpawns, spawns = pcall(query, id, "spawns")
				local okName, name = pcall(query, id, "name")
				if okSpawns then
					routes.ForEachSpawn(spawns, yield, function(mapID)
						return routes.CityOf(mapID) == capital
					end, function(x, y, instance)
						if instance == start.instance then
							routes.AddPoint(points, x, y, okName and name or nil)
						end
					end)
				end
			end
		end
	end
	local blobs = routes.Cluster(points, yield)
	for _, blob in ipairs(blobs) do
		blob.capital = capital
	end
	return blobs
end

-- Where a capital step is turned in, in its capital: empty for any other quest
function routes.CapitalTurnInBlobs(QuestieDB, questID, start, yield)
	local capital = routes.PlansZone() and CapitalOfStep(QuestieDB, questID, start.zone, yield)
	if not capital then
		return {}
	end
	return CapitalBlobs(QuestieDB, QueryQuest(QuestieDB, questID, "finishedBy"), capital, start, yield)
end

-- Where a capital step is taken, in its capital: empty for any other quest
function routes.CapitalStarterBlobs(QuestieDB, questID, start, yield)
	local capital = routes.PlansZone() and CapitalOfStep(QuestieDB, questID, start.zone, yield)
	if not capital then
		return {}
	end
	return CapitalBlobs(QuestieDB, QueryQuest(QuestieDB, questID, "startedBy"), capital, start, yield)
end

--[[
	The capitals the nodes go to (start.capitals, a set of map IDs), so their flight masters are flown to
	(Routes-Flights.lua's KnownFlights), and kept with the trip (NoteTripZone)
]]
function routes.NoteCapitals(nodes, start)
	for _, node in ipairs(nodes) do
		for _, blob in ipairs(node.blobs or {}) do
			if blob.capital then
				start.capitals = start.capitals or {}
				start.capitals[blob.capital] = true
			end
		end
	end
	local trip = Trip()
	if trip and not start.city and not start.otherSide and trip.zone == start.zone then
		trip.capitals = start.capitals
	end
end

--[[
	Where a flight master stands in one of the capitals the route goes to (start.capitals), as { x, y }, and
	that capital; nil where it's in none of them
]]
function routes.CapitalFlightSpot(spawns, start, yield)
	local spot, capital
	routes.ForEachSpawn(spawns, yield, function(mapID)
		local city = routes.CityOf(mapID)
		capital = city and start.capitals[city] and city or nil
		return capital ~= nil
	end, function(x, y, instance)
		if not spot and instance == start.instance then
			spot = { x = x, y = y, capital = capital }
		end
	end)
	if spot then
		return spot, spot.capital
	end
	return nil
end

-- What the flight map calls a capital's flight path: the city's own name ("Orgrimmar")
function routes.CapitalName(capital)
	local info = C_Map.GetMapInfo(capital)
	return info and info.name or nil
end

--------------------------------------------------------------------------------
-- The way back
--------------------------------------------------------------------------------

--[[
	One waypoint back to the zone the player came from (routes.TripZone), for a plan in a capital with nothing
	left to do there: at the capital's flight master, flying to the flight path nearest the next work in that
	zone, or at the capital's gate with no flight path known there. Nothing while that zone has no work, for the
	capital's own zone, without All Quests in Zone, which plans the trips, or once the player ignored it. previous is
	the zone's last Snapshot, and the new one is returned after the waypoint, so a replan starts from it
]]
function routes.WayBack(start, yield, previous)
	local city, zone = start.city, routes.TripZone()
	if not (routes.PlansZone() and city and zone and zone ~= start.zone) or start.corpse then
		return nil
	end
	-- One key however it leads back, so an ignored one stays ignored when the next work moves
	local key = "back:" .. city .. ":" .. zone
	if routes.skipped[key] then
		return nil
	end
	local mapOnly = routes.mapOnlyPickUps -- The capital's, which planning the zone replaces
	local nodes, trip = routes.BuildNodes(yield, false, zone)
	local order = {}
	if nodes and #nodes > 0 then
		trip.capitals = { [city] = true }
		trip.flights = routes.KnownFlights(trip, yield)
		order = routes.SolveForFocus(trip, nodes, yield, previous)
	end
	routes.mapOnlyPickUps = mapOnly
	local nextWork
	for _, node in ipairs(order) do
		if not node.hidden then
			nextWork = routes.TaskPoint(node)
			break
		end
	end
	if not nextWork then
		return nil
	end
	local stop = routes.FlightBackStop(city, trip, nextWork, key, start, yield)
		or routes.GateBackStop(city, zone, nextWork, key, start)
	if stop then
		stop.wayBack = true -- The capital itself is done (Routes-Planner.lua)
	end
	return stop, ns.routesSolver.Snapshot(order)
end
