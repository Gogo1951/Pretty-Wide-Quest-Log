local ADDON_NAME, ns = ...

-- The map comes with the wide quest log on every client whose TOC loads this file
ns.hasQuestMap = true

--[[
	The mixin of the quest map's own pin templates (Quest-Map.xml and Questie-Map.xml). The map
	canvas calls SetPassThroughButtons on every pin it acquires, which WoW blocks in combat, so these pins
	skip it, as HereBeDragons-Pins does for Questie's
]]
PrettyWideQuestLogPinMixin = CreateFromMixins(MapCanvasPinMixin)
function PrettyWideQuestLogPinMixin.SetPassThroughButtons() end

ns.AddWideQuestLogPart(function()
	local L = ns.L
	local LAYOUT = ns.LAYOUT

	--[[
		A map docked to the right of the quest log, showing the selected quest's zone. It's Blizzard's map
		canvas with a handful of the world map's data providers, as the Battlefield Map does it, so nothing of
		the world map itself is touched. Forever-Quest-Map.lua adds the layers and defines
		ns.questMap.FollowQuest, which puts the map on the selected quest
	]]

	local window = ns.questLogFrame
	local canvas = PrettyWideQuestLogMapFrame
	local SPACE = LAYOUT.SPACE

	local questMap = { canvas = canvas }
	ns.questMap = questMap

	local MAP_ASPECT = 1002 / 668 -- Width over height of Blizzard's map art

	--[[
		The panel the map and Zone Info (Zone-Info.lua) sit on: the Quest Arrow menu's plate, PANEL_WIDTH wide
		and as tall as the window, PANEL_GAP right of its right edge and level with its top. Its header row, laid
		out as the menu's (Routes-Arrow-Menu-Panel.lua), has its text EDGE in from the plate's edge: the zone's
		name, which opens the zone picker (Questie-Map.lua), the Short Name and a close button. The map sits
		under it, EDGE in from the plate's sides and as tall as its art needs at that width, in a MAP_EDGE dark
		edge; Zone Info fills the plate under the map
	]]
	local PANEL_WIDTH = 544
	local PANEL_GAP = SPACE.GROUP
	local EDGE = SPACE.GROUP
	local HEADER_TOP = EDGE - SPACE.NEAR -- The header row's own SPACE.NEAR above its text makes up EDGE
	local HEADER_HEIGHT = 28 -- A 12-point line with SPACE.NEAR above and below, as a menu row
	local MAP_WIDTH = PANEL_WIDTH - 2 * EDGE
	local MAP_HEIGHT = math.floor(MAP_WIDTH / MAP_ASPECT + 0.5)
	local MAP_TOP = HEADER_TOP + HEADER_HEIGHT
	local MAP_EDGE = 1
	local ARROW_TEXTURE = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Menu-Arrow" -- The menu's chevron

	-- From the panel's top to Zone Info's, under the map's edge (Zone-Info.lua)
	questMap.ZONE_INFO_TOP = MAP_TOP + MAP_HEIGHT + MAP_EDGE

	--------------------------------------------------------------------------------
	-- Frame
	--------------------------------------------------------------------------------

	-- The window's child, so it moves and scales with it
	local panel = CreateFrame("Frame", nil, window)
	panel:SetWidth(PANEL_WIDTH)
	panel:EnableMouse(true)
	questMap.panel = panel

	--[[
		The Quest Arrow menu's plate, nine-sliced at its alpha (Routes-Arrow-Menu-Panel.lua's AddPlate), added
		as the panel first shows, since Routes loads after this file
	]]
	local plated = false
	panel:HookScript("OnShow", function(self)
		local panels = ns.routes and ns.routes.arrowMenuPanels
		if not plated and panels then
			plated = true
			panels.AddPlate(self)
		end
	end)

	local header = CreateFrame("Frame", nil, panel)
	header:SetPoint("TOPLEFT", 0, -HEADER_TOP)
	header:SetPoint("TOPRIGHT", 0, -HEADER_TOP)
	header:SetHeight(HEADER_HEIGHT)

	--[[
		As Good to Go's Buff Duty window: the game's close button at SPACE.GROUP square, EDGE in from the
		plate's right as the text is from every side, centered on the header's line
	]]
	local closeButton = CreateFrame("Button", nil, header, "UIPanelCloseButtonNoScripts")
	closeButton:SetSize(SPACE.GROUP, SPACE.GROUP)
	closeButton:SetPoint("RIGHT", -EDGE, 0)
	questMap.closeButton = closeButton

	local shortName = header:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	shortName:SetPoint("RIGHT", closeButton, "LEFT", -SPACE.LINE, 0)
	shortName:SetText(L["ADDON_SHORT_NAME"])
	shortName:SetTextColor(ns.GetColorRGB("MUTED"))

	--[[
		The zone's name in gold. While there's a zone to pick (questMap.SetZonePickable) the menu's chevron
		points down right after it, as a dropdown's does, and the name turns white under the mouse
	]]
	local zoneButton = CreateFrame("Button", nil, header)
	zoneButton:SetPoint("LEFT", EDGE, 0)
	zoneButton:SetPoint("RIGHT", shortName, "LEFT", -SPACE.GROUP, 0)
	zoneButton:SetHeight(HEADER_HEIGHT)
	zoneButton:EnableMouse(false)
	questMap.zoneButton = zoneButton

	local zoneName = zoneButton:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	zoneName:SetJustifyH("LEFT")
	zoneName:SetWordWrap(false)
	zoneName:SetTextColor(ns.GetColorRGB("TITLE"))

	zoneName:SetPoint("LEFT")

	local zoneArrow = zoneButton:CreateTexture(nil, "OVERLAY")
	zoneArrow:SetTexture(ARROW_TEXTURE)
	zoneArrow:SetRotation(-math.pi / 2) -- The art points right; a dropdown's points down
	local _, lineSize = zoneName:GetFont()
	lineSize = lineSize or 12
	zoneArrow:SetSize(lineSize, lineSize)
	zoneArrow:SetPoint("LEFT", zoneName, "RIGHT", SPACE.LINE, 0)
	zoneArrow:Hide()

	-- The name as wide as its text, cut short only where the chevron after it would pass the button's end
	local function FitZoneName()
		zoneName:SetWidth(0)
		local room = zoneButton:GetWidth()
		if zoneArrow:IsShown() then
			room = room - SPACE.LINE - lineSize
		end
		if room > 0 and zoneName:GetStringWidth() > room then
			zoneName:SetWidth(room)
		end
	end
	zoneButton:SetScript("OnSizeChanged", FitZoneName)

	zoneButton:SetScript("OnEnter", function()
		zoneName:SetTextColor(ns.GetColorRGB("BODY"))
	end)
	zoneButton:SetScript("OnLeave", function()
		zoneName:SetTextColor(ns.GetColorRGB("TITLE"))
	end)

	-- The zone the map shows, named by Questie-Map.lua as it puts the map there
	function questMap.SetZoneName(name)
		zoneName:SetText(name or "")
		FitZoneName()
	end

	-- Whether a click on the zone's name opens the zone picker (Questie-Map.lua)
	function questMap.SetZonePickable(pickable)
		pickable = pickable and true or false
		zoneButton:EnableMouse(pickable)
		zoneArrow:SetShown(pickable)
		if not pickable then
			zoneName:SetTextColor(ns.GetColorRGB("TITLE"))
		end
		FitZoneName()
	end

	-- The map, in a dark edge MAP_EDGE wide
	local holder = CreateFrame("Frame", nil, panel)
	holder:SetPoint("TOPLEFT", EDGE - MAP_EDGE, -(MAP_TOP - MAP_EDGE))
	holder:SetSize(MAP_WIDTH + 2 * MAP_EDGE, MAP_HEIGHT + 2 * MAP_EDGE)
	local mapEdge = holder:CreateTexture(nil, "BACKGROUND")
	mapEdge:SetAllPoints()
	mapEdge:SetColorTexture(0, 0, 0, 1)
	questMap.holder = holder

	canvas:SetParent(holder)
	canvas:SetFrameLevel(holder:GetFrameLevel() + 1)
	canvas:ClearAllPoints()
	canvas:SetPoint("TOPLEFT", MAP_EDGE, -MAP_EDGE)
	canvas:SetPoint("BOTTOMRIGHT", -MAP_EDGE, MAP_EDGE)

	-- The map always shows the whole zone. The wheel stays enabled, so it doesn't zoom the camera instead
	canvas.ScrollContainer:SetMouseWheelZoomMode(MAP_CANVAS_MOUSE_WHEEL_ZOOM_BEHAVIOR_NONE)

	--[[
		PANEL_GAP right of the window and as tall as it. Map Scale scales the panel, so both are divided by it
		to stay the window's measures
	]]
	local function LayOut()
		local scale = panel:GetScale()
		panel:ClearAllPoints()
		panel:SetPoint("TOPLEFT", window, "TOPRIGHT", PANEL_GAP / scale, 0)
		panel:SetHeight(window:GetHeight() / scale)
	end
	window:HookScript("OnSizeChanged", LayOut)

	-- Map Scale, on top of the quest log's own scale, which the panel follows as the window's child
	function ns.ApplyMapScale()
		panel:SetScale(ns.db.global.mapScale)
		LayOut()
	end
	window:HookScript("OnShow", ns.ApplyMapScale)

	-- The map art is fitted to the scroll frame's size once the new size has taken, not when it's asked for
	canvas.ScrollContainer:HookScript("OnSizeChanged", function()
		canvas:OnFrameSizeChanged()
	end)

	-- A client can know a map it has no art for, as with some dungeons Questie names, and the canvas can't draw one
	function questMap.CanShowMap(mapID)
		local layers = mapID and C_Map.GetMapArtLayers(mapID)
		return layers and #layers > 0 or false
	end

	-- The map itself when it has art, otherwise the nearest map above it that does (a dungeon's zone, a zone's continent)
	local function DrawableMap(mapID)
		local seen = {}
		while mapID and mapID > 0 and not seen[mapID] do
			if questMap.CanShowMap(mapID) then
				return mapID
			end
			seen[mapID] = true
			local info = C_Map.GetMapInfo(mapID)
			mapID = info and info.parentMapID
		end
		return nil
	end

	--[[
		The map the canvas was given, or nil before its first. Blizzard's canvas:GetMapID() answers the player's
		map until one is set, so it can't tell whether the canvas has a map yet
	]]
	local function CanvasMap()
		return canvas.mapID
	end

	--[[
		Whether the canvas can draw: its scroll frame has built the zoom levels every layer asks for. They're
		built only once the scroll frame takes a map, which comes after canvas.mapID is set, so a map alone
		doesn't promise them
	]]
	local function CanDraw()
		return canvas.ScrollContainer.zoomLevels ~= nil
	end

	-- Set while the canvas is showing but can't draw yet, for want of a map (the canvas's OnShow below)
	local drawPending = false

	-- Returns whether the map moved, which redraws every layer
	function questMap.ShowMap(mapID)
		mapID = DrawableMap(mapID)
		if not mapID or CanvasMap() == mapID then
			return false
		end
		canvas:SetMapID(mapID)
		if drawPending and CanDraw() then
			drawPending = false
			MapCanvasMixin.OnShow(canvas)
		end
		return true
	end

	--[[
		A map is needed before the canvas first draws, as the Battlefield Map does it: drawing with none breaks
		Blizzard's map code, whose layers ask for zoom levels it only builds for a map. When the quest's map and
		the player's have no art to climb to, as in some dungeons, the world map's own fallback stands in. If
		even that finds none, the drawing waits for the first map to arrive (questMap.ShowMap)
	]]
	canvas:SetScript("OnShow", function(self)
		questMap.FollowQuest()
		if not CanvasMap() then
			if not questMap.ShowMap(MapUtil.GetDisplayableMapForPlayer()) and C_Map.GetFallbackWorldMapID then
				questMap.ShowMap(C_Map.GetFallbackWorldMapID())
			end
		end
		if CanDraw() then
			MapCanvasMixin.OnShow(self)
		else
			drawPending = true
		end
	end)
	canvas:HookScript("OnHide", function()
		drawPending = false
	end)

	--------------------------------------------------------------------------------
	-- The player
	--------------------------------------------------------------------------------

	-- The player (Player-Map-Pin.lua), over every other layer: Forever-Quest-Map.lua adds its level last
	ns.AddPlayerPin(canvas)

	--------------------------------------------------------------------------------
	-- Showing and hiding
	--------------------------------------------------------------------------------

	-- Show Map / Hide Map, on the toolbar line after Expand All and Track All, in the window's button look
	local toggleButton = ns.CreateWindowButton(window, nil, nil, LAYOUT.TOOLBAR_CONTROL_HEIGHT)
	toggleButton:SetPoint("LEFT", ns.listButtons[#ns.listButtons], "RIGHT", LAYOUT.LIST_BUTTONS_GAP, 0)
	questMap.toggleButton = toggleButton

	--[[
		The toolbar line laid out from its right end: Show Map clear of the quest count at its widest, Track All
		and Expand All before it, and the search box taking the room left from where it starts, so the line
		fits the window whatever the labels' language. Until the count is measured, Show Map sits at the end
	]]
	local searchBox, expandButton = window.searchBox, ns.listButtons[1]
	local gap = LAYOUT.LIST_BUTTONS_GAP
	if searchBox and expandButton and window.WidestQuestCountWidth then
		toggleButton:ClearAllPoints()
		toggleButton:SetPoint("RIGHT", window, "TOPRIGHT", -SPACE.GROUP, LAYOUT.TOOLBAR_Y)
		local previous = toggleButton
		for index = #ns.listButtons, 1, -1 do
			local button = ns.listButtons[index]
			button:ClearAllPoints()
			button:SetPoint("RIGHT", previous, "LEFT", -gap, 0)
			previous = button
		end
		searchBox:SetPoint("RIGHT", expandButton, "LEFT", -gap, 0)
	end

	-- Wide enough for the longer of its two labels, and clear of the count, once the fonts are ready
	local fitted
	toggleButton:HookScript("OnShow", function(self)
		if fitted then
			return
		end
		fitted = true
		local current, width = self:GetText(), 0
		for _, label in ipairs({ SHOW_MAP, L["HIDE_MAP"] }) do
			self:SetText(label)
			width = math.max(width, self:GetTextWidth() + LAYOUT.LABEL_PADDING)
		end
		self:SetText(current)
		self:SetWidth(width)
		if searchBox and expandButton and window.WidestQuestCountWidth then
			local countRoom = window.WidestQuestCountWidth() + gap
			self:SetPoint("RIGHT", window, "TOPRIGHT", -(SPACE.GROUP + countRoom), LAYOUT.TOOLBAR_Y)
		end
	end)

	--[[
		Remembered across sessions; shown unless it was closed. With no quests in the log there's nothing
		to map, so the panel and its button are hidden then, leaving what was remembered as it is; with Zone
		Info on (questMap.zoneInfoShown), the panel stays for it, the map on the player's zone
	]]
	local logEmpty = false

	local function ApplyShown()
		local shown = not ns.db.global.mapHidden
		local hasUse = not logEmpty or questMap.zoneInfoShown
		panel:SetShown(shown and hasUse)
		toggleButton:SetShown(hasUse and true or false)
		toggleButton:SetText(shown and L["HIDE_MAP"] or SHOW_MAP)
	end

	-- Zone Info under the map, or not: whether an empty log keeps the panel (Zone-Info.lua)
	function questMap.SetZoneInfoShown(shown)
		shown = shown and true or false
		if shown ~= (questMap.zoneInfoShown or false) then
			questMap.zoneInfoShown = shown
			ApplyShown()
		end
	end

	-- The quest list (Forever-Quest-List.lua) says whether the log has any quests each time it updates
	function questMap.SetLogEmpty(isEmpty)
		isEmpty = isEmpty and true or false
		if isEmpty ~= logEmpty then
			logEmpty = isEmpty
			ApplyShown()
		end
	end

	function questMap.IsLogEmpty()
		return logEmpty
	end

	local function SetShown(shown)
		ns.db.global.mapHidden = (not shown) or nil
		PlaySound(shown and SOUNDKIT.IG_QUEST_LOG_OPEN or SOUNDKIT.IG_QUEST_LOG_CLOSE)
		ApplyShown()
	end

	toggleButton:SetScript("OnClick", function()
		SetShown(not panel:IsShown())
	end)
	closeButton:SetScript("OnClick", function()
		SetShown(false)
	end)
	window:HookScript("OnShow", ApplyShown)

	canvas:Show() -- The template starts hidden; from here it shows and hides with the panel
	LayOut()
end)
