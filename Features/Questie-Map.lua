local _, ns = ...

--[[
	Every client: the selected quest's Questie icons drawn again on the docked map (Quest-Map.lua), each as
	the route's marker for it on the world map, with a zone picker for a quest whose icons span several
	zones. An objective's icons give way to its areas where it has them (Questie-Map-Areas.lua), and resting on
	a marker opens its menu (Questie-Map-Tooltip.lua). Forever-Quest-Map.lua decides what the map shows
	when Questie has no icons for the quest
]]

ns.AddWideQuestLogPart(function()
	local questMap = ns.questMap
	local canvas = questMap.canvas

	-- Questie's own copies of HereBeDragons, which hold every icon it has placed on the world map
	local hereBeDragons = ns.QuestieHereBeDragons()
	local hereBeDragonsPins = ns.QuestieHereBeDragonsPins()

	local PIN_TEMPLATE = "PrettyWideQuestLogQuestiePinTemplate"
	questMap.QUESTIE_PIN_TEMPLATE = PIN_TEMPLATE -- For the pins' menu (Questie-Map-Tooltip.lua)
	local REFRESH_DELAY = 0.2 -- Questie draws in batches over several frames

	local shownQuestID

	--------------------------------------------------------------------------------
	-- Questie's icons
	--------------------------------------------------------------------------------

	--[[
		Leaves out route lines, Questie's manual icons (townsfolk, Show on Map), whose Id is an NPC's or
		object's rather than a quest's, and icons faded out entirely. Icons Questie's settings hide on its own maps
		are kept: this map shows the quest picked in the quest log, whatever Questie shows elsewhere
	]]
	local function IsShownIcon(icon)
		if icon.isManualIcon or icon.type == "line" or not (icon.data and icon.texture) then
			return false
		end
		local _, _, _, alpha = icon.texture:GetVertexColor()
		return alpha > 0
	end

	-- Every icon Questie has registered for its world map, on any map, each to where it sits (Utilities.lua)
	local function RegisteredIcons()
		return (ns.QuestieWorldMapIcons()) or {}
	end

	--[[
		Calls back with each shown icon Questie has placed on a map for a quest, and where it sits on it (0-1).
		A chain's quest that isn't in the log has none of Questie's for its objectives and turn-in, so its own
		stand in (ns.GetChainPartIcons, Quest-Chain-Data.lua)
	]]
	local function ForEachIcon(mapID, questID, callback)
		local partIcons = ns.GetChainPartIcons(questID)
		if partIcons then
			for _, icon in ipairs(partIcons) do
				if icon.uiMapID == mapID then
					callback(icon, icon.x, icon.y)
				end
			end
			return
		end
		if not (hereBeDragons and hereBeDragonsPins and mapID and questID) then
			return
		end
		for icon, placement in pairs(RegisteredIcons()) do
			if placement.uiMapID == mapID and icon.data and icon.data.Id == questID and IsShownIcon(icon) then
				local x, y = hereBeDragons:GetZoneCoordinatesFromWorldInstance(
					placement.x,
					placement.y,
					placement.instanceID,
					mapID
				)
				if x and y then
					callback(icon, x, y)
				end
			end
		end
	end

	-- The zones a quest has icons in, most icons first
	local function QuestZones(questID)
		local counts = {}
		local partIcons = ns.GetChainPartIcons(questID)
		if partIcons then
			for _, icon in ipairs(partIcons) do
				counts[icon.uiMapID] = (counts[icon.uiMapID] or 0) + 1
			end
		elseif hereBeDragonsPins and questID then
			for icon, placement in pairs(RegisteredIcons()) do
				if placement.uiMapID and icon.data and icon.data.Id == questID and IsShownIcon(icon) then
					counts[placement.uiMapID] = (counts[placement.uiMapID] or 0) + 1
				end
			end
		end
		local zones = {}
		for mapID in pairs(counts) do
			if questMap.CanShowMap(mapID) then
				zones[#zones + 1] = mapID
			end
		end
		table.sort(zones, function(a, b)
			if counts[a] ~= counts[b] then
				return counts[a] > counts[b]
			end
			return a < b
		end)
		return zones
	end

	--------------------------------------------------------------------------------
	-- Map layer
	--------------------------------------------------------------------------------

	-- A stand-in for the world map's width until it has been laid out: the width of Blizzard's map art
	local WORLD_MAP_FALLBACK_WIDTH = 1002

	--[[
		How large a marker is drawn on this map, with the map zoomed all the way out: the route's marker on
		the world map (Routes-Map.lua's MarkerSize, times its STOP_SIZE), times this map's width over the world
		map's, so a disc covers as much of the zone on both. The world map's marker size is in the world map's
		own scale, as its width is. Never smaller on screen than that marker on the world map, so a small map
		keeps its icons as big as the world map's
	]]
	local function MarkerSize(map)
		local routes = ns.routes
		local settings = routes.Settings()
		local scale = settings.markerScale
		if routes.IsWideMap(map:GetMapID()) then
			scale = settings.wideMarkerScale * routes.WIDE_MAP_SCALE
		end
		local worldMap = WorldMapFrame
		local worldWidth = worldMap and worldMap.ScrollContainer and worldMap.ScrollContainer:GetWidth() or 0
		if worldWidth <= 0 then
			worldWidth = WORLD_MAP_FALLBACK_WIDTH
		end
		local worldScale = worldMap and worldMap:GetEffectiveScale() or UIParent:GetEffectiveScale()
		local worldSize = routes.STOP_SIZE * scale * UIParent:GetEffectiveScale() / worldScale
		local fitted = worldSize * map.ScrollContainer:GetWidth() / worldWidth
		local smallest = routes.STOP_SIZE * scale * UIParent:GetEffectiveScale() / map:GetEffectiveScale()
		return math.max(fitted, smallest)
	end

	--[[
		A giver's menu (Routes-Map-Menu.lua): the giver's name, then their quests to pick up as the quest list
		names them, "[45] A Strange Request" in its level's color, one space in as the add-on's tooltip rows
		are. At the foot a row for each quest hides it (routes.HideQuest), as HideHints in
		Routes-Map-Clicks.lua has them: Hide Quest for one, each named for several. Nothing once the pin shows
		another giver, which closes the menu
	]]
	local function GiverMenuEntries(pin, giver)
		if pin.giver ~= giver then
			return nil
		end
		local routes = ns.routes
		local rows = routes.MapMenuRows()
		rows:AddLine(giver.name or " ")
		rows:MakeHeader()
		local mapID = pin:GetMap() and pin:GetMap():GetMapID()
		local hints = {}
		for _, quest in ipairs(giver.quests) do
			local tagID, isElite = ns.GetQuestTagByID(quest.Id)
			local color = ns.QuestColor(quest.Id, quest.level)
			local questID = quest.Id
			rows:Add({
				kind = "status",
				left = ns.QuestListTitle(quest.level, quest.name, ns.QuestSuffix(tagID, isElite)),
				indent = 1,
				leftColor = { color.r, color.g, color.b },
			})
			hints[#hints + 1] = {
				nil,
				#giver.quests == 1 and ns.L["HIDE_QUEST"] or ns.L["HIDE_QUEST_NAMED"]:format(quest.name or ""),
				function()
					routes.HideQuest(questID, mapID)
				end,
			}
		end
		rows:AddHints(hints)
		return rows.entries
	end

	local function OpenGiverMenu(pin)
		local giver = pin.giver
		ns.routes.OpenMapMenu(pin, giver, function()
			return GiverMenuEntries(pin, giver)
		end)
	end

	-- The selected quest's icon: the quest and what's around it (Questie-Map-Tooltip.lua)
	local function OpenPinMenu(pin)
		local data = pin.data
		ns.routes.OpenMapMenu(pin, data, function()
			return questMap.PinMenuEntries(pin, data)
		end)
	end

	--[[
		One of Questie's icons drawn again at x, y (0-1) as the route's marker for it (routes.ApplyQuestieIconLook,
		Routes-Stop-Look.lua), with Questie's icon on it at half its size: a marker for an area with that icon,
		or with giver a quest giver's marker in a zone looked at from Zone Info (Givers, below)
	]]
	local function AddPin(map, icon, x, y, area, giver)
		local pin = map:AcquirePin(PIN_TEMPLATE)
		pin.data = icon.data
		pin.area = area
		pin.giver = giver
		local size = MarkerSize(map)
		pin:SetSize(size, size)
		pin.Icon:SetSize(size / 2, size / 2)
		-- A chain part's icon has no texture of its own: the look falls back to Questie's icon for its kind
		ns.routes.ApplyQuestieIconLook(pin, icon.data, icon.texture and icon.texture:GetTexture())
		-- Either menu closes itself once the cursor has left it and the pin (Routes-Map-Menu.lua)
		pin:SetScript("OnEnter", giver and OpenGiverMenu or OpenPinMenu)
		pin:SetScript("OnLeave", nil)
		pin:UseFrameLevelType("PIN_FRAME_LEVEL_ACTIVE_QUEST")
		pin:ApplyFrameLevel()
		--[[
			The map draws its pins at its own zoom, which shrinks them with the map; these keep them the size
			set above, growing a little as the map zooms in, as the route's markers on the world map do
		]]
		pin:SetScalingLimits(1, 1.0, 1.2)
		pin:SetPosition(x, y)
		pin:ApplyCurrentScale()
	end

	-- The objective an icon marks a spawn of, leaving out quest givers and turn-ins
	local function SpawnObjective(data)
		local objective = data.ObjectiveData
		if data.Type ~= "available" and data.Type ~= "complete" and objective and objective.spawnList then
			return objective
		end
	end

	--------------------------------------------------------------------------------
	-- Quest givers in a zone looked at from Zone Info
	--------------------------------------------------------------------------------

	local GIVER_MERGE = 0.01 -- Givers' icons this close, as a share of the map, are one giver with one marker

	local function QuestOrder(a, b)
		if (a.level or 0) ~= (b.level or 0) then
			return (a.level or 0) < (b.level or 0)
		end
		return (a.name or "") < (b.name or "")
	end

	--[[
		While Zone Info's menu has another zone picked (questMap.browseMapID), every quest the character could
		pick up there: Questie's own icons for its available quests on the zone's map, the same set its level,
		faction and class filters chose for its world map, less the gray ones, as Zone Info leaves those out
		too. Each giver is one entry, { icon, x, y, name, quests }, its quests lowest level first
	]]
	local function Givers(mapID)
		local givers = {}
		if not (hereBeDragons and hereBeDragonsPins and mapID) then
			return givers
		end
		local QuestieDB = ns.ImportQuestieModule("QuestieDB")
		local helpers = ns.routes and ns.routes.pickUpHelpers
		local gray = {}
		for icon, placement in pairs(RegisteredIcons()) do
			local data = icon.data
			if
				placement.uiMapID == mapID
				and data
				and data.Type == "available"
				and data.QuestData
				and not (ns.routes and ns.routes.IsQuestHidden(data.Id)) -- Hidden from a giver's menu
				and IsShownIcon(icon)
			then
				local questID = data.Id
				if gray[questID] == nil then
					gray[questID] = (QuestieDB and helpers and helpers.IsGray(QuestieDB, questID)) or false
				end
				local x, y = hereBeDragons:GetZoneCoordinatesFromWorldInstance(
					placement.x,
					placement.y,
					placement.instanceID,
					mapID
				)
				if x and y and not gray[questID] then
					local giver
					for _, other in ipairs(givers) do
						if math.abs(other.x - x) < GIVER_MERGE and math.abs(other.y - y) < GIVER_MERGE then
							giver = other
							break
						end
					end
					if not giver then
						giver = { icon = icon, x = x, y = y, name = data.Name, quests = {}, has = {} }
						givers[#givers + 1] = giver
					end
					if not giver.has[questID] then
						giver.has[questID] = true
						giver.quests[#giver.quests + 1] = data.QuestData
					end
				end
			end
		end
		for _, giver in ipairs(givers) do
			table.sort(giver.quests, QuestOrder)
		end
		return givers
	end

	--[[
		With showObjectiveAreas on (no control in Options), each objective Questie has spawns for on the map is drawn as its areas
		(Questie-Map-Areas.lua), shaded under one marker in each with one of its icons there, in place of its
		icons. The rest of the quest's icons, the turn-in among them, each get a marker of their own. In a zone
		looked at from Zone Info, every giver of a quest to pick up there gets a marker, under the quest's own.
		questMap.areaCount is how many areas are shaded, for the Quest Map Context report
	]]
	local questieProvider = CreateFromMixins(MapCanvasDataProviderMixin)

	function questieProvider:RemoveAllData()
		local map = self:GetMap()
		map:RemoveAllPinsByTemplate(PIN_TEMPLATE)
		questMap.RemoveObjectiveAreas(map)
		questMap.areaCount = 0
	end

	function questieProvider:RefreshAllData()
		self:RemoveAllData()
		local map = self:GetMap()
		local mapID = map:GetMapID()
		local showAreas = ns.db.profile.showObjectiveAreas
		local shapes = {}

		-- While browsing, the map is on the zone looked at (ShowZone, below), or the nearest map of it with art
		self.showsGivers = questMap.browseMapID ~= nil
		if self.showsGivers then
			for _, giver in ipairs(Givers(mapID)) do
				AddPin(map, giver.icon, giver.x, giver.y, nil, giver)
			end
		end

		local icons, objectives, objectiveIcons = {}, {}, {}
		ForEachIcon(mapID, shownQuestID, function(icon, x, y)
			icons[#icons + 1] = { icon = icon, x = x, y = y }
			local objective = showAreas and SpawnObjective(icon.data)
			if objective then
				if not objectiveIcons[objective] then
					objectiveIcons[objective] = {}
					objectives[#objectives + 1] = objective
				end
				table.insert(objectiveIcons[objective], icon)
			end
		end)

		local areasByObjective = {}
		for _, objective in ipairs(objectives) do
			local objectiveIconList = objectiveIcons[objective]
			local areas = questMap.ObjectiveAreas(objective, map, MarkerSize(map))
			if #areas > 0 then
				areasByObjective[objective] = areas
				for _, area in ipairs(areas) do
					local look = objectiveIconList[1]
					for _, icon in ipairs(objectiveIconList) do
						if icon.data.Icon == area.icon then
							look = icon
							break
						end
					end
					AddPin(map, look, area.x, area.y, area)
					shapes[#shapes + 1] = { color = objective.Color, x = area.x, y = area.y, outline = area.outline }
				end
			end
		end

		for _, entry in ipairs(icons) do
			local objective = SpawnObjective(entry.icon.data)
			if not (objective and areasByObjective[objective]) then
				AddPin(map, entry.icon, entry.x, entry.y)
			end
		end

		questMap.DrawObjectiveAreas(map, shapes)
		questMap.areaCount = #shapes
	end

	canvas:AddDataProvider(questieProvider)

	--------------------------------------------------------------------------------
	-- Following the selected quest
	--------------------------------------------------------------------------------

	local zones, shownMapID, chosenMapID = {}, nil, nil

	local zoneChanged -- Whether ShowZone moved the map, which already redrew Questie's icons with every layer

	--[[
		The zone's name over the map (Quest-Map.lua) opens a picker for a quest with icons in more than one
		zone. With Zone Info on (Zone-Info.lua) it always does, as Zone Info's zone menu too
	]]
	local zoneButton = questMap.zoneButton

	local function ZoneName(mapID)
		local mapInfo = C_Map.GetMapInfo(mapID)
		return mapInfo and mapInfo.name or tostring(mapID)
	end

	--[[
		While Zone Info's menu has another zone picked (questMap.browseMapID), the map stays on it, and the
		selected quest's icons there still draw. questMap.onZoneShown, where set, hears each zone the map is put on.
		The header names the zone shown, which one zone can be under several of Zone Info's groups at once
	]]
	local function ShowZone(mapID)
		mapID = questMap.browseMapID or mapID
		shownMapID = mapID
		if questMap.ShowMap(mapID) then
			zoneChanged = true
		elseif (questMap.browseMapID ~= nil) ~= (questieProvider.showsGivers == true) then
			-- A look at this same zone begun or ended: its givers' markers come or go with the map staying put
			questieProvider:RefreshAllData()
			zoneChanged = true
		end
		if mapID then
			questMap.SetZoneName(ZoneName(mapID))
		end
		if questMap.onZoneShown then
			questMap.onZoneShown(mapID)
		end
	end

	-- The zone the map was last put on, by the quest or by Zone Info's menu
	function questMap.ShownZone()
		return shownMapID
	end

	--[[
		One of the selected quest's zones, from the zone picker, whose rows Zone Info's add to: the map goes there
		and stays while the quest stays selected, ending any look at another zone. Returns whether it was one
	]]
	function questMap.PickQuestZone(mapID)
		if not tContains(zones, mapID) then
			return false
		end
		if questMap.browseMapID and questMap.EndBrowse then
			questMap.EndBrowse()
		end
		chosenMapID = mapID
		ShowZone(mapID)
		return true
	end

	-- On the menu plate (Routes-Arrow-Menu-Panel.lua), made on first use as Routes loads after this file
	local PICKER_CLOSE_DELAY = 0.4 -- Seconds it stays once the cursor leaves it, its flyout and the zone's name
	local FLYOUT_MAX_HEIGHT = 512
	local picker, pickerOver = nil, 0

	local function ClosePicker()
		if picker then
			picker:Hide()
		end
	end

	local function Picker()
		if picker then
			return picker
		end
		local panels = ns.routes.arrowMenuPanels
		picker = panels.NewPanel("PrettyWideQuestLogZoneMenu", nil, "FULLSCREEN_DIALOG")
		local flyout = panels.AddFlyout(picker, "PrettyWideQuestLogZoneMenuFlyout")
		flyout.maxHeight = FLYOUT_MAX_HEIGHT
		picker.OnAction, flyout.OnAction = ClosePicker, ClosePicker
		picker:SetScript("OnUpdate", function(self)
			local routes = ns.routes
			if not (zoneButton:IsVisible() and zoneButton:IsMouseEnabled()) then
				self:Hide()
			elseif routes.IsCursorOver(self) or routes.IsCursorOver(zoneButton) or routes.IsCursorOver(flyout) then
				pickerOver = GetTime()
			elseif GetTime() - pickerOver > PICKER_CLOSE_DELAY then
				self:Hide()
			end
		end)
		return picker
	end

	local function ZoneChoice(label, checked, action, count)
		return {
			kind = "choice",
			left = label,
			indent = 1,
			checked = checked,
			leftColor = checked and "VALUE" or "BODY",
			right = count,
			rightColor = "VALUE",
			action = action,
		}
	end

	local function PickerEntries()
		local entries, flyouts = {}, {}
		local zoneInfo = questMap.zoneInfoShown and questMap.ZoneInfoMenuEntries
		entries[#entries + 1] = {
			kind = "header",
			left = ns.L["ZONE_INFO_MENU_TITLE"],
			right = ns.L["ADDON_SHORT_NAME"],
			rightColor = "MUTED",
		}
		entries[#entries + 1] = { kind = "spacer" }
		if zoneInfo and questMap.browseMapID then
			entries[#entries + 1] = {
				kind = "action",
				left = ns.L["ZONE_INFO_BACK"],
				leftColor = "INFO",
				action = function()
					questMap.EndBrowse()
					questMap.FollowQuest()
				end,
			}
		end
		if zoneInfo and #zones > 0 then
			entries[#entries + 1] = { kind = "section", left = ns.L["ZONE_INFO_MENU_QUEST"] }
		end
		for _, mapID in ipairs(zones) do
			entries[#entries + 1] = ZoneChoice(
				ZoneName(mapID),
				mapID == shownMapID and not questMap.browseMapID,
				function()
					questMap.PickQuestZone(mapID)
				end
			)
		end
		if zoneInfo then
			questMap.ZoneInfoMenuEntries(entries, flyouts, ZoneChoice)
		end
		-- Only while the zone shown has quests hidden from a giver's menu (routes.HideQuest)
		local mapID = shownMapID
		if mapID and ns.routes.HiddenQuestCount(mapID) > 0 then
			if entries[#entries].kind ~= "spacer" then
				entries[#entries + 1] = { kind = "spacer" }
			end
			entries[#entries + 1] = {
				kind = "action",
				left = ns.L["RESTORE_HIDDEN_QUESTS"],
				leftColor = "INFO",
				action = function()
					ns.routes.RestoreHiddenQuests(mapID)
				end,
			}
		end
		return entries, flyouts
	end

	--[[
		The menu is worked out when it opens, or at once while it's open, rather than on every refresh: with
		Zone Info on it reads every available quest's zone, and the map refreshes each time Questie moves an icon
	]]
	local function FillPicker()
		local panel = Picker()
		local panels = ns.routes.arrowMenuPanels
		local open = panel.flyout:IsShown() and panel.flyout.name
		for _, row in pairs(panel.submenuRows or {}) do
			row:UnlockHighlight()
		end
		local entries, flyouts = PickerEntries()
		panel.flyouts = flyouts
		panels.Fill(panel, entries, panels.EntriesKey(entries))
		local row = open and panel.submenuRows[open]
		if row then
			panels.OpenSubmenu(row)
		else
			panels.CloseSubmenu(panel)
		end
	end

	local function OpenPicker()
		local panel = Picker()
		panel.shownKey = nil
		FillPicker()
		panel:ClearAllPoints()
		panel:SetPoint("TOPLEFT", zoneButton, "BOTTOMLEFT", 0, -ns.LAYOUT.SPACE.TIGHT)
		pickerOver = GetTime()
		panel:Show()
	end

	zoneButton:SetScript("OnClick", function()
		ns.routes.CancelRest(zoneButton)
		if picker and picker:IsShown() then
			ClosePicker()
		else
			OpenPicker()
		end
	end)

	--[[
		A rest on the zone's name opens the picker too, as every menu off a button opens (Style Guide → MENUS →
		Opening and Closing); a Left-Click stays the button's own, toggling it
	]]
	zoneButton:HookScript("OnEnter", function()
		if not (picker and picker:IsShown()) then
			ns.routes.OpenOnRest(zoneButton, OpenPicker, nil, false)
		end
	end)
	zoneButton:HookScript("OnLeave", function()
		ns.routes.CancelRest(zoneButton)
	end)

	--[[
		Opens for a quest across zones, always while Zone Info shows, and while the zone shown has hidden quests
		to restore; an open menu shows the change
	]]
	local function UpdateZonePicker()
		local hidden = shownMapID and ns.routes and ns.routes.HiddenQuestCount(shownMapID) > 0
		questMap.SetZonePickable(#zones > 1 or questMap.zoneInfoShown or hidden or false)
		if picker and picker:IsShown() then
			FillPicker()
		end
	end
	hooksecurefunc(questMap, "SetZoneInfoShown", UpdateZonePicker)

	--[[
		Puts the map on a quest from Questie's icons: the zone picked from the zone picker while the quest stays
		selected, otherwise the player's zone when the quest has icons there, otherwise the zone holding most
		of them, otherwise fallbackMapID: a map ID, or a function returning one, asked only then.
		questMap.questieQuestID is the quest while Questie has icons for it. Returns whether it has any
	]]
	function questMap.FollowQuestieQuest(questID, fallbackMapID)
		if questID ~= shownQuestID then
			chosenMapID = nil
			-- Picking another quest in the log ends a look at another zone (Zone-Info.lua)
			if questMap.browseMapID and shownQuestID ~= nil and questMap.EndBrowse then
				questMap.EndBrowse()
			end
		end
		shownQuestID = questID
		zones = QuestZones(questID)

		local playerMapID = MapUtil.GetDisplayableMapForPlayer()
		local mapID = zones[1]
		if not mapID then
			mapID = type(fallbackMapID) == "function" and fallbackMapID() or fallbackMapID
		end
		if chosenMapID and tContains(zones, chosenMapID) then
			mapID = chosenMapID
		elseif tContains(zones, playerMapID) then
			mapID = playerMapID
		end
		ShowZone(mapID)
		UpdateZonePicker()

		local hasIcons = #zones > 0
		questMap.questieQuestID = hasIcons and questID or nil
		return hasIcons
	end

	--[[
		Questie adds and removes its icons a little after the quest log changes, and a batch at a time, so
		the map follows the quest log and Questie's icons both, once per REFRESH_DELAY at most
	]]
	local refreshPending
	function questMap.RequestRefresh()
		if refreshPending or not canvas:IsVisible() then
			return
		end
		refreshPending = true
		C_Timer.After(REFRESH_DELAY, function()
			refreshPending = nil
			if canvas:IsVisible() then
				zoneChanged = false
				questMap.FollowQuest()
				if not zoneChanged then
					questieProvider:RefreshAllData()
				end
			end
		end)
	end

	--[[
		The markers are sized by this map's width over the world map's, and the areas reach clear of them, so
		either map resized draws them again
	]]
	canvas.ScrollContainer:HookScript("OnSizeChanged", questMap.RequestRefresh)
	if WorldMapFrame and WorldMapFrame.ScrollContainer then
		WorldMapFrame.ScrollContainer:HookScript("OnSizeChanged", questMap.RequestRefresh)
	end

	if hereBeDragonsPins then
		for _, name in ipairs({
			"AddWorldMapIconMap",
			"AddWorldMapIconWorld",
			"RemoveWorldMapIcon",
			"RemoveAllWorldMapIcons",
		}) do
			if hereBeDragonsPins[name] then
				hooksecurefunc(hereBeDragonsPins, name, questMap.RequestRefresh)
			end
		end
	end
end)
