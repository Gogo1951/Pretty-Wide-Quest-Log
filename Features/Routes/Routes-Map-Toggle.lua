local ADDON_NAME, ns = ...

--[[
	Routes: the world map's button that shows or hides the route, in the stack of map buttons Questie and
	RareScanner share (Krowi_WorldMapButtons), so it sits with theirs and looks like theirs; without the
	library, alone at the map's top left
]]

local routes = ns.routes
local L = ns.L

local SPACE = ns.LAYOUT.SPACE

local MAP_BUTTONS = "Krowi_WorldMapButtons-1.4" -- The library Questie's and RareScanner's map buttons stack in
-- The round button as Questie's own (QuestieWorldMapButtonTemplate.xml), in its sizes, so the stack matches
local BUTTON_SIZE = 32
local BACKGROUND_SIZE, BACKGROUND_X, BACKGROUND_Y = 25, 2, -4
local ICON_SIZE, ICON_X, ICON_Y = 22, 6, -5
local BORDER_SIZE = 54
local ICON = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Pretty-Wide-Quest-Log"
local ICON_MASK = "Interface\\CharacterFrame\\TempPortraitAlphaMask" -- Rounds the avatar to the border's hole
local OFF_ALPHA = 0.5

local button

local function MapID()
	return WorldMapFrame and WorldMapFrame:GetMapID()
end

-- The switch this map's kind answers to
local function SwitchKey()
	return routes.IsWideMap(MapID()) and "showWideMapMarkers" or "showMap"
end

local function Toggle()
	local mapID = MapID()
	if routes.IsMapShownOn(mapID) then
		routes.SetSetting(SwitchKey(), false)
	else
		-- A continent's map needs the Waypoint Markers on as well as its own switch
		if not routes.Settings().showMap then
			routes.SetSetting("showMap", true)
		end
		if routes.IsWideMap(mapID) and not routes.Settings().showWideMapMarkers then
			routes.SetSetting("showWideMapMarkers", true)
		end
	end
	ns.RefreshSettings()
end

local function Update()
	if not button then
		return
	end
	local shown = routes.IsMapShownOn(MapID())
	button.icon:SetDesaturated(not shown)
	button.icon:SetAlpha(shown and 1 or OFF_ALPHA)
end

local function MenuEntries()
	local rows = routes.MapMenuRows()
	rows:AddLine(L["ROUTES_MAP_TOGGLE"])
	rows:MakeHeader()
	local shown = routes.IsMapShownOn(MapID())
	local wide = routes.IsWideMap(MapID())
	local action
	if wide then
		action = shown and L["ROUTES_MAP_HIDE_WIDE"] or L["ROUTES_MAP_SHOW_WIDE"]
	else
		action = shown and L["ROUTES_MAP_HIDE_ZONE"] or L["ROUTES_MAP_SHOW_ZONE"]
	end
	rows:AddLine(L["ROUTES_MAP_TOGGLE_NOTE"], ns.GetColorRGB("TEXT"))
	rows:AddHints({ { L["ROUTES_CLICK"], action, Toggle } })
	return rows.entries
end

-- The round button's art, on a button the library or this file made
local function Dress(target)
	target:SetSize(BUTTON_SIZE, BUTTON_SIZE)
	local background = target:CreateTexture(nil, "BACKGROUND")
	background:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
	background:SetSize(BACKGROUND_SIZE, BACKGROUND_SIZE)
	background:SetPoint("TOPLEFT", BACKGROUND_X, BACKGROUND_Y)
	target.icon = target:CreateTexture(nil, "ARTWORK")
	target.icon:SetTexture(ICON)
	target.icon:SetSize(ICON_SIZE, ICON_SIZE)
	target.icon:SetPoint("TOPLEFT", ICON_X, ICON_Y)
	if target.icon.SetMask then
		target.icon:SetMask(ICON_MASK)
	end
	local border = target:CreateTexture(nil, "OVERLAY")
	border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
	border:SetSize(BORDER_SIZE, BORDER_SIZE)
	border:SetPoint("TOPLEFT")
	target:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight", "ADD")
end

local function Build(map)
	local library = LibStub and LibStub(MAP_BUTTONS, true)
	if library then
		-- The library places it under the others and calls Refresh as the map changes
		button = library:Add(nil, "Button")
	else
		button = CreateFrame("Button", "PrettyWideQuestLogRouteMapToggle", map.ScrollContainer or map)
		button:SetPoint("TOPLEFT", map:GetCanvasContainer(), "TOPLEFT", SPACE.NEAR, -SPACE.NEAR)
		hooksecurefunc(map, "OnMapChanged", Update)
	end
	if button:GetFrameStrata() ~= "TOOLTIP" then
		button:SetFrameStrata("HIGH") -- As Questie's, over the map's pins
	end
	Dress(button)
	button.Refresh = Update
	button:SetScript("OnClick", function()
		routes.CloseMapMenu()
		Toggle()
	end)
	button:SetScript("OnEnter", function(self)
		routes.OpenMapMenu(self, "toggle", MenuEntries)
	end)
	button:SetScript("OnShow", Update)
	Update()
end

-- From Routes-Map.lua, once the world map is there (it loads on demand on some clients)
function routes.AddMapToggle(map)
	if not button and map then
		Build(map)
	end
end

routes.AddListener(Update)
