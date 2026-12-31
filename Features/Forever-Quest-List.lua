local ADDON_NAME, ns = ...
local L = ns.L

local LAYOUT = ns.LAYOUT
local PANE_PADDING = LAYOUT.PANE_PADDING
local SPACE_LINE = LAYOUT.SPACE.LINE
local frame = ns.questLogFrame
local pane = frame.listPane -- The window's left inset pane (Forever-Quest-Log.lua)
local state = ns.questLog

--------------------------------------------------------------------------------
-- Quest list (left pane)
--------------------------------------------------------------------------------

-- On the toolbar line, first from the left, clear of the portrait ring; Show Map follows it (Quest-Map.lua)
local searchBox = CreateFrame("EditBox", nil, frame, "SearchBoxTemplate")
searchBox:SetPoint("LEFT", frame, "TOPLEFT", LAYOUT.SEARCH_BOX_X, LAYOUT.TOOLBAR_Y)
searchBox:SetSize(LAYOUT.SEARCH_BOX_WIDTH, LAYOUT.TOOLBAR_CONTROL_HEIGHT)
searchBox:SetAutoFocus(false)
frame.searchBox = searchBox -- For the window's look (Quest-Log-Skins.lua)
searchBox:HookScript("OnTextChanged", function(self)
	local search = ns.FoldSearchText((self:GetText() or ""):match("^[ \t\r\n]*(.-)[ \t\r\n]*$"))
	if search ~= ns.questListSearch then
		ns.questListSearch = search
		ns.RequestUpdate()
	end
end)
searchBox:HookScript("OnEscapePressed", function(self)
	self:SetText("")
	self:ClearFocus()
end)
frame:HookScript("OnHide", function()
	searchBox:SetText("")
	searchBox:ClearFocus()
end)

local listBox = CreateFrame("Frame", nil, pane, "WowScrollBoxList")
listBox:SetPoint("TOPLEFT", PANE_PADDING, -PANE_PADDING) -- At the top of the pane, under the toolbar line
listBox:SetWidth(LAYOUT.LIST_ROWS_WIDTH)

local listBar = CreateFrame("EventFrame", nil, pane, "MinimalScrollBar")
listBar:SetPoint("TOPLEFT", listBox, "TOPRIGHT", LAYOUT.SCROLL_BAR_GAP, -SPACE_LINE)
listBar:SetPoint("BOTTOMLEFT", listBox, "BOTTOMRIGHT", LAYOUT.SCROLL_BAR_GAP, SPACE_LINE)
pane.scrollBar = listBar -- For the window's look (Quest-Log-Skins.lua)

local noQuestsText = pane:CreateFontString(nil, "OVERLAY")
noQuestsText:SetFontObject(ns.AreaFont("list", "GameFontHighlight"))
noQuestsText:SetPoint("TOP", listBox, "TOP", 0, -LAYOUT.SPACE.BLOCK)
noQuestsText:SetText(QUESTLOG_NO_QUESTS_TEXT)
noQuestsText:Hide()

local noMatchText = pane:CreateFontString(nil, "OVERLAY")
noMatchText:SetFontObject(ns.AreaFont("list", "GameFontHighlight"))
noMatchText:SetPoint("TOP", listBox, "TOP", 0, -LAYOUT.SPACE.BLOCK)
noMatchText:SetText(L["QUEST_LOG_SEARCH_NONE"])
noMatchText:Hide()

local PLUS_TEXTURE = "Interface\\Buttons\\UI-PlusButton-Up"
local MINUS_TEXTURE = "Interface\\Buttons\\UI-MinusButton-Up"
-- The selected row's gold, as faint as the Quest Arrow menu's row highlight; hovering a row lights it half as much
local SELECTED_ALPHA = 0.16
local HOVER_ALPHA = SELECTED_ALPHA / 2
local PARTY_TEXTURE = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Party-On-Quest"
local SPACE = LAYOUT.SPACE
local CountPartyOnQuest, ShowPartyOnQuest = ns.CountPartyOnQuest, ns.ShowPartyOnQuest -- Forever-Quest-List-Party.lua

