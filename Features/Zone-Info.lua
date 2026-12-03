local ADDON_NAME, ns = ...

--[[
	Zone Info: a box under the docked map for the zone it shows, lists from Zone-Info-Data.lua. A zone picked
	in the map's dropdown (Questie-Map.lua) holds (questMap.browseMapID) until Back to Quest or another quest
]]

-- At file scope so Core.lua's events find their handlers; each does nothing until the box is built
local zoneInfo = {}
ns.zoneInfo = zoneInfo

ns.AddWideQuestLogPart(function()
	local L = ns.L
	local LAYOUT = ns.LAYOUT
	local SPACE = LAYOUT.SPACE
	local questMap = ns.questMap
	local holder = questMap.holder
	local data = ns.zoneInfoData

	local ROW_HEIGHT = LAYOUT.QUEST_ROW_HEIGHT
	local TITLE_HEIGHT = LAYOUT.HEADER_ROW_HEIGHT
	local ICON_SIZE = 16 -- An item's icon and the tracking mark, in the list's check column
	-- Border to content on every side; rows already keep CHECK_X and ROW_PADDING, so columns sit in by the rest
	local MARGIN = SPACE.GROUP
	local QUEST_SHARE = 2 / 3 -- Of the box's width, for Quests to Pick Up; Things to Bring takes the rest
	local ITEM_EXTRA = SPACE.GROUP + SPACE.SECTION -- And this much more to Things to Bring, so an item's name and count fit
	local LEFT_IN = MARGIN - LAYOUT.CHECK_X
	local RIGHT_IN = MARGIN - LAYOUT.ROW_PADDING
	local TOP_IN = MARGIN - SPACE.LINE -- A title's text sits about this far down its row
	local AVAILABLE_ZONES_LISTED = 8
	local REFRESH_DELAY = 1 -- Seconds after the quest log or the bags change, so a burst of events works it out once
	local AVAILABLE_DELAY = 3 -- After a level or a new profession, once Questie has worked out its available quests again
	local STARTING_DELAY = 2 -- Between asks while Questie is still starting up after login
	local LFG_CHANNEL = 4 -- Ask for Shares writes to chat channel 4, where the LFG channel usually sits

	local ROW_HIGHLIGHT = "Interface\\QuestFrame\\UI-QuestLogTitleHighlight"
	local PLUS_TEXTURE = "Interface\\Buttons\\UI-PlusButton-Up" -- A zone heading's collapse button, as the list's
	local MINUS_TEXTURE = "Interface\\Buttons\\UI-MinusButton-Up"
	local PARTY_TEXTURE = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Party-On-Quest"
	local SOLID_TEXTURE = "Interface\\Buttons\\WHITE8X8"

	local current = { mapID = nil, result = nil } -- The zone the box shows and its lists, once worked out
	local collapsed = {} -- Giver zones whose quests are folded away under their heading, by name, for the session

	--------------------------------------------------------------------------------
	-- The Box
	--------------------------------------------------------------------------------

	-- The map's child, so Map Scale and Hide Map take it too; solid, as no map art covers it
	local box = CreateFrame("Frame", nil, holder, "BackdropTemplate")
	local backdrop = CopyTable(holder.backdropInfo)
	backdrop.bgFile = SOLID_TEXTURE
	box:SetBackdrop(backdrop)
	box:SetBackdropColor(0, 0, 0, 1)
	box:EnableMouse(true)
	box:Hide()
	questMap.zoneInfoBox = box -- For a skin that draws the map its own way (Classic-ElvUI.lua)
	local inset = backdrop.insets.left

	local function FitHeight()
		local gap = questMap.ZoneInfoGap()
		box:ClearAllPoints()
		box:SetPoint("TOPLEFT", holder, "BOTTOMLEFT", 0, -gap)
		box:SetPoint("TOPRIGHT", holder, "BOTTOMRIGHT", 0, -gap)
		box:SetHeight(math.max(1, questMap.SharedHeight() - holder:GetHeight() - gap))
	end
	FitHeight()
	holder:HookScript("OnSizeChanged", FitHeight)
	hooksecurefunc(questMap, "SetStyle", FitHeight) -- A new gap with the map's size unchanged

	local content = CreateFrame("Frame", nil, box)
	content:SetPoint("TOPLEFT", inset, -inset)
	content:SetPoint("BOTTOMRIGHT", -inset, inset)

	--------------------------------------------------------------------------------
	-- Columns
	--------------------------------------------------------------------------------

	local divider = content:CreateTexture(nil, "ARTWORK")
	divider:SetColorTexture(ns.GetColorRGB("SEPARATOR"))
	divider:SetAlpha(0.25)
	divider:SetWidth(1)
	local function PlaceDivider(width)
		local x = math.floor(width * QUEST_SHARE + 0.5) - ITEM_EXTRA
		divider:ClearAllPoints()
		divider:SetPoint("TOP", content, "TOPLEFT", x, -TOP_IN)
		divider:SetPoint("BOTTOM", content, "BOTTOMLEFT", x, MARGIN)
	end
	PlaceDivider(content:GetWidth())
	content:SetScript("OnSizeChanged", function(_, width)
		PlaceDivider(width)
	end)

	local function Column(side)
		local column = CreateFrame("Frame", nil, content)
		column:SetPoint("TOP", 0, -TOP_IN)
		column:SetPoint("BOTTOM", 0, MARGIN)
		if side == "LEFT" then
			column:SetPoint("LEFT", LEFT_IN, 0)
			column:SetPoint("RIGHT", divider, "LEFT", -RIGHT_IN, 0)
		else
			column:SetPoint("LEFT", divider, "RIGHT", LEFT_IN, 0)
			column:SetPoint("RIGHT", -RIGHT_IN, 0)
		end

		column.title = column:CreateFontString(nil, "OVERLAY")
		column.title:SetFontObject(ns.AreaFont("list", "GameFontNormal"))
		column.title:SetPoint("TOPLEFT", LAYOUT.CHECK_X, 0)
		column.title:SetPoint("RIGHT", -LAYOUT.ROW_PADDING, 0)
		column.title:SetHeight(TITLE_HEIGHT)
		column.title:SetJustifyH("LEFT")
		column.title:SetWordWrap(false)

		local scroll = CreateFrame("ScrollFrame", nil, column)
		scroll:SetPoint("TOPLEFT", 0, -(TITLE_HEIGHT + SPACE.NEAR))
		scroll:SetPoint("BOTTOMRIGHT")
		-- SPACE.NEAR into the margin past the rows, so a long list scrolls without its rows moving over for the bar
		local bar = CreateFrame("EventFrame", nil, column, "MinimalScrollBar")
		bar:SetPoint("TOP", scroll, "TOPRIGHT", SPACE.NEAR, 0)
		bar:SetPoint("BOTTOM", scroll, "BOTTOMRIGHT", SPACE.NEAR, 0)
		if bar.SetHideIfUnscrollable then
			bar:SetHideIfUnscrollable(true)
		end
		ScrollUtil.InitScrollFrameWithScrollBar(scroll, bar)

		local child = CreateFrame("Frame", nil, scroll)
		child:SetSize(1, 1)
		scroll:SetScrollChild(child)
		scroll:HookScript("OnSizeChanged", function(self, width)
			child:SetWidth(width)
		end)
		column.scroll, column.child, column.rows = scroll, child, {}

		column.empty = column:CreateFontString(nil, "OVERLAY")
		column.empty:SetFontObject(ns.AreaFont("list", "GameFontHighlight"))
		column.empty:SetPoint("TOPLEFT", scroll, "TOPLEFT", LAYOUT.QUEST_TEXT_X, -LAYOUT.ROW_PADDING)
		column.empty:SetPoint("RIGHT", scroll, "RIGHT", -LAYOUT.ROW_PADDING, 0)
		column.empty:SetJustifyH("LEFT")
		return column
	end

	local questColumn = Column("LEFT")
	local itemColumn = Column("RIGHT")

	-- Ask for Shares, styled as Share Quests (Zone-Share.lua)
	local askButton = CreateFrame("Button", nil, questColumn, "UIPanelButtonTemplate")
	askButton:SetHeight(LAYOUT.ZONE_SHARE_BUTTON_HEIGHT)
	askButton:SetNormalFontObject(ns.AreaFont("list", "GameFontNormalSmall"))
	askButton:SetHighlightFontObject(ns.AreaFont("list", "GameFontHighlightSmall"))
	askButton:SetDisabledFontObject(ns.AreaFont("list", "GameFontDisableSmall"))
	askButton:SetMotionScriptsWhileDisabled(true)
	askButton:SetText(L["ZONE_INFO_ASK"])
	askButton:SetPoint("RIGHT", questColumn, "TOPRIGHT", -LAYOUT.ROW_PADDING, -TITLE_HEIGHT / 2)
	questColumn.title:SetPoint("RIGHT", askButton, "LEFT", -SPACE.LINE, 0)
	questMap.zoneInfoAskButton = askButton -- Skinned by Classic-ElvUI.lua

	content:HookScript("OnShow", function()
		askButton:SetWidth(askButton:GetTextWidth() + LAYOUT.ZONE_SHARE_BUTTON_PADDING)
	end)

	--------------------------------------------------------------------------------
	-- Rows, as the quest list's
	--------------------------------------------------------------------------------

	local function QuestColors(level)
		local color, highlight = GetQuestDifficultyColor(level)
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

	local function ColorRow(row, hovered)
		local r, g, b, hr, hg, hb
		if row.kind == "header" then
			local color = QuestDifficultyColors.header
			local highlight = QuestDifficultyHighlightColors and QuestDifficultyHighlightColors.header or color
			r, g, b, hr, hg, hb = color.r, color.g, color.b, highlight.r, highlight.g, highlight.b
		elseif row.kind == "quest" then
			local color, highlight = QuestColors(row.quest.level)
			r, g, b, hr, hg, hb = color.r, color.g, color.b, highlight.r, highlight.g, highlight.b
		else
			r, g, b = ItemColor(row.item.itemID)
			hr, hg, hb = r, g, b
		end
		if hovered then
			row.Text:SetTextColor(hr, hg, hb)
		else
			row.Text:SetTextColor(r, g, b)
		end
		if row.kind == "quest" then
			row.Tag:SetTextColor(ns.GetColorRGB(row.quest.shareable and "TEXT" or "MUTED"))
		end
		row.Highlight:SetVertexColor(r, g, b)
	end

	local Row_OnEnter, Row_OnLeave, Row_OnClick -- Below, with the hover menus
	local DrawQuests -- Below, with the lists

	local function NewRow(column)
		local row = CreateFrame("Button", nil, column.child)
		row:SetHeight(ROW_HEIGHT)

		row.Icon = row:CreateTexture(nil, "ARTWORK")
		row.Icon:SetSize(ICON_SIZE, ICON_SIZE)
		row.Icon:SetPoint("LEFT", LAYOUT.CHECK_X, 0)

		row.Text = row:CreateFontString(nil, "ARTWORK")
		row.Text:SetFontObject(ns.AreaFont("list", "GameFontNormal"))
		row.Text:SetJustifyH("LEFT")
		row.Text:SetWordWrap(false)

		row.Tag = row:CreateFontString(nil, "ARTWORK")
		row.Tag:SetFontObject(ns.AreaFont("list", "GameFontNormal"))
		row.Tag:SetPoint("RIGHT", -LAYOUT.ROW_PADDING, 0)
		row.Tag:SetJustifyH("RIGHT")

		row.PartyCount = row:CreateFontString(nil, "ARTWORK")
		row.PartyCount:SetFontObject(ns.AreaFont("list", "GameFontHighlight"))
		row.PartyCount:SetJustifyH("RIGHT")
		row.PartyCount:SetTextColor(ns.GetColorRGB("INFO"))
		row.PartyIcon = row:CreateTexture(nil, "ARTWORK")
		row.PartyIcon:SetTexture(PARTY_TEXTURE)
		row.PartyIcon:SetVertexColor(ns.GetColorRGB("INFO"))
		row.PartyIcon:SetSize(ICON_SIZE, ICON_SIZE)
		row.PartyIcon:SetPoint("RIGHT", row.PartyCount, "LEFT", -SPACE.TIGHT, 0)

		row.Highlight = row:CreateTexture(nil, "HIGHLIGHT")
		row.Highlight:SetTexture(ROW_HIGHLIGHT)
		row.Highlight:SetBlendMode("ADD")
		row.Highlight:SetAllPoints()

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
		row.Icon:Hide()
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
	end

	local function FitText(row, textX)
		row.Text:ClearAllPoints()
		row.Text:SetPoint("LEFT", textX, 0)
		if row.PartyIcon:IsShown() then
			row.Text:SetPoint("RIGHT", row.PartyIcon, "LEFT", -SPACE.LINE, 0)
		elseif row.Tag:GetText() then
			row.Text:SetPoint("RIGHT", row.Tag, "LEFT", -SPACE.LINE, 0)
		else
			row.Text:SetPoint("RIGHT", -LAYOUT.ROW_PADDING, 0)
		end
	end

	local function PartyCount(questID)
		return ns.routes and ns.routes.PartyCountOnQuest and ns.routes.PartyCountOnQuest(questID) or 0
	end

	local function CanRoute()
		return ns.routes and ns.routes.IsWanted() or false
	end

	local function ShowRouteMark(row)
		local mark = ns.TRACKING_MARKS.tracked
		row.Icon:SetTexture(mark.texture)
		row.Icon:SetVertexColor(ns.HexToRGB(mark.color))
		row.Icon:SetShown(data.IsWanted(row.quest.questID))
	end

	local function SetHeaderRow(row, zoneName)
		row.kind, row.zone = "header", zoneName
		row:EnableMouse(true)
		row.Icon:SetTexture(collapsed[zoneName] and PLUS_TEXTURE or MINUS_TEXTURE)
		row.Icon:SetVertexColor(1, 1, 1)
		row.Icon:Show()
		row.Text:SetText(zoneName)
		FitText(row, LAYOUT.HEADER_TEXT_X)
		ColorRow(row, row:IsMouseOver())
	end

	local function SetQuestRow(row, quest)
		row.kind, row.quest = "quest", quest
		row:EnableMouse(true)
		local tagID, isElite = ns.GetQuestTagByID(quest.questID)
		row.Text:SetText(ns.QuestListTitle(quest.level, quest.name, ns.QuestSuffix(tagID, isElite)))
		row.Tag:SetText(L[quest.shareable and "ZONE_INFO_SHAREABLE" or "ZONE_INFO_NOT_SHAREABLE"])
		local onQuest = PartyCount(quest.questID)
		if onQuest > 0 then
			row.PartyCount:ClearAllPoints()
			if row.Tag:GetText() then
				row.PartyCount:SetPoint("RIGHT", row.Tag, "LEFT", -SPACE.LINE, 0)
			else
				row.PartyCount:SetPoint("RIGHT", -LAYOUT.ROW_PADDING, 0)
			end
			row.PartyCount:SetText(onQuest)
			row.PartyIcon:Show()
		end
		ShowRouteMark(row)
		FitText(row, LAYOUT.QUEST_TEXT_X)
		ColorRow(row, row:IsMouseOver())
	end

	local function SetItemCount(row)
		local item = row.item
		local have = data.ItemCount(item.itemID)
		row.Tag:SetText(("%d / %d"):format(have, item.need))
		if have >= item.need then
			row.Tag:SetTextColor(ns.GetColorRGB("ON"))
		else
			row.Tag:SetTextColor(ns.GetColorRGB("TEXT"))
		end
	end

	local function SetItemRow(row, item)
		row.kind, row.item = "item", item
		row:EnableMouse(true)
		row.Icon:SetTexture(data.ItemIcon(item.itemID) or 134400) -- The question mark, until the icon loads
		row.Icon:SetVertexColor(1, 1, 1)
		row.Icon:Show()
		local name = data.GetItemInfo(item.itemID) or item.name
		row.Text:SetText(name or L["ZONE_INFO_ITEM_LOADING"]:format(item.itemID))
		SetItemCount(row)
		FitText(row, LAYOUT.QUEST_TEXT_X)
		ColorRow(row, row:IsMouseOver())
	end

	--------------------------------------------------------------------------------
	-- Hover menus
	--------------------------------------------------------------------------------

	-- Hover menus are Routes' map menu (Routes-Map-Menu.lua); without Routes the rows show none
	local function MenuRows()
		return ns.routes and ns.routes.MapMenuRows and ns.routes.MapMenuRows()
	end

	local function PlaceLine(quest)
		if quest.giverZone and quest.giverX and quest.giverY then
			local spot = ("%d,%d"):format(math.floor(quest.giverX + 0.5), math.floor(quest.giverY + 0.5))
			return L["ZONE_INFO_GIVER_PLACE"]:format(spot, quest.giverZone)
		end
		return quest.giverZone
	end

	local function QuestTitle(quest)
		local tagID, isElite = ns.GetQuestTagByID(quest.questID)
		return ns.QuestListTitle(quest.level, quest.name, ns.QuestSuffix(tagID, isElite))
	end

	local function ToggleWanted(row)
		local questID = row.quest.questID
		data.SetWanted(questID, not data.IsWanted(questID))
		PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON)
		ShowRouteMark(row)
	end

	local function LinkItem(itemID)
		local _, link = data.GetItemInfo(itemID)
		local insert = ChatFrameUtil and ChatFrameUtil.InsertLink or ChatEdit_InsertLink
		if link and insert then
			insert(link)
		end
	end

	local function QuestMenu(row, quest)
		if row.quest ~= quest then
			return nil -- The row shows another quest now
		end
		local rows = MenuRows()
		rows:AddLine(QuestTitle(quest), ns.GetColorRGB("TITLE"))
		if quest.giver then
			rows:AddLine(L["ZONE_INFO_GIVER"]:format(quest.giver), ns.GetColorRGB("TEXT"))
		end
		local place = PlaceLine(quest)
		if place then
			rows:AddLine(place, ns.GetColorRGB("TEXT"))
		end
		if CanRoute() then
			local wanted = data.IsWanted(quest.questID)
			rows:AddHints({
				{
					L["ROUTES_CLICK"],
					L[wanted and "ROUTES_TAKE_OFF_ROUTE" or "ROUTES_ADD_TO_ROUTE"],
					function()
						if row.quest == quest then
							ToggleWanted(row)
						end
					end,
				},
			})
		end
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
			itemID = item.itemID,
		})
		rows:Add({ kind = "spacer" })
		rows:Add({
			kind = "status",
			left = L["ZONE_INFO_IN_BAGS"],
			leftColor = "TEXT",
			right = ("%d / %d"):format(have, item.need),
			rightColor = have >= item.need and "ON" or "VALUE",
		})
		rows:AddSection(L["ZONE_INFO_NEEDED_FOR"])
		for _, quest in ipairs(item.quests) do
			rows:AddLine(QuestTitle(quest), ns.GetColorRGB("TEXT"))
		end
		rows:AddHints({
			{
				L["ROUTES_CLICK_SHIFT"],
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

	local function SetTitle(column, label, count)
		column.title:SetText(label .. ns.GetColor("TEXT") .. " (" .. count .. ")|r")
	end

	-- A long zone name gives up letters for an ellipsis before the count would
	local function FitItemTitle()
		local title = itemColumn.title
		local zone, count = itemColumn.zone, itemColumn.count or 0
		if not zone then
			SetTitle(itemColumn, L["ZONE_INFO_ITEMS"], count)
			return
		end
		local shown = zone
		SetTitle(itemColumn, L["ZONE_INFO_ITEMS_TO"]:format(shown), count)
		while title:IsTruncated() and shown ~= "" do
			shown = shown:gsub("[%z\1-\127\192-\255][\128-\191]*$", "")
			SetTitle(itemColumn, L["ZONE_INFO_ITEMS_TO"]:format(shown .. "…"), count)
		end
	end
	itemColumn:HookScript("OnSizeChanged", FitItemTitle)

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
				SetHeaderRow(PlaceRow(questColumn, index, y, TITLE_HEIGHT), zone)
				y = y + TITLE_HEIGHT
				lastZone, first = zone, false
			end
			if not collapsed[zone] then
				index = index + 1
				SetQuestRow(PlaceRow(questColumn, index, y, ROW_HEIGHT), quest)
				y = y + ROW_HEIGHT
			end
		end
		FinishColumn(questColumn, index, y)
		SetTitle(questColumn, L["ZONE_INFO_QUESTS"], #quests)
	end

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
		itemColumn.zone = current.mapID and data.ZoneName(current.mapID) or nil
		itemColumn.count = #items
		FitItemTitle()
	end

	local function SetMessage(column, message)
		column.empty:SetText(message or "")
		column.empty:SetShown(message ~= nil)
	end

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
			askButton:Disable()
			return
		end
		if result.unavailable then
			-- Questie still starting reads as working (the lists ask again); once started, as Questie needed
			local starting = IsQuestieStarting()
			DrawQuests(nil)
			DrawItems(nil)
			SetMessage(questColumn, starting and L["ZONE_INFO_WORKING"] or L["ZONE_INFO_NEEDS_QUESTIE"])
			SetMessage(itemColumn, starting and L["ZONE_INFO_WORKING"] or nil)
			askButton:Disable()
			return
		end
		DrawQuests(result)
		DrawItems(result)
		SetMessage(questColumn, #result.quests == 0 and L["ZONE_INFO_NO_QUESTS"] or nil)
		SetMessage(itemColumn, #result.items == 0 and L["ZONE_INFO_NO_ITEMS"] or nil)
		askButton:SetEnabled(result.shareable > 0)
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
		Refresh()
	end

	-- Each zone the map is put on (Questie-Map.lua)
	questMap.onZoneShown = function(mapID)
		SetZone(mapID)
	end

	box:SetScript("OnShow", function()
		FitHeight()
		if not current.mapID then
			SetZone(questMap.ShownZone and questMap.ShownZone() or data.PlayerZone())
		end
		if dirty or (current.result and current.result.unavailable) then
			Refresh()
		end
	end)

	--------------------------------------------------------------------------------
	-- Looking at another zone
	--------------------------------------------------------------------------------

	-- One of the quest's own zones is no look elsewhere: the map's dropdown just moves to it (Questie-Map.lua)
	local function Browse(mapID)
		if questMap.PickQuestZone and questMap.PickQuestZone(mapID) then
			return
		end
		questMap.browseMapID = mapID
		questMap.FollowQuest() -- Puts the map on it (Questie-Map.lua), which tells SetZone
		SetZone(mapID)
	end

	-- Called from Questie-Map.lua as another quest is picked, so it only clears
	function questMap.EndBrowse()
		questMap.browseMapID = nil
	end

	-- Zone Info's groups in the map's zone menu (Questie-Map.lua): adds to entries and flyouts; Choice makes a zone's row
	function questMap.ZoneInfoMenuEntries(entries, flyouts, Choice)
		local function Add(entry)
			entries[#entries + 1] = entry
		end
		local function Zone(mapID, label, count)
			return Choice(label or data.ZoneName(mapID) or tostring(mapID), mapID == current.mapID, function()
				Browse(mapID)
			end, count)
		end

		local playerZone = data.PlayerZone()
		if playerZone then
			Add({ kind = "section", left = L["ZONE_INFO_MENU_HERE"] })
			Add(Zone(playerZone))
		end
		local logZones = data.LogZones()
		if #logZones > 0 then
			Add({ kind = "section", left = L["ZONE_INFO_MENU_LOG"] })
			for _, mapID in ipairs(logZones) do
				Add(Zone(mapID))
			end
		end
		local availableZones, counts = data.AvailableZones(AVAILABLE_ZONES_LISTED)
		if #availableZones > 0 then
			Add({ kind = "section", left = L["ZONE_INFO_MENU_AVAILABLE"] })
			for _, mapID in ipairs(availableZones) do
				Add(Zone(mapID, nil, tostring(counts[mapID])))
			end
		end
		Add({ kind = "spacer" })
		Add({ kind = "separator" })
		for _, continent in ipairs(data.Continents()) do
			local key = "continent" .. continent.mapID
			Add({ kind = "section", left = continent.name, submenu = key })
			flyouts[key] = function()
				local rows = {}
				for _, zone in ipairs(continent.zones) do
					rows[#rows + 1] = Zone(zone.mapID, zone.name)
				end
				return rows
			end
		end
	end

	--------------------------------------------------------------------------------
	-- Ask for Shares
	--------------------------------------------------------------------------------

	-- "/4 " switches the chat box to channel 4 (usually LFG) while the character has one
	local function ChannelPrefix()
		local channel = GetChannelName and GetChannelName(LFG_CHANNEL)
		if channel and channel > 0 then
			return "/" .. LFG_CHANNEL .. " "
		end
		return ""
	end

	-- Fills the chat box, never sends: the player edits it or picks another channel and presses Enter
	askButton:SetScript("OnClick", function()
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

	askButton:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip_AddNormalLine(GameTooltip, L["ZONE_INFO_ASK_DESCRIPTION"], true)
		GameTooltip:Show()
	end)
	askButton:SetScript("OnLeave", GameTooltip_Hide)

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
	-- Apply runs once saved settings load (Core.lua), never here: on WoW Forever and Mists this runs before they load
end)

function zoneInfo:OnBagUpdateDelayed()
	if self.built then
		self.DrawCounts()
	end
end

function zoneInfo:OnQuestAccepted()
	if self.built then
		self.RequestRefresh()
	end
end
zoneInfo.OnQuestRemoved = zoneInfo.OnQuestAccepted
zoneInfo.OnQuestTurnedIn = zoneInfo.OnQuestAccepted

function zoneInfo:OnPlayerLevelUp()
	if self.built then
		self.RequestAvailableRefresh()
	end
end
zoneInfo.OnSkillLinesChanged = zoneInfo.OnPlayerLevelUp

-- Other add-ons' items arrive here too, and set off nothing
function zoneInfo:OnGetItemInfoReceived(itemID, success)
	if ns.zoneInfoData.ItemArrived(itemID, success) and self.built then
		self.RequestRefresh()
	end
end

function zoneInfo:OnGroupRosterUpdate()
	if self.built then
		self.Redraw()
	end
end
zoneInfo.OnUnitQuestLogChanged = zoneInfo.OnGroupRosterUpdate
