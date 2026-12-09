local _, ns = ...

--[[
	Routes: which items get a Use Item button on the Quest Arrow (Routes-Arrow-Items.lua), and where. For each
	quest the arrow lists, up to two: the client's own quest item where it has one
	(GetQuestLogSpecialItemInfo), then the items Questie's database names for the quest (the item it
	starts with, the items it needs to carry, its item objectives), each only while it's in the bags, can
	be used or worn, and is a quest item (never a potion the quest asks you to bring). Once the quest is done, only a client quest item that says to stay shows. One
	item two quests share shows once, by the first
]]

local routes = ns.routes

local SPACE = ns.LAYOUT.SPACE
local frame = routes.arrowFrame
local titleRows = routes.arrowTitleRows

local BUTTON_SIZE = 32 -- A quest's title and its first objective tall, on the doubling scale
local SMALL_BUTTON_SIZE = 16 -- Beside a quest that's one line, so it stays clear of the next quest's
local ITEMS_PER_QUEST = 2

local function Owned(itemID)
	local ok, count = pcall(C_Item.GetItemCount, itemID)
	return ok and type(count) == "number" and count > 0
end

-- Used from the bags (a spell on it) or worn, as Questie's tracker counts them
local function IsUsable(itemID)
	local ok, spell = pcall(C_Item.GetItemSpell, itemID)
	if ok and spell then
		return true
	end
	local worn, equippable = pcall(C_Item.IsEquippableItem, itemID)
	return worn and equippable == true
end

--[[
	A quest item by its item class, as Questie's tracker requires of a database item. A potion or food the
	quest asks you to bring is a consumable, so it gets no button and isn't drunk by mistake. The client's
	answer first, then Questie's database for an item the client hasn't loaded yet
]]
local QUEST_ITEM_CLASS = Enum and Enum.ItemClass and Enum.ItemClass.Questitem or 12

local function IsQuestClass(itemID)
	local ok, _, _, _, _, _, classID = pcall(C_Item.GetItemInfoInstant, itemID)
	if ok and type(classID) == "number" then
		return classID == QUEST_ITEM_CLASS
	end
	local QuestieDB = ns.ImportQuestieModule("QuestieDB")
	if QuestieDB and type(QuestieDB.QueryItemSingle) == "function" then
		local found, class = pcall(QuestieDB.QueryItemSingle, itemID, "class")
		return found and class == QUEST_ITEM_CLASS
	end
	return false
end

--[[
	The client's own item for the quest, and whether it stays once the quest is done. Only clients from
	Wrath on have it; Classic Era and TBC go by Questie's database alone
]]
local function ClientItem(questID)
	if not GetQuestLogSpecialItemInfo then
		return nil
	end
	local index = ns.GetLogIndexForQuestID(questID)
	if not index or index <= 0 then
		return nil
	end
	local ok, link, _, _, showWhenComplete = pcall(GetQuestLogSpecialItemInfo, index)
	local itemID = ok and type(link) == "string" and tonumber(link:match("item:(%d+)"))
	if itemID then
		return itemID, showWhenComplete
	end
end

--[[
	The items Questie's database names for a quest: the one it starts with, the ones it needs carried, and
	its item objectives, in that order. They never change, so each quest's are kept once Questie has it
]]
local databaseItems = {}

