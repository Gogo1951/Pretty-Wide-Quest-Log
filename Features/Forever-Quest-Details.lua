local _, ns = ...
local L = ns.L

--[[
	Every client: the window's quest details (right pane), drawn on frames of its own from the quest
	log's data (ns.GetSelectedQuestDetails). Nothing here calls or borrows Blizzard's QuestInfo, which the
	quest giver window and Blizzard's own quest details use
]]

local LAYOUT = ns.LAYOUT
local SPACE = LAYOUT.SPACE
local PANE_PADDING = LAYOUT.PANE_PADDING
local WIDTH = LAYOUT.CONTENT_WIDTH
local frame = ns.questLogFrame

local CoinText = ns.GetCoinTextureString

--------------------------------------------------------------------------------
-- The Pane
--------------------------------------------------------------------------------

--[[
	On the window's right inset pane (Forever-Quest-Log.lua), inside its border, leaving room at its right
	for the scroll bar. DETAIL_X and DETAIL_TOP are its left and top in the window. The pane's own dark
	fill, the quest list's too, is the page: no parchment, and no Quest Text Contrast background over it,
	as the palette's light text already reads on it
]]
local DETAIL_X, DETAIL_TOP = LAYOUT.DETAIL_LEFT + PANE_PADDING, LAYOUT.PANE_TOP + PANE_PADDING
local DETAIL_WIDTH = LAYOUT.DETAIL_WIDTH - 2 * PANE_PADDING - LAYOUT.SCROLL_BAR_ROOM
local detail = CreateFrame("Frame", nil, frame.detailsPane)
detail:SetPoint("TOPLEFT", PANE_PADDING, -PANE_PADDING)
detail:SetWidth(DETAIL_WIDTH)

--[[
	The scroll bar sits at the pane's right. It's the quest list's slim bar, set up here rather than taken
	from ScrollFrameTemplate, whose bar is a different style on each client (wider, with round buttons, on
	Mists)
]]
local detailScroll = CreateFrame("ScrollFrame", nil, detail)
detailScroll:SetAllPoints()

--[[
	The quest chain's bar (Quest-Chain.lua), shown while a quest opened from the chain is in the details: its
	buttons level with the quest list's first zone header, and the details scrolling SPACE.NEAR under its line
]]
local CHAIN_BAR_TOP = LAYOUT.FIRST_LINE_MIDDLE - LAYOUT.TOOLBAR_CONTROL_HEIGHT / 2 - DETAIL_TOP
local chainBar = ns.CreateQuestChainBar(detail)
chainBar:SetPoint("TOPLEFT", LAYOUT.CONTENT_LEFT - DETAIL_X, -CHAIN_BAR_TOP)

local function PlaceUnderChainBar()
	local top = chainBar.Update() and CHAIN_BAR_TOP + chainBar:GetHeight() + SPACE.NEAR or 0
	detailScroll:ClearAllPoints()
	detailScroll:SetPoint("TOPLEFT", 0, -top)
	detailScroll:SetPoint("BOTTOMRIGHT")
end

local detailBar = CreateFrame("EventFrame", nil, detailScroll, "MinimalScrollBar")
detailBar:SetPoint("TOPLEFT", detailScroll, "TOPRIGHT", LAYOUT.SCROLL_BAR_GAP, -SPACE.LINE)
detailBar:SetPoint("BOTTOMLEFT", detailScroll, "BOTTOMRIGHT", LAYOUT.SCROLL_BAR_GAP, SPACE.LINE)
ScrollUtil.InitScrollFrameWithScrollBar(detailScroll, detailBar)
frame.detailsPane.scrollBar = detailBar -- For the window's look (Quest-Log-Skins.lua)

local detailChild = CreateFrame("Frame", nil, detailScroll)
detailChild:SetSize(DETAIL_WIDTH, 300)
detailScroll:SetScrollChild(detailChild)

--------------------------------------------------------------------------------
-- Text
--------------------------------------------------------------------------------

