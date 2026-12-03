local _, ns = ...

--[[
	Routes, every client: one route through the log's quests, the way QuestHelper drew one. Settings on
	ns.db.profile.routes, the arrow's spot on ns.db.global.routesArrowPoint.
]]

local routes = {}
ns.routes = routes

--[[
	In an area means among its mobs, not on the way: Questie's camp spawns lie about 22 yards apart, up to 75
	at the most spread out, so 60 covers almost every camp. AREA_GRACE keeps the edge from flickering.
]]
routes.AREA_REACH = 60 -- Yards from an objective's nearest spawn that count as being in its area
routes.AREA_GRACE = 30 -- Yards past an objective area's edge the player can stray and still be in it

--------------------------------------------------------------------------------
-- Settings
--------------------------------------------------------------------------------

-- The defaults table itself until the saved settings load: never write to it then
function routes.Settings()
	if not ns.db then
		return ns.DATABASE_DEFAULTS.profile.routes
	end
	return ns.db.profile.routes
end

-- Account-wide, so no profile change moves the arrow
function routes.ArrowPoint()
	return ns.db and ns.db.global.routesArrowPoint
end

function routes.SetArrowPoint(point)
	ns.db.global.routesArrowPoint = point
end

--[[
	MIGRATION (remove after 2026-12-06): Routes settings move from ns.db.global.routes to the profile, and
	the arrow's spot to ns.db.global.routesArrowPoint. Keys Routes no longer has (planTurnIns) are dropped
]]
local function MigrateSettings()
	local old = ns.db.global.routes
	if type(old) ~= "table" then
		return
	end
	local settings, defaults = ns.db.profile.routes, ns.DATABASE_DEFAULTS.profile.routes
	for key, value in pairs(old) do
		if key == "arrowPoint" then
			if ns.db.global.routesArrowPoint == nil then
				ns.db.global.routesArrowPoint = value
			end
		elseif defaults[key] ~= nil then
			settings[key] = value
		end
	end
	ns.db.global.routes = nil
end

--[[
	MIGRATION (remove after 2026-12-07): settings Routes no longer has are dropped from the profile: the
	Quest Arrow's cycleSeconds, and enabled, which no control could change
]]
local function DropRetiredSettings()
	local settings = ns.db.profile.routes
	settings.cycleSeconds = nil
	settings.enabled = nil
end

--[[
	MIGRATION (remove after 2026-12-11): Show Future Turn-Ins (showUpcomingTurnIns) is part of Predictive
	Questing Routes (predictiveRoutes) now, so it's dropped from the profile, and
	planQuestChains, from test builds
]]
local function DropPredictiveSettings()
	local settings = ns.db.profile.routes
	settings.showUpcomingTurnIns = nil
	settings.planQuestChains = nil
end

--[[
	MIGRATION (remove after 2026-12-17): Lowest Quest Level went from difficulty colors (localQuestLevel) to
	levels below the player (lowestQuestLevel), so the old one is dropped from the profile
]]
local function DropQuestColorSetting()
	ns.db.profile.routes.localQuestLevel = nil
end

--[[
	MIGRATION (remove after 2026-12-17): What to Route's Plan Ahead (planAhead) replaced the Predictive
	Questing Routes and Local Available Quests switches (predictiveRoutes, showLocalQuests), and its Quest
	Types to Pick Up Along the Route boxes the escort and other-zone choices (localEscortQuests,
	localOtherZoneQuests). Predictive on is Plan Ahead; Local Available Quests off, Your Quests Only. An
	escort or other-zone choice of "route" checks its box; "map" and "off" leave it unchecked, a gray marker
]]
local function MoveWhatToRouteSettings()
	local settings = ns.db.profile.routes
	if settings.predictiveRoutes == true then
		settings.planAhead = "zone"
	elseif settings.showLocalQuests == false then
		settings.planAhead = "yours"
	end
	if settings.localEscortQuests == "route" then
		settings.pickUpEscort = true
	end
	if settings.localOtherZoneQuests == "route" then
		settings.pickUpOtherZone = true
	end
	settings.predictiveRoutes, settings.showLocalQuests = nil, nil
	settings.localEscortQuests, settings.localOtherZoneQuests = nil, nil
