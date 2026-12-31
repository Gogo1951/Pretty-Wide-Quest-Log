local ADDON_NAME, ns = ...

--[[
	Routes: how a marker looks, its disc, ring and icon, for the zone map's waypoints and camps
	(Routes-Map.lua), the minimap's markers (Routes-Minimap.lua) and the docked map's (Questie-Map.lua) alike
]]

local routes = ns.routes

-- A stop's disc: with its black ring, or the fill alone, under a tinted ring (a party member's, a dungeon's, an ignored or off-route one)
local DISC_TEXTURE = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Route-Stop"
local PARTY_DISC_TEXTURE = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Route-Stop-Fill"

--[[
	The corpse's gravestone, the one the game marks it with on the world map and minimap (Blizzard's
	CorpsePinTemplate: a cell of the POI icons), on its waypoint's marker. The cell differs by client, so
	its coords are each flavor's data (Data/{Game}/Map-Icons)
]]
routes.CORPSE_ICON = "Interface\\Minimap\\POIIcons"
routes.CORPSE_ICON_COORDS = ns.CORPSE_ICON_COORDS

local function IsEveryTask(stop, test)
	for _, task in ipairs(stop.tasks) do
		if not test(task) then
			return false
		end
	end
	return true
end

--[[
	A task the route won't take: a dungeon or raid quest's objective, inside the instance, one ignored, or a
	quest to pick up that is on the map but not the route (Routes-Pick-Ups.lua), till it's added
]]
local function IsUntrackedTask(task)
	return task.untracked
		or (task.kind == "pickUp" and task.offRoute ~= nil)
		or (task.key ~= nil and routes.skipped[task.key] ~= nil)
end

-- A marker whose every task the route won't take, a dungeon's, one ignored or one off the route
local function IsUntracked(stop)
	return not stop.corpse and IsEveryTask(stop, IsUntrackedTask)
end

-- Not a dungeon or raid quest's: what the route won't take there is only ignored or off the route, for the gray ring over the blue
local function IsUntrackedOnlyIgnored(stop)
	return IsEveryTask(stop, function(task)
		return not task.untracked
	end)
end

-- For the camp markers' dimming on the zone map (Routes-Map.lua)
routes.IsUntrackedStop = IsUntracked

--[[
	Questie's icon for an objective, or a turn-in, from the icon type it draws them with, in the user's
	Questie icon theme. For a stop whose Questie pins aren't on the map yet: Questie draws them a while
	after a quest is taken or changes, and the route can be drawn first
]]
local function QuestieIcon(task)
	local icons = Questie and Questie.usedIcons
	if not icons then
		return nil
	end
	if task.kind == "pickUp" then
		return icons[Questie.ICON_TYPE_AVAILABLE]
	end
	if task.kind == "turnIn" then
		-- Questie's gray question mark for a quest not done yet, planned ahead of its objectives being done
		local incomplete = not task.ready and Questie.ICON_TYPE_INCOMPLETE
		return incomplete and icons[incomplete] or icons[Questie.ICON_TYPE_COMPLETE]
	end
	local objective = task.objective or {}
	local iconType = objective.Icon
	if not iconType and type(objective.spawnList) == "table" then
		for _, spawn in pairs(objective.spawnList) do
			if type(spawn) == "table" and spawn.Icon then
				iconType = spawn.Icon
				break
			end
		end
	end
	return iconType and icons[iconType]
end

--[[
	Whether every task at a stop is a party member's, whose marker has a white ring in place of the black
	one. A stop with any of the player's own on it is the player's, party objectives merged in or not
]]
local function IsPartyStop(stop)
	return IsEveryTask(stop, function(task)
		return task.party
	end)
end