--[[
	The details' text, in the fonts Blizzard's quest details use: the title in QuestTitleFont, the section
	headings in the smaller section heading font (ns.StyleQuestText), the rest in QuestFont, all a text
	column wide with the quest text's line spacing. Each is the details' copy of the font (Fonts.lua)
]]
local function Text(fontObject, sectionHeading)
	local text = detailChild:CreateFontString(nil, "ARTWORK")
	text:SetFontObject(ns.AreaFont("details", fontObject))
	text:SetJustifyH("LEFT")
	text:SetWidth(WIDTH)
	ns.StyleQuestText(text, sectionHeading, "details")
	text:Hide()
	return text
end

local titleText = Text("QuestTitleFont")
local dailyResetText = Text("QuestFont") -- TBC: when dailies reset, under a daily quest's title (ns.MARKS_DAILY_QUESTS)
local objectivesText = Text("QuestFont")
local timerText = Text("QuestFont")
local timerNumber -- Made with the gold and experience numbers, below
local timerExpires -- When the shown quest's timer runs out (GetTime), while the pane shows one
local sinceTimer = 0
--[[
	The timer counts down between repaints, which only events bring, as Blizzard's QuestInfo timer did. It runs
	only while the shown quest has a timer (ns.DisplayQuestDetails)
]]
local function CountDown(_, elapsed)
	sinceTimer = sinceTimer + elapsed
	if sinceTimer < 1 or not timerExpires then
		return
	end
	sinceTimer = 0
	if timerText:IsShown() then
		timerNumber:SetText(SecondsToTime(math.max(0, timerExpires - GetTime())))
	end
end
local groupSizeText = Text("QuestFont")
local requiredMoneyText = Text("QuestFont")
local waypointText = Text("QuestFont")
local descriptionHeading = Text("QuestTitleFont", true)
descriptionHeading:SetText(QUEST_DESCRIPTION)
local descriptionText = Text("QuestFont")
local rewardsHeading = Text("QuestTitleFont", true)
rewardsHeading:SetText(QUEST_REWARDS)
local choiceText = Text("QuestFont")
local spellText = Text("QuestFont")
spellText:SetText(REWARD_SPELL)
local receiveText = Text("QuestFont")
local experienceText = Text("QuestFont")
experienceText:SetText(EXPERIENCE_COLON)
local honorText = Text("QuestFont")
honorText:SetText(L["REWARD_HONOR"])
local possibleText = Text("QuestFont") -- Over the items a chain's quest outside the log may reward (Quest-Chain-Data.lua)
possibleText:SetText(L["REWARD_POSSIBLE"])

--[[
	Gold, experience, honor and the time left, right-aligned on the right edge of the text column like the
	objective counts
]]
local function Number()
	local number = detailChild:CreateFontString(nil, "ARTWORK")
	number:SetFontObject(ns.AreaFont("details", "QuestFont"))
	number:SetJustifyH("RIGHT")
	number:Hide()
	return number
end
local moneyNumber = Number()
local experienceNumber = Number()
local honorNumber = Number()
timerNumber = Number()

local objectiveLines = {}
local function ObjectiveLine(index)
	local line = objectiveLines[index]
	if not line then
		line = Text("QuestFont")
		objectiveLines[index] = line
	end
	return line
end

--[[
	A party member's progress on an objective, on a line of its own under it: the name in its class color,
	SPACE.NEAR in from where the objective's own text starts, and the count right-aligned under the
	objective's count. Each is a row frame holding both, so the next piece goes under it at the column's edge
]]
local memberRows = {}
local function MemberRow(index)
	local row = memberRows[index]
	if not row then
		row = CreateFrame("Frame", nil, detailChild)
		row:SetWidth(WIDTH)
		row.Name = row:CreateFontString(nil, "ARTWORK")
		row.Name:SetJustifyH("LEFT")
		row.Name:SetWordWrap(false)
		row.Count = row:CreateFontString(nil, "ARTWORK")
		row.Count:SetJustifyH("RIGHT")
		row:Hide()
		memberRows[index] = row
	end
	return row
end