local function ToggleHeader(questLogIndex)
	local entry = ns.GetQuestLogEntry(questLogIndex)
	if not entry then
		return
	end
	ns.SetQuestZoneCollapsed(questLogIndex, not entry.isCollapsed)
	ns.RequestUpdate()
end

-- Every zone starts the session open; collapsing one only lasts until the next login or reload
function ns.ExpandAllZones()
	ns.ShowEveryQuestLogEntry()
	for index = ns.GetNumQuestLogEntries(), 1, -1 do
		local entry = ns.GetQuestLogEntry(index)
		if entry and entry.isHeader and entry.isCollapsed then
			ns.SetQuestZoneCollapsed(index, false)
		end
	end
end

--[[
	The words at the row's right, and whether they say the quest is done. A level badge with a letter ("16D")
	already says the type, so it isn't repeated
]]
local function GetQuestTag(data)
	if data.isFailed then
		return FAILED
	elseif data.isComplete then
		return COMPLETE, true
	end
	local tagID, isElite, tagName = ns.GetQuestTagByID(data.questID)
	-- TBC: a daily quest's tag says so, whatever the level badge shows (ns.MARKS_DAILY_QUESTS)
	if ns.MARKS_DAILY_QUESTS and ns.IsDailyFrequency(data.frequency) then
		return tagName and DAILY_QUEST_TAG_TEMPLATE:format(tagName) or DAILY
	end
	if ns.db.profile.showQuestLevels and ns.QuestSuffix(tagID, isElite) ~= "" then
		return nil
	elseif tagName then
		return tagName
	elseif isElite then
		return ELITE
	end
end

--[[
	The color the game's own quest log gives a quest: how hard the server rates it for the player, which
	can differ from what the quest's level alone suggests. Falls back to the level, which also grays out a
	quest disabled for the session, when the server gives no rating
]]
local function GetQuestColor(data)
	local difficulty = not ns.IsQuestDisabledForSession(data.questID)
		and C_PlayerInfo.GetContentDifficultyQuestForPlayer
		and C_PlayerInfo.GetContentDifficultyQuestForPlayer(data.questID)
	if difficulty and GetDifficultyColor then
		return GetDifficultyColor(difficulty)
	end
	return GetQuestDifficultyColor(data.difficultyLevel or data.level, data.isScaling, data.questID)
end

local function ColorRow(row, highlighted)
	local data = row.data
	if (not data) or data.isSpacer then
		return
	end
	-- A zone name in gold, its ready count in light yellow
	if data.isHeader then
		row.Text:SetTextColor(ns.GetColorRGB("TITLE"))
		row.Tag:SetTextColor(ns.GetColorRGB("VALUE"))
		return
	end
	local color, highlight = GetQuestColor(data)
	highlight = highlight or color
	local text = (highlighted or data.questID == state.selectedQuestID) and highlight or color
	row.Text:SetTextColor(text.r, text.g, text.b)
	-- Complete in green, any other words in the title's color
	if row.tagDone then
		row.Tag:SetTextColor(ns.GetColorRGB("ON"))
	else
		row.Tag:SetTextColor(text.r, text.g, text.b)
	end
	-- The level badge on a dark shade of the quest's color, whatever the hover
	local shade = ns.LEVEL_BADGE_SHADE
	ns.ColorLevelBadge(row.Badge, color.r * shade, color.g * shade, color.b * shade)
end