--[[
	A marker's disc, ring and icon, on the zone map's pins and the minimap's markers (Routes-Minimap.lua)
	alike: anything with the Disc, Ring and Icon textures of the stop template in Routes.xml. textures are
	the icons on Questie's own world map pins; where one is missing, Questie's icon for that kind
]]
function routes.ApplyStopLook(marker, stop, textures)
	--[[
		The first task's look: its objective's color and Questie's icon for it, or the turn-in's: the one on
		Questie's own pins, else the one Questie draws that kind with
	]]
	local task = stop.tasks[1]
	marker.Disc:SetVertexColor(routes.TaskColor(task))
	--[[
		A ring for one the route won't take: blue, to stand out, for one inside a dungeon or raid, light gray for
		one ignored or off the route. A white one for a party member's, a quest the player doesn't have; else the disc's black ring
	]]
	local ringColor
	if IsUntracked(stop) then
		ringColor = IsUntrackedOnlyIgnored(stop) and "ROUTE_IGNORED_RING" or "ROUTE_DUNGEON_RING"
	elseif IsPartyStop(stop) then
		ringColor = "ROUTE_PARTY_RING"
	end
	marker.Disc:SetTexture(ringColor and PARTY_DISC_TEXTURE or DISC_TEXTURE)
	marker.Ring:SetShown(ringColor ~= nil)
	if ringColor then
		marker.Ring:SetVertexColor(ns.GetColorRGB(ringColor))
	end
	local texture
	if task.kind == "corpse" then
		texture = routes.CORPSE_ICON
	elseif task.kind == "turnIn" then
		texture = textures.turnIns[task.questID]
	elseif task.kind == "pickUp" then
		texture = textures.pickUps[task.questID]
	elseif task.kind == "flightPath" or task.kind == "fly" then
		texture = routes.FLIGHT_ICON -- The minimap tracking menu's flight master icon
	elseif task.kind == "hearth" then
		texture = C_Item.GetItemIconByID(routes.HEARTHSTONE)
	else
		texture = textures.objectives[task.objective]
	end
	-- A city's gate: Leatrix Maps' zone crossing arrow, turned the way through (Routes-Cities.lua)
	if task.kind == "exit" and C_Texture.GetAtlasInfo(routes.EXIT_ATLAS) then
		marker.Icon:SetAtlas(routes.EXIT_ATLAS)
		marker.Icon:SetRotation(task.facing or 0)
		marker.Icon:Show()
		return
	end
	marker.Icon:SetRotation(0) -- A marker turned for a gate before
	texture = texture or (task.kind ~= "corpse" and task.kind ~= "exit" and QuestieIcon(task)) or nil
	marker.Icon:SetTexture(texture)
	-- The corpse's gravestone is a cell of a sheet of icons; Questie's are whole textures
	if task.kind == "corpse" then
		marker.Icon:SetTexCoord(unpack(routes.CORPSE_ICON_COORDS))
	else
		marker.Icon:SetTexCoord(0, 1, 0, 1)
	end
	marker.Icon:SetShown(texture ~= nil)
end

--[[
	The task one of Questie's icons stands for, shaped as the route's tasks are, from the icon's data: a
	turn-in, a quest to pick up, or an objective, ringed as the route rings it, a dungeon or raid quest's,
	one ignored or a party member's
]]
local function QuestieIconTask(data)
	local questID = data.Id
	if data.Type == "complete" then
		return { kind = "turnIn", questID = questID, key = questID .. ":turnIn", ready = true }
	elseif data.Type == "available" then
		return { kind = "pickUp", questID = questID, key = questID .. ":pickUp" }
	end
	local objective = data.ObjectiveData
	local task = { kind = "objective", questID = questID, objective = objective }
	if type(objective) ~= "table" then
		return task
	end
	if objective.IsPartyObjective then
		task.party = true
		task.key = questID .. ":p" .. tostring(objective.Index)
		return task
	end
	-- As the camps mark it (Routes-Camps.lua): inside an instance, by its quest's tag or its spawns
	task.untracked = routes.IsInstanceQuest(questID) or routes.IsInsideOnly(objective) or nil
	if type(data.QuestData) == "table" then
		routes.ForEachObjective(data.QuestData, function(objectiveKey, other)
			if other == objective then
				task.key = questID .. ":" .. objectiveKey
			end
		end)
	end
	return task
end

--[[
	A marker on the docked map (Questie-Map.lua) for one of Questie's icons there, in the look the route's
	marker for it would have (routes.ApplyStopLook): data is the icon's, texture Questie's icon on it
]]
function routes.ApplyQuestieIconLook(marker, data, texture)
	local task = QuestieIconTask(data)
	local textures = { objectives = {}, turnIns = {}, pickUps = {} }
	if task.kind == "turnIn" then
		textures.turnIns[task.questID] = texture
	elseif task.kind == "pickUp" then
		textures.pickUps[task.questID] = texture
	elseif task.objective then
		textures.objectives[task.objective] = texture
	end
	routes.ApplyStopLook(marker, { tasks = { task } }, textures)
end
