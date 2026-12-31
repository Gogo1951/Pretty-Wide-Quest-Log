local ADDON_NAME, ns = ...

-- Routes: the world map's route toggle, stacked with Questie's and RareScanner's (Krowi_WorldMapButtons); alone at the top left without it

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
		-- A continent's map needs Quest Route (showMap) on as well as its own switch
		if not routes.Settings().showMap then
			routes.SetSetting("showMap", true)
		end
		if routes.IsWideMap(mapID) and not routes.Settings().showWideMapMarkers then
			routes.SetSetting("showWideMapMarkers", true)
		end
		-- And a zone's map its own, which the Quest Arrow menu's Show on Zone Map: None turns off
		if not routes.IsWideMap(mapID) and not routes.Settings().showZoneMapMarkers then
			routes.SetSetting("showZoneMapMarkers", true)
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

-- Its switch looks as the Quest Arrow menu's do (Routes-Arrow-Menu.lua) and flips in place, keeping the menu open
local function MenuEntries()
	local rows = routes.MapMenuRows()
	rows:AddLine(L["ROUTES_MAP_TOGGLE"])
	rows:MakeHeader()
	local shown = routes.IsMapShownOn(MapID())
	rows:Add({
		kind = "toggle",
		left = routes.IsWideMap(MapID()) and L["ROUTES_MAP_WORLD_MAPS"] or L["ROUTES_MAP_ZONE_MAPS"],
		leftColor = not shown and "MUTED" or nil,
		right = shown and L["ROUTES_MENU_ON"] or L["ROUTES_MENU_OFF"],
		rightColor = shown and "ON" or "MUTED",
		action = Toggle,
		keepOpen = true,
	})
	local red, green, blue = ns.GetColorRGB("MUTED")
	rows:AddLine(L["ROUTES_MAP_TOGGLE_NOTE"], red, green, blue, true) -- Wrapped, as a long note runs off the menu
	-- Only while the zone shown has quests hidden from a giver's menu on the docked map (routes.HideQuest)
	local mapID = MapID()
	if mapID and routes.HiddenQuestCount(mapID) > 0 then
		rows:Add({ kind = "spacer" })
		rows:Add({
			kind = "action",
			left = L["RESTORE_HIDDEN_QUESTS"],
			leftColor = "INFO",
			action = function()
				routes.RestoreHiddenQuests(mapID)
			end,
		})
	end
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