--[[
	With a chat box open, a shift-click puts the quest in it. Classic Era and TBC have no call for it by quest
	ID, so there it's Questie's "[Title (ID)]" link where Questie is loaded, as its own quest log hook puts in,
	else the game's quest link where the client has one, else the title. Returns whether it put one in
]]
local function InsertQuestLink(data)
	if ChatFrameUtil.TryInsertQuestLinkForQuestID then
		return ChatFrameUtil.TryInsertQuestLinkForQuestID(data.questID)
	end
	local GetActiveWindow = ChatFrameUtil.GetActiveWindow or ChatEdit_GetActiveWindow
	if not (IsModifiedClick("CHATLINK") and GetActiveWindow and GetActiveWindow()) then
		return false
	end
	local link
	if C_AddOns.IsAddOnLoaded(ns.QUESTIE_ADDON_NAME) then
		link = "[" .. (data.title or "") .. " (" .. data.questID .. ")]"
	elseif GetQuestLink and data.questLogIndex then
		link = GetQuestLink(data.questLogIndex)
	end
	ChatEdit_InsertLink(link or data.title or "")
	return true
end

local function Row_OnClick(self, button)
	local data = self.data
	if (not data) or data.isSpacer then
		return
	end

	if data.isHeader then
		PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON)
		ToggleHeader(data.questLogIndex)
	elseif InsertQuestLink(data) then
		return -- Shift-click with a chat box open links the quest
	elseif IsShiftKeyDown() then
		ns.ToggleTracking(data.questID) -- Otherwise it toggles tracking, as in Classic
	elseif button == "RightButton" then
		ns.OpenQuestMenu(self, GetQuestColor(self.data))
	else
		PlaySound(SOUNDKIT.IG_QUEST_LOG_OPEN)
		ns.ShowQuest(data.questID)
	end
end

-- On a zone name with a ready count, the Share Quests button sits to the count's left, leaving the count in place
local function PlaceZoneShareButton(row)
	local button = ns.zoneShareButton
	if button.row == row and button:IsShown() and row.Tag:GetText() then
		button:ClearAllPoints()
		button:SetPoint("RIGHT", row.Tag, "LEFT", -SPACE.LINE, 0)
	end
end

--[[
	A zone name shows its Share Quests button on hover (Zone-Share.lua); resting on a quest lists the party
	members who have it
]]
local function Row_OnEnter(self)
	ColorRow(self, true)
	local data = self.data
	if data and data.isHeader then
		ns.ShowZoneShareButton(self, data.title)
		PlaceZoneShareButton(self)
	elseif data and data.questID then
		ShowPartyOnQuest(self, (GetQuestColor(data)))
	end
end

local function Row_OnLeave(self)
	ColorRow(self, false)
	ns.HideZoneShareButton(self)
end

local function SetupRow(row)
	row:RegisterForClicks("LeftButtonUp", "RightButtonUp")

	row.Icon = row:CreateTexture(nil, "ARTWORK")
	row.Icon:SetSize(16, 16)
	row.Icon:SetPoint("LEFT", LAYOUT.CHECK_X, 0) -- The +/- in the tracking mark's column

	row.Text = row:CreateFontString(nil, "ARTWORK")
	row.Text:SetFontObject(ns.AreaFont("list", "GameFontNormal"))
	row.Text:SetJustifyH("LEFT")
	row.Text:SetWordWrap(false)

	-- The level badge before a quest's title, the Quest Chain's (Quest-Chain.lua): white on its shade of the quest's color
	row.Badge = ns.CreateLevelBadge(row)
	row.BadgeText = row.Badge:CreateFontString(nil, "OVERLAY")
	row.BadgeText:SetFontObject(ns.AreaFont("list", "GameFontNormal"))
	row.BadgeText:SetAllPoints()
	row.BadgeText:SetJustifyH("CENTER")
	row.BadgeText:SetShadowOffset(0, 0)
	row.BadgeText:SetTextColor(ns.GetColorRGB("TEXT"))

	row.Tag = row:CreateFontString(nil, "ARTWORK")
	row.Tag:SetFontObject(ns.AreaFont("list", "GameFontNormal"))
	row.Tag:SetPoint("RIGHT", -2, 0)
	row.Tag:SetJustifyH("RIGHT")

	-- How many party members have the quest: a group icon and the count, just left of the tag
	row.PartyCount = row:CreateFontString(nil, "ARTWORK")
	row.PartyCount:SetFontObject(ns.AreaFont("list", "GameFontHighlight"))
	row.PartyCount:SetJustifyH("RIGHT")
	row.PartyCount:SetTextColor(ns.GetColorRGB("INFO"))
	row.PartyIcon = row:CreateTexture(nil, "ARTWORK")
	row.PartyIcon:SetTexture(PARTY_TEXTURE)
	row.PartyIcon:SetVertexColor(ns.GetColorRGB("INFO"))
	row.PartyIcon:SetSize(16, 16)
	row.PartyIcon:SetPoint("RIGHT", row.PartyCount, "LEFT", -SPACE.TIGHT, 0)

	row.Check = row:CreateTexture(nil, "ARTWORK")
	row.Check:SetSize(16, 16)
	row.Check:SetPoint("LEFT", LAYOUT.CHECK_X, 0)

	local red, green, blue = ns.GetColorRGB("TITLE")
	row.Selected = row:CreateTexture(nil, "BACKGROUND")
	row.Selected:SetColorTexture(red, green, blue, SELECTED_ALPHA)
	row.Selected:SetAllPoints()

	row.Highlight = row:CreateTexture(nil, "HIGHLIGHT")
	row.Highlight:SetColorTexture(red, green, blue, HOVER_ALPHA)
	row.Highlight:SetAllPoints()

	row:SetScript("OnClick", Row_OnClick)
	row:SetScript("OnEnter", Row_OnEnter)
	row:SetScript("OnLeave", Row_OnLeave)