end

--[[
	MIGRATION (remove after 2026-12-25): Route Focus's Easiest First ("easiest") is gone, as every focus now
	takes an area's quests before working it (Routes-Focus.lua), so a profile that chose it gets Fastest
	Clear, the default
]]
local function DropEasiestFirst()
	if ns.db.profile.routes.routeFocus == "easiest" then
		ns.db.profile.routes.routeFocus = "fastest"
	end
end

function routes.Print(message)
	ns:PrintMessage(message)
end

-- Click hints as rows (README-Notes): action left in blue, click right in gray; each { click, action }
function routes.AddClickHints(tooltip, hints)
	local red, green, blue = ns.GetColorRGB("INFO")
	local mutedRed, mutedGreen, mutedBlue = ns.GetColorRGB("MUTED")
	if tooltip:NumLines() > 0 then
		tooltip:AddLine(" ")
	end
	for index, hint in ipairs(hints) do
		if index > 1 then
			tooltip:AddLine(" ") -- A blank line between hints, as the options panels space their rows
		end
		tooltip:AddDoubleLine(hint[2], hint[1], red, green, blue, mutedRed, mutedGreen, mutedBlue)
	end
end

-- Questie's quest link, then back to the message's white; else the name
function routes.QuestLink(questID, name)
	local QuestieLink = ns.ImportQuestieModule("QuestieLink")
	if questID and QuestieLink and type(QuestieLink.GetQuestHyperLink) == "function" then
		local ok, link = pcall(QuestieLink.GetQuestHyperLink, QuestieLink, questID)
		if ok and type(link) == "string" and link ~= "" then
			return link .. ns.GetColor("TEXT")
		end
	end
	return name or tostring(questID or "")
end

-- Questie's copy of HereBeDragons, for world positions and distances in yards; nil until Questie has loaded it
local hereBeDragons
function routes.HereBeDragons()
	hereBeDragons = hereBeDragons or ns.QuestieHereBeDragons()
	return hereBeDragons
end

-- Every entry, keys too: spawn lists, for the blob caches
function routes.CountEntries(list)
	local count = 0
	for _ in pairs(list) do
		count = count + 1
	end
	return count
end

