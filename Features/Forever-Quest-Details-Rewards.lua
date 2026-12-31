local _, ns = ...

--[[
	Every client: the quest details' reward buttons (Forever-Quest-Details.lua), of the window's
	own: icon, name in the item's quality color, and count. Blizzard's plain LargeItemButtonTemplate gives
	the look; it has no scripts of its own. Hovering shows the reward through the tooltip's own quest log
	calls, and a modified click links an item in chat
]]

local function ShowRewardTooltip(button)
	local reward = button.reward
	if not reward then
		return
	end
	GameTooltip:SetOwner(button, "ANCHOR_RIGHT")
	if reward.kind == "spell" and reward.spellID then
		GameTooltip:SetSpellByID(reward.spellID)
	elseif reward.kind == "spell" then
		-- Classic Era and TBC's reward spell comes without its ID: the tooltip's quest log call, where it has one
		if not GameTooltip.SetQuestLogRewardSpell then
			GameTooltip:Hide()
			return
		end
		ns.SelectQuest(ns.ShownQuestID())
		GameTooltip:SetQuestLogRewardSpell()
	elseif reward.kind == "item" and not reward.tooltipType then
		GameTooltip:SetItemByID(reward.itemID) -- A possible reward (Quest-Chain-Data.lua): its quest isn't in the log
	else
		-- These read the quest log's selection, which something else may have moved since
		ns.SelectQuest(ns.ShownQuestID())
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
	local link
	if reward.tooltipType then
		ns.SelectQuest(ns.ShownQuestID())
		link = GetQuestLogItemLink(reward.tooltipType, reward.tooltipIndex)
	else
		link = select(2, C_Item.GetItemInfo(reward.itemID))
	end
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
		button.Name:SetTextColor(ns.GetColorRGB("BODY")) -- The details' text color, as a common item's name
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

--[[
	An item reward the client hasn't loaded comes back without its name. Each such item asks for its data
	once, and the details are drawn again when it arrives
]]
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

--[[
	The reward buttons on parent, each made as it's first needed. Fill(index, reward) gives the button at
	index the reward, asking for its item where the client hasn't loaded it, and returns the button.
	HideFrom(index) hides the button at index and every one after it
]]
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
		The coin on the choice worth the most at a vendor (Quest-Reward-Coin.lua), choices filled from the
		button at first on. A currency sells for nothing; an item not loaded yet puts no coin on any, and the
		details are drawn again once it arrives (AskForItem)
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