end

--[[
	Rows are recycled between zone headers, quests and the blank spacers above headers, so each one is
	set up from scratch for whatever it's showing now
]]
local function InitRow(row, data)
	if not row.Text then
		SetupRow(row)
	end
	row.data = data
	ns.UpdateZoneShareButton(row, data.isHeader and data.title)

	row.Text:SetWidth(0)
	row.Tag:SetText(nil)
	row.tagDone = nil
	row.Badge:Hide()
	row.PartyCount:SetText(nil)
	row.PartyIcon:Hide()
	row.Check:Hide()
	ns.HideVoiceOverButton(row)
	row:EnableMouse(not data.isSpacer)

	if data.isSpacer then
		row.Icon:Hide()
		row.Text:SetText(nil)
		row.Selected:Hide()
		return
	end

	if data.isHeader then
		row.Text:SetPoint("LEFT", LAYOUT.HEADER_TEXT_X, 0)
		row.Icon:SetTexture(data.isCollapsed and PLUS_TEXTURE or MINUS_TEXTURE)
		row.Icon:Show()
		row.Text:SetText(ns.ZoneHeaderText(data.title))
		-- How many of the zone's quests are ready to turn in out of all of them, once any is ready
		if (data.readyCount or 0) > 0 then
			row.Tag:SetText(L["ZONE_READY_COUNT"]:format(data.readyCount, data.questCount))
			-- Shorten the zone name if it would run into the count
			local room = LAYOUT.LIST_ROWS_WIDTH - LAYOUT.HEADER_TEXT_X - row.Tag:GetStringWidth() - SPACE.NEAR
			if row.Text:GetStringWidth() > room then
				row.Text:SetWidth(room)
			end
		end
		PlaceZoneShareButton(row)
		row.Selected:Hide()
		row.Highlight:SetAlpha(1)
	else
		local questID = data.questID
		local tagID, elite = ns.GetQuestTagByID(questID)
		local textX = LAYOUT.QUEST_TEXT_X + ns.ShowVoiceOverButton(row, questID)
		row.Icon:Hide()

		--[[
			With showQuestLevels on (no control in Options), the level badge comes first and the title after it. Every badge is as
			wide as the widest could be, so the titles line up
		]]
		local titleX = textX
		if ns.db.profile.showQuestLevels then
			local file, size, flags = row.Text:GetFont()
			local badgeSize = size and size - LAYOUT.QUEST_ID_FONT_SHRINK -- A size down, as the Quest Chain's
			if file then
				row.BadgeText:SetFont(file, badgeSize, flags)
			end
			row.BadgeText:SetText(ns.LevelBadgeText(data.difficultyLevel or data.level, ns.QuestSuffix(tagID, elite)))
			local textWidth = file and ns.LevelBadgeTextWidth(file, badgeSize, flags) or row.BadgeText:GetStringWidth()
			local badgeWidth = textWidth + 2 * ns.LEVEL_BADGE_PAD_X
			ns.SizeLevelBadge(row.Badge, badgeWidth, row.BadgeText:GetStringHeight() + 2 * ns.LEVEL_BADGE_PAD_Y)
			row.Badge:ClearAllPoints()
			row.Badge:SetPoint("LEFT", textX, 0)
			row.Badge:Show()
			titleX = textX + badgeWidth + ns.TwoSpacesWide(row.Text) / 2
		end
		row.Text:SetPoint("LEFT", titleX, 0)
		row.Text:SetText(data.title or "")

		-- Complete with no brackets, any other words in them
		local tag, done = GetQuestTag(data)
		row.tagDone = done
		if done then
			row.Tag:SetText(tag)
		elseif tag then
			row.Tag:SetText(PARENS_TEMPLATE:format(tag))
		end

		local used = tag and (row.Tag:GetStringWidth() + SPACE.NEAR) or 2
		local onQuest = CountPartyOnQuest(questID, data.questLogIndex)
		if onQuest > 0 then
			row.PartyCount:ClearAllPoints()
			if tag then
				row.PartyCount:SetPoint("RIGHT", row.Tag, "LEFT", -SPACE.LINE, 0)
			else
				row.PartyCount:SetPoint("RIGHT", -2, 0)
			end
			row.PartyCount:SetText(onQuest)
			row.PartyIcon:Show()
			used = used + row.PartyCount:GetStringWidth() + SPACE.TIGHT + 16 + SPACE.LINE
		end

		-- Shorten the title if it would run into the party count or the tag
		local room = LAYOUT.LIST_ROWS_WIDTH - titleX - used
		if row.Text:GetStringWidth() > room then
			row.Text:SetWidth(room)
		end
		ns.ShowTrackingMark(row.Check, ns.IsTracked(questID, data.questLogIndex))
		-- The selected row keeps its own gold under the cursor, not the hover's on top of it
		local selected = questID == state.selectedQuestID
		row.Selected:SetShown(selected)
		row.Highlight:SetAlpha(selected and 0 or 1)
	end

	ColorRow(row, row:IsMouseOver())
