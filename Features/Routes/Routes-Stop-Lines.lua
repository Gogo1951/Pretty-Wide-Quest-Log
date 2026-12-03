local _, ns = ...

--[[
	Routes: what a stop holds, as the Quest Arrow (Routes-Arrow.lua) and the map's tooltip
	(Routes-Map-Tooltip.lua) list it
]]

local routes = ns.routes
local L = ns.L

local IsArea = routes.IsArea

--------------------------------------------------------------------------------
-- What a stop holds, for the arrow and the map's tooltip
--------------------------------------------------------------------------------

-- The level tag's letter as the quest list's (ns.GetQuestTagByID), Questie's tag where the client has none
function routes.QuestTitle(task)
	local level = task.quest and tonumber(task.quest.level)
	if not level or level <= 0 then
		return task.questName or "", ns.GetColorRGB("TITLE")
	end
	local tagID, isElite = ns.GetQuestTagByID(task.questID)
	if not tagID then
		local QuestieDB = ns.ImportQuestieModule("QuestieDB")
		if QuestieDB and type(QuestieDB.GetQuestTagInfo) == "function" then
			local found, questieTagID = pcall(QuestieDB.GetQuestTagInfo, task.questID)
			if found then
				tagID = questieTagID
			end
		end
	end
	local suffix = ns.QuestSuffix(tagID, isElite)
	local color = GetQuestDifficultyColor(level)
	return ns.LevelTitle(level, task.questName, suffix), color.r, color.g, color.b
end

function routes.ObjectivesTitle(task)
	local title, red, green, blue = routes.QuestTitle(task)
	if task.predicted then
		title = string.format(L[task.party and "ROUTES_AFTER_PARTY_PICK_UP" or "ROUTES_AFTER_PICK_UP"], title)
	end
	return title, red, green, blue
end

function routes.TaskPoint(task)
	return task.candidates and task.candidates[task.choice or 1]
end

function routes.IsAreaPoint(point)
	return point ~= nil and IsArea(point)
end

--[[
	A flight path is done the moment it's known, not at the next plan; a done objective someone in the
	party still needs (helping, Routes-Nodes.lua) stays until nobody does
]]
function routes.IsTaskLeft(task)
	if task.kind == "flightPath" then
		return not routes.IsFlightMasterKnown(task.npcID)
	end
	local objective = task.objective
	if not (objective and objective.Completed) then
		return true
	end
	return task.helping == true and routes.IsHelpNeeded(task)
end

function routes.TaskDistance(task, x, y)
	local point = routes.TaskPoint(task)
	if not (point and x) then
		return nil
	end
	local dx, dy = point.x - x, point.y - y
	local yards = math.sqrt(dx * dx + dy * dy)
	if IsArea(point) then
		yards = math.max(0, yards - point.radius)
	end
	return yards
end

local function PositionAt(stop)
	local x, y, instance = routes.PlayerPosition()
	if x and instance == stop.instance then
		return x, y
	end
end
routes.PositionAt = PositionAt

