local _, ns = ...

--[[
	Every client: quest giver pages styled like the quest details, and level tags in its quest list. Skin fixes
	in Quest-Giver-Skins.lua, gossip in Gossip.lua, greeting and progress pages in Quest-Giver-Pages.lua.
]]

-- Gates Forever-Quest-Giver.lua too; never follows the Quest Log switch, so it works with Blizzard's log
function ns.IsQuestGiverCleanupOn()
	local profile = ns.db and ns.db.profile
	return profile and profile.giverCleanup or false
end

-- Whether a QuestInfo_Display parent is one of the quest giver window's pages
function ns.IsQuestGiverPage(parentFrame)
	return parentFrame ~= nil
		and (parentFrame == QuestDetailScrollChildFrame or parentFrame == QuestRewardScrollChildFrame)
end

--------------------------------------------------------------------------------
-- Quest Giver
--------------------------------------------------------------------------------

--[[
	Text the pages hold outside QuestInfo (chiefly the progress page's), told apart by font: the title's font is a
	heading, the one hung from the top of its page the quest's title; the rest is quest text.
]]
local QUEST_GIVER_PAGES = {
	"QuestGreetingScrollChildFrame", -- The greeting, and its Current Quests and Available Quests headings
	"QuestDetailScrollChildFrame",
	"QuestProgressScrollChildFrame",
	"QuestRewardScrollChildFrame",
}

local function StyleQuestGiverPages(on)
	local headingFile = QuestTitleFont:GetFont()
	for _, name in ipairs(QUEST_GIVER_PAGES) do
		local page = _G[name]
		for _, region in ipairs(page and { page:GetRegions() } or {}) do
			if region:GetObjectType() == "FontString" then
				if on then
					ns.RememberBlizzardStyle(region)
					-- By the font Blizzard gave it, as the styling changes the font each time it runs
					local _, relativeTo = region:GetPoint(1)
					local isHeading = ns.BlizzardFontFile(region) == headingFile
					local isTitle = isHeading and ((not relativeTo) or (relativeTo == page))
					ns.StyleQuestText(region, isHeading and not isTitle, "dialogue")
				else
					ns.RestoreBlizzardStyle(region)
				end
			end
		end
	end
end

--[[
	Keeps Blizzard's anchors and changes only the space above each piece, by its kind. Blizzard lays the page
	out afresh each time, so with the cleanup off it's left alone.
]]
local PIECE_KINDS = {
	{ "QuestInfo_ShowTitle", "QuestInfoTitleHeader", "title" },
	{ "QuestInfo_ShowDescriptionText", "QuestInfoDescriptionText", "text" },
	{ "QuestInfo_ShowObjectivesText", "QuestInfoObjectivesText", "text" },
	{ "QuestInfo_ShowRewardText", "QuestInfoRewardText", "text" },
	{ "QuestInfo_ShowDescriptionHeader", "QuestInfoDescriptionHeader", "heading" },
	{ "QuestInfo_ShowObjectivesHeader", "QuestInfoObjectivesHeader", "heading" },
	{ "QuestInfo_ShowRewards", "QuestInfoRewardsFrame", "rewards" },
	{ "QuestInfo_ShowSpecialObjectives", "QuestInfoSpecialObjectivesFrame", "detail" },
	{ "QuestInfo_ShowGroupSize", "QuestInfoGroupSize", "detail" },
	{ "QuestInfo_ShowTimer", "QuestInfoTimerFrame", "detail" },
	{ "QuestInfo_ShowObjectives", "QuestInfoObjectivesFrame", "detail" },
	{ "QuestInfo_ShowSpacer", "QuestInfoSpacerFrame", "spacer" },
}

local function SpaceQuestGiverPage(template, parentFrame)
	local LAYOUT = ns.LAYOUT
	-- WoW Forever and Mists (Forever-Quest-Giver.lua) set the Rewards heading higher in its block: add that back
	local rewardsRise = ns.LayOutQuestGiverPage and LAYOUT.REWARDS_HEADING_RISE or 0
	local kinds, pieces = {}, {}
	for _, entry in ipairs(PIECE_KINDS) do
		local show, piece = _G[entry[1]], _G[entry[2]]
		if show and piece then
			kinds[show], pieces[show] = entry[3], piece
		end
	end
	local headings = { [QuestInfoDescriptionHeader or false] = true, [QuestInfoObjectivesHeader or false] = true }

	local elements = template and template.elements or {}
	for index = 1, #elements, 3 do
		local kind, piece = kinds[elements[index]], pieces[elements[index]]
		if piece and piece:IsShown() and piece:GetParent() == parentFrame and piece:GetNumPoints() > 0 then
			local point, relativeTo, relativePoint, x = piece:GetPoint(1)
			local space
			if relativeTo == parentFrame then
				space = LAYOUT.PAGE_TOP
			elseif kind == "heading" then
				space = LAYOUT.HEADING_SPACE_ABOVE
			elseif kind == "rewards" then
				space = LAYOUT.HEADING_SPACE_ABOVE + rewardsRise
			elseif relativeTo == QuestInfoTitleHeader then
				space = LAYOUT.TITLE_SPACE_BELOW
			elseif headings[relativeTo] then
				space = LAYOUT.HEADING_SPACE_BELOW
			elseif kind == "detail" then
				space = LAYOUT.SPACE.NEAR
			elseif kind == "spacer" then
				space = 0
			end
			if space and point == "TOPLEFT" then
				piece:SetPoint(point, relativeTo, relativePoint, x, -space)
			end
		end
	end
	if QuestInfoRewardsFrame and QuestInfoRewardsFrame:GetParent() == parentFrame then
		ns.SpaceRewardsBlock(QuestInfoRewardsFrame)
	end
end

if QuestInfo_Display then
	hooksecurefunc("QuestInfo_Display", function(template, parentFrame)
		if ns.IsQuestGiverPage(parentFrame) and ns.IsQuestGiverCleanupOn() then
			SpaceQuestGiverPage(template, parentFrame)
		end
	end)
end

--[[
	Blizzard's description fade can end after a few letters under a skin (ElvUI), and WoW Forever's gradient
	never clears, leaving the rest invisible. Once the fade stops (it can stop before this hook sees it run),
	clear the gradient or set it past the end, over a few frames. Blizzard's bug: runs whatever the switch says.
]]
local detailPanel, descriptionText = QuestFrameDetailPanel, QuestInfoDescriptionText
if detailPanel and descriptionText and descriptionText.SetAlphaGradient then
	local REVEAL_FRAMES = 3
	local checked, revealFrames, revealTo = true, 0, 0
	detailPanel:HookScript("OnShow", function()
		checked, revealFrames = false, 0
	end)
	detailPanel:HookScript("OnUpdate", function(self)
		if self.fading then
			return
		end
		if not checked then
			checked = true
			local length = strlenutf8(descriptionText:GetText() or "")
			if descriptionText.ClearAlphaGradient or (self.fadingProgress or 0) < length then
				revealFrames = REVEAL_FRAMES
				revealTo = math.max(1024, length) + (QUEST_DESCRIPTION_GRADIENT_LENGTH or 30)
			end
		end
		if revealFrames > 0 then
			revealFrames = revealFrames - 1
			if descriptionText.ClearAlphaGradient then
				descriptionText:ClearAlphaGradient()
			else
				descriptionText:SetAlphaGradient(revealTo, QUEST_DESCRIPTION_GRADIENT_LENGTH or 30)
			end
		end
	end)
end

--[[
	Run as the saved settings load, before Blizzard first lays the pages out, so its measurements match; an
	open window matches the next time it opens.
]]
function ns.ApplyQuestGiverCleanup()
	local on = ns.IsQuestGiverCleanupOn()
	StyleQuestGiverPages(on)
	ns.UpdateQuestGiverBackdrop()
	if on then
		ns.StyleQuestInfo()
	else
		ns.RestoreQuestInfoStyle()
	end
	if ns.RequestUpdate then
		ns.RequestUpdate()
	end
end

--------------------------------------------------------------------------------
-- Level tags in a quest giver's list of quests
--------------------------------------------------------------------------------

-- Blizzard may run this more than once on the same text, so a line already tagged is left alone
local function TagQuestLine(button, level, questID)
	if not (ns.IsQuestGiverCleanupOn() and ns.db.profile.giverLevels and level and level > 0) then
		return false
	end
	local text = button:GetText() or ""
	if button.levelTaggedText == text then
		return false
	end
	local tagID, isElite
	if questID then
		tagID, isElite = ns.GetQuestTagByID(questID)
	end
	button:SetText(ns.LevelTag(level, ns.QuestSuffix(tagID, isElite)) .. " " .. text)
	button.levelTaggedText = button:GetText()
	return true
end
-- The gossip window's and the greeting page's quest lines too (Gossip.lua, Quest-Giver-Pages.lua)
ns.TagQuestLine = TagQuestLine