end

local listView = CreateScrollBoxListLinearView()
listView:SetElementExtentCalculator(function(_, data)
	if data.isSpacer then
		return LAYOUT.HEADER_GAP
	end
	return data.isHeader and LAYOUT.HEADER_ROW_HEIGHT or LAYOUT.QUEST_ROW_HEIGHT
end)
listView:SetElementInitializer("Button", InitRow)
ScrollUtil.InitScrollBoxListWithScrollBar(listBox, listBar, listView)

--------------------------------------------------------------------------------
-- Expand All
--------------------------------------------------------------------------------

--[[
	Opens or closes every zone at once, on the toolbar line between the search box and Show Map, only with
	showExpandAll on. Collapse All while any zone is open, Expand All once every zone is collapsed
]]
local expandButton = ns.CreateWindowButton(frame, L["QUEST_LOG_COLLAPSE_ALL"], nil, LAYOUT.TOOLBAR_CONTROL_HEIGHT)
expandButton:Hide()

expandButton:SetScript("OnClick", function(self)
	PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON)
	local collapse = not self.allCollapsed
	for index = 1, ns.GetNumQuestLogEntries() do
		local entry = ns.GetQuestLogEntry(index)
		if entry and entry.isHeader and entry.isCollapsed ~= collapse then
			ns.SetQuestZoneCollapsed(index, collapse)
		end
	end
	ns.RequestUpdate()
end)

