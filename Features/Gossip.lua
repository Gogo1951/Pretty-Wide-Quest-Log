local _, ns = ...

--[[
	Every client: the gossip window's greeting text, quest level tags, and the space between its quest
	lines and options, while the quest giver window cleanup is on (Quest-Giver.lua)
]]

--------------------------------------------------------------------------------
-- The gossip window's greeting
--------------------------------------------------------------------------------

local function StyleGossipGreeting(greetingText)
	if not greetingText then
		return
	end
	if ns.IsQuestGiverCleanupOn() then
		ns.RememberBlizzardStyle(greetingText)
		ns.StyleQuestText(greetingText, false, "dialogue")
	else
		ns.RestoreBlizzardStyle(greetingText)
	end
end
if GossipGreetingTextMixin and GossipGreetingTextMixin.Setup then
	hooksecurefunc(GossipGreetingTextMixin, "Setup", function(frame)
		StyleGossipGreeting(frame.GreetingText)
	end)
end

--[[
	The list places rows by a hidden greeting copy whose Setup never runs, so the hook above misses it: left
	unstyled it measures a long greeting short and the first option lands in the text. A FullUpdate leaves shown
	rows at their old size, so a changed height rebuilds; only the first update (it makes the copy) needs it
]]
local function StyleGossipMeasuringGreeting()
	local scrollBox = GossipFrame.GreetingPanel and GossipFrame.GreetingPanel.ScrollBox
	local dataProvider = scrollBox and scrollBox.GetDataProvider and scrollBox:GetDataProvider()
	if not (dataProvider and dataProvider.FindElementDataByPredicate) then
		return
	end
	local entry = dataProvider:FindElementDataByPredicate(function(elementData)
		return elementData.greetingTextFrame ~= nil
	end)
	local measuringText = entry and entry.greetingTextFrame.GreetingText
	if not measuringText then
		return
	end
	local measuredHeight = measuringText:GetHeight()
	StyleGossipGreeting(measuringText)
	if measuringText:GetHeight() == measuredHeight then
		return
	end
	if scrollBox.Rebuild then
		scrollBox:Rebuild(ScrollBoxConstants.RetainScrollPosition)
	elseif scrollBox.FullUpdate then
		scrollBox:FullUpdate(ScrollBoxConstants.UpdateImmediately)
	end
end
if GossipFrame and GossipFrame.Update then
	hooksecurefunc(GossipFrame, "Update", StyleGossipMeasuringGreeting)
end

--------------------------------------------------------------------------------
-- The gossip window's quest lines and options
--------------------------------------------------------------------------------

--[[
	Each line QUEST_LINE_SPACE taller, so options don't read as one block; the list measures with a copy set up
	the same way. A top-hung icon moves down half the extra to stay level with the centered text. Every Setup
	sizes the line afresh, so the extra is never added twice
]]
local blizzardIconPoints = {} -- Each line's icon anchor as Blizzard set it

local function SpaceGossipLine(button)
	local icon = button.Icon
	if icon and blizzardIconPoints[icon] == nil and icon:GetNumPoints() > 0 then
		blizzardIconPoints[icon] = { icon:GetPoint(1) }
	end
	local blizzardPoint = icon and blizzardIconPoints[icon]
	local point, relativeTo, relativePoint, x, y
	if blizzardPoint then
		point, relativeTo, relativePoint, x, y = unpack(blizzardPoint)
	end
	if not ns.IsQuestGiverCleanupOn() then
		if blizzardPoint then
			icon:ClearAllPoints()
			icon:SetPoint(point, relativeTo, relativePoint, x, y)
		end
		return
	end
	local space = ns.LAYOUT.QUEST_LINE_SPACE
	button:SetHeight(button:GetHeight() + space)
	if blizzardPoint and point:find("^TOP") then
		icon:ClearAllPoints()
		icon:SetPoint(point, relativeTo, relativePoint, x, y - space / 2)
	end
end

-- Each quest line is set up from its gossip quest info, then takes the quest log's level tag (Quest-Giver.lua)
local function SetUpGossipQuest(button, questInfo)
	if ns.TagQuestLine(button, questInfo.questLevel, questInfo.questID) then
		button:Resize()
	end
	SpaceGossipLine(button)
end
for _, mixin in ipairs({ GossipSharedAvailableQuestButtonMixin, GossipSharedActiveQuestButtonMixin }) do
	if mixin and mixin.Setup then
		hooksecurefunc(mixin, "Setup", SetUpGossipQuest)
	end
end
-- Options copy the mixin's methods as each is made, first when the window opens, after this hook is in place
if GossipOptionButtonMixin and GossipOptionButtonMixin.Setup then
	hooksecurefunc(GossipOptionButtonMixin, "Setup", SpaceGossipLine)
end
