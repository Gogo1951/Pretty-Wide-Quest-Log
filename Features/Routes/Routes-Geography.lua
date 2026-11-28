local _, ns = ...

--[[
	Routes: where the player is and what the maps say about places. The player's position and zone, a
	ghost's corpse, and whether a map lies within a zone or a dungeon. Positions are in world yards, from
	Questie's copy of HereBeDragons (routes.HereBeDragons)
]]

local routes = ns.routes

local GetHereBeDragons = routes.HereBeDragons

-- The player's world position in yards, and continent, or nothing where the client won't say
function routes.PlayerPosition()
	local hereBeDragons = GetHereBeDragons()
	if hereBeDragons then
		return hereBeDragons:GetPlayerWorldPosition()
	end
end

--[[
	The zone each city on a map of its own is in (ns.CITY_ZONE_MAP_IDS, the flavor's Game-IDs file). The game
	files these cities under the continent, not the zone, so their parents don't say. Only the zone named
	there counts: Thunder Bluff is in Mulgore, not the Barrens, though the Barrens' map reaches over it
]]
local CITY_ZONES = ns.CITY_ZONE_MAP_IDS

--[[
	A map, or the zone a micro map (a cave, a building) sits in. A city counts as the zone it's in
	(CITY_ZONES): the zone's quests and the city's are planned as one (routes.IsInZone), but the route keeps
	to the side of the city's walls the player is on (routes.CityOf, Routes-Blobs.lua's AddSpawns)
]]
local function OutOfMicro(mapID)
	local info = mapID and C_Map.GetMapInfo(mapID)
	while info and info.mapType == Enum.UIMapType.Micro and info.parentMapID and info.parentMapID > 0 do
		mapID = info.parentMapID
		info = C_Map.GetMapInfo(mapID)
	end
	return mapID
end

routes.OutOfMicro = OutOfMicro -- For the markers a zone's map keeps to that zone (Routes-Map.lua)

local function ZoneOf(mapID)
	mapID = OutOfMicro(mapID)
	return mapID and CITY_ZONES[mapID] or mapID
end
routes.ZoneOf = ZoneOf -- The zone a map's pick-ups belong to, a city's its zone's (Routes-Map-Zones.lua)

-- The city a map is, or is inside, its own map, or nothing outside one
local function CityOf(mapID)
	mapID = OutOfMicro(mapID)
	return mapID and CITY_ZONES[mapID] and mapID or nil
end
routes.CityOf = CityOf

-- The city the player is standing in, its own map, or nothing outside one (Routes-Cities.lua)
function routes.PlayerCity()
	return CityOf(C_Map.GetBestMapForUnit("player"))
end

-- The zone the player is in, the one the route covers
function routes.PlayerZone()
	return ZoneOf(C_Map.GetBestMapForUnit("player"))
end

--[[
	Whether a party member is in another zone than the player. Not where the client won't say where either
	one is, as for a member in a dungeon the player isn't in, or keeps secret, as WoW Forever can in combat
]]
function routes.IsUnitOutOfZone(unit)
	local myMap, theirMap = C_Map.GetBestMapForUnit("player"), C_Map.GetBestMapForUnit(unit)
	if not ns.IsReadable(myMap, theirMap) then
		return false
	end
	local mine, theirs = ZoneOf(myMap), ZoneOf(theirMap)
	return mine ~= nil and theirs ~= nil and mine ~= theirs
end

-- The zone a party member is in, or nothing where the client won't say or keeps it secret
function routes.UnitZone(unit)
	local mapID = C_Map.GetBestMapForUnit(unit)
	if not ns.IsReadable(mapID) then
		return nil
	end
	return ZoneOf(mapID)
end

--[[
	A party member's world position in yards, and continent, from where the zone map puts them: nothing
	where the client won't say, as in a dungeon, or keeps it secret, as WoW Forever can in combat
]]
function routes.UnitWorldPosition(unit)
	local hereBeDragons = GetHereBeDragons()
	local mapID = C_Map.GetBestMapForUnit(unit)
	if not (hereBeDragons and ns.IsReadable(mapID) and mapID) then
		return nil
	end
	local position = C_Map.GetPlayerMapPosition(mapID, unit)
	if not position then
		return nil
	end
	local x, y = position:GetXY()
	if not (ns.IsReadable(x, y) and x and y) or (x == 0 and y == 0) then
		return nil
	end
	return hereBeDragons:GetWorldCoordinatesFromZone(x, y, mapID)