-- Wide enough for the longer of its two labels, once the font is ready
local expandFitted
expandButton:HookScript("OnShow", function(self)
	if expandFitted then
		return
	end
	expandFitted = true
	local current, width = self:GetText(), 0
	for _, label in ipairs({ L["QUEST_LOG_EXPAND_ALL"], L["QUEST_LOG_COLLAPSE_ALL"] }) do
		self:SetText(label)
		width = math.max(width, self:GetTextWidth() + LAYOUT.LABEL_PADDING)
	end
	self:SetText(current)
	self:SetWidth(width)
end)

-- The search box gives up the button's room while it shows, and takes it back when it doesn't
local expandShown
local function ShowExpandButton(shown)
	if shown == expandShown then
		return
	end
	expandShown = shown
	local gap = LAYOUT.LIST_BUTTONS_GAP
	local showMap = ns.questMap and ns.questMap.toggleButton -- Quest-Map.lua
	if showMap then
		expandButton:SetPoint("RIGHT", showMap, "LEFT", -gap, 0)
		searchBox:SetPoint("RIGHT", shown and expandButton or showMap, "LEFT", -gap, 0)
	else
		expandButton:SetPoint("LEFT", searchBox, "RIGHT", gap, 0)
	end
	expandButton:SetShown(shown)
end

local function UpdateExpandButton(entries)
	local anyZone, anyOpen = false, false
	for _, entry in ipairs(entries) do
		if entry.isHeader then
			anyZone = true
			anyOpen = anyOpen or not entry.isCollapsed
		end
	end
	expandButton.allCollapsed = anyZone and not anyOpen
	expandButton:SetText(expandButton.allCollapsed and L["QUEST_LOG_EXPAND_ALL"] or L["QUEST_LOG_COLLAPSE_ALL"])
	expandButton:SetEnabled(anyZone)
	ShowExpandButton(ns.db.profile.showExpandAll and true or false)
end

--------------------------------------------------------------------------------
-- Showing the entries
--------------------------------------------------------------------------------

--[[
	Picks a quest to show when nothing (or a quest no longer in the log) is selected: the first one
	showing, or failing that the first one under a collapsed zone
]]
local function ValidateSelection(entries, quests)
	if state.selectedQuestID and ns.GetLogIndexForQuestID(state.selectedQuestID) then
		return
	end
	state.selectedQuestID = nil
	for _, entry in ipairs(entries) do
		if entry.questID and not entry.isHeader then
			state.selectedQuestID = entry.questID
			return
		end
	end
	state.selectedQuestID = quests[1] and quests[1].questID
end

local function UpdateList(entries)
	listBox:SetDataProvider(CreateDataProvider(entries), ScrollBoxConstants.RetainScrollPosition)

	--[[
		Bring a quest opened from elsewhere into view once it's in the list (its zone may still have been
		opening)
	]]
	if state.scrollToQuestID then
		local index = listBox:FindElementDataIndexByPredicate(function(data)
			return data.questID == state.scrollToQuestID
		end)
		if index then
			state.scrollToQuestID = nil
			listBox:ScrollToElementDataIndex(
				index,
				ScrollBoxConstants.AlignNearest,
				0,
				ScrollBoxConstants.NoScrollInterpolation
			)
		end
	end
end

--------------------------------------------------------------------------------
-- Refreshing
--------------------------------------------------------------------------------

-- The pane's height: the rows fill it, inside its border
function ns.SetQuestListHeight(height)
	listBox:SetHeight(height - 2 * PANE_PADDING)
end

local turnInLine = ns.CreateTurnInLine(frame)

-- Rebuilds the list and settles the selection; returns how many quests the log holds
function ns.UpdateQuestList()
	local entries, quests, total, ready = ns.BuildQuestListEntries() -- Forever-Quest-List-Entries.lua
	ValidateSelection(entries, quests)
	ns.UpdateTurnInLine(turnInLine, ready)

	noQuestsText:SetShown(total == 0)
	noMatchText:SetShown(total > 0 and #quests == 0)
	-- A client whose TOC lists no map has none (Quest-Map.lua)
	if ns.questMap then
		ns.questMap.SetLogEmpty(total == 0)
	end
	UpdateExpandButton(entries)
	UpdateList(entries)
	return total
end
