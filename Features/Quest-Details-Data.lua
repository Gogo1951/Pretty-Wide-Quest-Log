local _, ns = ...

--------------------------------------------------------------------------------
-- Quest Details
--------------------------------------------------------------------------------

--[[
	The selected quest's details as plain data, for the window's own details pane on every client
	(Forever-Quest-Details.lua), which draws them on frames of its own rather than Blizzard's QuestInfo.
	Most of these calls read Blizzard's quest log selection, so the pane selects the quest first
	(ns.SelectQuest). Where the clients differ, the call is chosen once here, the one by quest ID first
]]

--[[
	Classic Era and TBC: the suggested group size, a reward spell and a reward item's ID through the older calls
	where the newer ones are missing, as Blizzard's quest log there shows them. Mists keeps to the calls below
]]
local CLASSIC_ERA_OR_TBC = ns.FLAVOR == "Vanilla" or ns.FLAVOR == "TBC"

local GetRequiredMoney = C_QuestLog.GetRequiredMoney or GetQuestLogRequiredMoney
local GetSuggestedGroupSize = C_QuestLog.GetSuggestedGroupSize -- WoW Forever only
	or (CLASSIC_ERA_OR_TBC and GetQuestLogGroupNum or nil)
local ShouldShowQuestRewards = C_QuestLog.ShouldShowQuestRewards -- Where the client lacks it, every quest's rewards show
local GetLogRewardSpell = CLASSIC_ERA_OR_TBC and GetQuestLogRewardSpell or nil
local GetRewardXP = GetQuestLogRewardXP
local GetRewardHonor = GetQuestLogRewardHonor -- TBC and later; Classic Era has no honor rewards
local GetNextWaypointText = C_QuestLog.GetNextWaypointText -- WoW Forever only
local GetChoiceLootType = GetQuestLogChoiceInfoLootType -- WoW Forever only, where a choice can be a currency
local GetRewardCurrencies = C_QuestInfoSystem and C_QuestInfoSystem.GetQuestRewardCurrencies -- WoW Forever
local GetRewardSpells = C_QuestInfoSystem and C_QuestInfoSystem.GetQuestRewardSpells
local LOOT_LIST_CURRENCY = 1 -- What GetQuestLogChoiceInfoLootType returns for a currency; 0 is an item

-- An item reward's ID from its quest log link, on Classic Era and TBC where the reward call may give none
local function LinkedItemID(tooltipType, tooltipIndex)
	if not (CLASSIC_ERA_OR_TBC and GetQuestLogItemLink) then
		return nil
	end
	local link = GetQuestLogItemLink(tooltipType, tooltipIndex)
	return type(link) == "string" and tonumber(link:match("item:(%d+)")) or nil
end

--[[
	A reward button's data: kind ("item", "currency" or "spell"), tooltipType ("reward" or "choice") and
	tooltipIndex for the GameTooltip quest log call, name, texture, count, quality, isUsable, and itemID or
	spellID. name is nil for an item the client hasn't loaded yet
]]
local function ItemReward(tooltipType, tooltipIndex, name, texture, count, quality, isUsable, itemID)
	return {
		kind = "item",
		tooltipType = tooltipType,
		tooltipIndex = tooltipIndex,
		name = name,
		texture = texture,
		count = count,
		quality = quality,
		isUsable = isUsable ~= false,
		itemID = itemID or LinkedItemID(tooltipType, tooltipIndex),
	}
end

local function CurrencyReward(tooltipType, tooltipIndex, name, texture, count, quality)
	return {
		kind = "currency",
		tooltipType = tooltipType,
		tooltipIndex = tooltipIndex,
		name = name,
		texture = texture,
		count = count,
		quality = quality,
		isUsable = true,
	}
end

