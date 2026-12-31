local _, ns = ...

--[[
	Every client: Accept Quests and Turn in Quests (Automation). Accepting takes
	what the route's quest type and level rules would guide the player to pick up, and every quest the player
	added to the route themselves; a turn-in with a choice of rewards, or one that costs gold or crafting
	materials, waits. Shift held at any point while talking to a quest giver leaves every click to the player
	for the rest of that conversation, until its windows close
]]

local questGiverAuto = {}
ns.questGiverAuto = questGiverAuto

-- The windows close for a moment between a conversation's pages, so the end waits this long to be sure
local CONVERSATION_END_DELAY = 0.5

local heldOff = false

local function Profile()
	return ns.db and ns.db.profile or {}
end

-- Read-only, for Diagnostic Tools' Quest Log Context
function questGiverAuto.IsHeldOff()
	return heldOff
end

local function NoteShift()
	if IsShiftKeyDown() then
		heldOff = true
	end
end

-- The Automation switch stands in front of both; off, their own choices are kept for when it's back on
local function IsAcceptOn()
	local profile = Profile()
	return profile.enableAutomation and profile.autoAccept and not heldOff
end

local function IsTurnInOn()
	local profile = Profile()
	return profile.enableAutomation and profile.autoTurnIn and not heldOff
end

-- Automation switched off (ns.ApplyFeatureEvents, Core.lua): a Shift held before then doesn't count once it's back on
function questGiverAuto.OnSwitchedOff()
	heldOff = false
end

local function EndIfClosed()
	local questShown = QuestFrame and QuestFrame:IsShown()
	local gossipShown = GossipFrame and GossipFrame:IsShown()
	if not (questShown or gossipShown) then
		heldOff = false
	end
end

local function WatchForConversationEnd()
	if heldOff then
		C_Timer.After(CONVERSATION_END_DELAY, EndIfClosed)
	end
end

function questGiverAuto:OnGossipClosed()
	WatchForConversationEnd()
end

function questGiverAuto:OnQuestFinished()
	WatchForConversationEnd()
end

local function NoYield() end

--[[
	The Quests panel's Quest Types (Handling) and Quest Levels; Plan Ahead and localQuestRange don't
	apply. A quest the player added to the route (Zone Info's wanted pick-ups, a right-clicked Add to the Route)
	skips both, as on the route (Routes-Pick-Up-Rules.lua). A quest hidden from a giver's menu, or whose pick-up was
	ignored, is never taken, as the route leaves both out. Never without Routes and Questie, which those rules read
]]
local function WouldRoute(questID)
	local routes = ns.routes
	local helpers = routes and routes.pickUpHelpers
	if helpers and type(questID) == "number" and questID > 0 then
		if routes.IsQuestHidden(questID) or routes.skipped[questID .. ":pickUp"] then
			return false
		end
		local zoneInfoData = ns.zoneInfoData
		if routes.added[questID .. ":pickUp"] or (zoneInfoData and zoneInfoData.IsWanted(questID)) then
			return true
		end
	end
	local QuestieDB = helpers and type(questID) == "number" and questID > 0 and ns.ImportQuestieModule("QuestieDB")
	if type(QuestieDB) ~= "table" then
		return false
	end
	local settings = routes.Settings()
	local ok, handling = pcall(helpers.Handling, QuestieDB, questID, routes.PlayerZone() or 0, settings, NoYield)
	if not (ok and handling == helpers.ROUTE) then
		return false
	end
	local levelsOk, outside = pcall(helpers.IsOutsideLevels, QuestieDB, questID, settings)
	return levelsOk and not outside
end

-- Read-only, for Diagnostic Tools' Quest Log Context
function questGiverAuto.WouldAccept(questID)
	return WouldRoute(questID)
end

--------------------------------------------------------------------------------
-- The quest's own pages
--------------------------------------------------------------------------------

function questGiverAuto:OnQuestDetail()
	NoteShift()
	if IsAcceptOn() and WouldRoute(GetQuestID()) then
		AcceptQuest()
	end
end

-- Nothing open: another add-on's automatic click, such as Questie's or Leatrix Plus', may have closed the quest first
local function IsQuestOpen()
	return (GetQuestID() or 0) ~= 0
end

local TRADE_GOODS_CLASS = Enum and Enum.ItemClass and Enum.ItemClass.Tradegoods or 7

-- Whether the open quest takes a crafting material (cloth, leather, ore, herbs), by the item's class. Diagnostic Tools' Quest Log Context reads it too
function questGiverAuto.TakesTradeGoods()
	for index = 1, GetNumQuestItems() or 0 do
		local link = GetQuestItemLink("required", index)
		if link and select(6, C_Item.GetItemInfoInstant(link)) == TRADE_GOODS_CLASS then
			return true
		end
	end
	return false
end

function questGiverAuto:OnQuestProgress()
	NoteShift()
	if not IsQuestOpen() then
		return
	end
	-- A turn-in that costs gold or crafting materials stays open for the player
	if (GetQuestMoneyToGet() or 0) > 0 or questGiverAuto.TakesTradeGoods() then
		return
	end
	if IsTurnInOn() and IsQuestCompletable() then
		CompleteQuest()
	end
end

function questGiverAuto:OnQuestComplete()
	NoteShift()
	if not IsQuestOpen() then
		return
	end
	local choices = GetNumQuestChoices() or 0
	if IsTurnInOn() and choices <= 1 then
		GetQuestReward(choices)
	end
end

--------------------------------------------------------------------------------
-- A quest giver's list: a finished quest first, then one the route would pick up
--------------------------------------------------------------------------------

function questGiverAuto:OnGossipShow()
	NoteShift()
	local gossip = C_GossipInfo
	if not gossip then
		return
	end
	if IsTurnInOn() and gossip.GetActiveQuests and gossip.SelectActiveQuest then
		for _, quest in ipairs(gossip.GetActiveQuests() or {}) do
			if quest.isComplete and quest.questID then
				gossip.SelectActiveQuest(quest.questID)
				return
			end
		end
	end
	if IsAcceptOn() and gossip.GetAvailableQuests and gossip.SelectAvailableQuest then
		for _, quest in ipairs(gossip.GetAvailableQuests() or {}) do
			if WouldRoute(quest.questID) then
				gossip.SelectAvailableQuest(quest.questID)
				return
			end
		end
	end
end

function questGiverAuto:OnQuestGreeting()
	NoteShift()
	if IsTurnInOn() and GetNumActiveQuests and GetActiveTitle and SelectActiveQuest then
		for index = 1, GetNumActiveQuests() do
			local _, isComplete = GetActiveTitle(index)
			if isComplete then
				SelectActiveQuest(index)
				return
			end
		end
	end
	if IsAcceptOn() and GetNumAvailableQuests and GetAvailableQuestInfo and SelectAvailableQuest then
		for index = 1, GetNumAvailableQuests() do
			if WouldRoute(select(5, GetAvailableQuestInfo(index))) then
				SelectAvailableQuest(index)
				return
			end
		end
	end
end
