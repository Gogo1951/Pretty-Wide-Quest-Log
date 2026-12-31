local ADDON_NAME, ns = ...

--[[
	Zone Info: a box under the docked map, on the map's panel (Quest-Map.lua), for the zone the map shows.
	Two sections of window rows, one under the other, from Zone-Info-Data.lua, each under a gold heading
	naming the zone: Quests to Pick Up outside of the zone, the quests the character could
	take now that work in the zone but start in another, under the zone each giver stands in, with an Ask
	for Shares button at the right under them; then Things to Bring, the tradeable items the zone's quests
	ask for, A to Z, with how many are in the bags against how many are needed. Both scroll together, with a
	bar only when they don't fit. A row that does something lights gold under the mouse, as the Quest
	Arrow menu's do (Routes-Arrow-Menu-Panel.lua).

	The zone picker the zone's name over the map opens (Questie-Map.lua) is the box's zone menu too
	(Zone-Info-Zone-Menu.lua): the quest's own zones, then where the player is, the zones of the quests in
	the log, the zones with the most quests to pick up, and every zone by continent. Picking one of those
	puts the map and the box there (questMap.browseMapID) until Back to Quest, or until another quest is
	picked in the log. With the box
	on, an empty quest log keeps the map, on the player's zone. showZoneInfo, which has no control in
	Options, turns it off, leaving the map alone on its panel
]]

-- At file scope so Core.lua's events find their handlers; each does nothing until the box is built
local zoneInfo = {}
ns.zoneInfo = zoneInfo

