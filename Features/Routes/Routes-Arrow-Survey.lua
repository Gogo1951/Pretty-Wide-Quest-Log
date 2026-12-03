local _, ns = ...

-- Routes: what the Quest Arrow sees around the player, where the route goes next, and where to point

local routes = ns.routes
local L = ns.L

local PASSING_STEP = routes.AREA_REACH / 4 -- Yards less reach for each objective listed ahead of one under "While You're Here"

local hereKeys = {} -- The tasks whose areas the player is in, by key, held until routes.AREA_GRACE further
local passingKeys = {} -- The tasks listed under "While You're Here" last look, by key
local moreCache = {} -- MoreAhead's answers, for the plan they were worked out for (moreCache.stops)

-- Squared yards from a point to the nearest point on the line from a to b
local function SegmentDistanceSquared(px, py, ax, ay, bx, by)
	local dx, dy = bx - ax, by - ay
	local lengthSquared = dx * dx + dy * dy
	local share = 0
	if lengthSquared > 0 then
		share = math.max(0, math.min(1, ((px - ax) * dx + (py - ay) * dy) / lengthSquared))
	end
	local cx, cy = ax + share * dx - px, ay + share * dy - py
	return cx * cx + cy * cy
end

--[[
	Whether the route passes more of an objective's spawns after the waypoint at index, leaving out those
	around that waypoint itself. Worked out once a plan
]]
local function MoreAhead(task, stops, index)
	if moreCache.stops ~= stops then
		moreCache = { stops = stops }
	end
	local cached = moreCache[task.key]
	if cached ~= nil then
		return cached
	end
	local found = false
	local spawns, from = task.spawns, stops[index]
	if spawns and from and stops[index + 1] then
		local reachSquared = routes.AREA_REACH * routes.AREA_REACH
		local around = (from.radius or 0) + routes.AREA_REACH
		for i = 1, spawns.count do
			local sx, sy = spawns.x[i], spawns.y[i]
			local dx, dy = sx - from.x, sy - from.y
			if dx * dx + dy * dy > around * around then
				for leg = index, #stops - 1 do
					local a, b = stops[leg], stops[leg + 1]
					if
						a.instance == b.instance
						and SegmentDistanceSquared(sx, sy, a.x, a.y, b.x, b.y) <= reachSquared
					then
						found = true
						break
					end
				end
				if found then
					break
				end
			end
		end
	end
	moreCache[task.key] = found
	return found
end

-- Finish here where an objective here has all its spawns in one blob, so nowhere else will do
local function AreaNote(work, stops, index)
	local allAhead = true
	for _, task in ipairs(work) do
		if task.kind == "objective" and task.blobs and #task.blobs == 1 then
			return L["ROUTES_AREA_FINISH"]
		end
		if allAhead and not MoreAhead(task, stops, index) then
			allAhead = false
		end
	end
	return allAhead and L["ROUTES_AREA_MORE"] or nil
end

--[[
	A giver or flight master is one place, which routes.InArea never counts, so without this one beside the
	area being worked would show only as the Next Objective. Returns the yards to it when near
]]
local function NearPickUp(task, x, y, wasNear)
	local point = (task.kind == "pickUp" or task.kind == "flightPath") and routes.TaskPoint(task)
	if not point then
		return nil
	end
	local reach = routes.AREA_REACH + (wasNear and routes.AREA_GRACE or 0)
	local dx, dy = point.x - x, point.y - y
	local squared = dx * dx + dy * dy
	return squared <= reach * reach and math.sqrt(squared) or nil
end

-- Yards from the player to an objective's nearest spawn, as routes.InArea measures
local function NearestSpawnYards(task, x, y)
	local spawns = task.spawns
	local xs, ys = spawns.x, spawns.y
	local nearest
	for i = 1, spawns.count do
		local dx, dy = xs[i] - x, ys[i] - y
		local squared = dx * dx + dy * dy
		if not nearest or squared < nearest then
			nearest = squared
		end
	end
	return math.sqrt(nearest)