local function DatabaseItems(questID)
	if databaseItems[questID] then
		return databaseItems[questID]
	end
	local QuestieDB = ns.ImportQuestieModule("QuestieDB")
	local ok, quest = false, nil
	if QuestieDB and type(QuestieDB.GetQuest) == "function" then
		ok, quest = pcall(QuestieDB.GetQuest, questID)
	end
	if not (ok and type(quest) == "table") then
		return {}
	end
	local items = {}
	local function Add(itemID)
		if type(itemID) == "number" and not tContains(items, itemID) then
			items[#items + 1] = itemID
		end
	end
	Add(quest.sourceItemId)
	for _, itemID in ipairs(type(quest.requiredSourceItems) == "table" and quest.requiredSourceItems or {}) do
		Add(itemID)
	end
	for _, objective in ipairs(type(quest.ObjectiveData) == "table" and quest.ObjectiveData or {}) do
		if type(objective) == "table" and objective.Type == "item" then
			Add(objective.Id)
		end
	end
	databaseItems[questID] = items
	return items
end

local function TargetName(quest)
	if routes.QuestState(quest) == 1 then
		return nil
	end
	local QuestieDB = ns.ImportQuestieModule("QuestieDB")
	if not (QuestieDB and type(QuestieDB.QueryNPCSingle) == "function") then
		return nil
	end
	for _, objective in ipairs(type(quest.Objectives) == "table" and quest.Objectives or {}) do
		if type(objective) == "table" and objective.Type == "monster" and not objective.Completed then
			local ok, name = pcall(QuestieDB.QueryNPCSingle, objective.Id, "name")
			if ok and type(name) == "string" and name ~= "" then
				return name
			end
		end
	end
end

local function QuestItems(questID, quest)
	local items = {}
	local complete = routes.QuestState(quest) == 1
	local clientItem, showWhenComplete = ClientItem(questID)
	if clientItem and (not complete or showWhenComplete) and Owned(clientItem) then
		items[1] = clientItem
	end
	if not complete then
		for _, itemID in ipairs(DatabaseItems(questID)) do
			if not tContains(items, itemID) and Owned(itemID) and IsUsable(itemID) and IsQuestClass(itemID) then
				items[#items + 1] = itemID
			end
		end
	end
	return items
end

--[[
	Each { itemID or target, size, x, top, dim } in the arrow frame's units. Targets come after every item, and
	with no item { empty = true } holds slot 1, as the Use Quest Item key clicks button 1 and must only use an item.
	In front of each quest's title, outside the list: the first
	button's right edge SPACE.GROUP before the block's left edge, a second item SPACE.NEAR further left,
	tops level with the title's. The block's left edge follows its widest line, so the buttons move with it,
	out of combat only (Routes-Arrow-Items.lua). A party member's quest has none, as only the player's bags
	count
]]
local function Wanted()
	local wanted = {}
	local settings = routes.Settings()
	local items, targetButtons = settings.showItemButtons, settings.showTargetButtons
	if not (frame:IsShown() and settings.showQuests and (items or targetButtons)) then
		return wanted
	end
	local log, shown, targets, targeted = routes.QuestLog(), {}, {}, {}
	for _, row in ipairs(titleRows.rows) do
		-- The Hearth line's own button, the Hearthstone (Routes-Arrow-List.lua)
		if
			items
			and row.questID == routes.HEARTH_ROW
			and Owned(routes.HEARTHSTONE)
			and not shown[routes.HEARTHSTONE]
		then
			shown[routes.HEARTHSTONE] = true
			local size = row.room + SPACE.GROUP >= BUTTON_SIZE + SPACE.LINE and BUTTON_SIZE or SMALL_BUTTON_SIZE
			wanted[#wanted + 1] =
				{ itemID = routes.HEARTHSTONE, size = size, x = titleRows.left - SPACE.GROUP - size, top = row.top }
		end
		local quest = log[row.questID]
		if type(quest) == "table" and not quest.party and routes.IsOnQuest(row.questID) then
			local size = row.room + SPACE.GROUP >= BUTTON_SIZE + SPACE.LINE and BUTTON_SIZE or SMALL_BUTTON_SIZE
			local placed = 0
			for _, itemID in ipairs(items and QuestItems(row.questID, quest) or {}) do
				if placed < ITEMS_PER_QUEST and not shown[itemID] then
					shown[itemID] = true
					wanted[#wanted + 1] = {
						itemID = itemID,
						size = size,
						x = titleRows.left - SPACE.GROUP - size - placed * (size + SPACE.NEAR),
						top = row.top,
						dim = row.dim,
					}
					placed = placed + 1
				end
			end
			local name = targetButtons and TargetName(quest)
			if name and not targeted[name] then
				targeted[name] = true
				targets[#targets + 1] = {
					target = name,
					size = size,
					x = titleRows.left - SPACE.GROUP - size - placed * (size + SPACE.NEAR),
					top = row.top,
					dim = row.dim,
				}
			end
		end
	end
	if #wanted == 0 and #targets > 0 then
		wanted[1] = { empty = true }
	end
	for _, target in ipairs(targets) do
		wanted[#wanted + 1] = target
	end
	return wanted
end
routes.WantedItemButtons = Wanted -- For the buttons (Routes-Arrow-Items.lua)
