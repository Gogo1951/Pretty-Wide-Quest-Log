local ADDON_NAME, ns = ...

-- Routes: a marker's disc, ring and icon, for the world map (Routes-Map.lua) and minimap (Routes-Minimap.lua) alike

local routes = ns.routes

-- The fill alone goes under a tinted ring
local DISC_TEXTURE = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Route-Stop"
local PARTY_DISC_TEXTURE = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Route-Stop-Fill"

-- Blizzard's CorpsePinTemplate cell differs by client, so its coords are per-flavor data (Data/{Game}/Map-Icons)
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

local function IsUntrackedTask(task)
	return task.untracked
		or (task.kind == "pickUp" and task.offRoute ~= nil)
		or (task.key ~= nil and routes.skipped[task.key] ~= nil)
end

local function IsUntracked(stop)
	return not stop.corpse and IsEveryTask(stop, IsUntrackedTask)
end

-- Only ignored or off the route, for the gray ring over the blue
local function IsUntrackedOnlyIgnored(stop)
	return IsEveryTask(stop, function(task)
		return not task.untracked
	end)
end

-- For the camp markers' dimming on the zone map (Routes-Map.lua)
routes.IsUntrackedStop = IsUntracked

-- Questie draws its pins a while after a quest changes, and the route can be drawn first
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

-- A stop with any of the player's own tasks is the player's
local function IsPartyStop(stop)
	return IsEveryTask(stop, function(task)
		return task.party
	end)
end

-- marker: anything with the Disc, Ring and Icon of Routes.xml's stop template; textures: Questie's own pin icons
function routes.ApplyStopLook(marker, stop, textures)
	local task = stop.tasks[1]
	marker.Disc:SetVertexColor(routes.TaskColor(task))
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