end

--[[
	Nearest first, each within routes.AREA_REACH less PASSING_STEP for every one listed ahead of it, so a
	crowd doesn't run the list long. One listed last look gets routes.AREA_GRACE more, so two about as far
	don't swap in and out. Returns them in the route's order
]]
local function ListPassing(onTheWay, yards, wasListed)
	local nearestFirst = {}
	for _, task in ipairs(onTheWay) do
		nearestFirst[#nearestFirst + 1] = task
	end
	table.sort(nearestFirst, function(a, b)
		if yards[a.key] ~= yards[b.key] then
			return yards[a.key] < yards[b.key]
		end
		return a.key < b.key
	end)
	local count = 0
	for _, task in ipairs(nearestFirst) do
		local reach = routes.AREA_REACH - PASSING_STEP * count
		if reach <= 0 then
			break
		end
		local key = task.key
		if yards[key] <= reach + (wasListed[key] and routes.AREA_GRACE or 0) then
			passingKeys[key] = true
			count = count + 1
		end
	end
	local listed = {}
	for _, task in ipairs(onTheWay) do
		if passingKeys[task.key] then
			listed[#listed + 1] = task
		end
	end
	return listed
end

local function View(stop, tasks)
	return {
		tasks = tasks,
		x = stop.x,
		y = stop.y,
		instance = stop.instance,
		radius = stop.radius,
		corpse = stop.corpse,
	}
end

-- The first stop from index from on with a task left that skip doesn't hold, as a view, and its index
local function FirstStopLeft(stops, from, skip)
	for index = from, #stops do
		local stop = stops[index]
		local rest = {}
		for _, task in ipairs(stop.tasks) do
			if not skip[task.key] and routes.IsTaskLeft(task) then
				rest[#rest + 1] = task
			end
		end
		if #rest > 0 then
			return View(stop, rest), index
		end
	end
	return nil
end

-- The waypoint after the one at index, as FirstStopLeft finds it; never a corpse
local function AfterStop(stops, index, skip)
	local after = FirstStopLeft(stops, index + 1, skip)
	return after and not after.corpse and after or nil
end

-- A city gate the player is at or through, the arrow now pointing at its hidden point (routes.ExitPlace)
local function ThroughGate(view, x, y)
	for _, task in ipairs(view.tasks) do
		local point = task.kind == "exit" and task.aim and routes.TaskPoint(task)
		if point and routes.ExitPlace(task, point, x, y) == task.aim then
			return task
		end
	end
	return nil
end

--[[
	Every task whose area the player is in is work (at the sent-to waypoint, or engaged) or on the way.
	Returns here, passing, the area note, the destination and the waypoint after it
]]
local function Survey(x, y)
	local stops = routes.stops
	local wasHere, wasListed = hereKeys, passingKeys
	hereKeys, passingKeys = {}, {}
	local sentTo
	for index, stop in ipairs(stops) do
		for _, task in ipairs(stop.tasks) do
			if routes.IsTaskLeft(task) then
				sentTo = index
				break
			end
		end
		if sentTo then
			break
		end
	end
	local work, onTheWay, workKeys, nearPickUps, yards = {}, {}, {}, {}, {}
	if not stops[1].corpse then
		local engaged = routes.engaged or {}
		for index, stop in ipairs(stops) do
			for _, task in ipairs(stop.tasks) do
				local key = task.key
				-- Nothing of a quest not taken yet counts as here: nothing done there counts for it
				if key and not hereKeys[key] and not task.predicted and routes.IsTaskLeft(task) then
					if routes.InArea(task, x, y, wasHere[key]) then
						hereKeys[key] = true
						if index == sentTo or engaged[key] then
							work[#work + 1] = task
							workKeys[key] = true
						else
							onTheWay[#onTheWay + 1] = task
							yards[key] = NearestSpawnYards(task, x, y)
						end
					else
						local giverYards = NearPickUp(task, x, y, wasHere[key])
						if giverYards then
							hereKeys[key] = true
							yards[key] = giverYards
							nearPickUps[#nearPickUps + 1] = { task = task, index = index }
						end
					end
				end
			end
		end
	end
	local instance = stops[1].instance
	local here = #work > 0 and { tasks = work, instance = instance } or nil
	local areaNote = here and AreaNote(work, stops, sentTo) or nil
	local destination, destinationIndex = FirstStopLeft(stops, 1, workKeys)
	-- Dead, nothing's next until the corpse is reached
	local afterDestination = destination and not destination.corpse and AfterStop(stops, destinationIndex, workKeys)
		or nil
	--[[
		A nearby pick-up goes under "While You're Here": always while working an area, as the list shows only
		the area then; else unless the arrow already points to it
	]]
	for _, near in ipairs(nearPickUps) do
		if here or near.index ~= destinationIndex then
			onTheWay[#onTheWay + 1] = near.task
		end
	end
	local listed = ListPassing(onTheWay, yards, wasListed)
	local passing = #listed > 0 and { tasks = listed, instance = instance } or nil
	-- What "While You're Here" lists is never the Next Objective too: that skips it, to the waypoint after
	local skip = workKeys
	if passing then
		skip = {}
		for key in pairs(workKeys) do
			skip[key] = true
		end
		for _, task in ipairs(listed) do
			skip[task.key] = true
		end
		if here then
			destination = FirstStopLeft(stops, 1, skip)
		elseif afterDestination then
			afterDestination = AfterStop(stops, destinationIndex, skip)
		end
	end
	-- Through a city's gate going out: the destination is the waypoint past it, by way of the gate's hidden point
	local gate = not here and afterDestination and ThroughGate(destination, x, y)
	if gate then
		local beyond, beyondIndex = FirstStopLeft(stops, destinationIndex + 1, skip)
		if beyond and not beyond.corpse then
			beyond.via = gate.aim
			destination, afterDestination = beyond, AfterStop(stops, beyondIndex, skip)
		end
	end
	return here, passing, areaNote, destination, afterDestination
end

-- A city's gate points at its hidden point past the city map's edge once through it (Routes-Cities.lua)
local function NearestPlace(stop, x, y)
	local nearest, nearestYards, nearestTask
	for _, task in ipairs(stop.tasks) do
		local point = routes.IsTaskLeft(task) and routes.TaskPoint(task)
		if point and task.kind == "exit" then
			point = routes.ExitPlace(task, point, x, y)
		end
		if point then
			local dx, dy = point.x - x, point.y - y
			local yards = math.sqrt(dx * dx + dy * dy)
			if routes.IsAreaPoint(point) then
				yards = math.max(0, yards - point.radius)
			end
			if not nearestYards or yards < nearestYards then
				nearest, nearestYards, nearestTask = point, yards, task
			end
		end
	end
	return nearest, nearestTask
end

--[[
	The camp's edge, where routes.InArea starts counting the player in and the eye takes over. Nothing when
	the task has no spawns there (a rider sent to its anchor's spot)
]]
local function NearestSpawn(task, blob, x, y)
	local spawns = task.spawns
	if not spawns then
		return nil
	end
	local xs, ys = spawns.x, spawns.y
	local reach = blob.radius + 1
	local reachSquared = reach * reach
	local bestX, bestY, bestSquared
	for i = 1, spawns.count do
		local sx, sy = xs[i], ys[i]
		local bx, by = sx - blob.x, sy - blob.y
		if bx * bx + by * by <= reachSquared then
			local dx, dy = sx - x, sy - y
			local squared = dx * dx + dy * dy
			if not bestSquared or squared < bestSquared then
				bestX, bestY, bestSquared = sx, sy, squared
			end
		end
	end
	return bestX, bestY
end

-- Point asks Survey each second, and the nearest place and spawn as the distance is rewritten or the stop changes (Routes-Arrow.lua)
routes.ArrowSurvey = Survey
routes.ArrowNearestPlace = NearestPlace
routes.ArrowNearestSpawn = NearestSpawn
