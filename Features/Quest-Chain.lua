local ADDON_NAME, ns = ...
local L = ns.L
local LAYOUT = ns.LAYOUT

--[[
	Every client: where the selected quest sits in its chain (Quest-Chain-Data.lua), in the quest details,
	and the bar over the details while a part of the chain is open in them
]]

-- Behind this quest's line, so it reads as the one you're on: gold, as faint as the Quest Arrow menu's row highlight
local CURRENT_PART_BAND_ALPHA = 0.16
local HOVER_ALPHA = CURRENT_PART_BAND_ALPHA / 2 -- A row under the mouse, as the quest list's
local CURRENT_PART_BAND_MARGIN = LAYOUT.SPACE.LINE -- Above and below the row, so the band leaves room around the badge
local ROW_GAP = LAYOUT.HEADER_GAP -- Between parts: the quest list's space above a zone

--[[
	The level badge: the part's quest log color on a dark shade of the same color. Those colors are made for
	dark backgrounds, so on its own box the level reads on the dark page and on any skin alike
]]
local BADGE_SHADE = 0.3 -- Of the quest log color, for the box
local BADGE_PAD_X = LAYOUT.SPACE.NEAR -- Clear of the round ends
local WHITE_TEXTURE = "Interface\\Buttons\\WHITE8X8"
local CIRCLE_MASK = "Interface\\CharacterFrame\\TempPortraitAlphaMask"
local BADGE_PAD_Y = LAYOUT.SPACE.TIGHT
local BADGE_BORDER = LAYOUT.SPACE.TIGHT -- Black, around the box, so it stands out on a row lit in gold

--------------------------------------------------------------------------------
-- A Part's Menu
--------------------------------------------------------------------------------