ns.AddWideQuestLogPart(function()
	local L = ns.L
	local LAYOUT = ns.LAYOUT
	local SPACE = LAYOUT.SPACE
	local questMap = ns.questMap
	local data = ns.zoneInfoData

	local ROW_HEIGHT = LAYOUT.QUEST_ROW_HEIGHT -- Every row, the headings too
	local ICON_SIZE = 16 -- A zone's +/-, the tracking mark and the party icon, in the list's check column
	local ITEM_ICON_SIZE = 20
	--[[
		The sections sit MARGIN in from the plate's sides, level with the map's, one under the other with
		SECTION_GAP between them. A row's text sits ROW_TEXT_IN in from its heading's, on both sides
	]]
	local MARGIN = SPACE.GROUP
	local SECTION_GAP = SPACE.GROUP
	local ROW_TEXT_IN = SPACE.NEAR
	local ASK_BUTTON_HEIGHT = LAYOUT.TOOLBAR_CONTROL_HEIGHT -- The toolbar's buttons'
	local ASK_BUTTON_PADDING = SPACE.GROUP -- Each side of its text
	local TOP_IN = MARGIN - SPACE.NEAR -- A heading's own SPACE.NEAR above its text makes up MARGIN under the map
	local BOTTOM_IN = SPACE.NEAR -- And the last row's own SPACE.NEAR below its text makes up MARGIN over the plate's edge
	local HIGHLIGHT_ALPHA = 0.16 -- The Quest Arrow menu's gold hover (Routes-Arrow-Menu-Panel.lua)
	local REFRESH_DELAY = 1 -- Seconds after the quest log or the bags change, so a burst of events works it out once
	local AVAILABLE_DELAY = 3 -- After a level or a new profession, once Questie has worked out its available quests again
	local STARTING_DELAY = 2 -- Between asks while Questie is still starting up after login
	local ITEM_WAIT = 5 -- Seconds Things to Bring waits on loading items before listing what it has
	local LFG_CHANNEL = 4 -- Ask for Shares writes to chat channel 4, where the LFG channel usually sits

	local PLUS_TEXTURE = "Interface\\Buttons\\UI-PlusButton-Up" -- A zone heading's collapse button, as the list's
	local MINUS_TEXTURE = "Interface\\Buttons\\UI-MinusButton-Up"
	local PARTY_TEXTURE = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Party-On-Quest"

	local current = { mapID = nil, result = nil } -- The zone the box shows and its lists, once worked out
	local collapsed = {} -- Giver zones whose quests are folded away under their heading, by name, for the session

	--------------------------------------------------------------------------------
	-- The Box
	--------------------------------------------------------------------------------

	--[[
		On the map's panel, filling its plate under the map: its columns sit MARGIN in, level with the map's
		sides. The panel's child, so Map Scale and Hide Map take it too
	]]
	local panel = questMap.panel
	local box = CreateFrame("Frame", nil, panel)
	box:SetPoint("TOPLEFT", panel, "TOPLEFT", 0, -questMap.ZONE_INFO_TOP)
	box:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT")
	box:EnableMouse(true)
	box:Hide()
	questMap.zoneInfoBox = box -- For the map's report (Diagnostics/Manifests.lua)

	--[[
		One scroll frame for both sections, MARGIN in from the plate's sides, with a slim bar past its right
		side in the margin that shows only when they don't fit, so a long list never moves its rows over for it
	]]
	local scroll = CreateFrame("ScrollFrame", nil, box)
	scroll:SetPoint("TOPLEFT", MARGIN, -TOP_IN)
	scroll:SetPoint("BOTTOMRIGHT", -MARGIN, BOTTOM_IN)
	local bar = CreateFrame("EventFrame", nil, box, "MinimalScrollBar")
	bar:SetPoint("TOP", scroll, "TOPRIGHT", SPACE.NEAR, 0)
	bar:SetPoint("BOTTOM", scroll, "BOTTOMRIGHT", SPACE.NEAR, 0)
	if bar.SetHideIfUnscrollable then
		bar:SetHideIfUnscrollable(true)
	end
	ScrollUtil.InitScrollFrameWithScrollBar(scroll, bar)

	local content = CreateFrame("Frame", nil, scroll)
	content:SetSize(1, 1)
	scroll:SetScrollChild(content)

	--------------------------------------------------------------------------------
	-- Sections
	--------------------------------------------------------------------------------

	-- The gold a row lights under the mouse, only on a row that does something
	local function AddHighlight(row)
		row.Highlight = row:CreateTexture(nil, "HIGHLIGHT")
		row.Highlight:SetAllPoints()
		local red, green, blue = ns.GetColorRGB("TITLE")
		row.Highlight:SetColorTexture(red, green, blue, HIGHLIGHT_ALPHA)
	end

	--[[
		A section, as wide as the box: its heading row, its name at the left, then
		its rows, or a note when it has none. Placed by LayOut, as tall as what it holds
	]]
	local function Section()
		local column = CreateFrame("Frame", nil, content)

		column.title = column:CreateFontString(nil, "OVERLAY")
		column.title:SetFontObject(ns.AreaFont("list", "GameFontNormal"))
		column.title:SetPoint("TOPLEFT")
		column.title:SetPoint("TOPRIGHT")
		column.title:SetHeight(ROW_HEIGHT)
		column.title:SetJustifyH("LEFT")
		column.title:SetWordWrap(false)

		local child = CreateFrame("Frame", nil, column)
		child:SetPoint("TOPLEFT", 0, -ROW_HEIGHT)
		child:SetPoint("TOPRIGHT", 0, -ROW_HEIGHT)
		child:SetHeight(1)
		column.child, column.rows, column.listHeight = child, {}, 0

		-- A gray note where the list would be, its text where a row's sits, wrapping when it runs long
		column.empty = column:CreateFontString(nil, "OVERLAY")
		column.empty:SetFontObject(ns.AreaFont("list", "GameFontHighlight"))
		column.empty:SetPoint("TOPLEFT", child, "TOPLEFT", ROW_TEXT_IN, -SPACE.NEAR)
		column.empty:SetPoint("RIGHT", child, "RIGHT", -ROW_TEXT_IN, 0)
		column.empty:SetJustifyH("LEFT")
		return column
	end

	local questColumn = Section()
	local itemColumn = Section()

	--[[
		Ask for Shares: a button at the right under the quests, as the window's own buttons look
		(ns.CreateWindowButton). Grayed out while there's nothing to ask for (askRow.enabled)
	]]
	local askRow = ns.CreateWindowButton(content, L["ZONE_INFO_ASK"], nil, ASK_BUTTON_HEIGHT)
	askRow:SetWidth(askRow:GetTextWidth() + 2 * ASK_BUTTON_PADDING)
	askRow:SetMotionScriptsWhileDisabled(true) -- Its menu still says what it does while grayed out

	local function SetAskEnabled(enabled)
		askRow.enabled = enabled
		askRow:SetEnabled(enabled)
	end
	SetAskEnabled(false)

	--[[
		Stacks the sections from the top: Quests to Pick Up, Ask for Shares at its right under its rows, then
		Things to Bring SECTION_GAP below. A section without rows is as tall as its note
	]]
	local function SectionHeight(column)
		local list = column.listHeight
		if column.empty:IsShown() then
			list = math.max(list, column.empty:GetStringHeight() + 2 * SPACE.NEAR)
		end
		return ROW_HEIGHT + list
	end

	local function LayOut()
		local width = scroll:GetWidth()
		if width <= 0 then
			return
		end
		content:SetWidth(width)
		local y = 0
		questColumn:ClearAllPoints()
		questColumn:SetPoint("TOPLEFT", 0, -y)
		questColumn:SetPoint("TOPRIGHT", 0, -y)
		local height = SectionHeight(questColumn)
		questColumn:SetHeight(height)
		y = y + height
		askRow:ClearAllPoints()
		if askRow:IsShown() then
			y = y + SPACE.NEAR
			askRow:SetPoint("TOPRIGHT", 0, -y)
			y = y + ASK_BUTTON_HEIGHT
		end
		y = y + SECTION_GAP
		itemColumn:ClearAllPoints()
		itemColumn:SetPoint("TOPLEFT", 0, -y)
		itemColumn:SetPoint("TOPRIGHT", 0, -y)
		height = SectionHeight(itemColumn)
		itemColumn:SetHeight(height)
		y = y + height
		content:SetHeight(math.max(1, y))
	end
	scroll:HookScript("OnSizeChanged", LayOut)

	local function ShowAskRow(shown)
		askRow:SetShown(shown)
		LayOut()
	end
	ShowAskRow(true)

	--------------------------------------------------------------------------------
	-- Rows
	--------------------------------------------------------------------------------

	--[[
		What follows a row's left edge: the check column ROW_TEXT_IN in, as every window's lines sit under a
		heading (Style Guide → WINDOWS), with a zone's
		+/- or the tracking mark in it, or an item's bigger icon, and the text just after
	]]
	local QUEST_TEXT_X = ROW_TEXT_IN + ICON_SIZE + LAYOUT.CHECK_GAP
	local ITEM_TEXT_X = ROW_TEXT_IN + ITEM_ICON_SIZE + LAYOUT.CHECK_GAP

	-- A quest's colors at its level, plain and under the mouse, as the quest list colors its rows
	local function QuestColors(quest)
		local color, highlight = ns.QuestColor(quest.questID, quest.level)
		if not highlight and QuestDifficultyHighlightColors then
			for key, value in pairs(QuestDifficultyColors) do
				if value == color then
					highlight = QuestDifficultyHighlightColors[key]
					break
				end
			end
		end
		return color, highlight or color
	end

	local function ItemColor(itemID)
		local _, _, quality = data.GetItemInfo(itemID)
		if quality then
			return C_Item.GetItemQualityColor(quality)
		end
		return ns.GetColorRGB("TEXT")
	end

	-- Zone names in gold and a quest's badge on its shade of the quest's color, hovered or not, as the quest list's
	local function ColorRow(row, hovered)
		local r, g, b, hr, hg, hb
		if row.kind == "header" then
			r, g, b = ns.GetColorRGB("TITLE")
			hr, hg, hb = r, g, b
		elseif row.kind == "quest" then
			local color, highlight = QuestColors(row.quest)
			r, g, b, hr, hg, hb = color.r, color.g, color.b, highlight.r, highlight.g, highlight.b
			local shade = ns.LEVEL_BADGE_SHADE
			ns.ColorLevelBadge(row.Badge, r * shade, g * shade, b * shade)
		else
			r, g, b = ItemColor(row.item.itemID)
			hr, hg, hb = r, g, b
		end
		if hovered then
			row.Text:SetTextColor(hr, hg, hb)
		else
			row.Text:SetTextColor(r, g, b)
		end
		-- Whether it can be shared, by color rather than the quest's: white if it can, gray if not
		if row.kind == "quest" then
			row.Tag:SetTextColor(ns.GetColorRGB(row.quest.shareable and "TEXT" or "MUTED"))
		end
	end

	local Row_OnEnter, Row_OnLeave, Row_OnClick -- Below, with the hover menus
	local DrawQuests -- Below, with the lists

	local function NewRow(column)
		local row = CreateFrame("Button", nil, column.child)
		row:SetHeight(ROW_HEIGHT)

		row.Icon = row:CreateTexture(nil, "ARTWORK")
		row.Icon:SetSize(ICON_SIZE, ICON_SIZE)
		row.Icon:SetPoint("LEFT", ROW_TEXT_IN, 0) -- The check column

		row.Text = row:CreateFontString(nil, "ARTWORK")
		row.Text:SetFontObject(ns.AreaFont("list", "GameFontNormal"))
		row.Text:SetJustifyH("LEFT")
		row.Text:SetWordWrap(false)

		ns.AddListRowBadge(row)

		row.Tag = row:CreateFontString(nil, "ARTWORK")
		row.Tag:SetFontObject(ns.AreaFont("list", "GameFontNormal"))
		row.Tag:SetPoint("RIGHT", -ROW_TEXT_IN, 0)
		row.Tag:SetJustifyH("RIGHT")

		-- How many party members have the quest: the list's group icon and the count, just left of the tag
		row.PartyCount = row:CreateFontString(nil, "ARTWORK")
		row.PartyCount:SetFontObject(ns.AreaFont("list", "GameFontHighlight"))
		row.PartyCount:SetJustifyH("RIGHT")
		row.PartyCount:SetTextColor(ns.GetColorRGB("INFO"))
		row.PartyIcon = row:CreateTexture(nil, "ARTWORK")
		row.PartyIcon:SetTexture(PARTY_TEXTURE)
		row.PartyIcon:SetVertexColor(ns.GetColorRGB("INFO"))
		row.PartyIcon:SetSize(ICON_SIZE, ICON_SIZE)
		row.PartyIcon:SetPoint("RIGHT", row.PartyCount, "LEFT", -SPACE.TIGHT, 0)

		AddHighlight(row)

		row:SetScript("OnEnter", Row_OnEnter)
		row:SetScript("OnLeave", Row_OnLeave)
		row:SetScript("OnClick", Row_OnClick)
		return row
	end

	local function PlaceRow(column, index, y, height)
		local row = column.rows[index]
		if not row then
			row = NewRow(column)
			column.rows[index] = row
		end
		row:ClearAllPoints()
		row:SetPoint("TOPLEFT", 0, -y)
		row:SetPoint("TOPRIGHT", 0, -y)
		row:SetHeight(height)
		row.kind, row.quest, row.item, row.zone = nil, nil, nil, nil
		row.Icon:SetSize(ICON_SIZE, ICON_SIZE)
		row.Icon:Hide()
		row.Badge:Hide()
		row.Tag:SetText(nil)
		row.PartyCount:SetText(nil)
		row.PartyIcon:Hide()
		row:Show()
		return row
	end

	local function FinishColumn(column, count, height)
		for index = count + 1, #column.rows do
			column.rows[index]:Hide()
		end
		column.child:SetHeight(math.max(1, height))
		column.listHeight = height
	end

	local function FitText(row, textX)
		row.Text:ClearAllPoints()
		row.Text:SetPoint("LEFT", textX, 0)
		if row.PartyIcon:IsShown() then
			row.Text:SetPoint("RIGHT", row.PartyIcon, "LEFT", -SPACE.LINE, 0)
		elseif row.Tag:GetText() then
			row.Text:SetPoint("RIGHT", row.Tag, "LEFT", -SPACE.LINE, 0)
		else
			row.Text:SetPoint("RIGHT", -ROW_TEXT_IN, 0)
		end
	end

	local function PartyCount(questID)
		return ns.routes and ns.routes.PartyCountOnQuest and ns.routes.PartyCountOnQuest(questID) or 0
	end

	local function CanRoute()
		return ns.routes and ns.routes.IsWanted() or false
	end

	-- The route's mark in the check column: the quest list's tracking check
	local function ShowRouteMark(row)
		local mark = ns.TRACKING_MARKS.tracked
		row.Icon:SetTexture(mark.texture)
		row.Icon:SetVertexColor(ns.HexToRGB(mark.color))
		row.Icon:SetShown(data.IsWanted(row.quest.questID))
	end

	-- A giver's zone, its +/- in the check column as the list's zone names have, folding its quests away
	local function SetHeaderRow(row, zoneName)
		row.kind, row.zone = "header", zoneName
		row:EnableMouse(true)
		row.Icon:SetTexture(collapsed[zoneName] and PLUS_TEXTURE or MINUS_TEXTURE)
		row.Icon:SetVertexColor(1, 1, 1)
		row.Icon:Show()
		row.Highlight:Show()
		row.Text:SetText(zoneName)
		FitText(row, QUEST_TEXT_X)
		ColorRow(row, row:IsMouseOver())
	end

	local function SetQuestRow(row, quest)
		row.kind, row.quest = "quest", quest
		row:EnableMouse(true)
		local tagID, isElite = ns.GetQuestTagByID(quest.questID)
		row.Text:SetText(quest.name)
		local titleX = QUEST_TEXT_X
		if ns.db.profile.showQuestLevels then
			local badgeText = ns.LevelBadgeText(quest.level, ns.QuestSuffix(tagID, isElite))
			titleX = ns.ShowListRowBadge(row, QUEST_TEXT_X, badgeText)
		end
		row.Tag:SetText(L[quest.shareable and "ZONE_INFO_SHAREABLE" or "ZONE_INFO_NOT_SHAREABLE"])
		local onQuest = PartyCount(quest.questID)
		if onQuest > 0 then
			row.PartyCount:ClearAllPoints()
			if row.Tag:GetText() then
				row.PartyCount:SetPoint("RIGHT", row.Tag, "LEFT", -SPACE.LINE, 0)
			else
				row.PartyCount:SetPoint("RIGHT", -ROW_TEXT_IN, 0)
			end
			row.PartyCount:SetText(onQuest)
			row.PartyIcon:Show()
		end
		ShowRouteMark(row)
		row.Highlight:SetShown(CanRoute()) -- Its click puts its giver on the route, so lit only while there's one
		FitText(row, titleX)
		ColorRow(row, row:IsMouseOver())
	end

	-- The count at the right: green once there are enough in the bags
	local function SetItemCount(row)
		local item = row.item
		local have = data.ItemCount(item.itemID)
		row.Tag:SetText(("%d / %d"):format(have, item.need))
		if have >= item.need then
			row.Tag:SetTextColor(ns.GetColorRGB("ON"))
		else
			row.Tag:SetTextColor(ns.GetColorRGB("VALUE"))
		end
	end

	local function SetItemRow(row, item)
		row.kind, row.item = "item", item
		row:EnableMouse(true)
		row.Icon:SetTexture(data.ItemIcon(item.itemID) or 134400) -- The question mark, until the icon loads
		row.Icon:SetVertexColor(1, 1, 1)
		row.Icon:SetSize(ITEM_ICON_SIZE, ITEM_ICON_SIZE)
		row.Icon:Show()
		row.Highlight:Show() -- Shift-Click links it
		local name = data.GetItemInfo(item.itemID) or item.name
		row.Text:SetText(name or L["ZONE_INFO_ITEM_LOADING"]:format(item.itemID))
		SetItemCount(row)
		FitText(row, ITEM_TEXT_X)
		ColorRow(row, row:IsMouseOver())
	end

	--------------------------------------------------------------------------------
	-- Hover menus
	--------------------------------------------------------------------------------

	--[[
		A row's hover menu, on the world map menu's plate (Routes-Map-Menu.lua), so its clicks are rows a
		controller's cursor reaches too. Routes draws it, so without Routes the rows show none
	]]
	local function MenuRows()
		return ns.routes and ns.routes.MapMenuRows and ns.routes.MapMenuRows()
	end

	local function QuestTitle(quest)
		local tagID, isElite = ns.GetQuestTagByID(quest.questID)
		return ns.QuestListTitle(quest.level, quest.name, ns.QuestSuffix(tagID, isElite))
	end

	-- A quest's row puts its giver on the route or takes it off
	local function ToggleWanted(row)
		local questID = row.quest.questID
		data.SetWanted(questID, not data.IsWanted(questID))
		PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON)
		ShowRouteMark(row)
	end

	-- An item's row puts its link in the chat box, as Shift-Click does
	local function LinkItem(itemID)
		local _, link = data.GetItemInfo(itemID)
		local insert = ChatFrameUtil and ChatFrameUtil.InsertLink or ChatEdit_InsertLink
		if link and insert then
			insert(link)
		end
	end

	--[[
		The quest as the list names it, who gives it and where they stand, then the click that puts it on the
		route or takes it off; the row itself shows who can share it
	]]
	local function QuestMenu(row, quest)
		if row.quest ~= quest then
			return nil -- The row shows another quest now
		end
		local rows = MenuRows()
		local color = QuestColors(quest)
		rows:AddLine(QuestTitle(quest), color.r, color.g, color.b)
		if quest.giver then
			rows:AddLine(L["ZONE_INFO_GIVER"]:format(quest.giver), ns.GetColorRGB("TEXT"))
		end
		local place = data.GiverPlace(quest.giverZone, quest.giverX, quest.giverY)
		if place then
			rows:AddLine(place, ns.GetColorRGB("TEXT"))
		end
		if CanRoute() then
			local wanted = data.IsWanted(quest.questID)
			rows:AddHints({
				{
					nil,
					L[wanted and "ROUTES_TAKE_OFF_ROUTE" or "ROUTES_ADD_TO_ROUTE"],
					function()
						if row.quest == quest then
							ToggleWanted(row)
						end
					end,
				},
			})
		end
		-- The quest's title opens the menu as its header, PWQL on the right, as every menu does
		rows:MakeHeader()
		return rows.entries
	end

	local function ItemMenu(row, item)
		if row.item ~= item then
			return nil
		end
		local rows = MenuRows()
		local have = data.ItemCount(item.itemID)
		local name = data.GetItemInfo(item.itemID) or item.name or L["ZONE_INFO_ITEM_LOADING"]:format(item.itemID)
		local red, green, blue = ItemColor(item.itemID)
		rows:Add({
			kind = "header",
			left = "|T" .. (data.ItemIcon(item.itemID) or 134400) .. ":0|t " .. name,
			leftColor = { red, green, blue },
			right = L["ADDON_SHORT_NAME"],
			rightColor = "MUTED",
		})
		rows:Add({ kind = "spacer" })
		rows:Add({
			kind = "status",
			left = L["ZONE_INFO_IN_BAGS"],
			leftColor = "TEXT",
			right = ("%d / %d"):format(have, item.need),
			rightColor = have >= item.need and "ON" or "VALUE",
		})
		local bank = data.BankCount(item.itemID)
		if bank > 0 then
			rows:Add({
				kind = "status",
				left = L["ZONE_INFO_IN_BANK"],
				leftColor = "TEXT",
				right = tostring(bank),
				rightColor = "VALUE",
			})
		end
		rows:AddSection(L["ZONE_INFO_NEEDED_FOR"])
		for _, quest in ipairs(item.quests) do
			local color = QuestColors(quest)
			rows:AddLine(" " .. QuestTitle(quest), color.r, color.g, color.b) -- A step in, under its heading
		end
		rows:AddHints({
			{
				nil,
				L["ZONE_INFO_LINK_ITEM"],
				function()
					LinkItem(item.itemID)
				end,
			},
		})
		return rows.entries
	end

	local function OpenMenu(row)
		if not MenuRows() then
			return
		end
		if row.kind == "quest" then
			local quest = row.quest
			ns.routes.OpenMapMenu(row, quest, function()
				return QuestMenu(row, quest)
			end)
		elseif row.kind == "item" then
			local item = row.item
			ns.routes.OpenMapMenu(row, item, function()
				return ItemMenu(row, item)
			end)
		end
	end

	function Row_OnEnter(row)
		ColorRow(row, true)
		OpenMenu(row)
	end

	-- The menu closes itself once the mouse has left both the row and it (Routes-Map-Menu.lua)
	function Row_OnLeave(row)
		if row.kind then
			ColorRow(row, false)
		end
	end

	--[[
		A zone's row folds its quests away or opens them; a quest's puts its giver on the route or takes it off;
		an item's links it with Shift-Click
	]]
	function Row_OnClick(row)
		if row.kind == "header" then
			PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON)
			collapsed[row.zone] = not collapsed[row.zone] or nil
			DrawQuests(current.result)
		elseif row.kind == "quest" then
			if not CanRoute() then
				return
			end
			ToggleWanted(row)
			-- Reopened so the menu names the other click
			if ns.routes then
				ns.routes.CloseMapMenu()
			end
			OpenMenu(row)
		elseif row.kind == "item" and IsModifiedClick("CHATLINK") then
			LinkItem(row.item.itemID)
		end
	end

	--------------------------------------------------------------------------------
	-- Drawing the lists
	--------------------------------------------------------------------------------

	-- A section's heading: its name in gold
	local function SetTitle(column, label)
		column.title:SetText(label)
		column.title:SetTextColor(ns.GetColorRGB("TITLE"))
	end

	--[[
		Both headings name the zone the box shows; a long zone name gives up its last letters for an ellipsis,
		so the rest of the heading still shows where a translation puts the zone first
	]]
	local function FitTitle(column, plainKey, zoneKey)
		local title = column.title
		local zone = current.mapID and data.ZoneName(current.mapID) or nil
		if not zone then
			SetTitle(column, L[plainKey])
			return
		end
		local shown = zone
		SetTitle(column, L[zoneKey]:format(shown))
		while title:IsTruncated() and shown ~= "" do
			shown = shown:gsub("[%z\1-\127\192-\255][\128-\191]*$", "")
			SetTitle(column, L[zoneKey]:format(shown .. "…"))
		end
	end

	local function FitQuestTitle()
		FitTitle(questColumn, "ZONE_INFO_QUESTS", "ZONE_INFO_QUESTS_OUTSIDE")
	end
	local function FitItemTitle()
		FitTitle(itemColumn, "ZONE_INFO_ITEMS", "ZONE_INFO_ITEMS_TO")
	end
	questColumn:HookScript("OnSizeChanged", FitQuestTitle)
	itemColumn:HookScript("OnSizeChanged", FitItemTitle)

	-- The quests under the zone each giver stands in, as the quest list puts its quests under their zones
	function DrawQuests(result)
		local quests = result and result.quests or {}
		local index, y, lastZone, first = 0, 0, nil, true
		for _, quest in ipairs(quests) do
			local zone = quest.giverZone or UNKNOWN
			if first or zone ~= lastZone then
				if not first then
					y = y + LAYOUT.HEADER_GAP
				end
				index = index + 1
				SetHeaderRow(PlaceRow(questColumn, index, y, ROW_HEIGHT), zone)
				y = y + ROW_HEIGHT
				lastZone, first = zone, false
			end
			if not collapsed[zone] then
				index = index + 1
				SetQuestRow(PlaceRow(questColumn, index, y, ROW_HEIGHT), quest)
				y = y + ROW_HEIGHT
			end
		end
		FinishColumn(questColumn, index, y)
		FitQuestTitle()
		LayOut()
	end

	-- The counts alone, as the bags change
	local function DrawCounts()
		for _, row in ipairs(itemColumn.rows) do
			if row:IsShown() and row.kind == "item" then
				SetItemCount(row)
			end
		end
	end

	local function DrawItems(result)
		local items = result and result.items or {}
		for index, item in ipairs(items) do
			SetItemRow(PlaceRow(itemColumn, index, (index - 1) * ROW_HEIGHT, ROW_HEIGHT), item)
		end
		FinishColumn(itemColumn, #items, #items * ROW_HEIGHT)
		FitItemTitle()
	end

	local function SetMessage(column, message)
		column.empty:SetText(message or "")
		column.empty:SetTextColor(ns.GetColorRGB("MUTED"))
		column.empty:SetShown(message ~= nil)
		LayOut()
	end

	-- Questie is loaded but hasn't finished starting up after login
	local function IsQuestieStarting()
		return type(Questie) == "table" and Questie.started ~= true
	end

	local function Draw()
		local result = current.result
		if not result or result.mapID ~= current.mapID then
			DrawQuests(nil)
			DrawItems(nil)
			local message = current.mapID and L["ZONE_INFO_WORKING"] or nil
			SetMessage(questColumn, message)
			SetMessage(itemColumn, message)
			ShowAskRow(true)
			SetAskEnabled(false)
			return
		end
		if result.unavailable then
			--[[
				Questie still starting up reads as working out the lists, which ask again until it's done; once
				it has started, the lists stay unavailable, so each column reads as Questie being needed under
				its heading alone, without Ask for Shares
			]]
			local starting = IsQuestieStarting()
			local message = starting and L["ZONE_INFO_WORKING"] or L["ZONE_INFO_NEEDS_QUESTIE"]
			DrawQuests(nil)
			DrawItems(nil)
			SetMessage(questColumn, message)
			SetMessage(itemColumn, message)
			ShowAskRow(starting)
			SetAskEnabled(false)
			return
		end
		DrawQuests(result)
		SetMessage(questColumn, #result.quests == 0 and L["ZONE_INFO_NO_QUESTS"] or nil)
		--[[
			While some items are still loading, Things to Bring reads as working them out rather than listing
			ones that drop off once the game says they can't be traded. ITEM_WAIT after it started waiting on
			this zone, it lists what it has, in case an item never arrives
		]]
		local waiting = result.itemsPending
			and current.itemsWaitStart
			and GetTime() - current.itemsWaitStart < ITEM_WAIT
		if waiting then
			DrawItems(nil)
			SetMessage(itemColumn, L["ZONE_INFO_WORKING"])
		else
			DrawItems(result)
			SetMessage(itemColumn, #result.items == 0 and L["ZONE_INFO_NO_ITEMS"] or nil)
		end
		ShowAskRow(true)
		SetAskEnabled(result.shareable > 0)
	end

	--------------------------------------------------------------------------------
	-- Working the lists out
	--------------------------------------------------------------------------------

	local dirty = true -- The lists want working out again, next time the box shows
	local RequestRefresh -- Below

	local function Refresh()
		if not box:IsVisible() then
			dirty = true
			return
		end
		dirty = false
		local mapID = current.mapID
		if not mapID then
			Draw()
			return
		end
		data.PruneWanted()
		if not (current.result and current.result.mapID == mapID) then
			current.result = nil
			Draw() -- "Reading quests..." until they're done, only for a zone not shown yet
		end
		data.Request(mapID, function(result)
			if result.mapID == current.mapID then
				current.result = result
				if not result.itemsPending then
					current.itemsWaitStart = nil
				elseif not current.itemsWaitStart then
					local started = GetTime()
					current.itemsWaitStart = started
					--[[
						Lists what it has once the wait is up, if the items haven't all arrived by then: for this wait,
						whichever result shows, as an item arriving works the lists out again. Moved back a whole
						wait, so a timer a moment early still counts as over
					]]
					C_Timer.After(ITEM_WAIT, function()
						if current.itemsWaitStart == started then
							current.itemsWaitStart = started - ITEM_WAIT
							Draw()
						end
					end)
				end
				Draw()
				-- Opened before Questie finished starting up: ask again, rather than wait for a quest to change
				if result.unavailable and IsQuestieStarting() then
					RequestRefresh(STARTING_DELAY)
				end
			end
		end)
	end

	local refreshPending
	function RequestRefresh(delay)
		if refreshPending then
			return
		end
		refreshPending = true
		C_Timer.After(delay or REFRESH_DELAY, function()
			refreshPending = nil
			Refresh()
		end)
	end

	local function SetZone(mapID)
		mapID = data.ZoneOf(mapID) or mapID
		if mapID == current.mapID then
			return
		end
		current.mapID = mapID
		current.itemsWaitStart = nil
		Refresh()
	end

	-- Each zone the map is put on (Questie-Map.lua)
	questMap.onZoneShown = function(mapID)
		SetZone(mapID)
	end

	-- For the zone menu (Zone-Info-Zone-Menu.lua)
	zoneInfo.SetZone = SetZone
	function zoneInfo.ShownZone()
		return current.mapID
	end

	box:SetScript("OnShow", function()
		if not current.mapID then
			SetZone(questMap.ShownZone and questMap.ShownZone() or data.PlayerZone())
		end
		if dirty or (current.result and current.result.unavailable) then
			Refresh()
		end
	end)

	--------------------------------------------------------------------------------
	-- Ask for Shares
	--------------------------------------------------------------------------------

	--[[
		"/4 " while the character has a chat channel 4, where the LFG channel usually sits, which the chat box
		reads as a switch to it; else nothing
	]]
	local function ChannelPrefix()
		local channel = GetChannelName and GetChannelName(LFG_CHANNEL)
		if channel and channel > 0 then
			return "/" .. LFG_CHANNEL .. " "
		end
		return ""
	end

	--[[
		Writes the shareable quests into the chat box on chat channel 4, never sending it: the player edits
		it, or picks another channel, and presses Enter themselves
	]]
	askRow:SetScript("OnClick", function(self)
		if not self.enabled then
			return
		end
		if MenuRows() then
			ns.routes.CancelRest(self)
			ns.routes.CloseMapMenu()
		end
		PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON)
		local result = current.result
		local openChat = ChatFrameUtil and ChatFrameUtil.OpenChat or ChatFrame_OpenChat
		if not (result and result.quests and openChat) then
			return
		end
		local prefix = ChannelPrefix()
		local message = ns.BuildAskForSharesMessage(result.quests, ns.CHAT_MESSAGE_MAX_LENGTH - #prefix, PartyCount)
		if message then
			openChat(prefix .. message)
		end
	end)

	-- As Share Quests says what it does
	askRow:SetScript("OnEnter", function(self)
		if not MenuRows() then
			return
		end
		ns.routes.OpenNoteMenu(self, "ask", L["ZONE_INFO_ASK"], function()
			return L["ZONE_INFO_ASK_DESCRIPTION"]
		end)
	end)

	--------------------------------------------------------------------------------
	-- Turning it on and off
	--------------------------------------------------------------------------------

	function zoneInfo.Apply()
		local shown = ns.db.profile.showZoneInfo ~= false
		questMap.SetZoneInfoShown(shown)
		box:SetShown(shown)
		if not shown and questMap.browseMapID then
			questMap.EndBrowse()
			questMap.FollowQuest()
		end
	end

	--------------------------------------------------------------------------------
	-- Events (Core.lua)
	--------------------------------------------------------------------------------

	zoneInfo.built = true
	zoneInfo.RequestRefresh = RequestRefresh
	zoneInfo.RequestAvailableRefresh = function()
		RequestRefresh(AVAILABLE_DELAY)
	end
	zoneInfo.DrawCounts = DrawCounts
	zoneInfo.Redraw = function()
		if box:IsVisible() and current.result then
			Draw()
		end
	end
	-- Apply runs once saved settings load (Core.lua), never here: the wide quest log is built before they load
end)

-- The bags changed: the counts alone
function zoneInfo:OnBagUpdateDelayed()
	if self.built then
		self.DrawCounts()
	end
end

-- A quest taken, dropped or handed in changes what's available and what follows
function zoneInfo:OnQuestAccepted()
	if self.built then
		self.RequestRefresh()
	end
end
zoneInfo.OnQuestRemoved = zoneInfo.OnQuestAccepted
zoneInfo.OnQuestTurnedIn = zoneInfo.OnQuestAccepted

-- A new level or profession: once Questie has worked out its available quests again
function zoneInfo:OnPlayerLevelUp()
	if self.built then
		self.RequestAvailableRefresh()
	end
end
zoneInfo.OnSkillLinesChanged = zoneInfo.OnPlayerLevelUp

--[[
	An item the lists asked the game for has loaded: whether it can be traded, its name and icon. Other
	add-ons' items arrive here too, and set off nothing
]]
function zoneInfo:OnGetItemInfoReceived(itemID, success)
	if ns.zoneInfoData.ItemArrived(itemID, success) and self.built then
		self.RequestRefresh()
	end
end

-- Who in the party has which quest, for the party count
function zoneInfo:OnGroupRosterUpdate()
	if self.built then
		self.Redraw()
	end
end
zoneInfo.OnUnitQuestLogChanged = zoneInfo.OnGroupRosterUpdate