end

--[[
	While the player is a ghost, where their corpse lies: world yards, continent, zone and city. Asked of the
	zone the ghost is in first, then each map above it, since the graveyard can be a zone away. Nothing
	where the client won't say, as for a corpse in a dungeon
]]
function routes.CorpsePosition()
	if not UnitIsGhost("player") then
		return nil
	end
	local hereBeDragons = GetHereBeDragons()
	local mapID = C_Map.GetBestMapForUnit("player")
	while hereBeDragons and mapID and mapID > 0 do
		local position = C_DeathInfo.GetCorpseMapPosition(mapID)
		local x, y = position and position.x, position and position.y
		if x and x >= 0 and x <= 1 and y >= 0 and y <= 1 and (x > 0 or y > 0) then
			local worldX, worldY, instance = hereBeDragons:GetWorldCoordinatesFromZone(x, y, mapID)
			if worldX then
				-- The deepest map at the corpse, as a zone and a city
				local info = C_Map.GetMapInfoAtPosition(mapID, x, y)
				local at = info and info.mapID or mapID
				return worldX, worldY, instance, ZoneOf(at), CityOf(at)
			end
		end
		local info = C_Map.GetMapInfo(mapID)
		mapID = info and info.parentMapID
	end
	return nil
end

--[[
	Where the route sets out from: the player, or a ghost's corpse, where they'll be once they've run back
	to it. corpse says which; city is the city it's in, or nothing outside one
]]
function routes.Origin()
	local x, y, instance, zone, city = routes.CorpsePosition()
	if x then
		return x, y, instance, zone, true, city
	end
	x, y, instance = routes.PlayerPosition()
	return x, y, instance, routes.PlayerZone(), false, routes.PlayerCity()
end

-- Whether a map's parents, followed up to a continent, reach the zone: a cave or building inside it
local function IsWithinByParents(mapID, zone)
	local current = mapID
	local info = current and C_Map.GetMapInfo(current)
	while info do
		if current == zone then
			return true
		end
		if info.mapType <= Enum.UIMapType.Continent or not (info.parentMapID and info.parentMapID > 0) then
			return false
		end
		current = info.parentMapID
		info = C_Map.GetMapInfo(current)
	end
	return false
end

--[[
	Zones that play as one, each way round (ns.LINKED_ZONE_MAP_IDS, the flavor's Game-IDs file): Alterac
	Mountains and Hillsbrad Foothills, whose quests run back and forth between them. None where the flavor
	has no such zones
]]
local LINKED_ZONES = ns.LINKED_ZONE_MAP_IDS or {}

--[[
	Whether a map from Questie's database is the zone or inside it: a micro map (a cave, a building), a
	city that's in the zone (CITY_ZONES), or the zone linked to it and what's inside that (LINKED_ZONES).
	Questie draws such a city's NPCs on the zone's map too, so their turn-ins are on the route. Cached by
	zone, as it's asked per spawn
]]
local inZone = {}
local function IsInZone(mapID, zone)
	local cache = inZone[zone]
	if not cache then
		cache = {}
		inZone[zone] = cache
	end
	local found = cache[mapID]
	if found == nil then
		local linked = LINKED_ZONES[zone]
		found = IsWithinByParents(mapID, zone)
			or CITY_ZONES[mapID] == zone
			or (linked ~= nil and IsWithinByParents(mapID, linked))
		cache[mapID] = found
	end
	return found
end
routes.IsInZone = IsInZone

--[[
	Whether a map is a dungeon's or a raid's, or a floor of one: it or a map above it is a dungeon map. The
	game can file a dungeon's map under the zone its entrance is in, so routes.IsInZone alone passes it.
	Cached, as it's asked per spawn
]]
local instanceMaps = {}
local function IsInstanceMap(mapID)
	local found = instanceMaps[mapID]
	if found ~= nil then
		return found
	end
	found = false
	local info = C_Map.GetMapInfo(mapID)
	while info do
		if info.mapType == Enum.UIMapType.Dungeon then
			found = true
			break
		end
		if info.mapType <= Enum.UIMapType.Continent or not (info.parentMapID and info.parentMapID > 0) then
			break
		end
		info = C_Map.GetMapInfo(info.parentMapID)
	end
	instanceMaps[mapID] = found
	return found
end
routes.IsInstanceMap = IsInstanceMap
