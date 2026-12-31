local ADDON_NAME, ns = ...

--[[
	Routes: the route's waypoints on the minimap. Off by default, and Questie's icons are never hidden here:
	they show each spawn and drop exactly, where a waypoint stands for a whole camp. Placed through Questie's
	copy of HereBeDragons-Pins, as Questie places its own, so they turn and zoom with the minimap
]]

local routes = ns.routes

local PIN_REF = "PrettyWideQuestLogRouteMinimap" -- HereBeDragons-Pins keeps each add-on's icons under its own name
--[[
	A marker and its icon at Medium: three quarters of the zone map's 32 and 16 pixels, as big as Questie's
	own minimap icons beside them, picked by eye as the zone map's were. The disc's ring takes the outer
	eighth on each side, so the icon's half of it clears the ring, corners and all
]]
local MARKER_SIZE, MARKER_ICON_SIZE = 24, 12
local NO_TEXTURES = { objectives = {}, turnIns = {}, pickUps = {} } -- Questie's icon for each kind, not its pins'

local markers = {} -- Every marker made, handed out again in order
local hereBeDragonsPins
local refreshAfterCombat = false -- A waypoint went without a marker in combat, so Refresh runs again once it ends

local function Pins()
	hereBeDragonsPins = hereBeDragonsPins or ns.QuestieHereBeDragonsPins()
	return hereBeDragonsPins
end

local function OnMarkerEnter(marker)
	routes.OnMinimapStopEnter(marker) -- Routes-Map-Clicks.lua
end

local function OnMarkerMouseUp(marker, button)
	routes.OnStopMouseUp(marker, button) -- Routes-Map-Clicks.lua
end

-- A marker as the zone map's stop template draws one (Routes.xml): the disc, the ring over it, the icon on top
local function NewMarker()
	local marker = CreateFrame("Frame")
	-- Questie's minimap tooltip reads every pin in its HereBeDragons-Pins copy: data keeps it from erroring, hidden makes it skip ours
	marker.data, marker.hidden = {}, true
	marker.Disc = marker:CreateTexture(nil, "ARTWORK", nil, 0)
	marker.Disc:SetAllPoints()
	marker.Ring = marker:CreateTexture(nil, "ARTWORK", nil, 1)
	marker.Ring:SetTexture("Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Route-Stop-Ring")
	marker.Ring:SetAllPoints()
	marker.Ring:Hide()
	marker.Icon = marker:CreateTexture(nil, "ARTWORK", nil, 2)
	marker.Icon:SetPoint("CENTER")
	marker:SetScript("OnEnter", OnMarkerEnter)
	marker:SetScript("OnMouseUp", OnMarkerMouseUp)
	marker:EnableMouse(true)
	-- A left-click still reaches the minimap, to ping it; right and middle clicks are the marker's
	if marker.SetPassThroughButtons then
		pcall(marker.SetPassThroughButtons, marker, "LeftButton")
	end
	marker:Hide() -- HereBeDragons-Pins shows it, once it's placed
	return marker
end

-- Whether the minimap shows the route: with Quest Route (showMap) on, and never on a flight path, where it's planned again on landing
local function IsShown()
	local settings = routes.Settings()
	return routes.IsMapShown() and settings.showMinimapMarkers and not routes.IsOnTaxi()
end

local function Refresh()
	local pins = Pins()
	if not pins then
		return
	end
	pins:RemoveAllMinimapIcons(PIN_REF)
	if not IsShown() then
		return
	end
	local size = routes.Settings().minimapMarkerScale
	local count = 0
	for _, stop in ipairs(routes.stops) do
		if stop.x and stop.y and stop.instance then
			-- SetPassThroughButtons is protected, so a marker made in combat is blocked and the error names the add-on
			if not markers[count + 1] and InCombatLockdown() then
				refreshAfterCombat = true
				return
			end
			count = count + 1
			local marker = markers[count] or NewMarker()
			markers[count] = marker
			marker:SetSize(MARKER_SIZE * size, MARKER_SIZE * size)
			marker.Icon:SetSize(MARKER_ICON_SIZE * size, MARKER_ICON_SIZE * size)
			marker.stop = stop
			routes.ApplyStopLook(marker, stop, NO_TEXTURES)
			-- Placed, shown and hidden by HereBeDragons-Pins as the player moves, so a reused one keeps no old spot
			marker:ClearAllPoints()
			pins:AddMinimapIconWorld(PIN_REF, marker, stop.instance, stop.x, stop.y, false)
		end
	end
end

routes.AddListener(Refresh)
routes.OnLogin(Refresh)

ns.routesMinimap = {}

-- Core's EVENTS (owner "routesMinimap")
function ns.routesMinimap:OnPlayerRegenEnabled()
	if refreshAfterCombat then
		refreshAfterCombat = false
		Refresh()
	end
end