-- How far an objective's text starts in from its line's edge: its check and the space after it
local checkMeasure = detailChild:CreateFontString(nil, "ARTWORK")
checkMeasure:Hide()
local function ObjectiveTextInset(fontSource)
	checkMeasure:SetFontObject(fontSource:GetFontObject())
	checkMeasure:SetText(ns.CheckIcon(checkMeasure, false) .. " 0")
	local withCheck = checkMeasure:GetStringWidth()
	checkMeasure:SetText("0")
	return withCheck - checkMeasure:GetStringWidth()
end

--[[
	Questie's shares of a party member's quest log come in over the addon channel without a game event, so
	the window is redrawn as each arrives (once a frame at most, ns.RequestUpdate)
]]
local sharesHooked
local function FollowQuestieShares()
	if sharesHooked then
		return
	end
	local QuestieComms = ns.ImportQuestieModule("QuestieComms")
	if not QuestieComms then
		return
	end
	sharesHooked = true
	local function Redraw()
		ns.RequestUpdate()
	end
	for _, method in ipairs({ "InsertQuestDataPacket", "InsertQuestDataPacketV2" }) do
		if type(QuestieComms[method]) == "function" then
			hooksecurefunc(QuestieComms, method, Redraw)
		end
	end
end

--[[
	The palette's colors on the dark page: gold for the title and headings, white for the text, light
	yellow for the numbers (an objective's count, the experience), green for a finished objective's count,
	the info blue for a timed quest's time left, and dark gray for the quest ID
]]
local TITLE_COLOR = { ns.GetColorRGB("TITLE") }
local TEXT_COLOR = { ns.GetColorRGB("BODY") }
local VALUE_COLOR = { ns.GetColorRGB("VALUE") }
local FINISHED_COUNT_COLOR = { ns.GetColorRGB("ON") }
local TIMER_COLOR = { ns.GetColorRGB("INFO") }
local QUEST_ID_COLOR = { ns.GetColorRGB("MUTED") }

local function SetColor(region, color)
	region:SetTextColor(color[1], color[2], color[3])
end

--------------------------------------------------------------------------------
-- Reward Buttons
--------------------------------------------------------------------------------

-- Made as they're first needed (Forever-Quest-Details-Rewards.lua)
local rewardButtons = ns.CreateRewardButtons(detailChild)

--------------------------------------------------------------------------------
-- Quest Chain and Quest ID
--------------------------------------------------------------------------------

-- The quest chain (Quest-Chain.lua), shown between the rewards and the quest ID when there is one
local chainSection = ns.CreateQuestChainSection(detailChild)

--[[
	The quest ID, right-aligned under whatever comes last, in dark gray. ns.StyleQuestID takes its font
	and color from a source FontString: this hidden one, in the description's font and QUEST_ID_COLOR
]]
local questIDSource = detailChild:CreateFontString(nil, "ARTWORK")
questIDSource:Hide()
local questIDRow = CreateFrame("Frame", nil, detailChild)
questIDRow:SetSize(WIDTH, 16)
questIDRow.Text = questIDRow:CreateFontString(nil, "ARTWORK")
questIDRow.Text:SetFontObject(ns.AreaFont("details", "QuestFontNormalSmall"))
questIDRow.Text:SetPoint("RIGHT")
questIDRow.Text:SetJustifyH("RIGHT")
ns.LinkQuestIDToWowhead(questIDRow, questIDRow.Text, function()
	return ns.ShownQuestID()
end)

--------------------------------------------------------------------------------
-- Layout
--------------------------------------------------------------------------------

--[[
	The pieces go down the column one under another, each so far under the last. height adds up as they
	go, so the scroll child ends a margin under the last piece. The first piece's first line is centered on
	the quest list's first zone header (LAYOUT.FIRST_LINE_MIDDLE): its top half a line of its font above
]]
local placed, last, height = {}, nil, 0

local function FirstLineHeight(region)
	if region.GetFont then
		local _, size = region:GetFont()
		if size then
			return size
		end
	end
	return region:GetHeight()
end

local function Place(region, gap)
	region:ClearAllPoints()
	if last then
		region:SetPoint("TOPLEFT", last, "BOTTOMLEFT", 0, -gap)
		height = height + gap
	else
		local top = LAYOUT.FIRST_LINE_MIDDLE - FirstLineHeight(region) / 2 - DETAIL_TOP
		region:SetPoint("TOPLEFT", LAYOUT.CONTENT_LEFT - DETAIL_X, -top)
		height = top
	end
	region:Show()
	height = height + region:GetHeight()
	placed[#placed + 1] = region
	last = region
end

local function PlaceText(region, text, gap)
	if not text or text == "" then
		return false
	end
	region:SetText(text)
	Place(region, gap)
	return true
end

local function HideEverything()
	for _, region in ipairs(placed) do
		region:Hide()
	end
	wipe(placed)
	moneyNumber:Hide()
	experienceNumber:Hide()
	honorNumber:Hide()
	timerNumber:Hide()
	for _, row in ipairs(memberRows) do
		row:Hide()
	end
	ns.ClearObjectiveCounts()
	last, height = nil, 0
end

--[[
	Reward buttons two to a row, Blizzard's 1px apart side by side, and rows a step apart. The first row
	sits REWARD_BUTTONS_SPACE under the line that introduces it. Returns the next free button
]]
local function PlaceRewardButtons(rewards, nextButton)
	for index, reward in ipairs(rewards) do
		local button = rewardButtons.Fill(nextButton, reward)
		nextButton = nextButton + 1
		if index % 2 == 1 then
			Place(button, index == 1 and LAYOUT.REWARD_BUTTONS_SPACE or SPACE.TIGHT)
		else
			button:ClearAllPoints()
			button:SetPoint("TOPLEFT", last, "TOPRIGHT", 1, 0)
			button:Show()
			placed[#placed + 1] = button
		end
	end
	return nextButton
end

--[[
	The Rewards section: what to choose from, spells taught, then what's given whatever is chosen (gold on
	the "You will receive:" line, experience under it, honor on TBC under that, then the items and currencies),
	then the items a chain's quest outside the log may reward. Each later part a step under the one before,
	and a blank line's worth between gold and the line under it, and over the possible rewards
]]
local function PlaceRewards(details)
	local choices, rewards, spells = details.choices, details.rewards, details.spells
	local money, experience, honor = details.money or 0, details.experience or 0, details.honor or 0
	local possible = details.possibleRewards or {}
	local hasGiven = #rewards > 0 or money > 0 or experience > 0 or honor > 0
	if #choices == 0 and #spells == 0 and #possible == 0 and not hasGiven then
		return
	end

	Place(rewardsHeading, LAYOUT.HEADING_SPACE_ABOVE)
	local gap = LAYOUT.HEADING_SPACE_BELOW
	local nextButton = 1

	if #choices > 0 then
		PlaceText(choiceText, #choices == 1 and REWARD_ITEMS_ONLY or REWARD_CHOICES, gap)
		local firstChoice = nextButton
		nextButton = PlaceRewardButtons(choices, nextButton)
		rewardButtons.MarkBest(firstChoice, choices)
		gap = LAYOUT.REWARD_BUTTONS_SPACE
	end

	if #spells > 0 then
		Place(spellText, gap)
		nextButton = PlaceRewardButtons(spells, nextButton)
		gap = LAYOUT.REWARD_BUTTONS_SPACE
	end

	if hasGiven then
		local also = #choices > 0 or #spells > 0
		PlaceText(receiveText, also and REWARD_ITEMS or REWARD_ITEMS_ONLY, gap)
		if money > 0 and CoinText then
			moneyNumber:SetText(CoinText(money))
			moneyNumber:SetPoint("TOPRIGHT", receiveText, "TOPLEFT", WIDTH, 0)
			moneyNumber:Show()
		end
		if experience > 0 then
			Place(experienceText, money > 0 and LAYOUT.MONEY_EXPERIENCE_SPACE or SPACE.LINE)
			experienceNumber:SetText(ns.FormatNumber(experience))
			experienceNumber:SetPoint("TOPRIGHT", experienceText, "TOPLEFT", WIDTH, 0)
			experienceNumber:Show()
		end
		if honor > 0 then
			local after = experience > 0 and SPACE.LINE or (money > 0 and LAYOUT.MONEY_EXPERIENCE_SPACE or SPACE.LINE)
			Place(honorText, after)
			honorNumber:SetText(ns.FormatNumber(honor))
			honorNumber:SetPoint("TOPRIGHT", honorText, "TOPLEFT", WIDTH, 0)
			honorNumber:Show()
		end
		nextButton = PlaceRewardButtons(rewards, nextButton)
		gap = SPACE.GROUP
	end

	if #possible > 0 then
		Place(possibleText, gap)
		nextButton = PlaceRewardButtons(possible, nextButton)
	end

	rewardButtons.HideFrom(nextButton)
end

--[[
	Under an objective, a row for each party member whose Questie has shared their progress on it (the party
	members routes.MemberProgress gives, Routes-Party.lua), their count light yellow, green once they're
	done. Returns the next free row
]]
local function PlaceMemberRows(members, objectiveIndex, nextRow)
	if #members == 0 then
		return nextRow
	end
	local textInset = ObjectiveTextInset(descriptionText) + SPACE.NEAR
	for _, member in ipairs(members) do
		local objective = member.objectives[objectiveIndex]
		local have = type(objective) == "table" and objective.fulfilled
		local need = type(objective) == "table" and objective.required
		if type(have) == "number" and type(need) == "number" then
			local row = MemberRow(nextRow)
			nextRow = nextRow + 1
			row.Name:SetFontObject(descriptionText:GetFontObject())
			row.Count:SetFontObject(descriptionText:GetFontObject())
			row.Name:SetText(member.shortName)
			row.Name:SetTextColor(ns.routes.ClassColor(member.name))
			row.Count:SetText(("%d / %d"):format(have, need))
			SetColor(row.Count, (objective.finished or have >= need) and FINISHED_COUNT_COLOR or VALUE_COLOR)
			row.Name:ClearAllPoints()
			row.Name:SetPoint("TOPLEFT", textInset, 0)
			row.Count:ClearAllPoints()
			row.Count:SetPoint("TOPRIGHT", row, "TOPLEFT", WIDTH, 0)
			row:SetHeight(row.Name:GetStringHeight())
			Place(row, SPACE.LINE)
		end
	end
	return nextRow
end

--[[
	Objective lines: check, name and a right-aligned count, after WoW Forever's next waypoint when there is
	one. The count is light yellow, green once the objective is finished. Party members' progress goes under
	each (PlaceMemberRows); solo, or with nobody sharing the quest over Questie, there's none
]]
local function PlaceObjectives(details)
	FollowQuestieShares()
	local members = ns.routes and ns.routes.MemberProgress and ns.routes.MemberProgress(ns.ShownQuestID()) or {}
	local nextRow = 1
	local gap = SPACE.GROUP
	if details.waypoint then
		SetColor(waypointText, TEXT_COLOR)
		local waypointFormat = WAYPOINT_OBJECTIVE_FORMAT_OPTIONAL
		PlaceText(waypointText, waypointFormat and waypointFormat:format(details.waypoint) or details.waypoint, gap)
		gap = SPACE.LINE
	end
	for index, objective in ipairs(details.objectives) do
		local line = ObjectiveLine(index)
		SetColor(line, TEXT_COLOR)
		local countColor = objective.finished and FINISHED_COUNT_COLOR or VALUE_COLOR
		ns.StyleObjective(line, objective.text, objective.finished, WIDTH, descriptionText, countColor)
		Place(line, gap)
		gap = SPACE.LINE
		nextRow = PlaceMemberRows(members, index, nextRow)
	end
end

local TITLE_COLOR_REGIONS = { titleText, descriptionHeading, rewardsHeading }
local TEXT_COLOR_REGIONS = {
	dailyResetText,
	objectivesText,
	groupSizeText,
	requiredMoneyText,
	descriptionText,
	choiceText,
	spellText,
	receiveText,
	experienceText,
	honorText,
	possibleText,
	moneyNumber, -- The coins are icons in their own colors; only the amounts take the text color
}

function ns.DisplayQuestDetails(resetScroll)
	local questID = ns.ShownQuestID()
	PlaceUnderChainBar()
	detailScroll:SetShown(questID ~= nil)
	HideEverything()
	if not questID then
		return
	end

	-- The quest log calls read Blizzard's selection, so a chain's quest outside the log has its own source
	local details
	if ns.GetLogIndexForQuestID(questID) then
		ns.SelectQuest(questID)
		details = ns.GetSelectedQuestDetails(questID)
	else
		details = ns.GetChainQuestDetails(questID)
	end

	for _, region in ipairs(TITLE_COLOR_REGIONS) do
		SetColor(region, TITLE_COLOR)
	end
	for _, region in ipairs(TEXT_COLOR_REGIONS) do
		SetColor(region, TEXT_COLOR)
	end
	SetColor(experienceNumber, VALUE_COLOR)
	SetColor(honorNumber, VALUE_COLOR)

	--[[
		Just the quest's name: Blizzard decorates it with the quest type's icon, and that and the level are
		already in the list
	]]
	local title = details.title or ""
	if details.failed then
		-- Classic Era has no such string; its own quest log joins the two the same way
		title = QUEST_TITLE_FORMAT_FAILED and QUEST_TITLE_FORMAT_FAILED:format(title)
			or title .. " - (" .. FAILED .. ")"
	end
	PlaceText(titleText, title, 0)
	local objectivesGap = LAYOUT.TITLE_SPACE_BELOW
	if details.dailyReset then
		PlaceText(dailyResetText, L["DAILY_RESET"]:format(SecondsToTime(details.dailyReset)), objectivesGap)
		objectivesGap = LAYOUT.DAILY_RESET_SPACE_BELOW
	end
	PlaceText(objectivesText, details.objectivesText, objectivesGap)
	timerExpires = details.timeLeft and (GetTime() + details.timeLeft) or nil
	detailChild:SetScript("OnUpdate", timerExpires and CountDown or nil)
	--[[
		The timer in blue on a line of its own, a blank line above and below it, the time left right-aligned
		like the objective counts
	]]
	local gap = SPACE.NEAR
	if details.timeLeft then
		SetColor(timerText, TIMER_COLOR)
		SetColor(timerNumber, TIMER_COLOR)
		PlaceText(timerText, TIME_REMAINING, SPACE.GROUP)
		timerNumber:SetText(SecondsToTime(details.timeLeft))
		timerNumber:SetPoint("TOPRIGHT", timerText, "TOPLEFT", WIDTH, 0)
		timerNumber:Show()
		gap = SPACE.GROUP
	end
	if details.groupSize > 0 then
		PlaceText(groupSizeText, QUEST_SUGGESTED_GROUP_NUM:format(details.groupSize), gap)
		gap = SPACE.NEAR
	end
	if details.requiredMoney > 0 and CoinText then
		PlaceText(requiredMoneyText, REQUIRED_MONEY .. " " .. CoinText(details.requiredMoney), gap)
	end
	PlaceObjectives(details)

	if details.description and details.description ~= "" then
		Place(descriptionHeading, LAYOUT.HEADING_SPACE_ABOVE)
		PlaceText(descriptionText, details.description, LAYOUT.HEADING_SPACE_BELOW)
	end

	PlaceRewards(details)

	if ns.UpdateQuestChainSection(chainSection, descriptionHeading, descriptionText) then
		Place(chainSection, LAYOUT.HEADING_SPACE_ABOVE)
	else
		chainSection:Hide()
	end

	questIDSource:SetFontObject(descriptionText:GetFontObject())
	SetColor(questIDSource, QUEST_ID_COLOR)
	ns.StyleQuestID(questIDRow.Text, questID, questIDSource)
	questIDRow.Text:ClearAllPoints()
	questIDRow.Text:SetPoint("RIGHT")
	Place(questIDRow, LAYOUT.QUEST_ID_GAP)

	detailChild:SetHeight(height + LAYOUT.PAGE_TOP)
	detailScroll:UpdateScrollChildRect()
	if resetScroll then
		detailScroll:SetVerticalScroll(0)
	end
end

function ns.SetQuestDetailsHeight(paneHeight)
	detail:SetHeight(paneHeight - 2 * PANE_PADDING)
end