-- The part as the quest log names it, then who gives it and where they stand, or that it's turned in; nothing with neither known
local function PartMenu(row, questID)
	if row.questID ~= questID then
		return nil -- The row shows another part now
	end
	local lines = {}
	if row.turnedIn then
		lines[1] = L["QUEST_CHAIN_TURNED_IN"]
	else
		local giver, zoneName, x, y = ns.zoneInfoData.QuestGiver(questID)
		lines[1] = giver and L["ZONE_INFO_GIVER"]:format(giver)
		lines[#lines + 1] = ns.zoneInfoData.GiverPlace(zoneName, x, y)
	end
	if #lines == 0 then
		return nil
	end

	local tag, title, level = ns.QuestChainPartLabel(questID)
	if tag and ns.db.profile.showQuestLevels then
		title = format("[%s] %s", tag, title)
	end
	local rows = ns.routes.MapMenuRows()
	local color = ns.QuestChainPartColor(questID, level)
	if color then
		rows:AddLine(title, color.r, color.g, color.b)
	else
		rows:AddLine(title)
	end
	rows:MakeHeader()
	for _, line in ipairs(lines) do
		rows:AddLine(line, ns.GetColorRGB(row.turnedIn and "ON" or "TEXT"))
	end
	return rows.entries
end

-- On a rest only, as a click on the row is its own
local function OpenPartMenu(row)
	local questID = row.questID
	ns.routes.OpenMapMenu(row, questID, function()
		return PartMenu(row, questID)
	end, nil, nil, true)
end

--------------------------------------------------------------------------------
-- Badges
--------------------------------------------------------------------------------

--[[
	Every badge is as wide as the widest one could be: two of the widest digit and the widest letter, in
	the badge's font, so the names line up down the chain. Measured on a hidden FontString once per font
]]
local BADGE_SUFFIXES = { "", L["QUEST_SUFFIX_ELITE"] }
for _, kind in pairs(ns.QUEST_TAG_SUFFIXES) do
	BADGE_SUFFIXES[#BADGE_SUFFIXES + 1] = L["QUEST_SUFFIX_" .. kind]
end

local measure = UIParent:CreateFontString(nil, "ARTWORK")
measure:Hide()
local badgeWidths = {}

local function BadgeTextWidth(file, size, flags)
	local key = format("%s:%s:%s", file, size, flags or "")
	if badgeWidths[key] then
		return badgeWidths[key]
	end
	measure:SetFont(file, size, flags)
	local widest = 0
	for digit = 0, 9 do
		for _, suffix in ipairs(BADGE_SUFFIXES) do
			measure:SetText(digit .. digit .. suffix)
			widest = math.max(widest, measure:GetStringWidth())
		end
	end
	badgeWidths[key] = widest
	return widest
end

--------------------------------------------------------------------------------
-- The Section
--------------------------------------------------------------------------------

--[[
	A Quest Chain heading, counting this quest's place ("Quest Chain (3 of 5)"), over one row per part, marked in the objectives' check column: a check for
	each part turned in. Then the part's level in its quest log color on a badge, and its name in the
	Description text's color, dark gray once turned in. This quest's row sits on a faint gold band instead
	of a mark. Resting on a row opens a menu saying who gives that quest and where, and clicking it opens that
	quest in the details (ns.ShowChainQuest). Each client's details place it below the rewards
]]
function ns.CreateQuestChainSection(parent)
	local section = CreateFrame("Frame", nil, parent)
	section:SetWidth(LAYOUT.CONTENT_WIDTH)
	section.Heading = section:CreateFontString(nil, "ARTWORK")
	section.Heading:SetPoint("TOPLEFT")
	section.Heading:SetJustifyH("LEFT")
	section.rows = {}
	section:Hide()
	return section
end

--[[
	A pill: a cap at each end, the game's circle mask over a square as tall as the pill, and a middle
	between the caps' centers. All three are one solid color, so where they overlap doesn't show. It
	reaches outset past the badge on every side
]]
local function AddPill(badge, layer, outset)
	local pill = { outset = outset }
	for _, point in ipairs({ "LEFT", "RIGHT" }) do
		local cap = badge:CreateTexture(nil, layer)
		cap:SetTexture(WHITE_TEXTURE)
		cap:SetPoint(point, point == "LEFT" and -outset or outset, 0)
		local mask = badge:CreateMaskTexture()
		mask:SetTexture(CIRCLE_MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
		mask:SetAllPoints(cap)
		cap:AddMaskTexture(mask)
		pill[#pill + 1] = cap
	end
	local middle = badge:CreateTexture(nil, layer)
	middle:SetTexture(WHITE_TEXTURE)
	middle:SetPoint("TOPLEFT", pill[1], "TOP")
	middle:SetPoint("BOTTOMRIGHT", pill[2], "BOTTOM")
	pill[#pill + 1] = middle
	return pill
end

local function ColorPill(pill, red, green, blue)
	for _, piece in ipairs(pill) do
		piece:SetVertexColor(red, green, blue)
	end
end

-- The border is a larger black pill behind the badge's own
local function CreateBadge(parent)
	local badge = CreateFrame("Frame", nil, parent)
	badge.Border = AddPill(badge, "BORDER", BADGE_BORDER)
	ColorPill(badge.Border, 0, 0, 0)
	badge.Fill = AddPill(badge, "ARTWORK", 0)
	return badge
end

local function SizeBadge(badge, width, height)
	badge:SetSize(width, height)
	for _, pill in ipairs({ badge.Border, badge.Fill }) do
		local capSize = height + 2 * pill.outset
		pill[1]:SetSize(capSize, capSize)
		pill[2]:SetSize(capSize, capSize)
	end
end

local function ColorBadge(badge, red, green, blue)
	ColorPill(badge.Fill, red, green, blue)
end

-- The quest list's and Zone Info's rows wear the same badge, as wide and on the same shade (Forever-Quest-List.lua, Zone-Info.lua)
ns.ColorLevelBadge, ns.LEVEL_BADGE_SHADE = ColorBadge, BADGE_SHADE

-- A list row's badge, white on its shade of the quest's color, before row.Text
function ns.AddListRowBadge(row)
	row.Badge = CreateBadge(row)
	row.BadgeText = row.Badge:CreateFontString(nil, "OVERLAY")
	row.BadgeText:SetFontObject(ns.AreaFont("list", "GameFontNormal"))
	row.BadgeText:SetAllPoints()
	row.BadgeText:SetJustifyH("CENTER")
	row.BadgeText:SetShadowOffset(0, 0)
	row.BadgeText:SetTextColor(ns.GetColorRGB("TEXT"))
end

-- Shows a list row's badge at x, and returns where its title starts. Every badge is as wide as the widest could be, so the titles line up
function ns.ShowListRowBadge(row, x, text)
	local file, size, flags = row.Text:GetFont()
	local badgeSize = size and size - LAYOUT.QUEST_ID_FONT_SHRINK -- A size down, as the Quest Chain's
	if file then
		row.BadgeText:SetFont(file, badgeSize, flags)
	end
	row.BadgeText:SetText(text)
	local textWidth = file and BadgeTextWidth(file, badgeSize, flags) or row.BadgeText:GetStringWidth()
	local badgeWidth = textWidth + 2 * BADGE_PAD_X
	SizeBadge(row.Badge, badgeWidth, row.BadgeText:GetStringHeight() + 2 * BADGE_PAD_Y)
	row.Badge:ClearAllPoints()
	row.Badge:SetPoint("LEFT", x + BADGE_BORDER, 0)
	row.Badge:Show()
	return x + badgeWidth + 2 * BADGE_BORDER + ns.TwoSpacesWide(row.Text) / 2
end

local function Row(section, index)
	local row = section.rows[index]
	if row then
		return row
	end
	row = CreateFrame("Button", nil, section)
	row:SetWidth(LAYOUT.CONTENT_WIDTH)
	row.Band = row:CreateTexture(nil, "BACKGROUND")
	row.Band:SetPoint("TOPLEFT", 0, CURRENT_PART_BAND_MARGIN)
	row.Band:SetPoint("BOTTOMRIGHT", 0, -CURRENT_PART_BAND_MARGIN)
	local red, green, blue = ns.GetColorRGB("TITLE")
	row.Band:SetColorTexture(red, green, blue, CURRENT_PART_BAND_ALPHA)
	row.Highlight = row:CreateTexture(nil, "HIGHLIGHT")
	row.Highlight:SetAllPoints(row.Band)
	row.Highlight:SetColorTexture(red, green, blue, HOVER_ALPHA)
	-- The mark and badge have a column of their own, so a name too long for one line wraps under the name
	row.Check = row:CreateFontString(nil, "ARTWORK")
	row.Check:SetPoint("TOPLEFT", 0, -1)
	row.Check:SetJustifyH("LEFT")
	row.Badge = CreateBadge(row)
	row.BadgeText = row.Badge:CreateFontString(nil, "OVERLAY")
	row.BadgeText:SetAllPoints()
	row.BadgeText:SetJustifyH("CENTER")
	row.BadgeText:SetShadowOffset(0, 0)
	row.Text = row:CreateFontString(nil, "ARTWORK")
	row.Text:SetJustifyH("LEFT")
	row:SetScript("OnEnter", OpenPartMenu)
	row:SetScript("OnClick", function(self)
		ns.routes.CancelRest(self)
		ns.routes.CloseMapMenu()
		ns.ShowChainQuest(self.questID, section.parts)
	end)
	section.rows[index] = row
	return row
end

--[[
	source's font, color and shadow. The shadow gives the Description heading and text their weight;
	read off the FontString itself, as skins (ElvUI) set it there rather than on its font object
]]
local function CopyFont(region, source)
	local file, size, flags = source:GetFont()
	if file and size then
		region:SetFont(file, size, flags)
	end
	region:SetTextColor(source:GetTextColor())
	region:SetShadowColor(source:GetShadowColor())
	region:SetShadowOffset(source:GetShadowOffset())
end

-- A part's name: the Description text's color, or dark gray once turned in (row.turnedIn), so the parts still ahead stand out
local function ColorRow(row, textSource)
	if row.turnedIn then
		row.Text:SetTextColor(ns.GetColorRGB("MUTED"))
	else
		local red, green, blue = textSource:GetTextColor()
		row.Text:SetTextColor(red, green, blue)
	end
	row.Text:SetShadowColor(textSource:GetShadowColor())
end

--[[
	Skins (ElvUI) recolor the Description heading and text only after the details are filled, so the
	section would keep the colors it was filled in. It follows each later recoloring of its sources instead
]]
local function FollowSourceColors(section, headingSource, textSource)
	if section.headingSource then
		return
	end
	section.headingSource, section.textSource = headingSource, textSource
	local function Recolor()
		section.Heading:SetTextColor(headingSource:GetTextColor())
		section.Heading:SetShadowColor(headingSource:GetShadowColor())
		for _, row in ipairs(section.rows) do
			ColorRow(row, textSource)
		end
	end
	for _, source in ipairs({ headingSource, textSource }) do
		hooksecurefunc(source, "SetTextColor", Recolor)
		hooksecurefunc(source, "SetShadowColor", Recolor)
	end
end

--[[
	Fills the section for the quest the details show, in the fonts and colors of their Description heading
	and text. Returns whether it shows
]]
function ns.UpdateQuestChainSection(section, headingSource, textSource)
	local parts, position = ns.GetShownQuestChain()
	section.parts = parts
	if not parts then
		section:Hide()
		return false
	end

	FollowSourceColors(section, headingSource, textSource)
	CopyFont(section.Heading, headingSource)
	section.Heading:SetText(L["QUEST_CHAIN_PROGRESS"]:format(position, #parts))
	local height = section.Heading:GetStringHeight()
	local above, gap = section.Heading, LAYOUT.HEADING_SPACE_BELOW
	local spaceWidth = ns.TwoSpacesWide(textSource) / 2 -- Between the check, the badge and the name

	-- The badge's text a size down from the Description's, as the quest ID is
	local file, size, flags = textSource:GetFont()
	local badgeSize = size and size - LAYOUT.QUEST_ID_FONT_SHRINK
	local badgeWidth = (file and BadgeTextWidth(file, badgeSize, flags) or 0) + 2 * BADGE_PAD_X

	for index, partID in ipairs(parts) do
		local row = Row(section, index)
		local turnedIn = index ~= position and C_QuestLog.IsQuestFlaggedCompleted(partID)
		local tag, title, level = ns.QuestChainPartLabel(partID)
		CopyFont(row.Check, textSource)
		row.Check:SetText(ns.CheckIcon(row.Check, turnedIn))
		local checkWidth = row.Check:GetStringWidth()
		local lineHeight = row.Check:GetStringHeight()

		-- A part with no level keeps its badge's room, so its name still lines up
		local color = ns.QuestChainPartColor(partID, level)
		if file then
			row.BadgeText:SetFont(file, badgeSize, flags)
		end
		row.BadgeText:SetText(tag)
		local badgeHeight = row.BadgeText:GetStringHeight() + 2 * BADGE_PAD_Y
		SizeBadge(row.Badge, badgeWidth, badgeHeight)
		row.Badge:ClearAllPoints()
		row.Badge:SetPoint("TOPLEFT", checkWidth + spaceWidth + BADGE_BORDER, -1 - (lineHeight - badgeHeight) / 2)
		local hasBadge = tag ~= nil and color ~= nil
		if hasBadge then
			row.BadgeText:SetTextColor(color.r, color.g, color.b)
			ColorBadge(row.Badge, color.r * BADGE_SHADE, color.g * BADGE_SHADE, color.b * BADGE_SHADE)
		end
		row.Badge:SetShown(hasBadge)

		local leadWidth = checkWidth + spaceWidth + badgeWidth + 2 * BADGE_BORDER + spaceWidth
		CopyFont(row.Text, textSource)
		row.Text:ClearAllPoints()
		row.Text:SetPoint("TOPLEFT", leadWidth, -1)
		row.Text:SetWidth(LAYOUT.CONTENT_WIDTH - leadWidth)
		row.Text:SetText(title)
		row.turnedIn = turnedIn
		ColorRow(row, textSource)
		row.questID = partID
		row.Band:SetShown(index == position)
		row.Highlight:SetAlpha(index == position and 0 or 1) -- This quest's row keeps its own gold, as the quest list's selected row
		row:SetHeight(math.max(row.Text:GetStringHeight(), badgeHeight) + 2)
		row:ClearAllPoints()
		row:SetPoint("TOPLEFT", above, "BOTTOMLEFT", 0, -gap)
		row:Show()
		height = height + gap + row:GetHeight()
		above, gap = row, ROW_GAP
	end
	for index = #parts + 1, #section.rows do
		section.rows[index]:Hide()
	end

	section:SetHeight(height)
	section:Show()
	return true
end

--------------------------------------------------------------------------------
-- The Bar
--------------------------------------------------------------------------------

local ARROW_TEXTURE = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Menu-Arrow" -- The menu's chevron
local SEPARATOR_ALPHA = 0.35 -- As a menu's separator
local MENU_CLOSE_DELAY = 0.4 -- Seconds the dropdown's menu stays once the cursor leaves it and the dropdown
local MENU_MAX_HEIGHT = 512 -- A longer chain goes in columns, as the zone picker's flyout

-- The dropdown's menu, on the Quest Arrow menu's plate: made on first use, as Routes loads after this file
local menu, menuOver = nil, 0

local function ChainMenu(dropdown)
	if menu then
		return menu
	end
	menu = ns.routes.arrowMenuPanels.NewPanel("PrettyWideQuestLogChainMenu", nil, "FULLSCREEN_DIALOG")
	menu.maxHeight = MENU_MAX_HEIGHT
	menu.OnAction = function()
		menu:Hide()
	end
	menu:SetScript("OnUpdate", function(self)
		if not dropdown:IsVisible() then
			self:Hide()
		elseif ns.routes.IsCursorOver(self) or ns.routes.IsCursorOver(dropdown) then
			menuOver = GetTime()
		elseif GetTime() - menuOver > MENU_CLOSE_DELAY then
			self:Hide()
		end
	end)
	return menu
end

-- "Hidden Enemies (1 of 5)": a chain's quests can all have the same name
local function NumberedTitle(questID, index, count)
	local _, title = ns.QuestChainPartLabel(questID)
	return L["QUEST_CHAIN_PART"]:format(title, index, count)
end

-- Every quest in the chain, a check on the one the details show
local function OpenChainMenu(dropdown)
	local parts, position = ns.GetShownQuestChain()
	if not parts then
		return
	end
	local entries = {}
	for index, partID in ipairs(parts) do
		entries[#entries + 1] = {
			kind = "choice",
			left = NumberedTitle(partID, index, #parts),
			leftColor = index == position and "VALUE" or "BODY",
			checked = index == position,
			action = function()
				ns.ShowChainQuest(partID, parts)
			end,
		}
	end
	local panel = ChainMenu(dropdown)
	local panels = ns.routes.arrowMenuPanels
	panel.shownKey = nil
	panels.Fill(panel, entries, panels.EntriesKey(entries))
	panel:ClearAllPoints()
	panel:SetPoint("TOPRIGHT", dropdown, "BOTTOMRIGHT", 0, -LAYOUT.SPACE.TIGHT)
	menuOver = GetTime()
	panel:Show()
end

--[[
	Over the details while a part of a chain is open in them: Back at the left, which returns to the quest
	selected in the list, a dropdown of the chain's quests at the right, named for the one shown, and a
	line under the two. bar.Update() shows it, or hides it with no part open, and returns whether it shows.
	The caller places it; it's as tall as its buttons, the space under them and the line
]]
function ns.CreateQuestChainBar(parent)
	local bar = CreateFrame("Frame", nil, parent)
	bar:SetSize(LAYOUT.CONTENT_WIDTH, LAYOUT.TOOLBAR_CONTROL_HEIGHT + LAYOUT.SPACE.NEAR + 1)
	bar:Hide()

	local back = ns.CreateWindowButton(bar, BACK, nil, LAYOUT.TOOLBAR_CONTROL_HEIGHT)
	back:SetPoint("TOPLEFT")
	back:SetScript("OnClick", function()
		ns.ShowChainQuest(nil)
	end)

	local dropdown = ns.CreateWindowButton(bar, " ", nil, LAYOUT.TOOLBAR_CONTROL_HEIGHT)
	dropdown:SetPoint("TOPRIGHT")
	local label = dropdown:GetFontString()
	label:ClearAllPoints()
	label:SetPoint("LEFT", LAYOUT.SPACE.NEAR, 0)
	label:SetJustifyH("LEFT")
	label:SetWordWrap(false)

	--[[
		The chevron right after the name, as the zone picker's (Quest-Map.lua). In a frame of its own: ElvUI's
		button handler clears every texture on the button itself (Quest-Log-Skins.lua)
	]]
	local arrow = CreateFrame("Frame", nil, dropdown)
	arrow:SetPoint("LEFT", label, "RIGHT", LAYOUT.SPACE.LINE, 0)
	local chevron = arrow:CreateTexture(nil, "OVERLAY")
	chevron:SetAllPoints()
	chevron:SetTexture(ARROW_TEXTURE)
	chevron:SetRotation(-math.pi / 2) -- The art points right; a dropdown's points down

	-- The dropdown as wide as the name and its chevron, the name cut short only where it would reach Back
	local function FitDropdown()
		local _, size = label:GetFont()
		size = size or 12
		arrow:SetSize(size, size)
		label:SetWidth(0)
		local around = 2 * LAYOUT.SPACE.NEAR + LAYOUT.SPACE.LINE + size
		local room = LAYOUT.CONTENT_WIDTH - back:GetWidth() - LAYOUT.SPACE.NEAR - around
		local width = label:GetStringWidth()
		if width > room then
			width = room
			label:SetWidth(room)
		end
		dropdown:SetWidth(width + around)
	end

	-- A rest opens the menu too, as every menu off a button opens; a Left-Click stays the button's own, toggling it
	dropdown:SetScript("OnClick", function(self)
		ns.routes.CancelRest(self)
		if menu and menu:IsShown() then
			menu:Hide()
		else
			OpenChainMenu(self)
		end
	end)
	dropdown:HookScript("OnEnter", function(self)
		if not (menu and menu:IsShown()) then
			ns.routes.OpenOnRest(self, function()
				OpenChainMenu(self)
			end, nil, false)
		end
	end)
	dropdown:HookScript("OnLeave", function(self)
		ns.routes.CancelRest(self)
	end)

	local line = bar:CreateTexture(nil, "ARTWORK")
	line:SetHeight(1)
	line:SetPoint("BOTTOMLEFT")
	line:SetPoint("BOTTOMRIGHT")
	local red, green, blue = ns.GetColorRGB("SEPARATOR")
	line:SetColorTexture(red, green, blue, SEPARATOR_ALPHA)

	function bar.Update()
		local questID = ns.questLog.chainQuestID
		local shown = questID ~= nil
		if shown then
			local parts, position = ns.GetShownQuestChain()
			local _, title = ns.QuestChainPartLabel(questID)
			dropdown:SetText(parts and NumberedTitle(questID, position, #parts) or title)
			-- Measured each time, once the fonts are ready and whatever they're set to
			back:SetWidth(back:GetTextWidth() + LAYOUT.LABEL_PADDING)
			FitDropdown()
		end
		bar:SetShown(shown)
		return shown
	end
	return bar
end
