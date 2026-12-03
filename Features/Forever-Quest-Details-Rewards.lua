local _, ns = ...

-- WoW Forever and Mists: the details' own reward buttons (Forever-Quest-Details.lua); LargeItemButtonTemplate has no scripts

local state = ns.questLog

local function ShowRewardTooltip(button)
	local reward = button.reward
	if not reward then
		return
	end
	GameTooltip:SetOwner(button, "ANCHOR_RIGHT")
	if reward.kind == "spell" then
		GameTooltip:SetSpellByID(reward.spellID)
	else
		-- These read the quest log's selection, which something else may have moved since
		ns.SelectQuest(state.selectedQuestID)
		if reward.kind == "currency" then
			GameTooltip:SetQuestLogCurrency(reward.tooltipType, reward.tooltipIndex)
		else
			GameTooltip:SetQuestLogItem(reward.tooltipType, reward.tooltipIndex)
		end
	end
	GameTooltip:Show()
end

local function LinkReward(button)
	local reward = button.reward
	if not (reward and reward.kind == "item" and IsModifiedClick()) then
		return
	end
	ns.SelectQuest(state.selectedQuestID)
	local link = GetQuestLogItemLink(reward.tooltipType, reward.tooltipIndex)
	if link then
		HandleModifiedItemClick(link)
	end
end

local UNUSABLE_RED, UNUSABLE_GREEN, UNUSABLE_BLUE = 0.9, 0, 0 -- Blizzard's tint for a reward the player can't use

local function FillRewardButton(button, reward)
	button.reward = reward
	ns.rewardCoin.SetCoin(button, false) -- Back on the choice worth the most only (set.MarkBest)
	button.Icon:SetTexture(reward.texture)
	button.Name:SetText(reward.name or "")
	local quality = reward.quality and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[reward.quality]
	if quality and reward.quality > 1 then
		button.Name:SetTextColor(quality.r, quality.g, quality.b)
	else
		button.Name:SetTextColor(HIGHLIGHT_FONT_COLOR:GetRGB())
	end
	local count = reward.count or 0
	local showCount = (reward.kind == "currency" and count > 0) or count > 1
	button.Count:SetText(showCount and ns.FormatNumber(count) or "")
	if reward.isUsable == false then
		button.Icon:SetVertexColor(UNUSABLE_RED, UNUSABLE_GREEN, UNUSABLE_BLUE)
		button.NameFrame:SetVertexColor(UNUSABLE_RED, UNUSABLE_GREEN, UNUSABLE_BLUE)
	else
		button.Icon:SetVertexColor(1, 1, 1)
		button.NameFrame:SetVertexColor(1, 1, 1)
	end
end

-- An item reward the client hasn't loaded has no name: asked for once, the details drawn again when it arrives
local itemsAskedFor = {}
local function AskForItem(itemID)
	if itemsAskedFor[itemID] or not (Item and Item.CreateFromItemID) then
		return
	end
	itemsAskedFor[itemID] = true
	Item:CreateFromItemID(itemID):ContinueOnItemLoad(function()
		itemsAskedFor[itemID] = nil
		ns.RequestUpdate()
	end)
end

-- Fill(index, reward) returns the button; HideFrom(index) hides it and every one after
function ns.CreateRewardButtons(parent)
	local rewardButtons = {}

	local function RewardButton(index)
		local button = rewardButtons[index]
		if not button then
			button = CreateFrame("Button", nil, parent, "LargeItemButtonTemplate")
			button:SetScript("OnEnter", ShowRewardTooltip)
			button:SetScript("OnLeave", GameTooltip_Hide)
			button:SetScript("OnClick", LinkReward)
			rewardButtons[index] = button
		end
		return button
	end

	local set = {}
	function set.Fill(index, reward)
		local button = RewardButton(index)
		FillRewardButton(button, reward)
		if reward.kind == "item" and not reward.name and reward.itemID then
			AskForItem(reward.itemID)
		end
		return button
	end
	--[[
		The coin (Quest-Reward-Coin.lua) on choices filled from button first on. A currency sells for nothing;
		an unloaded item puts no coin on any until it arrives (AskForItem)
	]]
	function set.MarkBest(first, choices)
		if not ns.rewardCoin.IsOn() then
			return
		end
		local list = {}
		for index, reward in ipairs(choices) do
			list[index] = { item = reward.kind == "item" and reward.itemID or false, amount = reward.count }
			if reward.kind == "item" and not reward.itemID then
				list[index].item = nil
			end
		end
		local best, missing = ns.rewardPick.MostValuable(list)
		if best and not missing and rewardButtons[first + best - 1] then
			ns.rewardCoin.SetCoin(rewardButtons[first + best - 1], true)
		end
	end
	function set.HideFrom(index)
		for later = index, #rewardButtons do
			rewardButtons[later]:Hide()
			rewardButtons[later].reward = nil
		end
	end
	return set
end
