local _, ns = ...

--[[
	Routes: caves. A spot in a cave is reached through its entrance, not over the hill it's under, so the route
	walks there by way of the entrance (Routes-Solver.lua), with a waypoint at it going in and another coming
	out (routes.AddCaveStops). The entrances and the outline of each cave's rooms are the flavor's data
	(Data/{Game}/Caves-{Game}.lua); a game with none routes straight to every spot, as in the open.

	A cave is { id, entrances = { { x, y, facing }, ... }, parts }, in HereBeDragons' world yards, the same table
	everywhere, so two places in one cave compare equal. Questie's spawns have no height, so one on the hill
	right over a cave can't be told from one inside it. A right-click on either of a cave's waypoints is the way
	out of that: it takes the cave for open ground until the zone is reset (routes.IsCaveIgnored)
]]

local routes = ns.routes
local L = ns.L

local CAVES = ns.CAVES or {}
local CAVE_ROOMS = ns.CAVE_ROOMS or {}

local CELL = 256 -- Yards across a square of the grid the caves are looked up by
local ROOM_SLACK = 5 -- Yards outside a room's outline that still count as in it, as Leatrix Maps has it
local AT_ENTRANCE = 15 -- Yards from an entrance that count as at it: its place on the map is only good to about 5
local INWARD_REACH = 80 -- Yards from an entrance its nearest rooms are looked for in, for the way its marker points

--------------------------------------------------------------------------------
-- Where the caves are
--------------------------------------------------------------------------------

--[[
	Each layout's rooms, read once from its string: { left, bottom, right, top }, with reach the yards from the
	layout's middle to the furthest corner of any of them
]]
local layouts = {}

