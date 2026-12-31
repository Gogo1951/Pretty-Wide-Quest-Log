local _, ns = ...

--[[
	Routes: the Hearthstone as a way to travel, as a flight is (Routes-Flights.lua). While it's in the bags and
	off cooldown, the route may use it once, for the leg it saves the most on, where that's quicker than walking
	or flying (Routes-Solver.lua). The route has a waypoint for it, "Hearth to Orgrimmar", standing in the
	Hearthstone's town, so the arrow and the line on the map run there
]]

local routes = ns.routes

local HEARTHSTONE = ns.HEARTHSTONE_ITEM_ID -- Data/{Game}/Game-IDs-{Game}.lua
local GLOBAL_COOLDOWN = 2 -- Seconds of cooldown that are only the global one, or none
local CITY_ZONES = ns.CITY_ZONE_MAP_IDS or {} -- MIGRATION (remove after 2027-01-30): SpotMap's, for a spot with no map

routes.HEARTHSTONE = HEARTHSTONE
routes.HEARTH_ROW = "hearth" -- The Hearth line's place in the arrow's title rows, where its Hearthstone button goes

--------------------------------------------------------------------------------
-- The Hearthstone's town
--------------------------------------------------------------------------------

--[[
	The game names the bind town (GetBindLocation) but not where it is, so the spot is learned each time the
	character stands in it (char.hearthSpot), and the route can't use the Hearthstone until it has. Only a
	subzone match moves a saved spot: a capital's bind name is the whole city's, and its zone match would follow
	the player around it. Returns { name, x, y, instance, mapID }, or nothing.
	MIGRATION (remove after 2027-01-30): one saved before maps were kept has no mapID (SpotMap)
]]
local function HearthSpot()
	local town = GetBindLocation and GetBindLocation()
	local char = ns.db and ns.db.char
	if type(town) ~= "string" or town == "" or not char then
		return nil
	end
	local saved = char.hearthSpot and char.hearthSpot.name == town
	if GetSubZoneText() == town or (not saved and GetZoneText() == town) then
		local x, y, instance = routes.PlayerPosition()
		if x then
			local mapID = C_Map.GetBestMapForUnit("player")
			char.hearthSpot = { name = town, x = x, y = y, instance = instance, mapID = mapID }
		end
	end
	local spot = char.hearthSpot
	return spot and spot.name == town and spot or nil
end

-- The map the town is on
local function SpotMap(spot)
	if spot.mapID then
		return spot.mapID
	end
	-- MIGRATION (remove after 2027-01-30): a spot saved without its map is a capital by its name, else in the zone under it
	for city in pairs(CITY_ZONES) do
		if routes.CapitalName(city) == spot.name then
			return city
		end
	end
	return routes.ZoneAt(spot.x, spot.y, spot.instance)
end

-- In the bags and off cooldown
local function IsReady()
	local ok, count = pcall(C_Item.GetItemCount, HEARTHSTONE)
	if not (ok and ns.IsReadable(count) and type(count) == "number" and count > 0) then
		return false
	end
	local cooldownOK, started, duration = pcall(C_Container.GetItemCooldown, HEARTHSTONE)
	if not (cooldownOK and ns.IsReadable(started, duration)) then
		return false
	end
	return not (type(duration) == "number" and duration > GLOBAL_COOLDOWN)
end

--------------------------------------------------------------------------------
-- On the route
--------------------------------------------------------------------------------

-- Ignored for the zone it was ignored in, and for that town
local function HearthKey(zone, town)
	return "hearth:" .. tostring(zone) .. ":" .. town
end

--[[
	Where the Hearthstone takes the player, for the route to weigh (start.hearth), as { x, y, name, key }, or
	nil while it can't be used or the player ignored it. Only a town the route goes to, as with flights: in the
	zone, on the player's side of a city's walls, or in a capital the route goes to (start.capitals)
]]
function routes.HearthPoint(start)
	if start.corpse then
		return nil -- A ghost runs back to the corpse first
	end
	local spot = HearthSpot()
	if not (spot and spot.instance == start.instance and IsReady()) then
		return nil
	end
	local key = HearthKey(start.zone, spot.name)
	if routes.skipped[key] then
		return nil
	end
	local mapID = SpotMap(spot)
	local city = mapID and routes.CityOf(mapID)
	local inCapital = city and start.capitals and start.capitals[city]
	if not (inCapital or (mapID and routes.IsInZone(mapID, start.zone) and city == start.city)) then
		return nil
	end
	return { x = spot.x, y = spot.y, name = spot.name, key = key }
end

--[[
	The stops with a Hearth waypoint before the one the route hearths to (ns.routesSolver.HearthLeg), in the
	Hearthstone's town, where the leg after it sets out from. Goes ahead of routes.AddFlightStops, which can
	then fly on from the town
]]
function routes.AddHearthStop(stops, start)
	local index = ns.routesSolver.HearthLeg(start, stops)
	if not index then
		return stops
	end
	local hearth = start.hearth
	local point = { x = hearth.x, y = hearth.y, radius = routes.MIN_STOP_RADIUS, count = 1, names = {} }
	table.insert(stops, index, {
		x = point.x,
		y = point.y,
		instance = start.instance,
		radius = point.radius,
		names = {},
		mapID = start.zone,
		area = false,
		hearth = true, -- Got to from anywhere: no flight goes to it (routes.AddFlightStops)
		tasks = {
			{
				key = hearth.key,
				kind = "hearth",
				destination = hearth.name,
				candidates = { point },
				choice = 1,
				ready = true,
			},
		},
	})
	return stops
end

--[[
	What the Hearthstone adds to the route's signature: its town once its spot is known, whether it's ready, and
	then whether the player is far enough from the town to use it, so the route is planned again as it comes
	off cooldown, is used or set to another town, or the player gets there on their own. Learns the spot too,
	as this is asked with every check for changes
]]
function routes.HearthSignature()
	local spot = HearthSpot()
	if not (spot and IsReady()) then
		return "no-hearth"
	end
	local x, y, instance = routes.PlayerPosition()
	local far = x and instance == spot.instance and ns.routesSolver.IsFarFromHearth({ x = x, y = y }, spot)
	return "hearth:" .. spot.name .. (far and ":far" or ":near")
end
