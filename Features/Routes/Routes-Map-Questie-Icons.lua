local _, ns = ...

-- Routes: hides Questie's quest icons the route's markers stand in for, and lends the markers their textures

local routes = ns.routes

-- Questie 12.8.0 names its pin template on its HereBeDragons-Pins; older Questie uses this fixed name
local OLD_QUESTIE_TEMPLATE = "HereBeDragonsPinsTemplateQuestie"
local function QuestieTemplate()
	local pins = ns.QuestieHereBeDragonsPins()
	return pins and pins.worldmapPinTemplate or OLD_QUESTIE_TEMPLATE
end

--------------------------------------------------------------------------------
-- Questie's icons
--------------------------------------------------------------------------------

-- A party objective is noted by quest and index too: Questie's party icons hold an objective of its own making
local function NoteTask(task, objectives, turnIns, pickUps)
	if task.kind == "turnIn" then
		turnIns[task.questID] = true
	elseif task.kind == "pickUp" then
		pickUps[task.questID] = true
	elseif task.objective then
		objectives[task.objective] = true
		if task.objective.party then
			objectives[routes.PartyObjectiveKey(task.questID, task.objective.Index)] = true
		end
	end
end

local function RouteTasks()
	local objectives, turnIns, pickUps = {}, {}, {}
	for _, list in ipairs({ routes.stops, routes.camps }) do
		for _, stop in ipairs(list) do
			for _, task in ipairs(stop.tasks) do
				NoteTask(task, objectives, turnIns, pickUps)
			end
		end
	end
	return objectives, turnIns, pickUps
end

routes.hoveredStop = nil -- Set and cleared by the stop pins (Routes-Map-Clicks.lua, Routes-Map.lua)

local function HoveredTasks()
	local objectives, turnIns, pickUps = {}, {}, {}
	for _, task in ipairs(routes.hoveredStop and routes.hoveredStop.tasks or {}) do
		NoteTask(task, objectives, turnIns, pickUps)
	end
	return objectives, turnIns, pickUps
end

local function IsRouteIcon(data, objectives, turnIns, pickUps)
	if data.Type == "complete" then
		return turnIns[data.Id]
	elseif data.Type == "available" then
		return pickUps[data.Id] or false
	end
	local objective = data.Type ~= "available" and data.ObjectiveData
	if not objective then
		return false
	end
	return objectives[objective]
		or (objective.IsPartyObjective and objectives[routes.PartyObjectiveKey(objective.questId, objective.Index)])
end

-- Every party icon hides: the route draws those it plans, and the rest it leaves out on purpose rather than crowd the map
local function IsPartyIcon(data)
	local objective = data.Type ~= "available" and data.Type ~= "complete" and data.ObjectiveData
	return objective and objective.IsPartyObjective == true or false
end

-- A many-source item start keeps its Questie ! (the route has no marker for it); cached, as Questie's database doesn't change
local keepsIcon = {}
local function KeepsQuestieIcon(questID)
	local kept = keepsIcon[questID]
	if kept == nil then
		local helpers = routes.pickUpHelpers
		local QuestieDB = ns.ImportQuestieModule("QuestieDB")
		if not (helpers and QuestieDB and type(QuestieDB.QueryQuestSingle) == "function" and questID) then
			return true -- Nothing to tell by yet: Questie's icon stays
		end
		kept = helpers.IsManySourceDrop(QuestieDB, questID)
		keepsIcon[questID] = kept
	end
	return kept
end

-- While the route draws pick-ups every Questie ! hides, whatever its kind, but a many-source drop's
local function IsHiddenPickUp(data, current)
	return data.Type == "available" and current.allPickUps and not KeepsQuestieIcon(data.Id)
end

-- The sets a pin is checked against, worked out at most once a frame: Questie places pins a batch at a time
local sets, setsTime = {}, nil
local function Sets()
	local now = GetTime()
	if setsTime ~= now then
		setsTime = now
		local mapID = WorldMapFrame and WorldMapFrame:GetMapID()
		sets.hide = routes.IsMapShownOn(mapID) and routes.Settings().hideQuestieIcons
		sets.zoneMapID = mapID and not routes.IsWideMap(mapID) and mapID or nil -- A zone's map keeps to its zone
		sets.allPickUps = routes.PlansPickUps() -- Every Questie ! but a many-source drop's hides (IsHiddenPickUp)
		sets.objectives, sets.turnIns, sets.pickUps = RouteTasks()
		-- The zone discs' quests (Routes-Map-Zones.lua) count as on the route
		for questID in pairs(routes.zoneDiscQuests or {}) do
			sets.pickUps[questID] = true
		end
		sets.hoveredObjectives, sets.hoveredTurnIns, sets.hoveredPickUps = HoveredTasks()
	end
	return sets