--[[
	Each { task, tasks, here, left, turnIn, pickUp, pickUpTask, flightPath, fly, distance }: here and left
	are its objectives at the stop and those still to do. Nearest first given a position, else route order
]]
function routes.QuestsAt(stop, x, y)
	local quests, byID = {}, {}
	for index, task in ipairs(stop.tasks) do
		local id = task.questID or task.key
		local entry = byID[id]
		if not entry then
			entry = { task = task, tasks = {}, here = {}, left = {}, distance = {}, order = index, nearest = math.huge }
			byID[id] = entry
			quests[#quests + 1] = entry
		end
		entry.tasks[#entry.tasks + 1] = task
		if task.kind == "turnIn" then
			entry.turnIn, entry.turnInReady = true, task.ready == true
		elseif task.kind == "pickUp" then
			entry.pickUp, entry.pickUpTask = true, task
		elseif task.kind == "flightPath" then
			entry.flightPath = true
		elseif task.kind == "fly" or task.kind == "exit" then
			entry.fly = true -- A flight to take or a city's gate: one line, routes.TaskText
		elseif task.objective then
			entry.here[task.objective] = true
		end
		local left = routes.IsTaskLeft(task)
		if left and task.objective then
			entry.left[task.objective] = true
		end
		local yards = left and routes.TaskDistance(task, x, y)
		if yards then
			if task.objective then
				entry.distance[task.objective] = yards
			end
			entry.nearest = math.min(entry.nearest, yards)
		end
	end
	table.sort(quests, function(a, b)
		if a.nearest ~= b.nearest then
			return a.nearest < b.nearest
		end
		return a.order < b.order
	end)
	return quests
end

-- The little arrow aims at the middle of the objectives still to do here, else the turn-in or flight master
local function QuestPoint(entry)
	local function Middle(objectives)
		local sumX, sumY, count = 0, 0, 0
		for _, task in ipairs(entry.tasks) do
			local point = (task.objective ~= nil) == objectives and routes.IsTaskLeft(task) and routes.TaskPoint(task)
			if point then
				sumX, sumY, count = sumX + point.x, sumY + point.y, count + 1
			end
		end
		return count > 0 and { x = sumX / count, y = sumY / count } or nil
	end
	return Middle(true) or Middle(false)
end

-- Every objective of a quest at a stop, in the quest log's order, then Questie's own extra ones it has there
function routes.QuestObjectives(entry)
	local quest, objectives = entry.task.quest or {}, {}
	if type(quest.Objectives) == "table" then
		local indexes = {}
		for index in pairs(quest.Objectives) do
			indexes[#indexes + 1] = index
		end
		table.sort(indexes)
		for _, index in ipairs(indexes) do
			objectives[#objectives + 1] = quest.Objectives[index]
		end
	end
	for objective in pairs(entry.here) do
		if not tContains(objectives, objective) then
			objectives[#objectives + 1] = objective
		end
	end
	return objectives
end

--[[
	An event or escort objective often has no log text (a party member's, Routes-Party.lua), so Questie's
	text, else the quest's name, rather than a blank line
]]
function routes.ObjectiveName(objective)
	local text = objective.Description
	if type(text) == "string" and text ~= "" then
		return text
	end
	local QuestieDB = ns.ImportQuestieModule("QuestieDB")
	if objective.questId and QuestieDB and type(QuestieDB.GetQuest) == "function" then
		local ok, quest = pcall(QuestieDB.GetQuest, objective.questId)
		if ok and type(quest) == "table" then
			local data = objective.Index
				and type(quest.ObjectiveData) == "table"
				and quest.ObjectiveData[objective.Index]
			local dataText = type(data) == "table" and data.Text
			if type(dataText) == "string" and dataText ~= "" then
				return dataText
			end
			if type(quest.name) == "string" then
				return quest.name
			end
		end
	end
	return ""
end

-- A count as the quest log writes it, "4 / 12"
function routes.CountText(have, need)
	return string.format("%s / %s", tostring(have or 0), tostring(need))
end

function routes.ClassColor(unit)
	local ok, _, class = pcall(UnitClass, unit)
	local color = ok
		and ns.IsReadable(class)
		and type(class) == "string"
		and RAID_CLASS_COLORS
		and RAID_CLASS_COLORS[class]
	if color then
		return color.r, color.g, color.b
	end
	return ns.GetColorRGB("TEXT")
end

-- Questie's own extra objectives (SpecialObjectives) aren't shared, so they have no member progress
local function MemberObjective(quest, member, objective)
	local index = objective.Index
	if index and type(quest.Objectives) == "table" and quest.Objectives[index] == objective then
		local remote = member.objectives[index]
		return type(remote) == "table" and remote or nil
	end
end
routes.MemberObjective = MemberObjective -- For the map's tooltip (Routes-Map-Tooltip.lua)

-- Each { name, unit, have, need }: the player first where it's their quest; anyone done is left off
local function StillNeeded(entry, objective, members)
	local quest = entry.task.quest or {}
	local rows = {}
	if not quest.party and not objective.Completed then
		rows[1] = {
			name = routes.UnitFullName("player") or UnitName("player"),
			unit = "player",
			have = objective.Collected,
			need = objective.Needed,
		}
	end
	for _, member in ipairs(members) do
		local remote = MemberObjective(quest, member, objective)
		if remote and not remote.finished then
			rows[#rows + 1] =
				{ name = member.shortName, unit = member.name, have = remote.fulfilled, need = remote.required }
		end
	end
	return rows
end
routes.StillNeeded = StillNeeded -- For the dungeon's list under the eye (Routes-Arrow-List.lua)

--[[
	callback(kind, text, r, g, b, count, questID, point), kind "title", "objective", "name" or "more". A
	title's quest ID is what the Quest Arrow's item buttons go by (Routes-Arrow-Items.lua). Action lines
	(corpse, turn-in, flight) stay standard TITLE gold: a maintainer choice
]]
function routes.ForEachStopLine(stop, maxQuests, callback)
	if stop.corpse then
		callback("title", L["ROUTES_CORPSE"], ns.GetColorRGB("TITLE"))
		return
	end
	local inParty = routes.ShowsParty()
	local quests = routes.QuestsAt(stop, PositionAt(stop))
	for i, entry in ipairs(quests) do
		if i > maxQuests then
			callback("more", string.format(L["ROUTES_MORE_TASKS"], #quests - maxQuests), ns.GetColorRGB("HELP"))
			return
		end
		local toDo, logOrder = {}, {}
		for index, objective in ipairs(routes.QuestObjectives(entry)) do
			if entry.left[objective] then
				toDo[#toDo + 1] = objective
				logOrder[objective] = index
			end
		end
		table.sort(toDo, function(a, b)
			local yardsA, yardsB = entry.distance[a] or math.huge, entry.distance[b] or math.huge
			if yardsA ~= yardsB then
				return yardsA < yardsB
			end
			return logOrder[a] < logOrder[b]
		end)
		-- A pick-up keeps its difficulty color, so how worth the walk it is shows at a glance
		local point = QuestPoint(entry)
		if entry.flightPath then
			local text = string.format(L["ROUTES_FLIGHT_PATH_FROM"], entry.task.flightMaster or "")
			local red, green, blue = ns.GetColorRGB("TITLE")
			callback("title", text, red, green, blue, nil, nil, point)
		elseif entry.fly then
			local red, green, blue = ns.GetColorRGB("TITLE")
			callback("title", routes.TaskText(entry.task), red, green, blue, nil, nil, point)
		elseif entry.pickUp then
			local title, red, green, blue = routes.QuestTitle(entry.task)
			point = routes.TaskPoint(entry.pickUpTask or entry.task)
			callback("title", string.format(L["ROUTES_PICK_UP_QUEST"], title), red, green, blue, nil, nil, point)
		elseif entry.turnIn and #toDo == 0 then
			-- Not ready yet: planned ahead, "Turn in … Once Done"
			local format = L[entry.turnInReady and "ROUTES_TURN_IN_QUEST" or "ROUTES_FUTURE_TURN_IN_QUEST"]
			local text = string.format(format, routes.QuestTitle(entry.task))
			local red, green, blue = ns.GetColorRGB("TITLE")
			callback("title", text, red, green, blue, nil, entry.task.questID, point)
		else
			local text, red, green, blue = routes.ObjectivesTitle(entry.task)
			-- No quest ID for one not taken yet: it has no item to use until it's in the log
			local questID = not entry.task.predicted and entry.task.questID or nil
			callback("title", text, red, green, blue, nil, questID, point)
			local members = inParty and #toDo > 0 and routes.MemberProgress(entry.task.questID)
			for _, objective in ipairs(toDo) do
				local rows = members and StillNeeded(entry, objective, members) or {}
				local count = #rows == 0
					and objective.Needed
					and routes.CountText(objective.Collected, objective.Needed)
				red, green, blue = ns.GetColorRGB("TEXT")
				callback("objective", routes.ObjectiveName(objective), red, green, blue, count or nil)
				for _, row in ipairs(rows) do
					red, green, blue = routes.ClassColor(row.unit)
					callback("name", row.name, red, green, blue, row.need and routes.CountText(row.have, row.need))
				end
			end
		end
	end
end