local function Layout(layoutID)
	local rooms = layouts[layoutID]
	if rooms then
		return rooms
	end
	rooms = { reach = 0 }
	for left, bottom, right, top in (CAVE_ROOMS[layoutID] or ""):gmatch("([-%d.]+), ([-%d.]+), ([-%d.]+), ([-%d.]+)") do
		left, bottom, right, top = tonumber(left), tonumber(bottom), tonumber(right), tonumber(top)
		rooms[#rooms + 1] = { left = left, bottom = bottom, right = right, top = top }
		local x, y = math.max(math.abs(left), math.abs(right)), math.max(math.abs(bottom), math.abs(top))
		rooms.reach = math.max(rooms.reach, math.sqrt(x * x + y * y))
	end
	layouts[layoutID] = rooms
	return rooms
end

--[[
	How far HereBeDragons' world is from the game's on a map: it moves the parts of Outland's instance that lie on
	the old continents onto them. Nothing where either can't say
]]
local function WorldOffset(hereBeDragons, mapID)
	local x, y, instance = hereBeDragons:GetWorldCoordinatesFromZone(0.5, 0.5, mapID)
	local _, position = C_Map.GetWorldPosFromMapPos(mapID, CreateVector2D(0.5, 0.5))
	if not (x and position) then
		return nil
	end
	local north, west = position:GetXY()
	return x - west, y - north, instance
end

-- The way in from an entrance, counterclockwise from north as a marker turns: to the middle of the rooms near it, else of them all
local function Inward(entrance, parts)
	local nearX, nearY, near, allX, allY, all = 0, 0, 0, 0, 0, 0
	for _, part in ipairs(parts) do
		for _, room in ipairs(part.rooms) do
			local across, up = (room.left + room.right) / 2, (room.bottom + room.top) / 2
			local x = part.x + part.sin * across + part.cos * up
			local y = part.y + part.cos * across - part.sin * up
			local dx, dy = x - entrance.x, y - entrance.y
			allX, allY, all = allX + dx, allY + dy, all + 1
			if dx * dx + dy * dy <= INWARD_REACH * INWARD_REACH then
				nearX, nearY, near = nearX + dx, nearY + dy, near + 1
			end
		end
	end
	if near > 0 then
		return math.atan2(nearX, nearY)
	end
	return all > 0 and math.atan2(allX, allY) or 0
end

--[[
	The caves, read once HereBeDragons answers: caves by ID, and a grid of their parts by instance, then square,
	each { cave, x, y, cos, sin, rooms }
]]
local grid

local function Cell(x, y)
	return math.floor(x / CELL) * 65536 + math.floor(y / CELL)
end

local function AddPart(cave, part, instance)
	grid[instance] = grid[instance] or {}
	local squares = grid[instance]
	local reach = part.rooms.reach + ROOM_SLACK
	for cellX = math.floor((part.x - reach) / CELL), math.floor((part.x + reach) / CELL) do
		for cellY = math.floor((part.y - reach) / CELL), math.floor((part.y + reach) / CELL) do
			local key = cellX * 65536 + cellY
			squares[key] = squares[key] or {}
			table.insert(squares[key], part)
		end
	end
	cave.parts[#cave.parts + 1] = part
end

local function Load()
	local hereBeDragons = routes.HereBeDragons()
	if grid or not hereBeDragons then
		return grid
	end
	grid = {}
	for id, row in pairs(CAVES) do
		local offsetX, offsetY, instance = WorldOffset(hereBeDragons, row.map)
		local cave = { id = id, entrances = {}, parts = {} }
		if offsetX then
			for _, entrance in ipairs(row.entrances) do
				local x, y, entranceInstance =
					hereBeDragons:GetWorldCoordinatesFromZone(entrance[2] / 100, entrance[3] / 100, entrance[1])
				if x and entranceInstance == instance then
					cave.entrances[#cave.entrances + 1] = { x = x, y = y, index = #cave.entrances + 1 }
				end
			end
		end
		if #cave.entrances > 0 then
			for _, part in ipairs(row.parts) do
				AddPart(cave, {
					cave = cave,
					x = part[3] + offsetX,
					y = part[2] + offsetY,
					cos = math.cos(part[4]),
					sin = math.sin(part[4]),
					rooms = Layout(part[1]),
				}, instance)
			end
			for _, entrance in ipairs(cave.entrances) do
				entrance.facing = Inward(entrance, cave.parts)
			end
		end
	end
	return grid
end

--[[
	The cave a place is in, or nothing in the open. Where one cave runs over another, the one with the smaller
	room there, as Leatrix Maps picks. slack: yards outside a room that still count, ROOM_SLACK without it
]]
function routes.CaveAt(x, y, instance, slack)
	local squares = Load() and grid[instance]
	local parts = squares and x and squares[Cell(x, y)]
	if not parts then
		return nil
	end
	slack = slack or ROOM_SLACK
	local best, bestScore
	for _, part in ipairs(parts) do
		local north, west = y - part.y, x - part.x
		local across = part.cos * north + part.sin * west
		local up = part.cos * west - part.sin * north
		for _, room in ipairs(part.rooms) do
			local away = math.max(room.left - across, across - room.right, room.bottom - up, up - room.top, 0)
			if away <= slack then
				local score = away + (room.right - room.left) * (room.top - room.bottom) / 1000000
				if not bestScore or score < bestScore then
					best, bestScore = part.cave, score
				end
			end
		end
	end
	return best
end

--------------------------------------------------------------------------------
-- The cave the player is in
--------------------------------------------------------------------------------

-- Two keys an entrance, as one route can have a waypoint going in and another coming out of the same one
local function CaveKey(cave, entrance, entering)
	return "cave:" .. cave.id .. (entering and ":in:" or ":out:") .. entrance.index
end

-- Whether the player ignored any of the cave's waypoints, which takes it for open ground
function routes.IsCaveIgnored(cave)
	for _, entrance in ipairs(cave.entrances) do
		if routes.skipped[CaveKey(cave, entrance, true)] or routes.skipped[CaveKey(cave, entrance, false)] then
			return true
		end
	end
	return false
end

-- The caves the player ignored, as a set, for the solver; nil with none
function routes.SkippedCaves()
	local skipped
	for key in pairs(routes.skipped) do
		local id = tonumber(key:match("^cave:(%d+):"))
		if id then
			skipped = skipped or {}
			skipped[id] = true
		end
	end
	return skipped
end

local playerCave, playerCaveAt

--[[
	The cave the player is in, or nothing outside one, or in one they ignored. On the map a player on the hill
	over a cave is in its rooms too, so it takes being indoors to be in it. Once in, the outline alone keeps them
	in, as part of a cave can be open to the sky
]]
function routes.PlayerCave()
	local now = GetTime()
	if playerCaveAt ~= now then
		playerCaveAt = now
		local x, y, instance = routes.PlayerPosition()
		local indoors = IsIndoors()
		if not (x and ns.IsReadable(indoors)) then
			playerCave = nil
		elseif indoors then
			playerCave = routes.CaveAt(x, y, instance)
		elseif playerCave then
			playerCave = routes.CaveAt(x, y, instance, 0) == playerCave and playerCave or nil
		end
	end
	return playerCave and not routes.IsCaveIgnored(playerCave) and playerCave or nil
end

-- Where the route sets out from: a ghost's corpse has only its place to go by
function routes.StartCave(start)
	if not start.corpse then
		return routes.PlayerCave()
	end
	local cave = routes.CaveAt(start.x, start.y, start.instance)
	return cave and not routes.IsCaveIgnored(cave) and cave or nil
end

local originCave, originCaveAt

--[[
	The cave the route measures from (routes.Origin): the player's, or for a ghost the one its corpse lies in, so
	a ghost at the graveyard hasn't left the camp it died in. A corpse's is worked out once a frame
]]
local function OriginCave()
	local now = GetTime()
	if originCaveAt ~= now then
		originCaveAt = now
		local x, y, instance, _, corpse = routes.Origin()
		originCave = corpse and { cave = routes.StartCave({ x = x, y = y, instance = instance, corpse = true }) } or nil
	end
	if originCave then
		return originCave.cave
	end
	return routes.PlayerCave()
end

-- Whether the player has gone into or out of a cave since the route was planned, for the planner's watch
function routes.HasChangedCave()
	local start = routes.start
	return start ~= nil and not start.corpse and start.cave ~= routes.PlayerCave()
end

--------------------------------------------------------------------------------
-- Spawns and blobs
--------------------------------------------------------------------------------

--[[
	Marks each blob whose spawns are mostly in one cave with it (blob.cave), given blobOf(i), the blob of the
	spawn at i. A blob mostly in the open keeps none, and its few spawns over a cave count as in and out alike
	(true), as they're likely on the hill above
]]
function routes.MarkCaves(points, blobOf)
	local caves = points.cave
	if not (caves and next(caves)) then
		return
	end
	local tallies = {}
	for i, cave in pairs(caves) do
		local blob = blobOf(i)
		tallies[blob] = tallies[blob] or {}
		tallies[blob][cave] = (tallies[blob][cave] or 0) + 1
	end
	for blob, tally in pairs(tallies) do
		for cave, count in pairs(tally) do
			if count * 2 > blob.count then
				blob.cave = cave
			end
		end
	end
	for i in pairs(caves) do
		if not blobOf(i).cave then
			caves[i] = true
		end
	end
end

--[[
	A test of whether the player can get to a node's spawn from where they stand, for being in its area: one in
	the cave they're in, or in the open when they are; a ghost counts as where its corpse is. Nothing where every
	spawn is in the open and so are they
]]
function routes.CaveTest(spawns)
	local caves, here = spawns.cave, OriginCave()
	if not here and not (caves and next(caves)) then
		return nil
	end
	local ignored = {}
	return function(i)
		local cave = caves and caves[i]
		if cave and cave ~= true then
			if ignored[cave] == nil then
				ignored[cave] = routes.IsCaveIgnored(cave)
			end
			cave = ignored[cave] or cave
		end
		return cave == true or cave == here
	end
end

-- Whether a place is on the player's side of a cave's entrance, a ghost counting as where its corpse is
function routes.IsPlayerSide(point)
	local cave = point.cave
	if cave and routes.IsCaveIgnored(cave) then
		cave = nil
	end
	return cave == OriginCave()
end

--------------------------------------------------------------------------------
-- Waypoints
--------------------------------------------------------------------------------

--[[
	A waypoint at a cave's entrance, a city gate's kind ("exit", Routes-Cities.lua), its arrow pointing the way
	through: in, or out
]]
-- leads: nothing to do comes before it, so the player can walk through it before the route is planned again
local function CaveStop(cave, entrance, entering, start, leads)
	local point = { x = entrance.x, y = entrance.y, radius = routes.MIN_STOP_RADIUS, count = 1, names = {} }
	return {
		x = point.x,
		y = point.y,
		instance = start.instance,
		radius = point.radius,
		names = {},
		mapID = start.zone,
		area = false,
		tasks = {
			{
				key = CaveKey(cave, entrance, entering),
				kind = "exit",
				cave = cave,
				entering = entering,
				leads = leads,
				facing = entering and entrance.facing or entrance.facing + math.pi,
				candidates = { point },
				choice = 1,
				ready = true,
			},
		},
	}
end

--[[
	The stops with a waypoint at each cave entrance the route walks through (ns.routesSolver.CaveWay): out of the
	cave the place before is in, then into the one the next is in. A flight sets off again where it lands, and the
	Hearthstone takes the player out of a cave by itself. Goes last, after the flights, which can start or end a walk
]]
function routes.AddCaveStops(stops, start)
	local withCaves, previous = {}, start
	for index, stop in ipairs(stops) do
		if stop.corpse then
			previous = start -- The corpse lies where the route starts
		else
			if not stop.hearth then
				local from, exit, to, entrance = ns.routesSolver.CaveWay(previous, stop)
				if from then
					withCaves[#withCaves + 1] = CaveStop(from, exit, false, start, index == 1)
				end
				if to then
					withCaves[#withCaves + 1] = CaveStop(to, entrance, true, start, index == 1)
				end
			end
			previous = stop.landing or stop
		end
		withCaves[#withCaves + 1] = stop
	end
	return withCaves
end

--[[
	Through: on the far side of the entrance, or close enough to it to be led on. Only for one the route sets out
	with: the way out of a cave the player hasn't got to yet isn't behind them for their being outside it
]]
function routes.IsCavePassed(task)
	if not task.leads then
		return false
	end
	local inside = routes.PlayerCave() == task.cave
	if inside == task.entering then
		return true
	end
	local x, y = routes.PlayerPosition()
	local point = task.candidates[1]
	return x ~= nil and (point.x - x) ^ 2 + (point.y - y) ^ 2 <= AT_ENTRANCE * AT_ENTRANCE
end

--[[
	The cave entrance the route sends the player to next, as its task's key and place, or nothing. Walking to it is
	following the route, though it can be the way to some other objective (Routes-Heading.lua)
]]
function routes.CaveAhead()
	for _, stop in ipairs(routes.stops or {}) do
		for _, task in ipairs(stop.tasks) do
			if routes.IsTaskLeft(task) then
				if task.cave then
					return task.key, stop.x, stop.y
				end
				return nil
			end
		end
	end
	return nil
end

function routes.CaveText(task)
	return L[task.entering and "ROUTES_CAVE_IN" or "ROUTES_CAVE_OUT"]
end

-- What either of a cave's waypoints is called on the Quest Arrow's menu and in chat: ignoring one ignores the cave
function routes.CaveLabel()
	return L["ROUTES_MENU_CAVE"]
end