-- The rewards to choose from. On WoW Forever a choice can be a currency, counted apart from the items for its tooltip
local function ChoiceRewards(questID)
	local choices = {}
	local itemIndex, currencyIndex = 0, 0
	for index = 1, GetNumQuestLogChoices(questID, true) or 0 do
		if GetChoiceLootType and GetChoiceLootType(index) == LOOT_LIST_CURRENCY then
			currencyIndex = currencyIndex + 1
			local info = C_QuestLog.GetQuestRewardCurrencyInfo(questID, index, true)
			if info and info.currencyID then
				choices[#choices + 1] = CurrencyReward(
					"choice",
					currencyIndex,
					info.name,
					info.texture,
					info.totalRewardAmount,
					info.quality
				)
			end
		else
			itemIndex = itemIndex + 1
			local name, texture, count, quality, isUsable, itemID = GetQuestLogChoiceInfo(index)
			choices[#choices + 1] = ItemReward("choice", itemIndex, name, texture, count, quality, isUsable, itemID)
		end
	end
	return choices
end

-- The rewards given whatever is chosen: items, then currencies
local function FixedRewards(questID)
	local rewards = {}
	for index = 1, GetNumQuestLogRewards() or 0 do
		local name, texture, count, quality, isUsable, itemID = GetQuestLogRewardInfo(index)
		rewards[#rewards + 1] = ItemReward("reward", index, name, texture, count, quality, isUsable, itemID)
	end
	if GetRewardCurrencies then
		for index, info in ipairs(GetRewardCurrencies(questID) or {}) do
			rewards[#rewards + 1] =
				CurrencyReward("reward", index, info.name, info.texture, info.totalRewardAmount, info.quality)
		end
	elseif GetQuestLogRewardCurrencyInfo and GetNumQuestLogRewardCurrencies then
		-- Mists' indexes can skip, as Blizzard's own loop allows for, so it looks as far as the most a quest can give
		local wanted = GetNumQuestLogRewardCurrencies() or 0
		local found = 0
		for index = 1, (GetMaxRewardCurrencies and GetMaxRewardCurrencies()) or wanted do
			if found >= wanted then
				break
			end
			local name, texture, count, _, quality = GetQuestLogRewardCurrencyInfo(index)
			if name then
				found = found + 1
				rewards[#rewards + 1] = CurrencyReward("reward", index, name, texture, count, quality)
			end
		end
	end
	return rewards
end

--[[
	Spells the quest teaches that the player doesn't know yet, as Blizzard's own details list them. On Classic
	Era and TBC, without the newer calls, the one spell the selected quest teaches, shown with the tooltip's
	quest log call (no spellID)
]]
local function SpellRewards(questID)
	local spells = {}
	if not GetRewardSpells then
		local texture, name = nil, nil
		if GetLogRewardSpell then
			texture, name = GetLogRewardSpell()
		end
		if texture and name then
			spells[1] = { kind = "spell", name = name, texture = texture }
		end
		return spells
	end
	local spellBank = Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player
	for _, spellID in ipairs(GetRewardSpells(questID) or {}) do
		local info = spellID and spellID > 0 and C_QuestInfoSystem.GetQuestRewardSpellInfo(questID, spellID)
		local known = C_SpellBook
			and C_SpellBook.IsSpellInSpellBook
			and spellBank
			and C_SpellBook.IsSpellInSpellBook(spellID, spellBank, true)
		if info and info.texture and not known and not info.isBoostSpell and not info.garrFollowerID then
			spells[#spells + 1] = { kind = "spell", spellID = spellID, name = info.name, texture = info.texture }
		end
	end
	return spells
end

-- The leaderboard's objective lines, without spell and log objectives, as Blizzard's own details show them
local function ObjectiveLines()
	local lines = {}
	for index = 1, GetNumQuestLeaderBoards() or 0 do
		local text, objectiveType, finished = GetQuestLogLeaderBoard(index)
		if objectiveType ~= "spell" and objectiveType ~= "log" then
			lines[#lines + 1] =
				{ text = (text and text ~= "") and text or objectiveType, finished = finished and true or false }
		end
	end
	return lines
end

-- Seconds until daily quests reset, for a daily quest the window says it for (ns.MARKS_DAILY_QUESTS); else nil
local function DailyResetSeconds(questID)
	if not (ns.MARKS_DAILY_QUESTS and GetQuestResetTime) then
		return nil
	end
	local index = ns.GetLogIndexForQuestID(questID)
	local entry = index and ns.GetQuestLogEntry(index)
	local seconds = entry and ns.IsDailyFrequency(entry.frequency) and GetQuestResetTime()
	return (seconds and seconds > 0) and seconds or nil
end

--[[
	The selected quest's details: title, failed, objectivesText, description, waypoint (WoW Forever's next
	waypoint, or nil), timeLeft, dailyReset, groupSize, requiredMoney, objectives ({ text, finished }), and its
	rewards: choices, rewards and spells (as above), money and experience. Choices, rewards, money and
	experience are empty for a quest whose rewards Blizzard keeps hidden; spells are filled either way
]]
function ns.GetSelectedQuestDetails(questID)
	local description, objectivesText = GetQuestLogQuestText()
	local details = {
		title = ns.GetQuestTitleByID(questID),
		failed = IsCurrentQuestFailed() and true or false,
		objectivesText = objectivesText,
		description = description,
		waypoint = GetNextWaypointText and GetNextWaypointText(questID),
		timeLeft = GetQuestLogTimeLeft(),
		dailyReset = DailyResetSeconds(questID),
		groupSize = GetSuggestedGroupSize and GetSuggestedGroupSize(questID) or 0,
		requiredMoney = GetRequiredMoney and GetRequiredMoney() or 0,
		objectives = ObjectiveLines(),
		choices = {},
		rewards = {},
		spells = SpellRewards(questID),
		money = 0,
		experience = 0,
		honor = 0,
	}
	if not ShouldShowQuestRewards or ShouldShowQuestRewards(questID) then
		details.choices = ChoiceRewards(questID)
		details.rewards = FixedRewards(questID)
		details.money = GetQuestLogRewardMoney() or 0
		details.experience = GetRewardXP and GetRewardXP() or 0
		details.honor = GetRewardHonor and GetRewardHonor() or 0
	end
	return details
end