-- No name for an event's spawns: they're a place (an escort's end) named only by the objective's text again
function routes.SpawnName(objective, spawnData)
	local event = objective.Type == "event"
		or (Questie and spawnData.Icon ~= nil and spawnData.Icon == Questie.ICON_TYPE_EVENT)
	return not event and spawnData.Name or nil
end

-- From the cursor's position, not IsMouseOver, so a controller's cursor counts (as Menu-Kit's Kit.IsCursorOver)
function routes.IsCursorOver(frame, inset)
	if not (frame and frame:IsVisible()) then
		return false
	end
	local left, right, top, bottom = frame:GetLeft(), frame:GetRight(), frame:GetTop(), frame:GetBottom()
	if not left then
		return false
	end
	inset = inset or 0
	local scale = frame:GetEffectiveScale()
	local x, y = GetCursorPosition()
	x, y = x / scale, y / scale
	return x >= left + inset and x <= right - inset and y >= bottom and y <= top
end

--------------------------------------------------------------------------------
-- The route
--------------------------------------------------------------------------------

--[[
	The route as drawn: each stop { x, y, instance, radius, tasks }, x and y in world yards, radius its blob's
	reach. routes.start is where the player stood when it was planned.
]]
routes.stops = {}
-- Every place each objective can be done, in every zone, shaped as stops, for the map (Routes-Camps.lua)
routes.camps = {}
--[[
	Ignored task keys, each { label, questID, order, zone } (Routes-Ignore.lua): the player's own saved in
	char.routesIgnored; a party member's go once everyone with its quest leaves the group.
]]
routes.skipped = {}
--[[
	Map-only pick-ups right-clicked onto the route, each { questID, zone }, until that zone is reset
	(Routes-Ignore.lua); saved in char.routesAdded.
]]
routes.added = {}
routes.ignoredMembers = {} -- Party members whose quests are left out, by name as routes.UnitFullName gives it
routes.loginHandlers = {} -- Run at PLAYER_LOGIN, once the saved settings exist
local listeners = {}

function routes.AddListener(listener)
	listeners[#listeners + 1] = listener
end

function routes.OnLogin(handler)
	routes.loginHandlers[#routes.loginHandlers + 1] = handler
end

local function Notify()
	for _, listener in ipairs(listeners) do
		local ok, problem = pcall(listener)
		if not ok then
			geterrorhandler()(problem)
		end
	end
end
routes.Notify = Notify -- For the planner (Routes-Planner.lua)

function routes.ResetArrowPosition()
	routes.SetArrowPoint(nil)
	if routes.ResetArrow then
		routes.ResetArrow()
	end
end

-- The Quest Route (showLine) draws only between the markers, so it never needs a plan of its own
function routes.IsWanted()
	local settings = routes.Settings()
	return (settings.showMap or settings.showArrow) and true or false
end

function routes.IsMapShown()
	local settings = routes.Settings()
	return settings.showMap
end

-- Whether a map is a continent's, the world's or the cosmos', not a zone's or one inside a zone
function routes.IsWideMap(mapID)
	local info = mapID and C_Map.GetMapInfo(mapID)
	return info ~= nil and info.mapType ~= nil and info.mapType <= Enum.UIMapType.Continent
end

-- Where the markers don't show, Questie's icons and Blizzard's quest markers stay, as nothing stands in for them
function routes.IsMapShownOn(mapID)
	if not routes.IsMapShown() then
		return false
	end
	return routes.Settings().showWideMapMarkers or not routes.IsWideMap(mapID)
end

-- A switch that brings the route back into view plans it, rather than waiting for the next change
local function PlanIfShownAgain(key)
	if (key == "showMap" or key == "showArrow") and routes.Settings()[key] and #routes.stops == 0 then
		routes.RequestPlan()
	end
end

-- Redraws what shows the setting; a route nothing shows any more is cleared
function routes.SetSetting(key, value)
	local was = routes.Settings()[key]
	routes.Settings()[key] = value
	if key == "planAhead" and value == "zone" and was ~= "zone" then
		StaticPopup_Show("PRETTYWIDEQUESTLOG_PREDICTIVE") -- Routes-Chains.lua
	end
	routes.UpdateWatcher()
	if routes.IsWanted() then
		Notify()
		PlanIfShownAgain(key)
	else
		routes.Clear()
	end
end

function routes.Clear()
	routes.CancelPlan()
	routes.stops = {}
	routes.camps = {}
	routes.signature = nil
	Notify()
end

-- After a profile reset, switch or copy (ns:ApplyProfile): redraws with the new settings and plans or clears
function routes.ApplySettings()
	routes.UpdateWatcher()
	if routes.IsWanted() then
		Notify()
		routes.RequestPlan()
	else
		routes.Clear()
	end
end

-- Events arrive through Core's dispatcher (Core.lua's EVENTS, owner "routes"); the planner's are in Routes-Planner.lua

function routes:OnPlayerLogin()
	MigrateSettings() -- MIGRATION (remove after 2026-12-06)
	DropRetiredSettings() -- MIGRATION (remove after 2026-12-07)
	DropPredictiveSettings() -- MIGRATION (remove after 2026-12-11)
	DropQuestColorSetting() -- MIGRATION (remove after 2026-12-17)
	MoveWhatToRouteSettings() -- MIGRATION (remove after 2026-12-17)
	DropEasiestFirst() -- MIGRATION (remove after 2026-12-25)
	for _, handler in ipairs(routes.loginHandlers) do
		handler()
	end
end