end

--[[
	A zone's map reaches over its neighbors' edges, and their icons there are theirs; a city or linked zone
	counts as in it. Cached per pin place, as pins are handed out again
]]
local function IsOtherZonePin(pin, mapID)
	local x, y = pin:GetPosition()
	if not (mapID and x and y) then
		return false
	end
	local place = pin.routeZonePlace
	if not (place and place.mapID == mapID and place.x == x and place.y == y) then
		local hereBeDragons = routes.HereBeDragons()
		local worldX, worldY, instance
		if hereBeDragons then
			worldX, worldY, instance = hereBeDragons:GetWorldCoordinatesFromZone(x, y, mapID)
		end
		place = place or {}
		place.mapID, place.x, place.y = mapID, x, y
		place.outside = worldX ~= nil and not routes.IsInMapZone({ x = worldX, y = worldY, instance = instance }, mapID)
		pin.routeZonePlace = place
	end
	return place.outside
end

--[[
	The pins are HereBeDragons', which Questie never shows or hides, so its icon state is left alone and a pin
	handed out again shows on its own. Manual icons (townsfolk, trainers, vendors, Show on Map) are never hidden
]]
local function ApplyToPin(pin, current)
	local data = pin.icon and pin.icon.data
	local isQuestIcon = data ~= nil and data.Type ~= "manual"
	local covered = false
	if isQuestIcon then
		local onRoute = IsRouteIcon(data, current.objectives, current.turnIns, current.pickUps)
		local hovered = IsRouteIcon(data, current.hoveredObjectives, current.hoveredTurnIns, current.hoveredPickUps)
		covered = (onRoute or IsPartyIcon(data) or IsHiddenPickUp(data, current)) and not hovered
	end
	local hidden = current.hide and isQuestIcon and (covered or IsOtherZonePin(pin, current.zoneMapID))
	if hidden then
		pin:Hide()
		pin.hiddenByRoute = true
	elseif pin.hiddenByRoute then
		pin:Show()
		pin.hiddenByRoute = nil
	end
end

local function ApplyQuestieIcons()
	if not WorldMapFrame then
		return
	end
	setsTime = nil -- The route or the hovered marker may have changed this frame
	local current = Sets()
	for pin in WorldMapFrame:EnumeratePinsByTemplate(QuestieTemplate()) do
		ApplyToPin(pin, current)
	end
end

-- Checked as it lands, not a frame later: Questie redraws party objectives on every progress update and they'd flash
local function ApplyToPlacedIcon(icon)
	local pin = icon and icon.GetParent and icon:GetParent()
	if pin and pin.icon == icon then
		ApplyToPin(pin, Sets())
	end
end

-- Questie draws in batches, a pin at a time, so the icons are checked again once a batch is done
local applyPending
local function RequestApplyQuestieIcons()
	if applyPending then
		return
	end
	applyPending = true
	C_Timer.After(0, function()
		applyPending = nil
		ApplyQuestieIcons()
	end)
end

local function QuestieTextures()
	local byObjective, byTurnIn, byPickUp = {}, {}, {}
	for pin in WorldMapFrame:EnumeratePinsByTemplate(QuestieTemplate()) do
		local icon = pin.icon
		local data = icon and icon.data
		if data and icon.texture then
			if data.Type == "complete" then
				byTurnIn[data.Id] = byTurnIn[data.Id] or icon.texture:GetTexture()
			elseif data.Type == "available" then
				byPickUp[data.Id] = byPickUp[data.Id] or icon.texture:GetTexture()
			elseif data.ObjectiveData and not byObjective[data.ObjectiveData] then
				byObjective[data.ObjectiveData] = icon.texture:GetTexture()
			end
		end
	end
	return byObjective, byTurnIn, byPickUp
end

-- Called as the route draws (Routes-Map.lua)
routes.ApplyQuestieIcons = ApplyQuestieIcons
routes.RequestApplyQuestieIcons = RequestApplyQuestieIcons
routes.ApplyToPlacedQuestieIcon = ApplyToPlacedIcon
routes.QuestieTextures = QuestieTextures
