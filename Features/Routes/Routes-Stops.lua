local _, ns = ...

--[[
	Routes: the ordered nodes as stops, turn-ins at one NPC becoming one stop, and what each task at a
	stop asks for
]]

local routes = ns.routes
local L = ns.L

local MIN_STOP_RADIUS, NAME_LIMIT = routes.MIN_STOP_RADIUS, routes.NAME_LIMIT -- Routes-Blobs.lua

local SAME_PLACE = 1 -- Yards apart two turn-ins can be and still be at the same NPC
local CORPSE_RADIUS = 30 -- Yards from the corpse that count as being there, inside the client's reach to resurrect

--------------------------------------------------------------------------------
-- Stops
--------------------------------------------------------------------------------

--[[
	A stop is an area where one of its blobs is spawns spread out, as a camp of mobs is: the arrow turns
	into an eye there. Anywhere else it's a point, one NPC or object, or a few in one spot, and the arrow
	points all the way to it
]]
local function IsArea(point)
	return (point.count or 1) > 1 and point.radius > MIN_STOP_RADIUS
end
routes.IsArea = IsArea

-- A turn-in, a quest to pick up or a flight path: at one NPC or object, which only others at the same one join
local function AtQuestGiver(node)
	return node.kind == "turnIn" or node.kind == "pickUp" or node.kind == "flightPath"
end

--[[
	Whether a task joins the stop before it: only a turn-in, pick-up or flight path with others at the same
	NPC, so the route hands in one quest giver's quests at a time. An objective never joins one, however
	close: each is its own waypoint, so it can be ignored on its own
]]
local function JoinsStop(stop, node, point)
	if not stop or stop.corpse or not (AtQuestGiver(node) and stop.turnIns) then
		return false
	end
	local dx, dy = point.x - stop.x, point.y - stop.y
	return dx * dx + dy * dy <= SAME_PLACE * SAME_PLACE
end

-- A ghost's route starts at their corpse, a stop of its own
function routes.MakeStops(order, start)
	local stops = {}
	local instance, zone = start.instance, start.zone
	if start.corpse then
		stops[1] = {
			x = start.x,
			y = start.y,
			instance = instance,
			radius = CORPSE_RADIUS,
			mapID = zone,
			corpse = true,
			tasks = { { key = "corpse", kind = "corpse" } },
		}
	end
	for _, node in ipairs(order) do
		local point = node.candidates[node.choice]
		local stop = stops[#stops]
		if JoinsStop(stop, node, point) then
			stop.tasks[#stop.tasks + 1] = node
			stop.radius = math.max(stop.radius, point.radius)
			stop.area = stop.area or IsArea(point)
			for _, name in ipairs(point.names or {}) do
				if #stop.names < NAME_LIMIT and not tContains(stop.names, name) then
					stop.names[#stop.names + 1] = name
				end
			end
		else
			stops[#stops + 1] = {
				x = point.x,
				y = point.y,
				instance = instance,
				radius = point.radius,
				names = { unpack(point.names or {}) }, -- Its own list: names from stops merged in join it
				mapID = zone,
				cave = point.cave, -- The one it's in, for the waypoints at its entrance (Routes-Caves.lua)
				area = IsArea(point),
				turnIns = AtQuestGiver(node) or nil, -- Turn-ins and pick-ups at one NPC, which nothing else joins
				tasks = { node },
			}
		end
	end
	return stops
end

-- An objective as it stands now, its count first as the quest log writes it: "3/8 Boar"
function routes.ObjectiveText(objective)
	local text = routes.ObjectiveName(objective)
	if objective.Needed then
		text = string.format("%s/%s %s", tostring(objective.Collected or 0), tostring(objective.Needed), text)
	end
	return text
end

-- What a task asks for: its objective, the turn-in, the pick-up, the flight path, the flight, the Hearthstone, a city's gate, or the way back to the corpse
function routes.TaskText(task)
	if task.kind == "turnIn" then
		return L["ROUTES_TURN_IN"]
	elseif task.kind == "pickUp" then
		return L["ROUTES_PICK_UP"]
	elseif task.kind == "flightPath" then
		return L["ROUTES_FLIGHT_PATH"]
	elseif task.kind == "fly" then
		return string.format(L["ROUTES_FLY_FROM"], task.flightMaster or "", task.destination or "")
	elseif task.kind == "hearth" then
		return string.format(L["ROUTES_HEARTH_TO"], task.destination or "")
	elseif task.kind == "exit" then
		return routes.ExitText(task)
	elseif task.kind == "corpse" then
		return L["ROUTES_CORPSE"]
	end
	return routes.ObjectiveText(task.objective or {})
end

--[[
	The color Questie gave the task's objective, the turn-in's gold, a flight path's, a flight's, the
	Hearthstone's or a gate's green, the corpse's white, or a pick-up's level color (routes.QuestColorKey), an escort's too
]]
function routes.TaskColor(task)
	if task.kind == "corpse" then
		return ns.GetColorRGB("TEXT")
	end
	local levelColor = task.kind == "pickUp" and routes.QuestColorKey(task.questID)
	if levelColor then
		return routes.ZoneColorRGB(levelColor)
	end
	if task.kind == "flightPath" or task.kind == "fly" or task.kind == "hearth" or task.kind == "exit" then
		return ns.GetColorRGB("ROUTE_FLIGHT")
	end
	local color = task.objective and task.objective.Color
	if type(color) == "table" and color[1] then
		return color[1], color[2], color[3]
	end
	return ns.GetColorRGB("TITLE")
end
