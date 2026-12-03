local _, ns = ...

ns.AddWideQuestLogPart(function()
	local L = ns.L

	-- Classic Era and TBC: the quest details (right pane) of Blizzard's widened quest log.

	local LAYOUT = ns.LAYOUT

	--------------------------------------------------------------------------------
	-- Quest details (right pane)
	--------------------------------------------------------------------------------

	QuestLogDetailScrollFrame:ClearAllPoints()
	QuestLogDetailScrollFrame:SetPoint(
		"TOPLEFT",
		QuestLogListScrollFrame,
		"TOPRIGHT",
		LAYOUT.DETAIL_LEFT - (LAYOUT.LIST_LEFT + LAYOUT.LIST_WIDTH),
		0
	)
	QuestLogDetailScrollFrame:SetWidth(LAYOUT.PARCHMENT_RIGHT - LAYOUT.DETAIL_LEFT)
	QuestLogDetailScrollChildFrame:SetWidth(LAYOUT.PARCHMENT_RIGHT - LAYOUT.DETAIL_LEFT)

	-- Only the title is anchored to the pane; everything else hangs off it
	QuestLogQuestTitle:SetPoint(
		"TOPLEFT",
		QuestLogDetailScrollChildFrame,
		"TOPLEFT",
		LAYOUT.CONTENT_LEFT - LAYOUT.DETAIL_LEFT,
		-(LAYOUT.CONTENT_TOP - LAYOUT.PANE_TOP)
	)
	QuestLogObjectivesText:SetPoint("TOPLEFT", QuestLogQuestTitle, "BOTTOMLEFT", 0, -LAYOUT.TITLE_SPACE_BELOW)
	QuestLogQuestDescription:SetPoint("TOPLEFT", QuestLogDescriptionTitle, "BOTTOMLEFT", 0, -LAYOUT.HEADING_SPACE_BELOW)
	QuestLogRewardTitleText:SetPoint("TOPLEFT", QuestLogQuestDescription, "BOTTOMLEFT", 0, -LAYOUT.HEADING_SPACE_ABOVE)

	-- The quest log has these to itself, so styling once is enough (objective lines: ns.StyleObjective)
	for _, name in ipairs({
		"QuestLogQuestTitle",
		"QuestLogObjectivesText",
		"QuestLogTimerText",
		"QuestLogQuestDescription",
		"QuestLogItemChooseText",
		"QuestLogItemReceiveText",
		"QuestLogSpellLearnText",
	}) do
		if _G[name] then
			ns.StyleQuestText(_G[name], false, "details")
		end
	end
	ns.StyleQuestText(QuestLogDescriptionTitle, true, "details")
	ns.StyleQuestText(QuestLogRewardTitleText, true, "details")
	-- The one-line pieces keep Blizzard's spacing and take the details' font (Fonts.lua)
	for _, name in ipairs({ "QuestLogRequiredMoneyText", "QuestLogSuggestedGroupNum" }) do
		if _G[name] then
			ns.SetAreaFont(_G[name], "details")
		end
	end

	-- Blizzard hangs the Description heading under whatever comes last above it each time; keep its anchor, change the gap
	local function SpaceAboveDescription()
		if QuestLogDescriptionTitle:GetNumPoints() > 0 then
			local point, relativeTo, relativePoint, x = QuestLogDescriptionTitle:GetPoint(1)
			QuestLogDescriptionTitle:SetPoint(point, relativeTo, relativePoint, x, -LAYOUT.HEADING_SPACE_ABOVE)
		end
	end
	for _, name in ipairs({
		"QuestLogQuestTitle",
		"QuestLogObjectivesText",
		"QuestLogTimerText",
		"QuestLogDescriptionTitle",
		"QuestLogQuestDescription",
		"QuestLogRewardTitleText",
		"QuestLogItemChooseText",
	}) do
		if _G[name] then
			_G[name]:SetWidth(LAYOUT.CONTENT_WIDTH)
		end
	end
	local objective = 1
	while _G["QuestLogObjective" .. objective] do
		_G["QuestLogObjective" .. objective]:SetWidth(LAYOUT.CONTENT_WIDTH)
		objective = objective + 1
	end

	local function AlignMoney()
		QuestLogMoneyFrame:ClearAllPoints()
		QuestLogMoneyFrame:SetPoint(
			"RIGHT",
			QuestLogItemReceiveText,
			"LEFT",
			LAYOUT.CONTENT_WIDTH + LAYOUT.MONEY_RIGHT_PADDING - ns.TwoSpacesWide(QuestLogQuestDescription),
			0
		)
	end

	local function StyleObjectives()
		ns.ClearObjectiveCounts()
		for index = 1, GetNumQuestLeaderBoards() do
			local line = _G["QuestLogObjective" .. index]
			if not line then
				break
			end
			local text, objectiveType, finished = GetQuestLogLeaderBoard(index)
			if line:IsShown() then
				ns.StyleObjective(
					line,
					(text and text ~= "") and text or objectiveType,
					finished,
					LAYOUT.CONTENT_WIDTH,
					QuestLogQuestDescription
				)
			end
		end
	end

	-- The quest chain (Quest-Chain.lua), below the rewards; PlaceQuestID positions it
	local chainSection = ns.CreateQuestChainSection(QuestLogDetailScrollChildFrame)

	-- Blizzard hangs a spacer below the last thing in the pane, so the chain and ID go inside it, made tall enough
	local questIDText = QuestLogDetailScrollChildFrame:CreateFontString(nil, "ARTWORK")
	questIDText:SetFontObject(ns.AreaFont("details", "QuestFontNormalSmall"))
	questIDText:SetJustifyH("RIGHT")
	ns.LinkQuestIDToWowhead(QuestLogDetailScrollChildFrame, questIDText, function()
		return select(8, GetQuestLogTitle(GetQuestLogSelection()))
	end)
	QuestLogSpacerFrame:SetHeight(LAYOUT.QUEST_ID_GAP + 16) -- Room for the ID, a 16-tall line, so it scrolls into view

	local function PlaceQuestID()
		local spacerTop, childTop = QuestLogSpacerFrame:GetTop(), QuestLogDetailScrollChildFrame:GetTop()
		if spacerTop and childTop then
			local top = spacerTop - childTop
			if chainSection:IsShown() then
				chainSection:ClearAllPoints()
				chainSection:SetPoint(
					"TOPLEFT",
					QuestLogDetailScrollChildFrame,
					"TOPLEFT",
					LAYOUT.CONTENT_LEFT - LAYOUT.DETAIL_LEFT,
					top - LAYOUT.HEADING_SPACE_ABOVE
				)
				top = top - LAYOUT.HEADING_SPACE_ABOVE - chainSection:GetHeight()
			end
			questIDText:ClearAllPoints()
			questIDText:SetPoint(
				"TOPRIGHT",
				QuestLogDetailScrollChildFrame,
				"TOPLEFT",
				LAYOUT.CONTENT_LEFT
					+ LAYOUT.CONTENT_WIDTH
					- LAYOUT.DETAIL_LEFT
					- ns.TwoSpacesWide(QuestLogQuestDescription),
				top - LAYOUT.QUEST_ID_GAP
			)
			-- Tall enough for the chain and the ID, so both scroll into view
			QuestLogSpacerFrame:SetHeight(spacerTop - childTop - top + LAYOUT.QUEST_ID_GAP + 16)
			QuestLogDetailScrollFrame:UpdateScrollChildRect()
		end
	end

	-- The pane is written by QuestLog_UpdateQuestDetails(), which rebuilds its rewards too, so this follows it
	local function ShowQuestID()
		local title, _, _, _, _, _, _, questID = GetQuestLogTitle(GetQuestLogSelection())
		if (not title) or not questID then
			questIDText:Hide()
			return
		end
		-- Description's color: dark on the parchment, white under ElvUI's parchment remover
		ns.StyleQuestID(questIDText, questID, QuestLogQuestDescription)
		questIDText:Show()
		PlaceQuestID()
		C_Timer.After(0, PlaceQuestID) -- Again once the pane's layout has settled
	end

	-- TBC dailies: the reset time under the title (Classic Era has no dailies)
	local dailyResetText = QuestLogDetailScrollChildFrame:CreateFontString(nil, "ARTWORK")
	dailyResetText:SetFontObject(ns.AreaFont("details", "QuestFontNormalSmall"))
	dailyResetText:SetWidth(LAYOUT.CONTENT_WIDTH)
	dailyResetText:SetJustifyH("LEFT")
	dailyResetText:SetPoint("TOPLEFT", QuestLogQuestTitle, "BOTTOMLEFT", 0, -LAYOUT.TITLE_SPACE_BELOW)
	dailyResetText:Hide()

	-- Skins (ElvUI) recolor the description in hooks that may run after this line is styled, so it follows them
	hooksecurefunc(QuestLogQuestDescription, "SetTextColor", function()
		dailyResetText:SetTextColor(QuestLogQuestDescription:GetTextColor())
	end)

	local function ShowDailyReset()
		local _, _, _, _, _, _, frequency = GetQuestLogTitle(GetQuestLogSelection())
		local daily = ns.IsDailyFrequency(frequency) and GetQuestResetTime and GetQuestResetTime()
		if daily and daily > 0 then
			-- Font object for the shadow, then the font, which a skin (ElvUI) may have set apart from the object
			local fontObject = QuestLogQuestDescription:GetFontObject()
			if fontObject then
				dailyResetText:SetFontObject(fontObject)
			end
			local file, size, flags = QuestLogQuestDescription:GetFont()
			if file and size then
				dailyResetText:SetFont(file, size, flags)
			end
			dailyResetText:SetTextColor(QuestLogQuestDescription:GetTextColor())
			dailyResetText:SetText(L["DAILY_RESET"]:format(SecondsToTime(daily)))
			dailyResetText:Show()
			QuestLogObjectivesText:SetPoint("TOPLEFT", dailyResetText, "BOTTOMLEFT", 0, -LAYOUT.DAILY_RESET_SPACE_BELOW)
		else
			dailyResetText:Hide()
			QuestLogObjectivesText:SetPoint("TOPLEFT", QuestLogQuestTitle, "BOTTOMLEFT", 0, -LAYOUT.TITLE_SPACE_BELOW)
		end
	end

	--[[
		As on WoW Forever: Blizzard's line keeps "Time Remaining:" and the time left goes right-aligned; info blue
		instead of the parchment's when a skin (ElvUI) draws the description light.
	]]
	local timerNumber = QuestLogDetailScrollChildFrame:CreateFontString(nil, "ARTWORK")
	timerNumber:SetJustifyH("RIGHT")
	timerNumber:Hide()

	local TIME_PREFIX = TIME_REMAINING .. " "
	local settingTimer -- While the hook below rewrites Blizzard's line, so it doesn't run again on it
	hooksecurefunc(QuestLogTimerText, "SetText", function(region, text)
		if settingTimer or type(text) ~= "string" or text:sub(1, #TIME_PREFIX) ~= TIME_PREFIX then
			return
		end
		timerNumber:SetText(text:sub(#TIME_PREFIX + 1))
		settingTimer = true
		region:SetText(TIME_REMAINING)
		settingTimer = false
	end)
	hooksecurefunc(QuestLogTimerText, "Show", function()
		timerNumber:Show()
	end)
	hooksecurefunc(QuestLogTimerText, "Hide", function()
		timerNumber:Hide()
	end)

	local function ColorTimer()
		local red, green, blue = QuestLogQuestDescription:GetTextColor()
		local light = (red + green + blue) / 3 > 0.5
		local timerRed, timerGreen, timerBlue = ns.GetColorRGB(light and "INFO" or "PARCHMENT_TIMER")
		QuestLogTimerText:SetTextColor(timerRed, timerGreen, timerBlue)
		timerNumber:SetTextColor(timerRed, timerGreen, timerBlue)
	end

	-- Blizzard hangs the timer, and what follows it, 10px apart each time; a blank line's worth instead
	local function SpaceTimerLine(region)
		if region and region:IsShown() and region:GetNumPoints() > 0 then
			local point, relativeTo, relativePoint, x = region:GetPoint(1)
			if relativeTo == QuestLogTimerText then
				region:SetPoint(point, relativeTo, relativePoint, x, -LAYOUT.SPACE.GROUP)
			end
		end
	end

	local function ShowTimer()
		timerNumber:SetShown(QuestLogTimerText:IsShown())
		if not QuestLogTimerText:IsShown() then
			return
		end
		QuestLogTimerText:ClearAllPoints()
		QuestLogTimerText:SetPoint("TOPLEFT", QuestLogObjectivesText, "BOTTOMLEFT", 0, -LAYOUT.SPACE.GROUP)
		SpaceTimerLine(QuestLogObjective1)
		SpaceTimerLine(QuestLogSuggestedGroupNum)
		local fontObject = QuestLogTimerText:GetFontObject()
		if fontObject then
			timerNumber:SetFontObject(fontObject)
		end
		local file, size, flags = QuestLogTimerText:GetFont()
		if file and size then
			timerNumber:SetFont(file, size, flags)
		end
		timerNumber:ClearAllPoints()
		timerNumber:SetPoint(
			"TOPRIGHT",
			QuestLogTimerText,
			"TOPLEFT",
			LAYOUT.CONTENT_WIDTH - ns.TwoSpacesWide(QuestLogQuestDescription),
			0
		)
		ColorTimer()
		C_Timer.After(0, ColorTimer) -- Again once a skin has recolored the description
	end

	-- Fills the quest chain for the selected quest, before PlaceQuestID positions it
	local function UpdateQuestChain()
		local questID = select(8, GetQuestLogTitle(GetQuestLogSelection()))
		ns.UpdateQuestChainSection(chainSection, questID, QuestLogDescriptionTitle, QuestLogQuestDescription)
	end

	--[[
		Blizzard hangs each section's first reward button 3px left and the captions 3px in; zeroed so two
		columns of buttons fill the text column exactly.
	]]
	local function IsRewardButton(region)
		local name = region and region.GetName and region:GetName()
		return name and name:find("^QuestLogItem%d+$") ~= nil
	end

	local function Realign(region, offset, unlessAnchoredToButton)
		if (not region) or (not region:IsShown()) or (region:GetNumPoints() < 1) then
			return
		end
		local point, relativeTo, relativePoint, x, y = region:GetPoint(1)
		if unlessAnchoredToButton and IsRewardButton(relativeTo) then
			return -- Buttons further down a section only sit beside or below the one before
		end
		if x and math.abs(x - offset) < 0.01 then
			region:SetPoint(point, relativeTo, relativePoint, 0, y)
		end
	end

	-- The same space under the Rewards heading as under the title and Description, for whichever line comes first
	local function SpaceUnderRewardsHeading(region)
		if region and region:IsShown() and region:GetNumPoints() > 0 then
			local point, relativeTo, relativePoint, x = region:GetPoint(1)
			if relativeTo == QuestLogRewardTitleText then
				region:SetPoint(point, relativeTo, relativePoint, x, -LAYOUT.HEADING_SPACE_BELOW)
			end
		end
	end

	local function AlignRewards()
		AlignMoney()
		Realign(QuestLogItemReceiveText, 3)
		Realign(QuestLogSpellLearnText, 3)
		SpaceUnderRewardsHeading(QuestLogItemChooseText)
		SpaceUnderRewardsHeading(QuestLogItemReceiveText)
		SpaceUnderRewardsHeading(QuestLogSpellLearnText)
		local index = 1
		while _G["QuestLogItem" .. index] do
			Realign(_G["QuestLogItem" .. index], -3, true)
			ns.SpaceAroundRewardButtons(_G["QuestLogItem" .. index])
			index = index + 1
		end
		ns.SpaceAroundRewardButtons(QuestLogItemReceiveText)
		ns.SpaceAroundRewardButtons(QuestLogSpellLearnText)
	end

	--------------------------------------------------------------------------------
	-- Hooks
	--------------------------------------------------------------------------------

	hooksecurefunc("QuestLog_UpdateQuestDetails", function()
		ShowDailyReset()
		ShowTimer()
		SpaceAboveDescription()
		StyleObjectives()
		UpdateQuestChain()
		ShowQuestID()
	end)
	hooksecurefunc("QuestFrameItems_Update", function(questState)
		if questState == "QuestLog" then -- The quest giver window's rewards use it too
			AlignRewards()
		end
	end)
end)
