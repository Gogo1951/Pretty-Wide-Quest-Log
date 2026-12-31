local _, ns = ...

local GetClientHeader = ns.GetDiagnosticClientHeader
local CountKeys = ns.CountDiagnosticKeys

-- Every client: the quest log is a window of the add-on's own (Forever-Quest-Log.lua)
local OWN_WINDOW = ns.questLogIsOwnWindow == true
--[[
	Classic Era and TBC: QuestWatchFrame and its timed watch list for tracking (Classic-Tracking.lua), the older
	calls for some of the quest details (Quest-Details-Data.lua), and the docked map's explored areas only
	(Forever-Quest-Map.lua)
]]
local CLASSIC_ERA_OR_TBC = ns.FLAVOR == "Vanilla" or ns.FLAVOR == "TBC"
-- WoW Forever: the quest log calls by quest ID. The other clients have only the older calls by quest log index
local QUEST_ID_API = C_QuestLog.GetInfo ~= nil

--------------------------------------------------------------------------------
-- API Endpoints
--------------------------------------------------------------------------------

--[[
	Existence and shape checks only: read-only, no side effects, no protected
	calls. One row per API the add-on calls or replaces, and per Blizzard frame
	or table its files reach for at load, wherever it lives. Each client checks
	the shared rows plus its own quest log's: the window of the add-on's own,
	and the quest log calls by quest ID (WoW Forever) or by quest log index.
]]

local function Resolve(path)
	local value = _G
	for part in string.gmatch(path, "[^.]+") do
		if type(value) ~= "table" then
			return nil
		end
		value = value[part]
	end
	return value
end

local function Rows(kind, paths)
	local rows = {}
	for _, path in ipairs(paths) do
		rows[#rows + 1] = {
			path,
			function()
				return type(Resolve(path)) == kind
			end,
		}
	end
	return rows
end

-- A row another list already added is skipped, so an API two features share shows once
local appended = {}

local function Append(target, rows)
	for _, row in ipairs(rows) do
		if not appended[row[1]] then
			appended[row[1]] = true
			target[#target + 1] = row
		end
	end
end

local SHARED_FUNCTIONS = {
	"C_AddOns.GetAddOnMetadata",
	"C_AddOns.IsAddOnLoaded",
	"C_Seasons.GetActiveSeason",
	"C_Timer.After",
	"Settings.OpenToCategory",
	"hooksecurefunc",
	"GetQuestDifficultyColor",
	"GetQuestID",
	"QuestFrameProgressItems_Update",
	"QuestInfo_Display",
	"CreateFromMixins",
	"Mixin",
	"CreateFont",
	"PlaySound",
	-- The Zone Share Offer's alert sound (Zone-Share-Offer.lua)
	"PlaySoundFile",
	"GetCursorPosition",
	"IsMouseButtonDown",
	"tContains",
	"MapUtil.GetDisplayableMapForPlayer",
	"C_Map.GetMapInfo",
	"GetRealZoneText",
	"HideUIPanel",
	"GetActiveLevel",
	"GetAvailableLevel",
	"GetAvailableQuestInfo",
	"GetMaxPlayerLevel",
	"UnitLevel",
	"StaticPopup_Show",
	"StaticPopup_Hide",
	"C_ChatInfo.SendChatMessage",
	"C_ChatInfo.InChatMessagingLockdown",
	"GetTime",
	"UnitGUID",
	"UnitInRange",
	"UnitIsConnected",
	"UnitIsVisible",
	"C_Timer.NewTicker",
	"GetNumSubgroupMembers",
	"IsInGroup",
	"IsInRaid",
	"IsInInstance",
	"GetInstanceInfo",
	"C_Map.GetAreaInfo",
	"C_Map.GetMapArtID",
	"C_Map.GetMapArtLayers",
	"C_MapExplorationInfo.GetExploredMapTextures",
	"QuestLogPushQuest",
	"ExpandQuestHeader",
	"C_QuestLog.IsQuestFlaggedCompleted",
	"InCombatLockdown",
	"ReloadUI",
	"GameTooltip_Hide",
	-- The map's OnShow calls Blizzard's own (Quest-Map.lua); the quest giver tags hook the gossip buttons' Setup (Quest-Giver.lua)
	"MapCanvasMixin.OnShow",
	"GossipSharedAvailableQuestButtonMixin.Setup",
	"GossipSharedActiveQuestButtonMixin.Setup",
	-- The Example lines ask for a sample quest's title that hasn't loaded (Options-Group-Questing.lua)
	"C_QuestLog.RequestLoadQuestByID",
	-- The name a failed share's whisper goes to when the party frame has none yet (Announcements.lua)
	"GetPlayerInfoByGUID",
	-- Where the player is on the quest log's map without Questie (Player-Map-Pin.lua), and Routes' positions
	"C_Map.GetPlayerMapPosition",
	-- Zone Info's zone menu, solid box, columns, item rows and Ask for Shares on LFG (Zone-Info.lua, Zone-Info-Zone-Menu.lua)
	"C_Map.GetMapChildrenInfo",
	-- Things to Bring's names, links, bag counts and icons, read with no fallback, and an item asked for while it loads
	"C_Item.GetItemInfo",
	"C_Item.GetItemCount",
	"C_Item.GetItemIconByID",
	"C_Item.RequestLoadItemDataByID",
	-- A Things to Bring item's name in its quality color, with no fallback (Zone-Info.lua)
	"C_Item.GetItemQualityColor",
	"GetChannelName",
	"ScrollUtil.InitScrollFrameWithScrollBar",
	"IsModifiedClick",
	"debugprofilestop",
	-- The Complete Quest page's reward chosen before the player clicks (Quest-Reward-Pick.lua)
	"GetNumQuestChoices",
	"GetQuestItemInfo",
	"GetQuestItemLink",
	"QuestInfo_GetRewardButton",
	"QuestInfoItem_OnClick",
}

-- The quest giver window's pieces, the quest text fonts, and the mixins the map's canvas is built from
local SHARED_TABLES = {
	"Enum.SeasonID",
	"QuestDifficultyColors",
	"SOUNDKIT",
	"UIErrorsFrame",
	"QuestTitleFont",
	"QuestFontNormalSmall",
	"QuestInfoRewardsFrame",
	-- Blizzard's glow on the chosen reward, hidden under this add-on's (Quest-Reward-Pick.lua)
	"QuestInfoItemHighlight",
	"QuestInfoDescriptionText",
	-- The quest text's fade, put right as the quest giver's page shows (Quest-Giver.lua)
	"QuestFrameDetailPanel",
	"QuestDetailScrollChildFrame",
	"QuestProgressScrollChildFrame",
	"QuestProgressText",
	"QuestProgressRequiredItemsText",
	"QuestRewardScrollChildFrame",
	"MapCanvasMixin",
	"MapExplorationDataProviderMixin",
	"MapCanvasDataProviderMixin",
	"MapCanvasPinMixin",
	"GossipSharedAvailableQuestButtonMixin",
	"GossipSharedActiveQuestButtonMixin",
	"QuestFrameGreetingPanel",
	"QuestProgressRequiredMoneyText",
	"QuestProgressItem1",
	"QuestProgressScrollFrame",
	"QuestInfoRewardsFrame.XPFrame.ValueText",
	"QuestInfoFrame",
	"QUEST_TEMPLATE_REWARD",
	"StaticPopupDialogs",
	"GameTooltip",
	-- The chat colors the Example lines take; without it they fall back to the default colors
	"ChatTypeInfo",
}

--[[
	The quest giver and gossip pages Quest Giver Window Cleanup restyles (Quest-Giver-Pages.lua, Gossip.lua,
	Quest-Rewards.lua), and the QuestInfo pieces it spaces (Quest-Giver.lua) and restyles
	(Quest-Info-Style.lua). Each of Gossip.lua's and Quest-Rewards.lua's, and each QuestInfo piece, is
	skipped where the client lacks it, leaving that piece as Blizzard drew it
]]
local GIVER_PAGE_TABLES = {
	"GreetingText",
	"QuestGreetingFrameHorizontalBreak",
	"CurrentQuestsText",
	"AvailableQuestsText",
	"QuestProgressTitleText",
	"GossipGreetingTextMixin",
	-- The gossip options' line spacing (Gossip.lua)
	"GossipOptionButtonMixin",
	"GossipFrame.GreetingPanel.ScrollBox",
	"ScrollBoxConstants",
	"QuestGreetingScrollChildFrame",
	"QuestInfoTitleHeader",
	"QuestInfoObjectivesText",
	"QuestInfoRewardText",
	"QuestInfoDescriptionHeader",
	"QuestInfoObjectivesHeader",
	"QuestInfoSpecialObjectivesFrame",
	"QuestInfoGroupSize",
	"QuestInfoTimerFrame",
	"QuestInfoObjectivesFrame",
	"QuestInfoSpacerFrame",
}

local GIVER_PAGE_FUNCTIONS = {
	"GossipGreetingTextMixin.Setup",
	"GossipOptionButtonMixin.Setup",
	-- The gossip list update the greeting's measuring copy is styled after, and the relayout it may need (Gossip.lua)
	"GossipFrame.Update",
	"GossipFrame.GreetingPanel.ScrollBox.GetDataProvider",
	"GossipFrame.GreetingPanel.ScrollBox.FullUpdate",
	"QuestProgressScrollFrame.UpdateScrollChildRect",
	"MoneyFrame_Update",
	-- The template entries the spacing tells each QuestInfo piece apart by (Quest-Giver.lua)
	"QuestInfo_ShowTitle",
	"QuestInfo_ShowDescriptionText",
	"QuestInfo_ShowObjectivesText",
	"QuestInfo_ShowRewardText",
	"QuestInfo_ShowDescriptionHeader",
	"QuestInfo_ShowObjectivesHeader",
	"QuestInfo_ShowRewards",
	"QuestInfo_ShowSpecialObjectives",
	"QuestInfo_ShowGroupSize",
	"QuestInfo_ShowTimer",
	"QuestInfo_ShowObjectives",
	"QuestInfo_ShowSpacer",
}

--[[
	Accept Quests and Turn in Quests (Quest-Giver-Auto.lua): the quest's own pages, a gossip list, and a quest
	greeting's list; a list's calls missing leave that list to the player
]]
local QUEST_GIVER_AUTO_FUNCTIONS = {
	"AcceptQuest",
	"CompleteQuest",
	-- A turn-in that costs gold or crafting materials waits for the player, read with no fallback
	"GetQuestMoneyToGet",
	"GetNumQuestItems",
	"C_Item.GetItemInfoInstant",
	"GetQuestReward",
	"IsQuestCompletable",
	"GetNumQuestChoices",
	"IsShiftKeyDown",
	"C_GossipInfo.GetActiveQuests",
	"C_GossipInfo.SelectActiveQuest",
	"C_GossipInfo.GetAvailableQuests",
	"C_GossipInfo.SelectAvailableQuest",
	"GetNumActiveQuests",
	"GetActiveTitle",
	"SelectActiveQuest",
	"GetNumAvailableQuests",
	"GetAvailableQuestInfo",
	"SelectAvailableQuest",
}

-- The rewards heading spaced under the quest text: the rewards block's own, or Blizzard's global one
local REWARDS_HEADING_ROUTE = {
	"QuestInfoRewardsFrame.Header or QuestInfoRewardsHeader",
	function()
		return type(Resolve("QuestInfoRewardsFrame.Header")) == "table" or type(QuestInfoRewardsHeader) == "table"
	end,
}

--[[
	The General panel's Set Key button (Key-Bindings.lua): the Settings panel's Key Bindings category, or
	the older KeyBindingFrame, loaded on demand. Without either, a chat line says where the list is
]]
local KEY_BINDINGS_ROUTE = {
	"Settings.OpenToCategory with a Key Bindings category, or KeyBindingFrame",
	function()
		local settings = type(Resolve("Settings.OpenToCategory")) == "function"
			and (
				Resolve("Settings.KEYBINDINGS_CATEGORY_ID") ~= nil
				or type(Resolve("SettingsPanel.GetCategoryList")) == "function"
			)
		return settings
			or type(Resolve("KeyBindingFrame")) == "table"
			or type(Resolve("KeyBindingFrame_LoadUI")) == "function"
	end,
}

-- The turn-in line's money (Turn-In-Line.lua): the coin icons call, or the global where a client lacks it
local TURN_IN_MONEY_ROUTE = {
	"C_CurrencyInfo.GetCoinTextureString or GetCoinTextureString",
	function()
		return type(Resolve("C_CurrencyInfo.GetCoinTextureString")) == "function"
			or type(Resolve("GetCoinTextureString")) == "function"
	end,
}

--[[
	Routes (Features/Routes): the player's zone, position, facing, corpse and flight path, the map's
	full-size setting, planning a few milliseconds a frame, and the world map the route draws on. The
	corpse, the deepest map at it and short party names each go without where the client lacks them
]]
local ROUTES_FUNCTIONS = {
	"C_Map.GetBestMapForUnit",
	"GetPlayerFacing",
	"UnitIsGhost",
	"UnitOnTaxi",
	"GetCVarBool",
	"SetCVar",
	"debugprofilestop",
	"C_Timer.NewTimer",
	"WorldMapFrame.AddDataProvider",
	"C_DeathInfo.GetCorpseMapPosition",
	"C_Map.GetMapInfoAtPosition",
	"Ambiguate",
	"GetNumGroupMembers",
	-- A timed quest's time left under its title on the Quest Arrow (Routes-Arrow-List.lua)
	"SecondsToTime",
	--[[
		The flight paths a flight map shows as known, and the flight master the player talks to; the map's
		ID and each node's place on it are only read where the client has them (Routes-Flights.lua)
	]]
	"C_TaxiMap.GetAllTaxiNodes",
	"UnitGUID",
	"GetTaxiMapID",
	"TaxiNodePosition",
	-- Each flight path's name on the route, read off the zone's flight paths; without it the line names the flight master
	"C_TaxiMap.GetTaxiNodesForMap",
	-- Where a zone's disc sits on a continent's or the world's map (Routes-Map-Zones.lua)
	"C_Map.GetMapRectOnMap",
	-- A city gate's marker art; without the atlas the marker takes its usual icon (Routes-Stop-Look.lua)
	"C_Texture.GetAtlasInfo",
	-- The bags read for a quest item that runs out; without them no item counts as timed (Routes-Timed-Items.lua)
	"C_Container.GetContainerNumSlots",
	"C_Container.GetContainerItemID",
	-- Where the player heads is noted only while alive (Routes-Heading.lua)
	"UnitIsDeadOrGhost",
	-- The Hearthstone's town, and the zone and subzone names its spot is noted in (Routes-Hearth.lua)
	"GetBindLocation",
	"GetSubZoneText",
	"GetZoneText",
	-- Whether the player is in a cave or on the hill over it, and where the caves lie in the world (Routes-Caves.lua)
	"IsIndoors",
	"C_Map.GetWorldPosFromMapPos",
	"CreateVector2D",
}

-- The font a tooltip's objective checks are set in (Routes-Map-Tooltip.lua)
local ROUTES_TABLES = {
	"GameTooltipText",
	-- Which flight paths a flight map shows as known and as the one you're at; without it, the usual numbers (Routes-Flights.lua)
	"Enum.FlightPathState",
}

-- How a map from Questie's database is matched to the player's zone (Routes-Questie.lua), and an instance's map told apart (Routes-Geography.lua)
local ROUTES_NUMBERS = {
	"Enum.UIMapType.Micro",
	"Enum.UIMapType.Dungeon",
}

--[[
	How many quests the log takes, so pick-ups stop short of a full log: the call, the global, or Classic's 20
	(Routes-Pick-Ups.lua); and Blizzard's quest markers and objective areas on the world map, which the route
	hides for what it shows, each layer only where the client has it (Routes-Map-Blizzard-Quests.lua)
]]
local ROUTES_ROUTES = {
	{
		"C_QuestLog.GetMaxNumQuestsCanAccept or MAX_QUESTS",
		function()
			return type(Resolve("C_QuestLog.GetMaxNumQuestsCanAccept")) == "function" or tonumber(MAX_QUESTS) ~= nil
		end,
	},
	{
		"QuestDataProviderMixin or QuestBlobDataProviderMixin",
		function()
			return type(Resolve("QuestDataProviderMixin")) == "table"
				or type(Resolve("QuestBlobDataProviderMixin")) == "table"
		end,
	},
}

--[[
	Zone Info (Zone-Info.lua): Shift-click linking an item in chat, and Ask for Shares on LFG opening the chat
	box, each through whichever call the client has
]]
local ZONE_INFO_ROUTES = {
	{
		"ChatFrameUtil.InsertLink or ChatEdit_InsertLink",
		function()
			return type(Resolve("ChatFrameUtil.InsertLink")) == "function"
				or type(Resolve("ChatEdit_InsertLink")) == "function"
		end,
	},
	{
		"ChatFrameUtil.OpenChat or ChatFrame_OpenChat",
		function()
			return type(Resolve("ChatFrameUtil.OpenChat")) == "function"
				or type(Resolve("ChatFrame_OpenChat")) == "function"
		end,
	},
}

-- The timed quests that go first: WoW Forever's call by quest ID, or the older timer calls (Routes-Questie.lua)
local TIMED_QUESTS_ROUTE = {
	"C_QuestLog.GetQuestTimers, or GetQuestTimers with GetQuestIndexForTimer",
	function()
		return type(Resolve("C_QuestLog.GetQuestTimers")) == "function"
			or (type(Resolve("GetQuestTimers")) == "function" and type(Resolve("GetQuestIndexForTimer")) == "function")
	end,
}

--[[
	The Quest Arrow's Use Item buttons (Routes-Arrow-Items.lua, Routes-Arrow-Item-Choice.lua): the item calls
	under C_Item and C_Container, which they make with no fallback (the count and icon calls, which Zone
	Info makes too, are shared rows above), and the key binding's lookups. The client's own quest item
	(GetQuestLogSpecialItemInfo) is only from Wrath on, so Routes Context reports it rather than a row
	requiring it
]]
local ITEM_BUTTON_FUNCTIONS = {
	"CreateFrame",
	"GetBindingKey",
	"GetBindingText",
	"UnitIsFriend",
	"C_Item.GetItemSpell",
	"C_Item.IsItemInRange",
	"C_Item.IsEquippableItem",
	"C_Item.GetItemInfoInstant",
	"C_Container.GetItemCooldown",
}

--[[
	Whether the game's own quest log still has a quest Questie lists, for a turn-in (Routes-Questie.lua):
	either call, and without both Questie's log stands
]]
local ON_QUEST_ROUTE = {
	"C_QuestLog.IsOnQuest or GetQuestLogIndexByID",
	function()
		return type(Resolve("C_QuestLog.IsOnQuest")) == "function"
			or type(Resolve("GetQuestLogIndexByID")) == "function"
	end,
}

-- The quest log index calls Share Quests (Classic-Zone-Actions.lua) and these reports read the log with
local LOG_INDEX_FUNCTIONS = {
	"QuestLog_Update",
	"GetNumQuestLogEntries",
	"GetQuestLogTitle",
	"GetQuestLogSelection",
	"GetQuestTagInfo",
	"GetNumQuestLeaderBoards",
	"IsQuestWatched",
	"GetNumQuestWatches",
	"SelectQuestLogEntry",
	"GetQuestLogPushable",
	"CollapseQuestHeader",
	"SetAbandonQuest",
}

--[[
	Classic Era and TBC: tracking through QuestWatchFrame (Classic-Tracking.lua), the quest giver's greeting
	page (Quest-Giver-Pages.lua), and the quest details' group size, reward spell and reward item IDs where the
	newer calls are missing (Quest-Details-Data.lua); without the last four, those are left out
]]
local CLASSIC_FUNCTIONS = {
	"QuestWatch_Update",
	"AutoQuestWatch_Insert",
	"QuestFrameGreetingPanel_OnShow",
	"GetQuestLogGroupNum",
	"GetQuestLogRewardSpell",
	"GameTooltip.SetQuestLogRewardSpell",
	"GetQuestLogItemLink",
}

local CLASSIC_TABLES = {
	"QUEST_WATCH_LIST",
}

-- The window of its own on every client (Forever-Quest-Log.lua and the files after it)
local OWN_WINDOW_FUNCTIONS = {
	-- Who in the party has a quest, on a quest row's tooltip (Forever-Quest-List.lua)
	"GetUnitName",
	"GetNumQuestLeaderBoards",
	"GetQuestLogLeaderBoard",
	-- Search matches objectives too where the client has this; else names and zones only (Forever-Quest-List-Entries.lua)
	"C_QuestLog.GetQuestObjectives",
	-- Classic-Quest-Log-Key.lua hooks it only where the client has it
	"ToggleQuestLog",
	-- The quest details' data and reward tooltips (Quest-Details-Data.lua, Forever-Quest-Details.lua)
	"GetQuestLogQuestText",
	"GetQuestLogTimeLeft",
	"GetNumQuestLogChoices",
	"GetQuestLogChoiceInfo",
	"GetNumQuestLogRewards",
	"GetQuestLogRewardInfo",
	"GetQuestLogRewardMoney",
	"GetQuestLogRewardXP",
	"GetQuestLogItemLink",
	-- How far Mists looks for currency rewards, whose indexes can skip; without it, only as far as the quest's count (Quest-Details-Data.lua)
	"GetMaxRewardCurrencies",
	-- Reward spells, left out where the client lacks these or the spell is already known (Quest-Details-Data.lua)
	"C_QuestInfoSystem.GetQuestRewardSpells",
	"C_QuestInfoSystem.GetQuestRewardSpellInfo",
	"C_SpellBook.IsSpellInSpellBook",
	-- A reward item loading late (Forever-Quest-Details-Rewards.lua)
	"Item.CreateFromItemID",
	"SecondsToTime",
	"IsModifiedClick",
	"HandleModifiedItemClick",
	-- A possible reward's tooltip, on a quest opened from its chain (Forever-Quest-Details-Rewards.lua)
	"GameTooltip.SetItemByID",
	"CreateScrollBoxListLinearView",
	"CreateDataProvider",
	"ScrollUtil.InitScrollBoxListWithScrollBar",
	"ScrollUtil.InitScrollFrameWithScrollBar",
	"IsCurrentQuestFailed",
	"ShowUIPanel",
	"GetUIPanel",
	"IsShiftKeyDown",
	-- The quest log key, bound over to the window's own button (Quest-Log-Key.lua)
	"GetBindingKey",
	"ClearOverrideBindings",
	"SetOverrideBindingClick",
}

local OWN_WINDOW_TABLES = {
	"RAID_CLASS_COLORS",
	"QuestFrame",
	-- The quest details' text font (Forever-Quest-Details.lua), and the spell book a known reward spell is looked up in
	"QuestFont",
	"Enum.SpellBookSpellBank",
	"ITEM_QUALITY_COLORS",
	-- A quest row's color on hover in Zone Info; without it, its own color (Zone-Info.lua)
	"QuestDifficultyHighlightColors",
	"ScrollBoxConstants",
	"UIPanelWindows",
	"UISpecialFrames",
}

-- The quest details' headings and reward lines (Forever-Quest-Details.lua) and the quest chain bar's Back (Quest-Chain.lua), Blizzard's own words
local OWN_WINDOW_STRINGS = {
	"BACK",
	"QUEST_DESCRIPTION",
	"QUEST_REWARDS",
	"REWARD_CHOICES",
	"REWARD_ITEMS",
	"REWARD_ITEMS_ONLY",
	"REWARD_SPELL",
	"EXPERIENCE_COLON",
	"TIME_REMAINING",
	"REQUIRED_MONEY",
	"QUEST_SUGGESTED_GROUP_NUM",
}

-- The quest giver window's gold and experience, placed like the quest details' (Forever-Quest-Giver.lua, WoW Forever and Mists)
local QUEST_INFO_GIVER_TABLES = {
	"QuestInfoRewardsFrame.MoneyFrame",
	"QuestInfoRewardsFrame.ItemReceiveText",
	"QuestInfoRewardsFrame.XPFrame.ReceiveText",
}

--[[
	The quest details' required money and fixed currency rewards, each through whichever call the client
	has (Quest-Details-Data.lua); without one, the line or the currencies are left out. A shift-click on a
	quest row links it in chat through whichever call the client has (Forever-Quest-List.lua)
]]
local OWN_WINDOW_ROUTES = {
	-- The count beside the window's title: the client's own limit, Blizzard's constant, or Classic Era's 20 (Forever-Quest-Log.lua)
	{
		"C_QuestLog.GetMaxNumQuestsCanAccept or MAX_QUESTLOG_QUESTS",
		function()
			return type(Resolve("C_QuestLog.GetMaxNumQuestsCanAccept")) == "function"
				or tonumber(MAX_QUESTLOG_QUESTS) ~= nil
		end,
	},
	{
		"ChatFrameUtil.TryInsertQuestLinkForQuestID, or ChatEdit_InsertLink with ChatFrameUtil.GetActiveWindow or ChatEdit_GetActiveWindow",
		function()
			return type(Resolve("ChatFrameUtil.TryInsertQuestLinkForQuestID")) == "function"
				or (
					type(Resolve("ChatEdit_InsertLink")) == "function"
					and (
						type(Resolve("ChatFrameUtil.GetActiveWindow")) == "function"
						or type(Resolve("ChatEdit_GetActiveWindow")) == "function"
					)
				)
		end,
	},
	-- The reward and required money's coin text (Forever-Quest-Details.lua)
	{
		"C_CurrencyInfo.GetCoinTextureString or GetCoinTextureString",
		function()
			return type(Resolve("C_CurrencyInfo.GetCoinTextureString")) == "function"
				or type(Resolve("GetCoinTextureString")) == "function"
		end,
	},
	{
		"C_QuestLog.GetRequiredMoney or GetQuestLogRequiredMoney",
		function()
			return type(Resolve("C_QuestLog.GetRequiredMoney")) == "function"
				or type(Resolve("GetQuestLogRequiredMoney")) == "function"
		end,
	},
	{
		"C_QuestInfoSystem.GetQuestRewardCurrencies, or GetQuestLogRewardCurrencyInfo with GetNumQuestLogRewardCurrencies",
		function()
			return type(Resolve("C_QuestInfoSystem.GetQuestRewardCurrencies")) == "function"
				or (
					type(Resolve("GetQuestLogRewardCurrencyInfo")) == "function"
					and type(Resolve("GetNumQuestLogRewardCurrencies")) == "function"
				)
		end,
	},
	-- A failed quest's title in the details; Classic Era has only the word (Forever-Quest-Details.lua)
	{
		"QUEST_TITLE_FORMAT_FAILED or FAILED",
		function()
			return type(QUEST_TITLE_FORMAT_FAILED or FAILED) == "string"
		end,
	},
}

--[[
	The window's frame (Forever-Quest-Log.lua): Blizzard's portrait frame where the client has the template,
	else a dark dialog frame; its two panes on whichever inset template the client has; the book icon in the
	portrait ring through whichever call the client has
]]
local function HasTemplate(template)
	return ns.HasTemplate(template) == true
end

local OWN_WINDOW_FRAME_ROUTES = {
	{
		"C_XMLUtil.GetTemplateInfo",
		function()
			return type(Resolve("C_XMLUtil.GetTemplateInfo")) == "function"
		end,
	},
	{
		"PortraitFrameTemplate",
		function()
			return HasTemplate("PortraitFrameTemplate")
		end,
	},
	{
		"InsetFrameTemplate3 or InsetFrameTemplate",
		function()
			return HasTemplate("InsetFrameTemplate3") or HasTemplate("InsetFrameTemplate")
		end,
	},
	{
		"PortraitFrameMixin.SetPortraitToAsset or SetPortraitToTexture",
		function()
			return type(Resolve("PortraitFrameMixin.SetPortraitToAsset")) == "function"
				or type(Resolve("SetPortraitToTexture")) == "function"
		end,
	},
}

--[[
	WoW Forever's quest log calls by quest ID (Quest-Log-API.lua, Share-Needs.lua, Forever-Tracking.lua,
	Forever-Zone-Actions.lua)
]]
local QUEST_ID_FUNCTIONS = {
	"C_QuestLog.GetInfo",
	"C_QuestLog.GetNumQuestLogEntries",
	"C_QuestLog.GetQuestTagInfo",
	"GetActiveQuestID",
	"C_QuestLog.IsEliteQuest",
	"C_QuestLog.IsComplete",
	"C_QuestLog.IsFailed",
	"C_QuestLog.GetTitleForQuestID",
	"C_QuestLog.GetLogIndexForQuestID",
	"C_QuestLog.GetHeaderIndexForQuest",
	"C_QuestLog.GetSelectedQuest",
	"C_QuestLog.SetSelectedQuest",
	"C_QuestLog.GetNextWaypointText",
	"C_QuestLog.AddQuestWatch",
	"C_QuestLog.RemoveQuestWatch",
	"C_QuestLog.GetNumQuestWatches",
	"C_QuestLog.CanAbandonQuest",
	"C_QuestLog.IsPushableQuest",
	"C_QuestLog.IsUnitOnQuest",
	"C_QuestLog.IsQuestDisabledForSession",
	"C_PlayerInfo.GetContentDifficultyQuestForPlayer",
	"GetDifficultyColor",
	"HaveQuestData",
	"CollapseQuestHeader",
	"QuestUtils_IsQuestWatched",
	"QuestUtil.CanRemoveQuestWatch",
	"QuestMapQuestOptions_AbandonQuest",
	"QuestMapQuestOptions_ShareQuest",
	"GetQuestLink",
	-- The quest details' group size, and a reward choice that's a currency (Quest-Details-Data.lua)
	"C_QuestLog.GetSuggestedGroupSize",
	"GetQuestLogChoiceInfoLootType",
	"C_QuestLog.GetQuestRewardCurrencyInfo",
}

local QUEST_ID_TABLES = {
	"QuestFrameGreetingPanel.titleButtonPool",
}

-- The window on Classic Era, TBC and Mists, over the quest log index calls above (Quest-Log-API.lua, Classic-Tracking.lua)
local INDEX_WINDOW_FUNCTIONS = {
	"AddQuestWatch",
	"RemoveQuestWatch",
	"CanAbandonQuest",
	"GetAbandonQuestItems",
	"GetAbandonQuestName",
}

-- Mists' tracker, redrawn after a watch change (Classic-Tracking.lua), and whether to show a quest's rewards (Quest-Details-Data.lua)
local MISTS_WINDOW_FUNCTIONS = {
	"WatchFrame_Update",
	"C_QuestLog.ShouldShowQuestRewards",
}

-- Blizzard's quest details window on Mists, which the window takes over from too (Classic-Quest-Log-Key.lua)
local INDEX_WINDOW_TABLES = {
	"QuestLogDetailFrame",
}

local function IsFunction(path)
	return type(Resolve(path)) == "function"
end

-- Every client but WoW Forever takes whichever call it has (Quest-Log-API.lua), so either one passes
local QUEST_LOOKUP_ROUTES = {
	{
		"C_QuestLog.IsUnitOnQuest or IsUnitOnQuest",
		function()
			return IsFunction("C_QuestLog.IsUnitOnQuest") or IsFunction("IsUnitOnQuest")
		end,
	},
	{
		"C_QuestLog.GetTitleForQuestID or C_QuestLog.GetQuestInfo",
		function()
			return IsFunction("C_QuestLog.GetTitleForQuestID") or IsFunction("C_QuestLog.GetQuestInfo")
		end,
	},
	{
		"C_QuestLog.GetQuestTagInfo with C_QuestLog.IsEliteQuest, or GetQuestTagInfo",
		function()
			if C_QuestLog.GetQuestTagInfo then
				return IsFunction("C_QuestLog.IsEliteQuest")
			end
			return IsFunction("GetQuestTagInfo")
		end,
	},
}

-- The map's layers beside the window and the shown quest's marker (Forever-Quest-Map.lua), but on Classic Era and TBC
local OWN_WINDOW_MAP_FUNCTIONS = {
	"GetQuestUiMapID",
	"C_QuestLog.GetQuestsOnMap",
	-- Stops clicks on Blizzard's entrance and flight point pins, which would super-track from add-on code
	"MapCanvasMixin.AddGlobalPinMouseActionHandler",
}

local OWN_WINDOW_MAP_TABLES = {
	"QuestBlobDataProviderMixin",
	"MapCanvasMixin.MouseAction",
	-- The dungeon entrance and flight point layers, each added only where the client has it
	"DungeonEntranceDataProviderMixin",
	"FlightPointDataProviderMixin",
}

-- WoW Forever's next waypoint for the marker, and its takeover from Blizzard's map (Forever-Quest-Map.lua, Forever-Quest-Log-Key.lua)
local FOREVER_MAP_FUNCTIONS = {
	"QuestMapFrame_OpenToQuestDetails",
	"C_QuestLog.GetNextWaypointForMap",
}

ns.DIAGNOSTIC_API_CHECKS = {}
Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", SHARED_FUNCTIONS))
Append(ns.DIAGNOSTIC_API_CHECKS, Rows("table", SHARED_TABLES))
-- The window title's lead (Window.lua)
Append(ns.DIAGNOSTIC_API_CHECKS, Rows("string", { "QUEST_LOG" }))
-- Group chat goes to the instance group only where this exists; without it, raid or party (Announcements.lua)
Append(ns.DIAGNOSTIC_API_CHECKS, Rows("number", { "LE_PARTY_CATEGORY_INSTANCE" }))
-- The party read leaves out a member whose answers are secret only where this exists; without it, all are readable (Dungeon-Quests.lua)
Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", { "issecretvalue" }))
Append(ns.DIAGNOSTIC_API_CHECKS, Rows("table", GIVER_PAGE_TABLES))
Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", GIVER_PAGE_FUNCTIONS))
Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", QUEST_GIVER_AUTO_FUNCTIONS))
Append(ns.DIAGNOSTIC_API_CHECKS, { REWARDS_HEADING_ROUTE, TURN_IN_MONEY_ROUTE, KEY_BINDINGS_ROUTE })
Append(ns.DIAGNOSTIC_API_CHECKS, ZONE_INFO_ROUTES)
-- Zone Info's zone menu lists each continent's zones (Zone-Info-Zone-Menu.lua), and Routes matches a continent's map
Append(ns.DIAGNOSTIC_API_CHECKS, Rows("number", { "Enum.UIMapType.Continent", "Enum.UIMapType.Zone" }))
-- How far into the quest text the quest giver window's fade starts; without it, 30 (Quest-Giver.lua)
Append(ns.DIAGNOSTIC_API_CHECKS, Rows("number", { "QUEST_DESCRIPTION_GRADIENT_LENGTH" }))
-- Quest Tooltips (Questie-Tooltips.lua, Questie-Tooltips-Minimap.lua): the tooltip and minimap they hook at load, and the party reads it makes with no fallback
Append(ns.DIAGNOSTIC_API_CHECKS, Rows("table", { "GameTooltip", "Minimap" }))
Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", { "Ambiguate", "GetUnitName", "UnitInParty" }))
-- Routes is one TOC line (Routes.xml), so a release can leave it out
if ns.routes then
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", ROUTES_FUNCTIONS))
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("table", ROUTES_TABLES))
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("number", ROUTES_NUMBERS))
	-- The line that marks the flight master the player talks to as known (Routes-Flights.lua)
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("string", { "ERR_NEWTAXIPATH" }))
	Append(ns.DIAGNOSTIC_API_CHECKS, { TIMED_QUESTS_ROUTE, ON_QUEST_ROUTE })
	Append(ns.DIAGNOSTIC_API_CHECKS, ROUTES_ROUTES)
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", ITEM_BUTTON_FUNCTIONS))
end
-- The map's frame, built in Features/Quest-Map.xml, which only a client with the map lists (Quest-Map.lua)
if ns.hasQuestMap then
	Append(
		ns.DIAGNOSTIC_API_CHECKS,
		Rows("table", {
			"PrettyWideQuestLogMapFrame",
			"PrettyWideQuestLogMapFrame.ScrollContainer",
		})
	)
	-- The map always shows the whole zone: the mouse wheel never zooms it (Quest-Map.lua)
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("number", { "MAP_CANVAS_MOUSE_WHEEL_ZOOM_BEHAVIOR_NONE" }))
	-- The world map the map opens on where your zone has none to show; without it, the map stays blank (Quest-Map.lua)
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", { "C_Map.GetFallbackWorldMapID" }))
end
if OWN_WINDOW then
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", OWN_WINDOW_FUNCTIONS))
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("table", OWN_WINDOW_TABLES))
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("string", OWN_WINDOW_STRINGS))
	Append(ns.DIAGNOSTIC_API_CHECKS, OWN_WINDOW_ROUTES)
	Append(ns.DIAGNOSTIC_API_CHECKS, OWN_WINDOW_FRAME_ROUTES)
	-- The window title's count once the log holds more than it should (Forever-Quest-Log.lua)
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("string", { "RED_FONT_COLOR_CODE" }))
	if ns.LayOutQuestGiverPage then
		Append(ns.DIAGNOSTIC_API_CHECKS, Rows("table", QUEST_INFO_GIVER_TABLES))
	end
	-- The count beside the window's title, read as the file loads (Forever-Quest-Log.lua), and the list's tag
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("string", { "QUEST_LOG_COUNT_TEMPLATE", "PARENS_TEMPLATE" }))
	--[[
		The list's tag for an elite quest with no tag name (Forever-Quest-List.lua), and a watch change's
		refusal in combat (Forever-Tracking.lua, Classic-Tracking.lua)
	]]
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("string", { "ELITE", "ERR_NOT_IN_COMBAT" }))
end
if QUEST_ID_API then
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", QUEST_ID_FUNCTIONS))
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("table", QUEST_ID_TABLES))
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("number", { "Constants.QuestWatchConsts.MAX_QUEST_WATCHES" }))
	-- The next waypoint line's format in the quest details; without it, the waypoint shows bare (Forever-Quest-Details.lua)
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("string", { "WAYPOINT_OBJECTIVE_FORMAT_OPTIONAL" }))
else
	Append(ns.DIAGNOSTIC_API_CHECKS, QUEST_LOOKUP_ROUTES)
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", LOG_INDEX_FUNCTIONS))
	-- Share Quests redraws Blizzard's quest log only while it's open
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("table", { "QuestLogFrame" }))
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("number", { "MAX_WATCHABLE_QUESTS" }))
	if OWN_WINDOW then
		Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", INDEX_WINDOW_FUNCTIONS))
		Append(ns.DIAGNOSTIC_API_CHECKS, Rows("string", { "QUEST_WATCH_TOO_MANY" }))
		if CLASSIC_ERA_OR_TBC then
			Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", CLASSIC_FUNCTIONS))
			Append(ns.DIAGNOSTIC_API_CHECKS, Rows("table", CLASSIC_TABLES))
			Append(ns.DIAGNOSTIC_API_CHECKS, Rows("number", { "QUEST_WATCH_NO_EXPIRE" }))
			-- A quest QuestWatchFrame can't take, as Blizzard's own shift-click says (Classic-Tracking.lua)
			Append(ns.DIAGNOSTIC_API_CHECKS, Rows("string", { "QUEST_WATCH_NO_OBJECTIVES" }))
		else
			Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", MISTS_WINDOW_FUNCTIONS))
			Append(ns.DIAGNOSTIC_API_CHECKS, Rows("table", INDEX_WINDOW_TABLES))
		end
	end
end
if OWN_WINDOW and QUEST_ID_API then
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", { "C_QuestLog.ShouldShowQuestRewards" }))
end
-- A quest's honor reward in the quest details on TBC (Quest-Details-Data.lua)
if OWN_WINDOW and ns.FLAVOR == "TBC" then
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", { "GetQuestLogRewardHonor" }))
end
if OWN_WINDOW and ns.hasQuestMap and not CLASSIC_ERA_OR_TBC then
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", OWN_WINDOW_MAP_FUNCTIONS))
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("table", OWN_WINDOW_MAP_TABLES))
	if QUEST_ID_API then
		Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", FOREVER_MAP_FUNCTIONS))
		-- The micro menu button and tracker clicks open it first, and the window takes over from it; Mists has no fog layer to draw
		Append(
			ns.DIAGNOSTIC_API_CHECKS,
			Rows("table", { "WorldMapFrame", "FogOfWarDataProviderMixin", "FogOfWarFrameMixin" })
		)
	end
end
-- TBC's daily quests: the list's daily tag, left out where this is nil (Quest-Log-API.lua, Forever-Quest-List.lua)
if OWN_WINDOW and ns.MARKS_DAILY_QUESTS then
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("number", { "LE_QUEST_FREQUENCY_DAILY" }))
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("string", { "DAILY", "DAILY_QUEST_TAG_TEMPLATE" }))
	-- The daily reset line under a daily quest's title (Quest-Details-Data.lua, Forever-Quest-Details.lua)
	Append(ns.DIAGNOSTIC_API_CHECKS, Rows("function", { "GetQuestResetTime", "SecondsToTime" }))
end

--------------------------------------------------------------------------------
-- Data Sources
--------------------------------------------------------------------------------

--[[
	One entry per data file, and one report row per entry on the Data tab. Each entry's label is the
	table-name part of its file name. The map reveal tables are keyed by map art ID, which no client API
	looks up, so they're checked against the art the client's own maps are drawn on ("mapArt"). The quest
	tags are keyed by QuestInfo ID, which nothing on the client lists, so they print their row count
	("other"). The sample dungeon is a single area ID beside the sample quests rather than a table of its
	own, so its source reaches it through the quest table's file and names the constant in a DATA_ column.
	The Wowhead address and the corpse icon's coords are single settings, not tables of IDs, so each prints
	its value itself ("value"). The Game-IDs map tables hold uiMapIDs, which C_Map.GetMapInfo looks up
	("map"); its flight master NPC IDs answer to no client lookup, so they print their row count ("other");
	and its Hearthstone is one item ID, read as a one-row table keyed by its constant's name. The quest item
	counts are one string, a line a quest, so their quests and items are read out of it. The caves are keyed by
	an ID of the file's own, so the maps they and their entrances are on are checked ("map"), and their room
	layouts print their row count ("other").
]]
local function KeyId(id)
	return id
end

local function ListedId(_, questID)
	return questID
end

-- Each quest and the quest that hands out an item it needs, a row apiece, both carrying the pair
local function CollectSubQuests(rows)
	local entries = {}
	for parentID, subID in pairs(rows) do
		entries[#entries + 1] = { id = parentID, key = parentID, row = subID }
		entries[#entries + 1] = { id = subID, key = parentID, row = subID }
	end
	return entries
end

-- Each line of QUEST_ITEM_COUNTS, "Quest ID:Item ID,Count,Item ID,Count", as Zone-Info-Data.lua reads it
local function CountLines(counts)
	return counts:gmatch("\n(%d+):([%d,]+)")
end

local function CollectCountQuests(counts)
	local entries = {}
	for questID, items in CountLines(counts) do
		entries[#entries + 1] = { id = tonumber(questID), key = tonumber(questID), row = items }
	end
	return entries
end

-- Each item the counts name, with its quest and count, a row per quest that asks for it
local function CollectCountItems(counts)
	local entries = {}
	for questID, items in CountLines(counts) do
		for itemID, count in items:gmatch("(%d+),(%d+)") do
			entries[#entries + 1] = { id = tonumber(itemID), key = tonumber(questID), row = tonumber(count) }
		end
	end
	return entries
end

local function CollectSampleAreas()
	local areaID = ns.SAMPLE_DUNGEON_AREA_ID
	local rows = { { id = areaID, key = "SAMPLE_DUNGEON_AREA_ID", row = areaID } }
	if ns.SAMPLE_ZONE_AREA_ID then
		rows[#rows + 1] = { id = ns.SAMPLE_ZONE_AREA_ID, key = "SAMPLE_ZONE_AREA_ID", row = ns.SAMPLE_ZONE_AREA_ID }
	end
	return rows
end

-- Each city's map and the zone map it's in, a row apiece, both carrying the pair
local function CollectCityZoneMaps(rows)
	local entries = {}
	for cityID, zoneID in pairs(rows) do
		entries[#entries + 1] = { id = cityID, key = cityID, row = zoneID }
		entries[#entries + 1] = { id = zoneID, key = cityID, row = zoneID }
	end
	return entries
end

-- Each map a cave or an entrance to one is on, once, with how many caves name it
local function CollectCaveMaps(caves)
	local counts, entries = {}, {}
	for _, cave in pairs(caves) do
		local maps = { [cave.map] = true }
		for _, entrance in ipairs(cave.entrances) do
			maps[entrance[1]] = true
		end
		for mapID in pairs(maps) do
			counts[mapID] = (counts[mapID] or 0) + 1
		end
	end
	for mapID, count in pairs(counts) do
		entries[#entries + 1] = { id = mapID, key = mapID, row = count }
	end
	return entries
end

ns.DIAGNOSTIC_DATA_SOURCES = {
	-- { label, sources = { { table, kind, rowId or collect, dataColumns } } }
	{
		label = "Caves",
		sources = {
			{
				table = "CAVES",
				kind = "map",
				collect = CollectCaveMaps,
				dataColumns = {
					{
						"DATA_CAVES",
						function(_, count)
							return count
						end,
					},
				},
			},
			{ table = "CAVE_ROOMS", kind = "other" },
		},
	},
	{
		label = "Game-IDs",
		sources = {
			{
				table = "CITY_ZONE_MAP_IDS",
				kind = "map",
				collect = CollectCityZoneMaps,
				dataColumns = {
					{
						"DATA_CITY_MAP_ID",
						function(cityID)
							return cityID
						end,
					},
					{
						"DATA_ZONE_MAP_ID",
						function(_, zoneID)
							return zoneID
						end,
					},
				},
			},
			{ table = "CITY_EXITS", kind = "map", rowId = KeyId },
			{ table = "LINKED_ZONE_MAP_IDS", kind = "map", rowId = KeyId },
			{ table = "WORLD_ROOT_MAP_IDS", kind = "map", rowId = ListedId },
			{ table = "NOT_FLIGHT_PATH_NPC_IDS", kind = "other" },
			{
				table = "SUB_QUEST_IDS",
				kind = "quest",
				collect = CollectSubQuests,
				dataColumns = {
					{
						"DATA_QUEST_ID",
						function(parentID)
							return parentID
						end,
					},
					{
						"DATA_SUB_QUEST_ID",
						function(_, subID)
							return subID
						end,
					},
				},
			},
			-- The Hearthstone on the route (Routes-Hearth.lua)
			{ table = "HEARTHSTONE_ITEM_ID", kind = "item", rowId = ListedId },
		},
	},
	{
		label = "Map-Icons",
		sources = { { table = "CORPSE_ICON_COORDS", kind = "value" } },
	},
	{
		label = "Map-Reveal",
		sources = { { table = "MAP_REVEAL_OVERLAYS", kind = "mapArt", rowId = KeyId } },
	},
	{
		label = "Quest-Item-Counts",
		sources = {
			{
				table = "QUEST_ITEM_COUNTS",
				kind = "quest",
				collect = CollectCountQuests,
				dataColumns = {
					{
						"DATA_ITEMS",
						function(_, items)
							return items
						end,
					},
				},
			},
			{
				table = "QUEST_ITEM_COUNTS",
				kind = "item",
				collect = CollectCountItems,
				dataColumns = {
					{
						"DATA_QUEST_ID",
						function(questID)
							return questID
						end,
					},
					{
						"DATA_COUNT",
						function(_, count)
							return count
						end,
					},
				},
			},
		},
	},
	{
		label = "Quest-Tags",
		sources = { { table = "QUEST_TAG_SUFFIXES", kind = "other" } },
	},
	{
		label = "Sample-Quests",
		sources = {
			{ table = "SAMPLE_QUEST_IDS", kind = "quest", rowId = ListedId },
			{
				table = "SAMPLE_QUEST_IDS",
				kind = "area",
				collect = CollectSampleAreas,
				dataColumns = {
					{
						"DATA_CONSTANT",
						function(key)
							return key
						end,
					},
				},
			},
		},
	},
	{
		label = "Wowhead",
		sources = { { table = "WOWHEAD_QUEST_URL", kind = "value" } },
	},
}

--------------------------------------------------------------------------------
-- Name Lookups
--------------------------------------------------------------------------------

--[[
	Every Blizzard UI label the add-on shows or matches, for the Localization tab's Game Names report, read
	exactly as the features read it: the global itself, so each one's id is its own constant name. The
	Group Questing panel's Example lines also name the flavor's sample quests, dungeon and zone by ID
	(Sample-Quests data), read through the same calls the panel makes.
]]
local function UiLabel(constant)
	return {
		constant = constant,
		kind = "uiLabel",
		id = constant,
		lookup = function()
			return _G[constant]
		end,
	}
end

local SHARED_LABELS = {
	"QUEST_LOG",
	"FAILED",
	"COMPLETE",
	"SHOW_MAP",
	"CLOSE",
	"CANCEL",
	"ERR_NOT_IN_GROUP",
	"RELOADUI",
	-- The button on the popup as Plan Ahead turns on (Routes-Chains.lua)
	"OKAY",
	-- The zone heading for quests outside any zone in the turn-in line's menu, and its thousands separator
	"OTHER",
	"LARGE_NUMBER_SEPERATOR",
	-- The share results a whisper answers (Share-Reminders.lua)
	"ERR_QUEST_PUSH_BUSY_S",
	"ERR_QUEST_PUSH_TOO_FAR_S",
	"ERR_QUEST_PUSH_LOG_FULL_S",
	-- How the Example lines lead a whisper and a line of party chat (Options-Group-Questing.lua)
	"CHAT_WHISPER_GET",
	"CHAT_PARTY_GET",
	-- A key binding with no key on the General panel (Options-General.lua)
	"NOT_BOUND",
	-- The menu the chat line names when Set Key can't open the Key Bindings list (Key-Bindings.lua)
	"GAMEMENU_OPTIONS",
	-- The zone heading in Zone Info's Quests to Pick Up for a giver with no zone (Zone-Info.lua)
	"UNKNOWN",
}

-- The window's own text (every client)
local OWN_WINDOW_LABELS = {
	"QUEST_LOG_COUNT_TEMPLATE",
	"QUESTLOG_NO_QUESTS_TEXT",
	"TRACK_QUEST",
	"UNTRACK_QUEST",
	"ABANDON_QUEST",
	"SHARE_QUEST",
	"PARENS_TEMPLATE",
	-- A quest row's tooltip while in a group, with nobody or somebody on the quest (Forever-Quest-List.lua)
	"PARTY_QUEST_STATUS_NONE",
	"PARTY_QUEST_STATUS_ON",
	-- An elite quest's tag with no tag name (Forever-Quest-List.lua)
	"ELITE",
	-- A watch change refused in combat (Forever-Tracking.lua, Classic-Tracking.lua)
	"ERR_NOT_IN_COMBAT",
}

-- A full watch list's message on WoW Forever (Forever-Tracking.lua), and the next waypoint's line in the details
local QUEST_ID_LABELS = {
	"OBJECTIVES_WATCH_TOO_MANY",
	"WAYPOINT_OBJECTIVE_FORMAT_OPTIONAL",
}

ns.DIAGNOSTIC_NAME_LOOKUPS = {}
local function AddLabels(constants)
	for _, constant in ipairs(constants) do
		ns.DIAGNOSTIC_NAME_LOOKUPS[#ns.DIAGNOSTIC_NAME_LOOKUPS + 1] = UiLabel(constant)
	end
end

AddLabels(SHARED_LABELS)
--[[
	The Key Bindings list's name in that chat line, and the title Set Key looks for among the Settings
	panel's categories: the Settings panel's label where the client has one, else the older one
	(Key-Bindings.lua)
]]
ns.DIAGNOSTIC_NAME_LOOKUPS[#ns.DIAGNOSTIC_NAME_LOOKUPS + 1] = {
	constant = "SETTINGS_KEYBINDINGS_LABEL or KEY_BINDINGS",
	kind = "uiLabel",
	id = "SETTINGS_KEYBINDINGS_LABEL or KEY_BINDINGS",
	lookup = function()
		if SETTINGS_KEYBINDINGS_LABEL ~= nil then
			return SETTINGS_KEYBINDINGS_LABEL
		end
		return KEY_BINDINGS
	end,
}
if OWN_WINDOW then
	AddLabels(OWN_WINDOW_LABELS)
	-- The quest details' headings and reward lines (see OWN_WINDOW_STRINGS above)
	AddLabels(OWN_WINDOW_STRINGS)
	-- A failed quest's title in the details; Classic Era has only the word (Forever-Quest-Details.lua)
	ns.DIAGNOSTIC_NAME_LOOKUPS[#ns.DIAGNOSTIC_NAME_LOOKUPS + 1] = {
		constant = "QUEST_TITLE_FORMAT_FAILED or FAILED",
		kind = "uiLabel",
		id = "QUEST_TITLE_FORMAT_FAILED or FAILED",
		lookup = function()
			return QUEST_TITLE_FORMAT_FAILED or FAILED
		end,
	}
end
if QUEST_ID_API then
	AddLabels(QUEST_ID_LABELS)
elseif ns.hasWideQuestLog then
	-- A full watch list's message (Classic-Tracking.lua)
	AddLabels({ "QUEST_WATCH_TOO_MANY" })
	-- A quest QuestWatchFrame can't take (Classic-Tracking.lua)
	if CLASSIC_ERA_OR_TBC then
		AddLabels({ "QUEST_WATCH_NO_OBJECTIVES" })
	end
end
--[[
	The name a party member has before the client knows it, which the route's party reads skip (Routes-Party.lua)
	and the line that marks a flight path learned (Routes-Flights.lua)
]]
if ns.routes then
	AddLabels({ "UNKNOWNOBJECT", "ERR_NEWTAXIPATH" })
	-- The line under the Quest Arrow's list that opens its menu (Routes-Arrow-Menu.lua)
	AddLabels({ "OPTIONS" })
	-- The duration lines read off a quest item's tooltip for its time left (Routes-Timed-Items.lua)
	AddLabels({ "ITEM_DURATION_DAYS", "ITEM_DURATION_HOURS", "ITEM_DURATION_MIN", "ITEM_DURATION_SEC" })
end
-- The daily tag, on the client the window tags daily quests on (see LE_QUEST_FREQUENCY_DAILY above)
if OWN_WINDOW and ns.MARKS_DAILY_QUESTS then
	AddLabels({ "DAILY", "DAILY_QUEST_TAG_TEMPLATE" })
end

-- The sample quests' titles load late, so each row asks for its quest the way the panel does
for _, questID in ipairs(ns.SAMPLE_QUEST_IDS or {}) do
	ns.DIAGNOSTIC_NAME_LOOKUPS[#ns.DIAGNOSTIC_NAME_LOOKUPS + 1] = {
		constant = "SAMPLE_QUEST_IDS",
		kind = "quest",
		id = questID,
		lookup = function()
			return ns.GetQuestTitleByID(questID)
		end,
		request = function()
			if C_QuestLog.RequestLoadQuestByID then
				C_QuestLog.RequestLoadQuestByID(questID)
			end
		end,
	}
end

if ns.SAMPLE_DUNGEON_AREA_ID then
	ns.DIAGNOSTIC_NAME_LOOKUPS[#ns.DIAGNOSTIC_NAME_LOOKUPS + 1] = {
		constant = "SAMPLE_DUNGEON_AREA_ID",
		kind = "area",
		id = ns.SAMPLE_DUNGEON_AREA_ID,
		lookup = function()
			return C_Map.GetAreaInfo(ns.SAMPLE_DUNGEON_AREA_ID)
		end,
	}
end

if ns.SAMPLE_ZONE_AREA_ID then
	ns.DIAGNOSTIC_NAME_LOOKUPS[#ns.DIAGNOSTIC_NAME_LOOKUPS + 1] = {
		constant = "SAMPLE_ZONE_AREA_ID",
		kind = "area",
		id = ns.SAMPLE_ZONE_AREA_ID,
		lookup = function()
			return C_Map.GetAreaInfo(ns.SAMPLE_ZONE_AREA_ID)
		end,
	}
end

--------------------------------------------------------------------------------
-- Context Probes
--------------------------------------------------------------------------------

-- The add-on's own example reports, appended to the shared Event Log intro.
ns.DIAGNOSTIC_EVENT_EXAMPLES =
	"Best for 'no whisper went out', 'the dungeon quests weren't announced' or 'a flight path I just learned is still on the route' reports, and on WoW Forever 'the quest log didn't update', 'tracking didn't change' or 'the quest log key opened the world map'."

local function YesNo(value)
	return value and "yes" or "no"
end

-- Whether Questie's copy of a map library was found, and where: LibStub before Questie 12.8.0, its own module since
local function QuestieLibraryFound(library, libStubName)
	if not library then
		return "not found"
	end
	return LibStub(libStubName, true) and "found (LibStub)" or "found (Questie module)"
end

local function Setting(lines, label, key)
	local value = ns.db and ns.db.profile[key]
	lines[#lines + 1] = string.format("%s: %s", label, tostring(value))
end

--[[
	Each text area's font settings (Fonts.lua) and what its main text draws with, so a report shows what a
	font add-on or a SharedMedia font did: QuestFont is the details' and dialogue's quest text,
	GameFontNormal the list's, GameFontNormalSmall the window's. SharedMedia ships with the add-on, so what
	can go missing is a font another add-on registered with it: the area then keeps the game's font until
	that add-on is back
]]
local FONT_REPORT_BASES =
	{ list = "GameFontNormal", details = "QuestFont", dialogue = "QuestFont", window = "GameFontNormalSmall" }

-- Where a saved face comes from, as Fonts.lua's FontFile reads it: "" and its GAME_FONTS keys are the game's own
local GAME_FONT_FACES = { [""] = true, GAME_STANDARD = true, GAME_NAMES = true, GAME_DAMAGE = true }

local function FontFaceSource(face, sharedMedia)
	if type(face) ~= "string" or GAME_FONT_FACES[face] then
		return "the game's"
	end
	if sharedMedia and sharedMedia:IsValid("font", face) then
		return "SharedMedia"
	end
	return "not in SharedMedia, so the game's"
end

local function FontLines(lines)
	local sharedMedia = LibStub("LibSharedMedia-3.0", true)
	lines[#lines + 1] = string.format(
		"SharedMedia fonts registered: %s",
		sharedMedia and tostring(#sharedMedia:List("font")) or "SharedMedia missing"
	)
	for _, area in ipairs(ns.FONT_AREAS or {}) do
		local settings = ns.FontSettings(area) or {}
		local copy = ns.AreaFont(area, FONT_REPORT_BASES[area])
		local file, size, flags
		if copy then
			file, size, flags = copy:GetFont()
		end
		lines[#lines + 1] = string.format(
			"Font, %s: face %q (%s), size %+d, outline %s, shadow %s, slug %s -> %s %s %q",
			area,
			tostring(settings.face),
			FontFaceSource(settings.face, sharedMedia),
			tonumber(settings.size) or 0,
			tostring(settings.outline),
			tostring(settings.shadow),
			tostring(settings.slug),
			tostring(file),
			tostring(size and math.floor(size * 10 + 0.5) / 10),
			tostring(flags)
		)
	end
end

local function Loaded(name)
	return C_AddOns.IsAddOnLoaded(name) and "loaded" or "not loaded"
end

local function Shown(frame)
	if not frame then
		return "missing"
	end
	return frame:IsShown() and "shown" or "hidden"
end

--[[
	The quest selected in the quest log, as the features read it: its ID and title, and its quest log index
	where the log is read by index; or nil
]]
local function SelectedQuest()
	if OWN_WINDOW then
		local questID = ns.questLog and ns.questLog.selectedQuestID
		local index = questID and not QUEST_ID_API and ns.GetLogIndexForQuestID(questID) or nil
		return questID, questID and ns.GetQuestTitleByID(questID), index
	end
	local index = GetQuestLogSelection()
	local title, _, _, isHeader, _, _, _, questID = GetQuestLogTitle(index)
	if title and not isHeader then
		return questID, title, index
	end
	return nil
end

local function SelectedQuestLine(lines)
	local questID, title, index = SelectedQuest()
	if questID then
		lines[#lines + 1] = string.format(
			"Selected quest: %s (%s)%s",
			tostring(questID),
			tostring(title),
			index and string.format(", log index %d", index) or ""
		)
	else
		lines[#lines + 1] = "Selected quest: (none)"
	end
end

--[[
	The quest the details and the map show, and whether it's found in the log, by the features' own tests: one
	opened from its quest chain, which needn't be in the log, else the one selected in the list
	(Forever-Quest-Log.lua's ns.ShownQuestID, Forever-Quest-Details.lua)
]]
local function ShownQuest()
	if not OWN_WINDOW then
		local questID = SelectedQuest()
		return questID, questID ~= nil
	end
	local questID = ns.ShownQuestID()
	return questID, questID ~= nil and ns.GetLogIndexForQuestID(questID) ~= nil
end

--[[
	Every quest in the log as ns.LogQuests lists them, read without touching the quest log, and how many
	zones are collapsed. On Classic Era, TBC and Mists ns.LogQuests opens every zone and selects each quest in
	turn to ask whether it can be shared, which a probe must never do, so this lists only the open zones'
	quests and knows only the selected quest's pushable (nil for the rest)
]]
local function LogQuests()
	if QUEST_ID_API then
		return ns.LogQuests(), 0
	end
	local quests, zoneTitle, collapsed = {}, nil, 0
	local selected = GetQuestLogSelection()
	for index = 1, GetNumQuestLogEntries() do
		local title, _, _, isHeader, isCollapsed, isComplete, _, questID = GetQuestLogTitle(index)
		if isHeader then
			zoneTitle = title
			if isCollapsed then
				collapsed = collapsed + 1
			end
		elseif questID then
			local pushable
			if index == selected then
				pushable = GetQuestLogPushable() and true or false
			end
			quests[#quests + 1] = {
				questID = questID,
				title = title,
				zoneTitle = zoneTitle,
				isComplete = (isComplete or 0) > 0,
				isFailed = (isComplete or 0) < 0,
				pushable = pushable,
			}
		end
	end
	return quests, collapsed
end

ns.DiagnosticLogQuests = LogQuests

--[[
	ns.DungeonQuests, matching exactly as the feature does, over LogQuests above: on Classic Era, TBC and Mists
	the feature's own list, which selects every quest, is swapped out for the length of the call
]]
local function DungeonQuests(dungeon)
	if QUEST_ID_API then
		return ns.DungeonQuests(dungeon)
	end
	local featureLogQuests = ns.LogQuests
	ns.LogQuests = function()
		return (LogQuests())
	end
	local found, quests = pcall(ns.DungeonQuests, dungeon)
	ns.LogQuests = featureLogQuests
	if not found then
		error(quests, 0)
	end
	return quests
end

local function Shareable(pushable)
	if pushable == nil then
		return "sharing not checked (select it to check)"
	end
	return pushable and "can be shared" or "can't be shared"
end

-- Questie's settings and modules, read the way the features read them; nil where Questie isn't loaded
local function QuestieProfile()
	return type(Questie) == "table" and type(Questie.db) == "table" and Questie.db.profile or nil
end

--------------------------------------------------------------------------------
-- Quest Log Context
--------------------------------------------------------------------------------

--[[
	ElvUI's own switches for skinning Blizzard's quest frames. With both on,
	Quest-Log-Skins.lua skins the add-on's window with ElvUI's handlers the
	first time it opens.
]]
local function ElvUIQuestSkin(lines)
	local E = type(ElvUI) == "table" and ElvUI[1]
	if not E then
		return
	end
	local skins = E.GetModule and E:GetModule("Skins", true)
	local private = type(E.private) == "table" and E.private.skins
	local blizzard = type(private) == "table" and private.blizzard
	lines[#lines + 1] = string.format("ElvUI Skins module: %s", skins and "found" or "not found")
	lines[#lines + 1] = string.format(
		"ElvUI Blizzard skins / quest skin: %s / %s",
		tostring(type(blizzard) == "table" and blizzard.enable),
		tostring(type(blizzard) == "table" and blizzard.quest)
	)
	lines[#lines + 1] = string.format("ElvUI skin applied to the quest log window: %s", YesNo(ns.questLogElvUISkinned))
end

-- The quest log window's look: Blizzard, ElvUI or Sleek Black (Quest-Log-Skins.lua)
local function QuestLogLookLine(lines)
	lines[#lines + 1] =
		string.format("Quest log look: %s", ns.QuestLogLook and ns.QuestLogLook() or "missing (Quest-Log-Skins.lua)")
end

-- The overlay's pieces the quest list calls (Forever-VoiceOver.lua)
local VOICEOVER_OVERLAY_PIECES = { "MakePlayButton", "BindPlayButton", "SetPlayButtonState" }
-- The older pieces Classic Era and TBC's quest list falls back to without those (Forever-VoiceOver.lua)
local VOICEOVER_OLDER_PIECES = CLASSIC_ERA_OR_TBC
		and {
			"Update",
			"questPlayButtons",
			"CreatePlayButton",
			"UpdatePlayButton",
			"UpdateQuestTitle",
			"UpdatePlayButtonTexture",
		}
	or nil

local function MissingPieces(owner, pieces)
	local missing = {}
	for _, name in ipairs(pieces) do
		if owner[name] == nil then
			missing[#missing + 1] = name
		end
	end
	return #missing == 0 and "all present" or ("missing " .. table.concat(missing, ", "))
end

local function VoiceOverContext(lines)
	local voiceOver = type(VoiceOver) == "table" and VoiceOver
	local overlay = voiceOver and rawget(voiceOver, "QuestOverlayUI")
	local addon = voiceOver and rawget(voiceOver, "Addon")
	lines[#lines + 1] = string.format("VoiceOver global: %s", voiceOver and "found" or "not found")
	if voiceOver then
		lines[#lines + 1] = string.format("VoiceOver quest overlay: %s", overlay and "found" or "not found")
		lines[#lines + 1] = string.format(
			"VoiceOver sound data / enums: %s / %s",
			rawget(voiceOver, "DataModules") and "found" or "not found",
			rawget(voiceOver, "Enums") and "found" or "not found"
		)
		if type(overlay) == "table" then
			lines[#lines + 1] = string.format(
				"VoiceOver overlay pieces the quest list uses: %s",
				MissingPieces(overlay, VOICEOVER_OVERLAY_PIECES)
			)
			if VOICEOVER_OLDER_PIECES then
				lines[#lines + 1] = string.format(
					"VoiceOver older overlay pieces, used without those: %s",
					MissingPieces(overlay, VOICEOVER_OLDER_PIECES)
				)
			end
		end
		local partOn = "(no switch)"
		if addon and addon.IsPartOn then
			partOn = tostring(addon:IsPartOn())
		end
		lines[#lines + 1] = string.format("VoiceOver quest log part on: %s", partOn)
	end
	-- What the quest list goes by: VoiceOver or Spoken Quests loaded, its pieces present and its quest log part on
	lines[#lines + 1] = string.format("Play buttons in the quest list: %s", YesNo(ns.GetVoiceOver()))
end

--[[
	Where the General panel's Set Key button goes, tried in Key-Bindings.lua's order: the category the
	client names outright, the Settings panel's category titled Key Bindings, then the older
	KeyBindingFrame, loaded on demand; with none, a chat line says where the list is. Nothing is opened
	or loaded here
]]
local function KeyBindingsRoute()
	local canOpen = type(Settings) == "table" and type(Settings.OpenToCategory) == "function"
	if canOpen and Settings.KEYBINDINGS_CATEGORY_ID then
		return string.format(
			"the Settings panel's Key Bindings (category %s)",
			tostring(Settings.KEYBINDINGS_CATEGORY_ID)
		)
	end
	local list = canOpen and SettingsPanel and SettingsPanel.GetCategoryList and SettingsPanel:GetCategoryList()
	local categories = list and list.GetAllCategories and list:GetAllCategories()
	for _, category in ipairs(categories or {}) do
		local name = category.GetName and category:GetName()
		if name and (name == KEY_BINDINGS or name == SETTINGS_KEYBINDINGS_LABEL) and category.GetID then
			return string.format("the Settings panel's %s (category %s)", name, tostring(category:GetID()))
		end
	end
	if type(KeyBindingFrame) == "table" then
		return "KeyBindingFrame"
	end
	if type(KeyBindingFrame_LoadUI) == "function" then
		return "KeyBindingFrame, loaded on the first click"
	end
	return "nothing, so a chat line says where the list is"
end

local function CurrentZoneHeaderListed()
	for index = 1, ns.GetNumQuestLogEntries() do
		local entry = ns.GetQuestLogEntry(index)
		if entry and entry.isHeader and ns.IsCurrentZone(entry.title) then
			return true
		end
	end
	return false
end

--[[
	The choice the vendor pays most for, by the shared test (rewardPick.MostValuable), over { item, amount }
	choices; "waiting for items to load" while one hasn't, and "(none)" with fewer than two or none worth anything
]]
local function MostValuableChoice(choices)
	local best, missing = ns.rewardPick.MostValuable(choices)
	if missing then
		return "waiting for items to load"
	end
	return best and tostring(best) or "(none)"
end

--[[
	The reward chosen on the Complete Quest page before the player clicks, and the coin on the choice worth the
	most (Quest-Reward-Pick.lua, Quest-Reward-Coin.lua): Pawn's upgrades come first in the pick, and while Pawn
	marks quest rewards, or ElvUI's coin shows, the coin stays off the quest giver's buttons. A reward the
	player clicked stays theirs
]]

-- Whether Pawn is loaded and set up for this character, by the pick's own test (Quest-Reward-Pick.lua's PawnReady)
local function PawnReady()
	if not (PawnCommon and PawnPlayerFullName and PawnGetItemData and PawnIsItemAnUpgrade) then
		return false
	end
	return not (PawnIsIncompatible and PawnIsIncompatible())
end

--[[
	The first quest giver choice Pawn calls an upgrade, which the pick takes over the one worth the most, by
	the pick's own test (Quest-Reward-Pick.lua's IsPawnUpgrade); "waiting for Pawn's item data" while Pawn
	can't read one yet
]]
local function PawnFirstUpgrade()
	if not PawnReady() then
		return "(Pawn not ready)"
	end
	local waiting = false
	for index = 1, GetNumQuestChoices() do
		local link = GetQuestItemLink("choice", index)
		local usable = select(5, GetQuestItemInfo("choice", index))
		if link and usable then
			local item = PawnGetItemData(link)
			if not item then
				waiting = true
			else
				local upgradeInfo, itemLevelIncrease = PawnIsItemAnUpgrade(item)
				if upgradeInfo or (PawnCommon.ShowItemLevelUpgrades and itemLevelIncrease) then
					return tostring(index)
				end
			end
		end
	end
	return waiting and "waiting for Pawn's item data" or "(none)"
end

local function RewardChoiceLines(lines)
	local rewardPick = ns.rewardPick
	if not rewardPick then
		return
	end
	lines[#lines + 1] = string.format(
		"Pawn: %s, set up for this character: %s, marks quest rewards: %s",
		Loaded("Pawn"),
		YesNo(PawnReady()),
		YesNo(rewardPick.PawnMarksRewards())
	)
	lines[#lines + 1] = string.format("ElvUI's reward coin: %s", Shown(_G.ElvUI_QuestRewardGoldIconFrame))
	-- The pick and the giver's coin act only on the Complete Quest page, its rewards in view
	lines[#lines + 1] = string.format("Complete Quest page: %s", Shown(_G.QuestFrameRewardPanel))
	local onRewardPage, playerChose, waitingForItems = rewardPick.PickState()
	lines[#lines + 1] = string.format(
		"Reward pick: its page is the last one drawn: %s, you clicked a reward, so it's left alone: %s, waiting for a reward to load: %s",
		YesNo(onRewardPage),
		YesNo(playerChose),
		YesNo(waitingForItems)
	)
	if QuestInfoRewardsFrame and QuestInfoRewardsFrame:IsVisible() then
		local choices = {}
		for index = 1, GetNumQuestChoices() do
			local _, _, amount = GetQuestItemInfo("choice", index)
			choices[index] = { item = GetQuestItemLink("choice", index), amount = amount }
		end
		lines[#lines + 1] = string.format(
			"  Reward choices: %d, chosen: %s, Pawn's first upgrade: %s, worth the most: %s",
			#choices,
			tostring(QuestInfoFrame and QuestInfoFrame.itemChoice),
			PawnFirstUpgrade(),
			MostValuableChoice(choices)
		)
		--[[
			With the quest giver window cleanup on, the chosen reward glows gold in place of Blizzard's glow,
			which is faded out (alpha 0) while it does (Quest-Reward-Pick.lua)
		]]
		local glow, highlight = rewardPick.Glow(), _G.QuestInfoItemHighlight
		lines[#lines + 1] = string.format(
			"  Chosen reward's gold glow: %s, cleanup on: %s; Blizzard's glow: %s, alpha %s",
			glow and Shown(glow) or "not made yet",
			YesNo(ns.IsQuestGiverCleanupOn()),
			Shown(highlight),
			highlight and tostring(highlight:GetAlpha()) or "-"
		)
	end
	--[[
		The coin on the window's own rewards, for the quest in the details (Forever-Quest-Details-Rewards.lua). The
		client answers only for its own selected quest, which a probe never changes, and a chain's quest outside
		the log has no choices to weigh
	]]
	local shownID, inLog = ShownQuest()
	if not (OWN_WINDOW and shownID and inLog) then
		return
	elseif ns.GetSelectedQuestID() ~= shownID then
		lines[#lines + 1] = "Reward choices in the details: not checked (Blizzard's selected quest is another)"
	else
		local choices = {}
		for index, reward in ipairs(ns.GetSelectedQuestDetails(shownID).choices) do
			choices[index] = { item = reward.kind == "item" and reward.itemID or false, amount = reward.count }
			if reward.kind == "item" and not reward.itemID then
				choices[index].item = nil
			end
		end
		lines[#lines + 1] = string.format(
			"Reward choices in the details: %d, worth the most: %s",
			#choices,
			MostValuableChoice(choices)
		)
	end
end

--[[
	Automation (Quest-Giver-Auto.lua, Quest-Reward-Pick.lua): its switch, which stands in front of the three
	below it, a Shift press holding accepting and turning in off until the quest giver's windows close, the
	route rules accepting reads, and what the open page would get
]]
local function AutomationLines(lines)
	Setting(lines, "Automation switch (off, the three below do nothing)", "enableAutomation")
	Setting(lines, "Accept Quests", "autoAccept")
	Setting(lines, "Turn in Quests", "autoTurnIn")
	Setting(lines, "Pick the Best Reward", "pickBestReward")
	--[[
		The quest giver events are unregistered while the switch is off (Core.lua's ApplyFeatureEvents). Event
		Registration tries each event on a frame of its own, so only this shows what the add-on hears now
	]]
	local unheard = {}
	for _, event in ipairs(ns.EVENT_NAMES) do
		if not ns.IsListeningFor(event) then
			unheard[#unheard + 1] = event
		end
	end
	lines[#lines + 1] = string.format(
		"Events not listened for now (expected only while the Automation switch is off): %s",
		#unheard > 0 and table.concat(unheard, ", ") or "(none)"
	)
	local auto = ns.questGiverAuto
	if not auto then
		lines[#lines + 1] = "Accept Quests and Turn in Quests: not loaded"
		return
	end
	lines[#lines + 1] = string.format(
		"Shift held this conversation (no automatic clicks until its windows close): %s",
		YesNo(auto.IsHeldOff())
	)
	-- Accepting reads the Quests panel's Quest Types and Quest Levels through Routes, and Questie's database (below)
	local helpers = ns.routes and ns.routes.pickUpHelpers
	lines[#lines + 1] = string.format(
		"Route rules for accepting (Routes): %s",
		(helpers and type(helpers.Handling) == "function" and type(helpers.IsOutsideLevels) == "function") and "found"
			or "missing, so nothing is accepted"
	)
	lines[#lines + 1] = string.format("Quest giver windows: quest %s, gossip %s", Shown(QuestFrame), Shown(GossipFrame))
	if QuestFrame and QuestFrame:IsShown() then
		-- A turn-in with more than one reward choice, or one that costs gold or crafting materials, waits for the player
		local questID = GetQuestID()
		lines[#lines + 1] = string.format(
			"Quest on the page: %s, the route's rules would accept it: %s, ready to hand in: %s, reward choices: %s, gold it costs: %s, takes crafting materials (trade goods): %s",
			tostring(questID),
			YesNo(auto.WouldAccept(questID)),
			YesNo(IsQuestCompletable()),
			tostring(GetNumQuestChoices()),
			tostring(GetQuestMoneyToGet()),
			YesNo(auto.TakesTradeGoods())
		)
		if (questID or 0) == 0 then
			lines[#lines + 1] = "  No quest is open: a quest list, or another add-on closed the quest first."
		end
	end
end

--[[
	The quest in the details, and, for a chain's quest outside the log, what its details are read from
	(Quest-Chain-Data.lua's ns.GetChainQuestDetails, which asks for the quest and starts reading the reward items,
	so it's never called here): Questie's record of it, the client's objectives, which load late, and every
	item's quests, read once a session once Questie has started
]]
local function ShownQuestLines(lines)
	local questID, inLog = ShownQuest()
	if not questID then
		lines[#lines + 1] = "Quest in the details: (none)"
		return
	end
	local parts, position = ns.GetShownQuestChain()
	lines[#lines + 1] = string.format(
		"Quest in the details: %d, %s, chain: %s, %s",
		questID,
		ns.questLog.chainQuestID and "opened from its chain" or "the one selected in the list",
		parts and string.format("part %d of %d", position, #parts) or "(none)",
		inLog and "found in the log" or "not in the log, or its zone is collapsed"
	)
	if inLog then
		return
	end
	local questieDB = ns.ImportQuestieModule("QuestieDB")
	local hasRecord, name = false, nil
	if questieDB and type(questieDB.QueryQuestSingle) == "function" then
		hasRecord, name = pcall(questieDB.QueryQuestSingle, questID, "name")
	end
	lines[#lines + 1] = string.format(
		"  Questie's record of it: %s",
		hasRecord and name and tostring(name) or "not found, so no objectives text"
	)
	local answered, objectives = false, nil
	if C_QuestLog.GetQuestObjectives then
		answered, objectives = pcall(C_QuestLog.GetQuestObjectives, questID)
	end
	lines[#lines + 1] = string.format(
		"  Objectives the client gives: %s",
		answered and type(objectives) == "table" and tostring(#objectives) or "none yet"
	)
	local turnedIn = C_QuestLog.IsQuestFlaggedCompleted(questID)
	lines[#lines + 1] = string.format("  Turned in already, so its possible rewards are left out: %s", YesNo(turnedIn))
	-- A chain row's menu names the giver and their zone, and doesn't open with neither known (Quest-Chain.lua)
	local giver, zoneName = ns.zoneInfoData.QuestGiver(questID)
	lines[#lines + 1] = string.format(
		"  Its giver in Questie: %s, zone: %s",
		tostring(giver or "(none)"),
		tostring(zoneName or "(none)")
	)
	local library = ns.ImportQuestieModule("LibQuestieDB")
	local reader = library and library.Item and library.Item.GetRaw or questieDB and questieDB.QueryItemSingle
	local rewardItems, reading = ns.ChainRewardItems()
	lines[#lines + 1] = string.format(
		"  Possible rewards: %s; Questie's item list: %s, item lookup: %s",
		rewardItems and string.format("%d items", #(rewardItems[questID] or {}))
			or reading and "being read now"
			or "not read yet, which waits for Questie to start",
		questieDB and type(questieDB.ItemPointers) == "table" and "found" or "not found",
		type(reader) == "function" and "found" or "not found"
	)
end

-- The state behind "the quest log looks wrong", "it won't open" and "the details are blank" reports. Reads only.
function ns:BuildQuestLogContextReport()
	local lines = { GetClientHeader(), "" }

	-- Sorting, the zone gaps and the tracking marks all read the saved settings, and skip their work without them
	lines[#lines + 1] = string.format("Saved settings loaded: %s", YesNo(ns.db))
	-- The Wide Quest Log switch applies as settings load (Core.lua); the rest of this report assumes it's on
	Setting(lines, "Wide Quest Log switch (this profile)", "enableWideQuestLog")
	lines[#lines + 1] = string.format("Wide quest log running this session: %s", YesNo(ns.wideQuestLogActive))
	local wanted = ns.db and ns.db.profile.enableWideQuestLog
	if ns.hasWideQuestLog and ns.db and (wanted and true or false) ~= (ns.wideQuestLogActive == true) then
		lines[#lines + 1] = "  The switch and this session differ: it takes effect at the next /reload."
	end
	if OWN_WINDOW then
		lines[#lines + 1] = "Quest log: the add-on's own window"
		lines[#lines + 1] = string.format(
			"Quest log key and tracker clicks taken over this session: %s",
			YesNo(ns.questLogTakenOver == true)
		)
		--[[
			While taken over, each quest log key opens the window's own button, which can't be set in combat
			(Quest-Log-Key.lua); the micro menu button and tracker clicks open the world map (WoW Forever) or
			Blizzard's quest log (Classic Era, TBC and Mists), which the window takes over from only out of
			combat (Forever-Quest-Log-Key.lua, Classic-Quest-Log-Key.lua)
		]]
		local keys = { GetBindingKey("TOGGLEQUESTLOG") }
		lines[#lines + 1] = string.format("Quest log key: %s", #keys > 0 and table.concat(keys, ", ") or "(not bound)")
		for _, key in ipairs(keys) do
			lines[#lines + 1] = string.format("  %s opens: %s", key, tostring(_G.GetBindingAction(key, true)))
		end
		lines[#lines + 1] = string.format("World map: %s", Shown(WorldMapFrame))
		lines[#lines + 1] = string.format("Quest log window: %s", Shown(ns.questLogFrame))
		--[[
			A quest's right-click menu and a chain's list of quests are built on the Quest Arrow menu's plate,
			which Routes loads (Forever-Quest-List.lua, Quest-Chain.lua)
		]]
		local menuPanels = ns.routes and ns.routes.arrowMenuPanels
		lines[#lines + 1] = string.format(
			"Quest right-click menu's and quest chain list's plate (Routes): %s",
			(type(menuPanels) == "table" and type(menuPanels.NewPanel) == "function") and "found"
				or "missing, so neither menu opens"
		)
		-- The quest log closes as one of Blizzard's windows opens on the left (Forever-Quest-Log.lua)
		local leftPanel = GetUIPanel("left") or GetUIPanel("doublewide")
		lines[#lines + 1] = string.format(
			"Blizzard window open on the left: %s",
			leftPanel and tostring(leftPanel:GetName() or "unnamed") or "(none)"
		)
		lines[#lines + 1] = string.format("Quest log entries: %d", ns.GetNumQuestLogEntries())
		local GetEntryCounts = C_QuestLog.GetNumQuestLogEntries or GetNumQuestLogEntries
		lines[#lines + 1] = string.format(
			"Quests held / most allowed: %s / %s",
			tostring(select(2, GetEntryCounts())),
			tostring(C_QuestLog.GetMaxNumQuestsCanAccept and C_QuestLog.GetMaxNumQuestsCanAccept())
		)
		-- The search filters until it's cleared or the window closes (Forever-Quest-List.lua)
		local search = ns.questListSearch
		lines[#lines + 1] = string.format(
			"Quest list search: %s",
			(type(search) == "string" and search ~= "") and string.format("%q (in lower case, as matched)", search)
				or "(empty, so every quest shows)"
		)
	else
		lines[#lines + 1] =
			"Quest log: Blizzard's own (no wide quest log on this client yet, so the switch does nothing)"
		lines[#lines + 1] = string.format("Quest log window: %s", Shown(QuestLogFrame))
		lines[#lines + 1] = string.format("Quest log entries: %d", ns.GetNumQuestLogEntries())
	end
	SelectedQuestLine(lines)
	if OWN_WINDOW then
		-- The quest ID under the details is Blizzard's selection, which the add-on sets as it shows a quest
		lines[#lines + 1] = string.format("Blizzard's selected quest: %s", tostring(ns.GetSelectedQuestID()))
		ShownQuestLines(lines)
	end

	-- The quest giver window shows no quest ID while the game gives it none (0)
	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format("Quest giver window: %s", Shown(QuestFrame))
	if QuestFrame and QuestFrame:IsShown() then
		lines[#lines + 1] = string.format("  Its quest ID: %s", tostring(GetQuestID and GetQuestID()))
	end
	--[[
		The cleanup makes a skin's see-through backdrop opaque, on a frame of the skin's own or on the window
		itself; a window no skin has touched is left alone (Quest-Giver-Skins.lua)
	]]
	local skinned = QuestFrame
		and (QuestFrame.backdrop and "on a frame of its own" or QuestFrame.template and "on the window")
	lines[#lines + 1] = string.format("Quest giver window skin backdrop: %s", skinned or "none, so it's left alone")
	RewardChoiceLines(lines)

	if OWN_WINDOW then
		--[[
			Classic Era, TBC and Mists: Blizzard's quest log, and on Mists its details window, which the window
			takes over from out of combat and which stay open in combat (Classic-Quest-Log-Key.lua)
		]]
		if not QUEST_ID_API then
			lines[#lines + 1] = string.format("Blizzard's quest log: %s", Shown(QuestLogFrame))
			if not CLASSIC_ERA_OR_TBC then
				lines[#lines + 1] = string.format("Blizzard's quest details window: %s", Shown(QuestLogDetailFrame))
			end
		end
	end
	-- /pwql refuses to open the options in combat; on WoW Forever the quest log also can't close the windows on the left
	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format("In combat: %s", YesNo(InCombatLockdown()))
	-- The kit registers the root panel through AceConfigDialog, which keeps its group and category ID (Options-Kit.lua)
	local dialog = LibStub("AceConfigDialog-3.0")
	lines[#lines + 1] = string.format(
		"Options panel registered: %s (category %s)",
		YesNo(dialog.BlizOptions[ns.OPTIONS_REGISTRY.General]),
		tostring(dialog.BlizOptionsIDMap and dialog.BlizOptionsIDMap[ns.L["ADDON_TITLE"]])
	)
	lines[#lines + 1] = string.format("Set Key opens: %s", KeyBindingsRoute())

	lines[#lines + 1] = ""
	Setting(lines, "Zone order", "zoneSort")
	Setting(lines, "Current zone first", "currentZoneFirst")
	-- Your Zone First and the zone mark match this name against the zone headers (Quest-Sort.lua)
	lines[#lines + 1] = string.format("Player's zone: %s", tostring(GetRealZoneText()))
	lines[#lines + 1] = string.format("Zone header matching it: %s", YesNo(CurrentZoneHeaderListed()))
	Setting(lines, "Expand All button", "showExpandAll")
	Setting(lines, "Space above zone names", "zoneGap")
	Setting(lines, "Quest levels in the quest list", "showQuestLevels")
	Setting(lines, "Quest order", "questSort")
	Setting(lines, "Completed quests first", "completedFirst")
	Setting(lines, "Close when combat starts", "closeInCombat")
	Setting(lines, "Welcome message", "showWelcome")
	Setting(lines, "Quest giver window cleanup", "giverCleanup")
	Setting(lines, "Quest levels at quest givers", "giverLevels")
	Setting(lines, "Mark the most valuable reward", "markBestReward")
	AutomationLines(lines)
	-- The cleanup has no control in the options, so this follows its default (Quest-Giver.lua)
	lines[#lines + 1] = string.format("Quest giver window cleanup in effect: %s", YesNo(ns.IsQuestGiverCleanupOn()))
	--[[
		The quest text's fade, put right whatever the cleanup says: cleared where the client can clear it
		(WoW Forever), else carried past the end where it stops short; with neither, the text keeps Blizzard's
		fade (Quest-Giver.lua)
	]]
	local fadeText = QuestInfoDescriptionText
	lines[#lines + 1] = string.format(
		"Quest text fade put right by: %s",
		not (QuestFrameDetailPanel and fadeText and fadeText.SetAlphaGradient) and "nothing (left as Blizzard's)"
			or fadeText.ClearAlphaGradient and "clearing it"
			or "carrying it past the end where it stops short"
	)
	FontLines(lines)
	-- Quest ID lines link to Wowhead only on a client with a Wowhead address (Wowhead-Link.lua)
	lines[#lines + 1] = string.format("Wowhead quest address: %s", tostring(ns.WOWHEAD_QUEST_URL or "(none)"))
	--[[
		Resting on a quest ID line, the resize grip, a quest's row in a group, a quest chain's row or a Share button
		opens a small menu on the plate Routes builds (Wowhead-Link.lua, Window.lua, Forever-Quest-List-Party.lua,
		Quest-Chain.lua, Zone-Share.lua, Forever-Quest-Log.lua). A quest's row opens one only in a group
	]]
	local restMenus = ns.routes
	lines[#lines + 1] = string.format(
		"Quest ID, resize grip, quest row, quest chain row and Share button menus on a rest (Routes): %s",
		(
			restMenus
			and type(restMenus.OpenMapMenu) == "function"
			and type(restMenus.MapMenuRows) == "function"
			and type(restMenus.OpenNoteMenu) == "function"
		)
				and "found"
			or "missing, so resting on them opens nothing"
	)
	lines[#lines + 1] = string.format("In a group, where a quest's row opens its menu: %s", YesNo(IsInGroup()))

	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format(
		"Wide Quest Log Plus: %s (it hooks the same quest log, so it must be off)",
		Loaded(ns.PREDECESSOR_ADDON_NAME)
	)
	lines[#lines + 1] = string.format("Questie: %s", Loaded(ns.QUESTIE_ADDON_NAME))
	-- The XP waiting to be turned in reads these; the line is hidden without them (Turn-In-Line.lua)
	local questXP = ns.ImportQuestieModule("QuestXP")
	lines[#lines + 1] = string.format(
		"Questie quest XP and money: %s",
		(
			questXP
			and type(questXP.GetQuestLogRewardXP) == "function"
			and type(questXP.GetQuestRewardMoney) == "function"
		)
				and "found"
			or "not found"
	)
	-- At the level cap the turn-in line leaves out the XP, as quest XP stops there
	lines[#lines + 1] = string.format("Level: %d of %d", UnitLevel("player"), GetMaxPlayerLevel())
	-- The XP's share of a level reads this level's total; without one above 0 the share is left out
	lines[#lines + 1] =
		string.format("Experience this level: %s of %s", tostring(UnitXP("player")), tostring(UnitXPMax("player")))
	local logQuests, collapsed = LogQuests()
	local ready = 0
	for _, quest in ipairs(logQuests) do
		if quest.isComplete then
			ready = ready + 1
		end
	end
	lines[#lines + 1] = string.format(
		"Quests ready to turn in: %d%s",
		ready,
		collapsed > 0 and string.format(" (not counting %d collapsed zones)", collapsed) or ""
	)
	-- The turn-in line's menu opens on a rest through Routes, on the Quest Arrow menu's plate (Turn-In-Line.lua)
	local turnInPanels = ns.routes and ns.routes.arrowMenuPanels
	lines[#lines + 1] = string.format(
		"Ready to Turn In menu (Routes): %s",
		(
			type(turnInPanels) == "table"
			and type(turnInPanels.NewPanel) == "function"
			and type(ns.routes.OpenOnRest) == "function"
		)
				and "found"
			or "missing, so the turn-in line's menu can't open"
	)
	-- The Quest Chain section reads Questie's database; it's hidden without it (Quest-Chain.lua)
	local questieDB = ns.ImportQuestieModule("QuestieDB")
	lines[#lines + 1] = string.format(
		"Questie quest database: %s",
		(questieDB and type(questieDB.QueryQuestSingle) == "function") and "found" or "not found"
	)
	-- Before Questie has started its database may not answer, so the chain or its rows' menus can be missing (Quest-Chain.lua)
	lines[#lines + 1] =
		string.format("Questie started: %s", tostring(type(Questie) == "table" and Questie.started or nil))
	local selectedID = SelectedQuest()
	if selectedID then
		local parts, position = ns.GetQuestChain(selectedID)
		lines[#lines + 1] = string.format(
			"Selected quest's chain: %s",
			parts and string.format("part %d of %d", position, #parts) or "(none)"
		)
		-- The letter after its level comes from its tag through this flavor's tag table (Quest-Display.lua)
		local tagID, isElite = ns.GetQuestTagByID(selectedID)
		local suffix = ns.QuestSuffix(tagID, isElite)
		lines[#lines + 1] = string.format(
			"Selected quest's tag: %s, elite: %s, letter after its level: %s",
			tostring(tagID),
			YesNo(isElite),
			suffix ~= "" and suffix or "(none)"
		)
	end
	lines[#lines + 1] = string.format(
		"Quest tags with a letter on this client: %s",
		type(ns.QUEST_TAG_SUFFIXES) == "table" and CountKeys(ns.QUEST_TAG_SUFFIXES) or "missing"
	)
	lines[#lines + 1] = string.format("ElvUI: %s", Loaded("ElvUI"))
	ElvUIQuestSkin(lines)
	QuestLogLookLine(lines)
	lines[#lines + 1] = string.format("VoiceOver: %s", Loaded("AI_VoiceOver"))
	lines[#lines + 1] = string.format("Spoken Quests: %s", Loaded("Spoken_Quests"))
	VoiceOverContext(lines)

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Tracking Context
--------------------------------------------------------------------------------

--[[
	The state behind "the tracking marks are missing" and "Track is grayed out in the right-click menu"
	reports. Questie's tracker, once enabled, hides every mark until
	it starts (Tracking-Mark.lua), and on WoW Forever decides which quests can be tracked at all
	(Forever-Tracking.lua). Reads only
]]
function ns:BuildTrackingContextReport()
	local lines = { GetClientHeader(), "" }

	Setting(lines, "Mark untracked quests", "markUntracked")
	if QUEST_ID_API then
		lines[#lines + 1] = string.format(
			"Watch list: %s / %s",
			tostring(C_QuestLog.GetNumQuestWatches()),
			tostring(Constants.QuestWatchConsts.MAX_QUEST_WATCHES)
		)
		lines[#lines + 1] =
			string.format("A watch can be removed now: %s", YesNo(QuestUtil and QuestUtil.CanRemoveQuestWatch()))
	else
		lines[#lines + 1] =
			string.format("Watch list: %s / %s", tostring(GetNumQuestWatches()), tostring(MAX_WATCHABLE_QUESTS))
	end
	if OWN_WINDOW then
		-- The quest menu's Track refuses to change the watch list in combat (Forever-Tracking.lua, Classic-Tracking.lua)
		lines[#lines + 1] = string.format("In combat, where tracking can't change: %s", YesNo(InCombatLockdown()))
	end

	lines[#lines + 1] = ""
	local profile = QuestieProfile()
	local tracker = ns.ImportQuestieModule("QuestieTracker")
	lines[#lines + 1] = string.format("Questie: %s", Loaded(ns.QUESTIE_ADDON_NAME))
	lines[#lines + 1] = string.format("Questie tracker enabled: %s", tostring(profile and profile.trackerEnabled))
	lines[#lines + 1] = string.format("QuestieTracker module: %s", tracker and "found" or "not found")
	if tracker then
		lines[#lines + 1] = string.format("Questie tracker started: %s", tostring(tracker.started))
	end
	if profile and profile.trackerEnabled and tracker and not tracker.started then
		lines[#lines + 1] = "  Questie's tracker hasn't started yet, so no tracking marks are drawn."
	end
	if tracker then
		-- The marks come back the moment the tracker starts through this hook; without it, at the next redraw
		lines[#lines + 1] =
			string.format("QuestieTracker HookBaseTracker: %s", YesNo(type(tracker.HookBaseTracker) == "function"))
	end
	-- The tracking marks go by Questie's tracker once it has taken over (Tracking-Mark.lua)
	lines[#lines + 1] = string.format("Questie's tracker has taken over: %s", YesNo(ns.IsQuestieTracking()))
	if QUEST_ID_API then
		local log, acceptances = ns.QuestieLogEntries()
		lines[#lines + 1] = string.format(
			"Questie's quest log: %s",
			not log and "not found" or acceptances and "ActiveQuests" or "QuestiePlayer.currentQuestlog"
		)
		lines[#lines + 1] = string.format("Quests in Questie's quest log: %s", log and CountKeys(log) or "n/a")
		if tracker then
			lines[#lines + 1] = string.format(
				"QuestieTracker IsTrackedByQuestie / Update: %s / %s",
				YesNo(type(tracker.IsTrackedByQuestie) == "function"),
				YesNo(type(tracker.Update) == "function")
			)
		end
		-- Forever-Tracking.lua's test: Questie decides only with its tracker on and every piece it reads present
		local questieDecides = profile
			and profile.trackerEnabled
			and tracker
			and tracker.IsTrackedByQuestie
			and log
			and true
		lines[#lines + 1] =
			string.format("Tracking decided by: %s", questieDecides and "Questie's tracker" or "Blizzard's watch list")
	end

	lines[#lines + 1] = ""
	local questID, _, index = SelectedQuest()
	SelectedQuestLine(lines)
	if questID and QUEST_ID_API then
		lines[#lines + 1] = string.format("  Tracked: %s", YesNo(ns.IsTracked(questID)))
		lines[#lines + 1] = string.format("  Can be tracked (Questie can show it): %s", YesNo(ns.CanTrack(questID)))
		lines[#lines + 1] = string.format("  Room on the watch list: %s", YesNo(ns.HasRoomToTrack(questID)))
		lines[#lines + 1] =
			string.format("  Disabled this session: %s", YesNo(C_QuestLog.IsQuestDisabledForSession(questID)))
	elseif index then
		lines[#lines + 1] = string.format("  Tracked: %s", YesNo(IsQuestWatched(index)))
		-- On Classic Era and TBC, Blizzard's tracker can't take a quest with no objectives
		lines[#lines + 1] = string.format("  Objectives: %d", GetNumQuestLeaderBoards(index))
	end

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Sharing Context
--------------------------------------------------------------------------------

-- The share results a whisper answers; Share-Reminders.lua skips any this client lacks
local SHARE_RESULTS = { "ERR_QUEST_PUSH_BUSY_S", "ERR_QUEST_PUSH_TOO_FAR_S", "ERR_QUEST_PUSH_LOG_FULL_S" }

-- The QuestieDB lookups that place a quest in a dungeon when its header doesn't (Dungeon-Quest-Lookup.lua)
local DUNGEON_QUESTIE_QUERIES = { "QueryQuestSingle", "QueryNPCSingle", "QueryObjectSingle", "QueryItemSingle" }

local function QuestieQueries(names)
	local questieDB = ns.ImportQuestieModule("QuestieDB")
	if not questieDB then
		return "QuestieDB not found"
	end
	local missing = {}
	for _, name in ipairs(names) do
		if type(questieDB[name]) ~= "function" then
			missing[#missing + 1] = name
		end
	end
	return string.format("%d of %d present", #names - #missing, #names)
		.. (#missing > 0 and (", missing " .. table.concat(missing, ", ")) or "")
end

local function QuestState(quest)
	if quest.isComplete then
		return "ready to turn in, so not announced"
	elseif quest.isFailed then
		return "failed, so not announced"
	end
	return "to do"
end

-- Mirrors Dungeon-Missed-Quests.lua, read through Zone Info's own lookups
local function MissedQuestGiver(questID)
	local zoneInfoData = ns.zoneInfoData
	if not (zoneInfoData and type(zoneInfoData.QuestGiver) == "function") then
		return "Zone Info's giver lookup missing"
	end
	local found, giver, zone = pcall(zoneInfoData.QuestGiver, questID)
	if not found then
		return "giver lookup failed"
	end
	local _, shareable = pcall(zoneInfoData.IsShareableQuest, questID)
	return string.format(
		"given by %s in %s, %s",
		tostring(giver or "(unknown)"),
		tostring(zone or "(unknown zone)"),
		shareable == true and "can be shared" or "can't be shared"
	)
end

--[[
	The Missed Dungeon Quests line as it would read now (Dungeon-Missed-Quests.lua): the quests Questie marks
	available that it places in this dungeon, leaving out those in the log and world event quests. The line
	is said a few seconds after the loading screen in, once a visit, and never after a login or reload inside
]]
local function MissedDungeonLines(lines, dungeon)
	local availableQuests = ns.ImportQuestieModule("AvailableQuests")
	local available = availableQuests and availableQuests.__availableQuests
	local questieDB = ns.ImportQuestieModule("QuestieDB")
	if type(available) ~= "table" or not (questieDB and type(questieDB.QueryQuestSingle) == "function") then
		lines[#lines + 1] =
			"Missed dungeon quests: Questie's available quests or QuestieDB not found, so none are named"
		return
	end
	local missed = {}
	for questID in pairs(available) do
		if
			type(questID) == "number"
			and not ns.GetLogIndexForQuestID(questID)
			and not ns.IsEventQuest(questID)
			and ns.QuestieQuestIn(questID, dungeon)
		then
			local found, title = pcall(questieDB.QueryQuestSingle, questID, "name")
			title = found and type(title) == "string" and title or tostring(questID)
			missed[#missed + 1] = { questID = questID, title = title }
		end
	end
	table.sort(missed, function(a, b)
		return a.title < b.title
	end)
	lines[#lines + 1] = string.format("Missed dungeon quests named on the way in: %d", #missed)
	for _, quest in ipairs(missed) do
		lines[#lines + 1] = string.format("  %d %s: %s", quest.questID, quest.title, MissedQuestGiver(quest.questID))
	end
end

--[[
	The state behind "the dungeon quests weren't announced or shared" reports
	(Dungeon-Quests.lua): the switches, the dungeon as Questie knows it, which
	quests count and why, and the announcement as it would go out
]]
local function DungeonQuestLines(lines)
	lines[#lines + 1] = ""
	Setting(lines, "Announce Dungeon Quests", "dungeonAnnounce")
	Setting(lines, "Share Dungeon Quests", "dungeonShare")
	Setting(lines, "Missed dungeon quests", "dungeonMissed")
	lines[#lines + 1] = string.format("Group chat channel: %s", ns:GetGroupChatChannel() or "none (not in a group)")
	-- Without ZoneDB the dungeon is known by name alone; without these queries only the quest log header places a quest (Dungeon-Quest-Lookup.lua)
	local zoneDB = ns.ImportQuestieModule("ZoneDB")
	lines[#lines + 1] = string.format(
		"Questie ZoneDB instance table / GetDungeons: %s / %s",
		YesNo(zoneDB and type(zoneDB.instanceIdToAreaId) == "table"),
		YesNo(zoneDB and type(zoneDB.GetDungeons) == "function")
	)
	lines[#lines + 1] =
		string.format("Questie lookups the dungeon match uses: %s", QuestieQueries(DUNGEON_QUESTIE_QUERIES))
	-- World event quests never count for a dungeon, though Questie can place one there (Dungeon-Quest-Lookup.lua)
	local questieEvent = ns.ImportQuestieModule("QuestieEvent")
	if questieEvent and type(questieEvent.IsEventQuest) == "function" then
		local eventQuests = 0
		for _, quest in ipairs((LogQuests())) do
			local found, isEvent = pcall(questieEvent.IsEventQuest, quest.questID)
			if found and isEvent == true then
				eventQuests = eventQuests + 1
			end
		end
		lines[#lines + 1] = string.format("Quests in the log left out as world event quests: %d", eventQuests)
	else
		lines[#lines + 1] = "Questie world event quest list: not found, so no quest is left out as one"
	end
	local dungeon = ns.CurrentDungeon()
	local _, instanceType, _, _, _, _, _, instanceID = GetInstanceInfo()
	if not dungeon then
		-- Only "party" and "raid" count (Dungeon-Quest-Lookup.lua)
		lines[#lines + 1] = string.format("In a dungeon or raid: no (instance type %s)", tostring(instanceType))
		return
	end
	lines[#lines + 1] = string.format("Instance ID: %s", tostring(instanceID))

	local areaIDs = {}
	for areaID in pairs(dungeon.areaIDs) do
		areaIDs[#areaIDs + 1] = areaID
	end
	table.sort(areaIDs)
	lines[#lines + 1] = string.format("Dungeon: %s (key %s)", tostring(dungeon.name), tostring(dungeon.key))
	lines[#lines + 1] = string.format(
		"Questie zone IDs: %s",
		#areaIDs > 0 and table.concat(areaIDs, ", ") or "none, so only the quest log header decides"
	)
	-- Nothing runs in a raid group; each party member gets the shares once per dungeon, once in range (Dungeon-Quests.lua)
	lines[#lines + 1] = string.format("In a raid group, where nothing runs: %s", YesNo(IsInRaid()))
	local status = ns.DungeonShareStatus(dungeon)
	lines[#lines + 1] = string.format("Watching for the party to gather: %s", YesNo(status.watching))
	lines[#lines + 1] = string.format("Announced for this group: %s", YesNo(status.announced))
	lines[#lines + 1] = string.format(
		"Waiting for everyone in range: %s",
		status.waited and string.format("%d of %d seconds", math.floor(status.waited), ns.DUNGEON_SHARE_MAX_WAIT)
			or "no"
	)
	lines[#lines + 1] = string.format("Online party members: %d", #status.members)
	if ns.FLAVOR == "Camelot" then
		lines[#lines + 1] = "  WoW Forever hides party range from add-ons, so everyone counts as in range."
	end
	for _, member in ipairs(status.members) do
		lines[#lines + 1] = string.format(
			"  %s: in range %s, shared this dungeon's quests %s",
			member.unit,
			YesNo(member.inRange),
			YesNo(member.shared)
		)
	end

	local quests = DungeonQuests(dungeon)
	lines[#lines + 1] = string.format("Quests for this dungeon: %d", #quests)
	local _, collapsed = LogQuests()
	if collapsed > 0 then
		lines[#lines + 1] = string.format(
			"  Not counting the quests in %d collapsed zones, which the run on arrival opens to look in",
			collapsed
		)
	end
	for _, quest in ipairs(quests) do
		lines[#lines + 1] = string.format(
			"  %d %s: found by %s, %s, %s",
			quest.questID,
			tostring(quest.title),
			quest.matchedBy,
			QuestState(quest),
			Shareable(quest.pushable)
		)
	end
	local messages = ns.BuildDungeonAnnouncement(quests)
	lines[#lines + 1] = string.format("Announcement (%d messages):", #messages)
	for _, message in ipairs(messages) do
		lines[#lines + 1] = string.format("  %s (%d bytes)", message, #message)
	end
	MissedDungeonLines(lines, dungeon)
end

--[[
	The zone header a quest is listed under, or nil. By quest log index, a quest under a zone collapsed in
	Blizzard's log isn't listed at all, which on Mists can be every zone while the window is shut. Opening
	the zones to look (ns.LogQuests) is something a probe must never do, so such a quest gets nil
]]
local function QuestZone(questID)
	if QUEST_ID_API then
		local headerIndex = C_QuestLog.GetHeaderIndexForQuest(questID)
		local header = headerIndex and C_QuestLog.GetInfo(headerIndex)
		return header and header.title
	end
	for _, quest in ipairs((LogQuests())) do
		if quest.questID == questID then
			return quest.zoneTitle
		end
	end
end

--[[
	What a zone's Share Quests button would share (Zone-Share.lua). On Classic Era, TBC and Mists it selects
	each quest to ask whether it can be shared, so only the zone's quests are counted here
]]
local function ZoneShareLines(lines, zoneTitle)
	if not zoneTitle then
		lines[#lines + 1] = QUEST_ID_API and "  Its zone: (none)"
			or "  Its zone: not listed, as it's collapsed in Blizzard's quest log"
		return
	end
	lines[#lines + 1] = string.format("  Its zone: %s", zoneTitle)
	if QUEST_ID_API then
		local shareable, total = ns.ShareableZoneQuests(zoneTitle)
		lines[#lines + 1] = string.format("  Share Quests: %d of %d quests can be shared", #shareable, total)
		return
	end
	local inZone, total = false, 0
	for entry = 1, GetNumQuestLogEntries() do
		local title, _, _, isHeader, _, _, _, entryID = GetQuestLogTitle(entry)
		if isHeader then
			if inZone then
				break
			end
			inZone = title == zoneTitle
		elseif inZone and entryID then
			total = total + 1
		end
	end
	lines[#lines + 1] =
		string.format("  Share Quests: %d quests; which can be shared is only checked as the button is clicked", total)
end

-- Mirrors Share-On-Pick-Up.lua's checks for the selected quest
local function PickUpShareLine(lines, questID)
	if not IsInGroup() then
		return
	end
	local logIndex = ns.GetLogIndexForQuestID(questID)
	local needs, someoneHas = 0, false
	for index = 1, GetNumSubgroupMembers() do
		local unit = "party" .. index
		if ns.PartyNeedsQuest(questID, logIndex, { unit }) then
			needs = needs + 1
		else
			local connected = UnitIsConnected(unit)
			someoneHas = someoneHas or (ns.IsReadable(connected) and connected and true or false)
		end
	end
	local outcome
	local profile = ns.db and ns.db.profile
	if not (profile and profile.enableQualityOfLife) then
		outcome = "no, the Group Questing switch is off"
	elseif not profile.shareOnPickUp then
		outcome = "no, it's off"
	elseif IsInRaid() then
		outcome = "no, not in a raid group"
	elseif InCombatLockdown() then
		outcome = "not yet, it waits for combat to end"
	elseif ns.sharingQuests then
		outcome = "not yet, it waits for the run of shares going now to end"
	elseif someoneHas then
		outcome = "no, someone in the party has it already"
	elseif needs == 0 then
		outcome = "no, nobody needs it"
	else
		outcome = string.format("yes, to %d members, if the game lets you share it", needs)
	end
	lines[#lines + 1] = string.format("  Share Quests You Pick Up, had you just taken it: %s", outcome)
end

--[[
	The state behind "Share Quests is grayed out or shares nothing", "no
	whisper went out when a share failed" and dungeon quest reports. Reads only: nothing is shared or sent,
	and the quest log's selection and zones are left as they are.
]]
function ns:BuildSharingContextReport()
	local lines = { GetClientHeader(), "" }

	-- Share Quests is grayed out while solo and while a run of shares is still going (Zone-Share.lua)
	lines[#lines + 1] = string.format("In a group: %s", YesNo(IsInGroup()))
	lines[#lines + 1] = string.format("Share run in progress: %s", YesNo(ns.sharingQuests))
	-- In combat automatic and bulk shares wait for it to end, and a failed share gets no whisper (Share-Reminders.lua)
	lines[#lines + 1] = string.format(
		"In combat, where automatic and bulk shares wait and a failed share gets no whisper: %s",
		YesNo(InCombatLockdown())
	)
	lines[#lines + 1] = string.format("Share steps waiting for combat to end: %d", ns.SharesWaitingForCombat())
	-- A quest picked up waits for combat, any other run and the last share's gap, each quest in turn (Share-On-Pick-Up.lua)
	lines[#lines + 1] = string.format(
		"Quests picked up, waiting for their turn to be shared: %d; seconds until another share can go out: %.1f",
		ns.PickUpsWaitingForCombat and ns.PickUpsWaitingForCombat() or 0,
		ns.db and ns.SecondsUntilNextShare() or 0
	)
	lines[#lines + 1] = string.format("Seconds between shares in use: %s", tostring(ns.db and ns.GetShareInterval()))
	local questID = SelectedQuest()
	SelectedQuestLine(lines)
	if questID then
		local pushable
		if QUEST_ID_API then
			pushable = C_QuestLog.IsPushableQuest(questID)
		elseif ns.GetSelectedQuestID() == questID then
			-- Reads Blizzard's selected quest, which on Mists can be another than the window's
			pushable = GetQuestLogPushable() and true or false
		end
		lines[#lines + 1] = string.format(
			"  The game lets you share it: %s",
			pushable == nil and "not checked (Blizzard's selected quest is another)" or YesNo(pushable)
		)
		--[[
			Every share leaves out a quest everyone it could reach already has; a member out of range or kept
			secret, whom Questie doesn't answer for, counts as needing it (Share-Needs.lua)
		]]
		if IsInGroup() then
			lines[#lines + 1] = string.format(
				"  Anyone in the group needs it shared: %s",
				YesNo(ns.PartyNeedsQuest(questID, select(3, SelectedQuest())))
			)
		end
		PickUpShareLine(lines, questID)
		ZoneShareLines(lines, QuestZone(questID))
	end

	--[[
		The Group Questing switch stands in front of every automatic share, whisper and announcement below it. A
		whisper goes out only with it and whispers on, for a result within the share interval of the share
	]]
	lines[#lines + 1] = ""
	Setting(lines, "Group Questing switch (off, nothing below happens by itself)", "enableQualityOfLife")
	Setting(lines, "Whisper when a share fails", "shareWhispers")
	Setting(lines, "Share Quests You Pick Up", "shareOnPickUp")
	Setting(lines, "Tell Me What New Party Members Need", "zoneShareOffer")
	Setting(lines, "  Its sound", "zoneShareOfferSound")
	-- Each party member's zone check: due, done or waiting, and why the last try did what it did (Zone-Share-Offer.lua)
	if ns.ZoneShareOfferStatus then
		local members, ready, checking = ns.ZoneShareOfferStatus()
		local zone = ns.CurrentZone()
		lines[#lines + 1] = string.format(
			"Zone check: ready %s, checking %s, your zone %s",
			YesNo(ready),
			YesNo(checking),
			zone and string.format("%s (%s)", zone.name, tostring(zone.zoneMapID)) or "unknown"
		)
		for _, line in ipairs(members) do
			lines[#lines + 1] = "  " .. line
		end
	end
	Setting(lines, "Seconds between shares", "shareInterval")
	-- Party only: no whisper in a raid, a battleground or an arena (Share-Reminders.lua)
	local _, instanceType = IsInInstance()
	lines[#lines + 1] = string.format("In a raid / instance type: %s / %s", YesNo(IsInRaid()), tostring(instanceType))
	lines[#lines + 1] = string.format(
		"Whispers can go out here: %s",
		YesNo(IsInGroup() and not IsInRaid() and instanceType ~= "pvp" and instanceType ~= "arena")
	)
	--[[
		A share result names no quest, so it's matched to the last share, and only within the seconds between
		shares; one whose quest the add-on couldn't tell leaves the one before it as the last (Share-Reminders.lua)
	]]
	local sharedID, sharedAt, pushedAt = ns.LastShare()
	lines[#lines + 1] = string.format(
		"Last share with its quest known: %s; last share of any: %s",
		sharedAt and string.format("%s, %.0f seconds ago", tostring(sharedID), GetTime() - sharedAt)
			or "(none this session)",
		pushedAt and string.format("%.0f seconds ago", GetTime() - pushedAt) or "(none this session)"
	)
	-- In chat lockdown on WoW Forever the share result can't be read, so no whisper goes out (Share-Reminders.lua)
	lines[#lines + 1] = string.format(
		"Chat messaging lockdown: %s",
		YesNo(C_ChatInfo.InChatMessagingLockdown and C_ChatInfo.InChatMessagingLockdown())
	)
	for _, result in ipairs(SHARE_RESULTS) do
		lines[#lines + 1] = string.format(
			"Share result %s: %s",
			result,
			type(_G[result]) == "string" and "found" or "missing, so no whisper for it"
		)
	end
	-- Without Questie's links a whisper names the quest in brackets instead
	local questieLink = ns.ImportQuestieModule("QuestieLink")
	local hasLinks = questieLink
		and (
			type(questieLink.GetNativeQuestLinkStringById) == "function"
			or type(questieLink.GetQuestLinkStringById) == "function"
		)
	lines[#lines + 1] = string.format("Questie quest links: %s", hasLinks and "found" or "not found")

	-- The Example lines under the sharing settings name these; a client with no sample quests shows none (Options-Group-Questing.lua)
	local samples, titled = ns.SAMPLE_QUEST_IDS or {}, 0
	for _, sampleID in ipairs(samples) do
		if ns.GetQuestTitleByID(sampleID) then
			titled = titled + 1
		end
	end
	lines[#lines + 1] = string.format("Example lines' sample quests: %d, titles loaded: %d", #samples, titled)
	lines[#lines + 1] = string.format(
		"Example lines' sample dungeon: %s (%s)",
		tostring(ns.SAMPLE_DUNGEON_AREA_ID),
		tostring(ns.SAMPLE_DUNGEON_AREA_ID and C_Map.GetAreaInfo(ns.SAMPLE_DUNGEON_AREA_ID))
	)
	lines[#lines + 1] = string.format(
		"Example lines' sample zone: %s (%s)",
		tostring(ns.SAMPLE_ZONE_AREA_ID),
		tostring(ns.SAMPLE_ZONE_AREA_ID and C_Map.GetAreaInfo(ns.SAMPLE_ZONE_AREA_ID))
	)

	DungeonQuestLines(lines)

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Quest Map Context
--------------------------------------------------------------------------------

local function MapLine(label, mapID)
	local info = mapID and C_Map.GetMapInfo(mapID)
	return string.format("%s: %s (%s)", label, tostring(mapID), tostring(info and info.name))
end

-- The areas Quest-Map-Reveal.lua can draw for the map's art, and how many of them the character has explored
local function MapRevealLine(mapID)
	local artID = mapID and C_Map.GetMapArtID(mapID)
	local areas = artID and ns.MAP_REVEAL_OVERLAYS and ns.MAP_REVEAL_OVERLAYS[artID]
	if not areas then
		return string.format("Map art: %s, no unexplored areas listed for it", tostring(artID))
	end
	local listed = 0
	for _ in pairs(areas) do
		listed = listed + 1
	end
	local explored = C_MapExplorationInfo.GetExploredMapTextures(mapID)
	return string.format("Map art: %s, areas listed: %d, explored: %d", artID, listed, explored and #explored or 0)
end

-- Why the map leaves an icon out, or nil when it draws it (Questie-Map.lua's IsShownIcon)
local function SkipReason(icon)
	local texture = icon.texture
	if icon.type == "line" then
		return "route line"
	elseif type(texture) ~= "table" or not texture.GetVertexColor then
		return "no texture"
	end
	local _, _, _, alpha = texture:GetVertexColor()
	if (alpha or 0) <= 0 then
		return "faded out entirely"
	end
end

--[[
	Questie's icons on the world map for a quest, as Questie-Map.lua finds
	them: the total, per map how many the map draws and how many it leaves
	out, how many of the quest's carry Questie's scale for their kind (the
	map draws the rest at its base size), and why the left-out ones were,
	by Questie's kind of icon ("complete", "monster").
]]
local function QuestieIcons(pins, questID)
	local total, drawn, skipped, scaled, reasons = 0, {}, {}, 0, {}
	for icon, placement in pairs(pins) do
		if type(icon) == "table" and type(icon.data) == "table" and type(placement) == "table" then
			total = total + 1
			local mapID = placement.uiMapID
			if questID and icon.data.Id == questID and mapID and not icon.isManualIcon then
				local reason = SkipReason(icon)
				local counts = reason and skipped or drawn
				counts[mapID] = (counts[mapID] or 0) + 1
				if reason then
					local key = string.format("%s (%s)", reason, tostring(icon.data.Type))
					reasons[key] = (reasons[key] or 0) + 1
				end
				if icon.data.GetIconScale then
					scaled = scaled + 1
				end
			end
		end
	end
	return total, drawn, skipped, scaled, reasons
end

-- Questie's calls that Questie-Map.lua hooks, so the map redraws as icons come and go
local QUESTIE_PIN_CALLS =
	{ "AddWorldMapIconMap", "AddWorldMapIconWorld", "RemoveWorldMapIcon", "RemoveAllWorldMapIcons" }

-- An objective's spawns in the map's zone, and how many of them Questie-Map-Areas.lua would place
local function ObjectiveSpawns(objective, mapID, zoneDB, phasing)
	local inZone, placed = 0, 0
	for _, spawnData in pairs(objective.spawnList) do
		local spawnsByArea = type(spawnData) == "table" and spawnData.Spawns or {}
		for areaID, spawns in pairs(spawnsByArea) do
			if zoneDB:GetUiMapIdByAreaId(areaID) == mapID then
				for _, spawn in ipairs(spawns) do
					inZone = inZone + 1
					local x, y = spawn[1], spawn[2]
					local visible = not (phasing and phasing.IsSpawnVisible) or phasing.IsSpawnVisible(spawn[3])
					if x and y and x >= 0 and y >= 0 and visible then
						placed = placed + 1
					end
				end
			end
		end
	end
	return inZone, placed
end

--[[
	Why the quest shown gets no objective areas on the map shown: the Questie pieces
	Questie-Map-Areas.lua places spawns with, the zone's size in yards, and for each objective with an icon
	drawn here, how many of its spawns are in the zone and placed (in your phase, with a position). An
	objective with none placed keeps Questie's icons. partIcons are a chain quest's own markers, which stand
	in for Questie's while it isn't in the log
]]
local function ObjectiveAreaLines(lines, pins, partIcons, questID, mapID)
	local zoneDB = ns.ImportQuestieModule("ZoneDB")
	local phasing = ns.ImportQuestieModule("Phasing")
	local hasAreaLookup = zoneDB and type(zoneDB.GetUiMapIdByAreaId) == "function"
	lines[#lines + 1] = string.format("Questie ZoneDB GetUiMapIdByAreaId: %s", hasAreaLookup and "found" or "not found")
	lines[#lines + 1] = string.format(
		"Questie Phasing IsSpawnVisible: %s",
		(phasing and type(phasing.IsSpawnVisible) == "function") and "found" or "not found, so every spawn counts"
	)
	local zoneLibrary = ns.QuestieHereBeDragons()
	local width, height
	if mapID and zoneLibrary and type(zoneLibrary.GetZoneSize) == "function" then
		width, height = zoneLibrary:GetZoneSize(mapID)
	end
	lines[#lines + 1] = string.format("Zone size in yards: %s x %s", tostring(width), tostring(height))
	if not (hasAreaLookup and questID and mapID and (partIcons or type(pins) == "table")) then
		return
	end

	local seen, objectives = {}, {}
	local function AddObjective(data, uiMapID)
		local objective = data.ObjectiveData
		if
			uiMapID == mapID
			and type(objective) == "table"
			and type(objective.spawnList) == "table"
			and not seen[objective]
		then
			seen[objective] = true
			objectives[#objectives + 1] = objective
		end
	end
	if partIcons then
		for _, icon in ipairs(partIcons) do
			AddObjective(icon.data, icon.uiMapID)
		end
	else
		for icon, placement in pairs(pins) do
			local data = type(icon) == "table" and icon.data
			if
				type(data) == "table"
				and data.Id == questID
				and data.Type ~= "available"
				and data.Type ~= "complete"
				and type(placement) == "table"
				and not SkipReason(icon)
			then
				AddObjective(data, placement.uiMapID)
			end
		end
	end
	lines[#lines + 1] = string.format("The quest's objectives with spawns drawn here: %d", #objectives)
	for _, objective in ipairs(objectives) do
		local inZone, placed = ObjectiveSpawns(objective, mapID, zoneDB, phasing)
		lines[#lines + 1] =
			string.format("  %s: %d spawns in this zone, %d placed", tostring(objective.Description), inZone, placed)
	end
end

--[[
	Where the player's arrow goes on the map shown, found as Player-Map-Pin.lua finds it: Questie's
	HereBeDragons, else Blizzard's own answer. The arrow hides off the map or without a readable facing
]]
local function PlayerArrowLine(mapID)
	local x, y
	local routes = ns.routes
	local hereBeDragons = mapID and routes and routes.HereBeDragons()
	if hereBeDragons then
		local worldX, worldY, instance = routes.PlayerPosition()
		if ns.IsReadable(worldX, worldY, instance) and worldX then
			x, y = hereBeDragons:GetZoneCoordinatesFromWorldInstance(worldX, worldY, instance, mapID, true)
		end
	end
	if not (x and y) and mapID then
		local position = C_Map.GetPlayerMapPosition(mapID, "player")
		if position then
			x, y = position:GetXY()
			if not ns.IsReadable(x, y) then
				x, y = nil, nil
			end
		end
	end
	local facing = GetPlayerFacing()
	return string.format(
		"Your arrow on the map shown: %s, facing %s",
		(x and y) and string.format("%.3f, %.3f%s", x, y, (x < 0 or x > 1 or y < 0 or y > 1) and " (off the map)" or "")
			or "(no position)",
		ns.IsReadable(facing) and tostring(facing) or "unreadable"
	)
end

--[[
	The state behind "the map is missing", "the map shows the wrong zone" and
	"the zone is bare parchment" reports. The map follows the quest in the details through Questie's world map
	icons, or a chain quest's own markers. Reads only.
]]
function ns:BuildMapContextReport()
	local lines = { GetClientHeader(), "" }
	local questMap = ns.questMap
	local canvas = questMap and questMap.canvas

	lines[#lines + 1] =
		string.format("Map closed with Hide Map (remembered): %s", YesNo(ns.db and ns.db.global.mapHidden))
	lines[#lines + 1] = string.format(
		"Map hidden as the quest log is empty: %s",
		YesNo(questMap and questMap.IsLogEmpty and questMap.IsLogEmpty())
	)
	lines[#lines + 1] = string.format("Map frame built: %s", YesNo(questMap and questMap.holder))
	if questMap and questMap.holder then
		lines[#lines + 1] = string.format("Map: %s", Shown(questMap.panel))
		lines[#lines + 1] = string.format("Map visible on screen: %s", YesNo(canvas and canvas:IsVisible()))
		lines[#lines + 1] = MapLine("Map showing", canvas and canvas:GetMapID())
		lines[#lines + 1] = MapRevealLine(canvas and canvas:GetMapID())
		lines[#lines + 1] = string.format(
			"Zone picker opens from the zone's name: %s",
			YesNo(questMap.zoneButton and questMap.zoneButton:IsMouseEnabled())
		)
		-- A rest on a Questie icon opens its menu, and one on the zone's name the picker, through Routes (Questie-Map.lua)
		local mapMenus = ns.routes
		lines[#lines + 1] = string.format(
			"Icon menus and the zone picker on a rest (Routes): %s",
			(
				mapMenus
				and type(mapMenus.OpenMapMenu) == "function"
				and type(mapMenus.MapMenuRows) == "function"
				and type(mapMenus.OpenOnRest) == "function"
			)
					and "found"
				or "missing, so resting on an icon or the zone's name opens nothing"
		)
		-- Quest-Map-Reveal.lua hooks these as the map is built; with none, unexplored areas stay bare
		local pins, withRefresh = 0, 0
		for pin in canvas:EnumeratePinsByTemplate("MapExplorationPinTemplate") do
			pins = pins + 1
			if type(pin.RefreshOverlays) == "function" then
				withRefresh = withRefresh + 1
			end
		end
		lines[#lines + 1] = string.format("Exploration pins: %d, with RefreshOverlays: %d", pins, withRefresh)
		lines[#lines + 1] = PlayerArrowLine(canvas and canvas:GetMapID())
	end
	lines[#lines + 1] = string.format(
		"Map reveal table: %s",
		type(ns.MAP_REVEAL_OVERLAYS) == "table"
				and string.format("%d map arts listed", CountKeys(ns.MAP_REVEAL_OVERLAYS))
			or "missing"
	)
	lines[#lines + 1] = MapLine("Your zone", MapUtil.GetDisplayableMapForPlayer())
	-- Zone Info's lists leave out quests by level (Zone-Info-Data.lua)
	lines[#lines + 1] = string.format("Level: %d of %d", UnitLevel("player"), GetMaxPlayerLevel())

	lines[#lines + 1] = ""
	-- The map follows the quest in the details, which is another than the list's while a chain's quest is open (Forever-Quest-Map.lua)
	local questID, inLog = ShownQuest()
	SelectedQuestLine(lines)
	lines[#lines + 1] = string.format(
		"Quest the map follows: %s",
		questID
				and string.format(
					"%d, %s, %s",
					questID,
					OWN_WINDOW and ns.questLog.chainQuestID and "opened from its chain" or "the selected one",
					inLog and "found in the log" or "not in the log, or its zone is collapsed"
				)
			or "(none)"
	)
	if questID and OWN_WINDOW and not CLASSIC_ERA_OR_TBC and GetQuestUiMapID then
		lines[#lines + 1] = MapLine("  Blizzard's zone for it", GetQuestUiMapID(questID))
	end
	-- Where the map goes without Questie's icons; on WoW Forever only where Blizzard's zone above is 0 (Questie-Map.lua)
	if questID and questMap and questMap.QuestGiverMapID then
		lines[#lines + 1] = MapLine("  Quest giver's zone in Questie", questMap.QuestGiverMapID(questID))
	end

	lines[#lines + 1] = ""
	local pinsLibrary = ns.QuestieHereBeDragonsPins()
	lines[#lines + 1] = string.format("Questie: %s", Loaded(ns.QUESTIE_ADDON_NAME))
	lines[#lines + 1] = string.format(
		"Questie's map libraries: HereBeDragons %s, HereBeDragons-Pins %s",
		QuestieLibraryFound(ns.QuestieHereBeDragons(), "HereBeDragonsQuestie-2.0"),
		-- The icon lists the map reads came in Questie 12.21.0 (Utilities.lua's QuestieHereBeDragonsPins)
		pinsLibrary and "found (Questie module)" or "not found (needs Questie 12.21.0 or later)"
	)
	if pinsLibrary then
		local present = 0
		for _, name in ipairs(QUESTIE_PIN_CALLS) do
			if type(pinsLibrary[name]) == "function" then
				present = present + 1
			end
		end
		lines[#lines + 1] =
			string.format("Questie icon calls the map redraws on: %d of %d present", present, #QUESTIE_PIN_CALLS)
	end
	local pins = ns.QuestieWorldMapIcons() -- Every icon Questie has registered, Questie 12.21.0 on (Utilities.lua)
	if type(pins) == "table" then
		local total, drawn, skipped, scaled, reasons = QuestieIcons(pins, questID)
		lines[#lines + 1] = string.format("Questie world map icons placed: %d", total)
		local maps, seen = {}, {}
		for _, counts in ipairs({ drawn, skipped }) do
			for mapID in pairs(counts) do
				if not seen[mapID] then
					seen[mapID] = true
					maps[#maps + 1] = mapID
				end
			end
		end
		table.sort(maps)
		lines[#lines + 1] = "Questie's icons for it, by zone (drawn / left out):" .. (#maps == 0 and " (none)" or "")
		for _, mapID in ipairs(maps) do
			lines[#lines + 1] = MapLine(string.format("  %d / %d in", drawn[mapID] or 0, skipped[mapID] or 0), mapID)
		end
		if #maps > 0 then
			lines[#lines + 1] = string.format("  Sized by Questie's scale for their kind: %d", scaled)
		end
		for reason, count in pairs(reasons) do
			lines[#lines + 1] = string.format("  Left out, %s: %d", reason, count)
		end
	end
	--[[
		A chain's quest open in the details, whose markers the map builds itself, in place of Questie's, while it
		isn't in the log (Quest-Chain-Data.lua)
	]]
	local chainQuestID = ns.questLog and ns.questLog.chainQuestID
	local partIcons
	if chainQuestID and questMap then
		partIcons = ns.GetChainPartIcons(chainQuestID)
		lines[#lines + 1] = string.format(
			"Quest chain part shown: %d, its own markers: %s",
			chainQuestID,
			partIcons and tostring(#partIcons) or "(none, or it's in the log)"
		)
		local counts, maps = {}, {}
		for _, icon in ipairs(partIcons or {}) do
			if not counts[icon.uiMapID] then
				maps[#maps + 1] = icon.uiMapID
			end
			counts[icon.uiMapID] = (counts[icon.uiMapID] or 0) + 1
		end
		table.sort(maps)
		for _, mapID in ipairs(maps) do
			lines[#lines + 1] = MapLine(string.format("  %d in", counts[mapID]), mapID)
		end
	end
	local questieProfile = QuestieProfile()
	if questieProfile then
		-- The colored glow behind objective icons shows only with Questie's own always-glow setting on
		lines[#lines + 1] = string.format("Questie always glow on map: %s", tostring(questieProfile.alwaysGlowMap))
		-- Questie hides or fades its own icons by these; the map still draws the ones it hides (Questie-Map.lua)
		-- Questie's icon switch, which its world map button, its minimap button and /questie toggle all flip
		lines[#lines + 1] = string.format("Questie icons on: %s", tostring(questieProfile.enabled))
		lines[#lines + 1] = string.format(
			"Questie map icons / objectives / turn-ins: %s / %s / %s",
			tostring(questieProfile.enableMapIcons),
			tostring(questieProfile.enableObjectives),
			tostring(questieProfile.enableTurnins)
		)
		lines[#lines + 1] = string.format(
			"Questie hides untracked / unexplored icons: %s / %s, fade level %s",
			tostring(questieProfile.hideUntrackedQuestsMapIcons),
			tostring(questieProfile.hideUnexploredMapIcons),
			tostring(questieProfile.iconFadeLevel)
		)
	end
	lines[#lines + 1] = string.format(
		"Map follows Questie's icons for: %s",
		tostring(questMap and questMap.questieQuestID or "(no quest)")
	)
	if OWN_WINDOW and CLASSIC_ERA_OR_TBC then
		-- Classic Era and TBC's map shows the explored areas only, which hold their redraws until combat ends (Forever-Quest-Map.lua)
		lines[#lines + 1] =
			string.format("In combat, so the explored areas wait to redraw: %s", YesNo(InCombatLockdown()))
	elseif OWN_WINDOW then
		--[[
			Blizzard's objective area and quest marker draw the quest shown only, and nothing while Questie's
			icons have it or it isn't in the log, with a marker at its next waypoint when its objectives are in
			another zone (WoW Forever only) (Forever-Quest-Map.lua). On Mists they draw only for quests it has map
			data for
		]]
		local blizzardID = inLog and questID ~= (questMap and questMap.questieQuestID) and questID or nil
		lines[#lines + 1] =
			string.format("Blizzard's objective area and quest marker drawn for: %s", tostring(blizzardID or "(none)"))
		-- The map adds each of Blizzard's layers only where this client has it (Forever-Quest-Map.lua)
		lines[#lines + 1] = string.format(
			"Blizzard's map layers on this client: fog %s, objective areas %s, dungeon entrances %s, flight points %s",
			YesNo(_G.FogOfWarFrameMixin and _G.FogOfWarDataProviderMixin),
			YesNo(_G.QuestBlobDataProviderMixin),
			YesNo(_G.DungeonEntranceDataProviderMixin),
			YesNo(_G.FlightPointDataProviderMixin)
		)
		-- Those layers, the dungeon entrances and the flight points hold their redraws until combat ends
		lines[#lines + 1] =
			string.format("In combat, so Blizzard's layers wait to redraw: %s", YesNo(InCombatLockdown()))
		local mapID = canvas and canvas:GetMapID()
		if blizzardID and mapID and C_QuestLog.GetNextWaypointForMap then
			local x, y = C_QuestLog.GetNextWaypointForMap(blizzardID, mapID)
			lines[#lines + 1] = string.format(
				"  Next waypoint on the map shown: %s",
				(x and y) and string.format("%.3f, %.3f", x, y) or "(none)"
			)
		end
	end
	-- Built from Questie's spawns for each objective on the map shown (Questie-Map-Areas.lua)
	Setting(lines, "Show objective areas", "showObjectiveAreas")
	lines[#lines + 1] = string.format("Objective areas shaded: %s", tostring(questMap and questMap.areaCount))
	ObjectiveAreaLines(lines, pins, partIcons, questID, canvas and canvas:GetMapID())

	-- Zone Info under the map (Zone-Info.lua)
	Setting(lines, "Show zone info", "showZoneInfo")
	local zoneInfoBox = questMap and questMap.zoneInfoBox
	lines[#lines + 1] = string.format("Zone Info: %s", zoneInfoBox and Shown(zoneInfoBox) or "(not built)")
	lines[#lines + 1] = string.format("Zone Info browsing zone: %s", tostring(questMap and questMap.browseMapID))
	local wanted = {}
	for wantedID in pairs(ns.zoneInfoData and ns.zoneInfoData.WantedPickUps() or {}) do
		wanted[#wanted + 1] = tostring(wantedID)
	end
	table.sort(wanted)
	lines[#lines + 1] =
		string.format("Zone Info pick-ups on the route: %s", #wanted > 0 and table.concat(wanted, ", ") or "(none)")
	--[[
		The box builds only with the wide quest log on, and its lists need Routes, Questie started with its map
		library, Questie's database and its set of available quests; until then it reads "Reading quests..."
		or that it needs Questie (Zone-Info.lua, Zone-Info-Data.lua's Build)
	]]
	local zoneInfoData = ns.zoneInfoData
	lines[#lines + 1] = string.format("Zone Info built: %s", YesNo(ns.zoneInfo and ns.zoneInfo.built))
	if zoneInfoData then
		local zoneMapID = (questMap and questMap.browseMapID) or (canvas and canvas:GetMapID())
		lines[#lines + 1] = MapLine("Zone Info zone", zoneMapID and zoneInfoData.ZoneOf(zoneMapID))
		lines[#lines + 1] =
			string.format("Zone Info working out a zone's lists now: %s", YesNo(zoneInfoData.IsWorking()))
		lines[#lines + 1] =
			string.format("Things to Bring items still loading: %d", CountKeys(zoneInfoData.pendingItems))
	end
	local questieDB = ns.ImportQuestieModule("QuestieDB")
	local availableQuests = ns.ImportQuestieModule("AvailableQuests")
	local available = availableQuests and availableQuests.__availableQuests
	lines[#lines + 1] = string.format(
		"Zone Info lists need: Routes %s, Questie ready for a route %s, QuestieDB queries %s, Questie's available quests %s",
		ns.routes and "loaded" or "MISSING",
		YesNo(ns.routes and ns.routes.IsQuestieReady()),
		YesNo(questieDB and type(questieDB.QueryQuestSingle) == "function"),
		type(available) == "table" and tostring(CountKeys(available)) or "not yet"
	)

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Quest Tooltips Context
--------------------------------------------------------------------------------

-- Questie's tooltip handlers Questie-Tooltips.lua wraps at load, before Questie hooks them to the tooltips
local QUESTIE_TOOLTIP_HANDLERS = { "AddUnitDataToTooltip", "AddItemDataToTooltip", "AddObjectDataToTooltip" }

-- The add-on whose code last wrote a field, as issecurevariable names it, or "missing" where it holds nothing
local function WrittenBy(owner, key)
	if type(owner) ~= "table" or owner[key] == nil then
		return "missing"
	end
	local secure, taintedBy = issecurevariable(owner, key)
	return secure and "the game" or tostring(taintedBy)
end

-- The state behind "the tooltips still look like Questie's" and "my party's progress isn't listed" reports. Reads only.
function ns:BuildQuestTooltipsContextReport()
	local lines = { GetClientHeader(), "" }
	-- Read at each hover, so a change applies on the next tooltip (Questie-Tooltips.lua)
	lines[#lines + 1] = string.format("Saved settings loaded: %s", YesNo(ns.db))
	Setting(lines, "Quest Tooltips switch", "questTooltips")

	--[[
		Set up at load only where Questie's tooltip module has its handlers and GetTooltip; each one wrapped reads
		as written by this add-on
	]]
	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format("Questie: %s", Loaded(ns.QUESTIE_ADDON_NAME))
	lines[#lines + 1] =
		string.format("Questie started: %s", tostring(type(Questie) == "table" and Questie.started or nil))
	local tooltips = ns.ImportQuestieModule("QuestieTooltips")
	local handlers = tooltips and tooltips.private
	local ready = type(handlers) == "table" and type(tooltips.GetTooltip) == "function"
	lines[#lines + 1] = string.format(
		"Questie's tooltip module (QuestieTooltips with its handlers and GetTooltip): %s",
		ready and "found" or "not found, so every tooltip is Questie's own"
	)
	if ready then
		lines[#lines + 1] =
			string.format("QuestieTooltips.GetTooltip last written by: %s", WrittenBy(tooltips, "GetTooltip"))
		for _, name in ipairs(QUESTIE_TOOLTIP_HANDLERS) do
			lines[#lines + 1] = string.format(
				"Questie handler %s: %s",
				name,
				type(handlers[name]) == "function" and ("found, last written by " .. WrittenBy(handlers, name))
					or "missing, so those tooltips stay Questie's own"
			)
		end
		lines[#lines + 1] = string.format(
			"Mobs, objects and items Questie has quest lines for (QuestieTooltips.lookupByKey): %s",
			type(tooltips.lookupByKey) == "table" and tostring(CountKeys(tooltips.lookupByKey)) or "not found"
		)
	end
	local mapIcons = ns.ImportQuestieModule("MapIconTooltip")
	lines[#lines + 1] = string.format(
		"Questie's map icon tooltips (MapIconTooltip.ShowOnTooltip): %s",
		(mapIcons and type(mapIcons.ShowOnTooltip) == "function")
				and ("found, last written by " .. WrittenBy(mapIcons, "ShowOnTooltip"))
			or "not found, so map icon tooltips stay Questie's own"
	)
	-- The block's quest titles, objective names and counts come from Routes' helpers
	lines[#lines + 1] = string.format(
		"Routes: %s",
		ns.routes and "loaded" or "not loaded (Features/Routes/Routes.xml missing), so the block can't be drawn"
	)

	-- Questie's own settings the block follows: givers' quests, drop chances, and whose progress shows
	local profile = QuestieProfile() or {}
	lines[#lines + 1] = ""
	lines[#lines + 1] =
		string.format("Questie: quests on quest givers' tooltips: %s", tostring(profile.showQuestsInNpcTooltip))
	lines[#lines + 1] = string.format("Questie: drop chances on tooltips: %s", tostring(profile.enableTooltipDroprates))
	lines[#lines + 1] = string.format("Questie: only party members' progress: %s", tostring(profile.onlyPartyShared))

	-- Everyone else's progress: Questie's shared logs, and on WoW Forever the game's own lines for members without Questie
	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format("In a group, where names show under each objective: %s", YesNo(IsInGroup()))
	local comms = ns.ImportQuestieModule("QuestieComms")
	lines[#lines + 1] = string.format(
		"Questie's shared quest logs (QuestieComms): %s",
		(comms and type(comms.data) == "table") and "found" or "not found, so only your own progress shows"
	)
	local forever = ns.ImportQuestieModule("Forever")
	lines[#lines + 1] = string.format(
		"Party progress from the game's own tooltip lines (Questie's Forever.GetNativePartyProgress): %s",
		(forever and type(forever.GetNativePartyProgress) == "function") and "found" or "not found"
	)

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Routes Context
--------------------------------------------------------------------------------

-- The route's two pin templates in Routes.xml, which Routes-Map.lua draws on the world map
local ROUTE_LINE_TEMPLATE = "PrettyWideQuestLogRouteLinePinTemplate"
local ROUTE_STOP_TEMPLATE = "PrettyWideQuestLogRouteStopPinTemplate"

-- The QuestieDB lookups a plan makes (Routes-Nodes.lua, Routes-Questie.lua, Routes-Pick-Ups.lua, Routes-Quest-Plans.lua)
local ROUTE_QUESTIE_QUERIES =
	{ "QueryNPCSingle", "QueryObjectSingle", "QueryQuestSingle", "QueryItemSingle", "GetQuestTagInfo" }

local function RouteSetting(lines, label, key)
	lines[#lines + 1] = string.format("%s: %s", label, tostring(ns.routes.Settings()[key]))
end

local function WorldPosition(x, y, instance)
	if not (x and y) then
		return "(the client won't say)"
	end
	return string.format("%.0f, %.0f yards on continent %s", x, y, tostring(instance))
end

local function PinCount(map, template)
	local count = 0
	for _ in map:EnumeratePinsByTemplate(template) do
		count = count + 1
	end
	return count
end

--[[
	Questie's quest log as a plan reads it: each quest's state, and the objectives still to do, split by
	whether Questie has placed their spawns yet. An objective without spawns has no place on the route. A
	dungeon or raid quest's objectives are left off, its turn-in kept, and a timed or escort quest goes
	first (Routes-Nodes.lua)
]]
local function RouteQuestLines(lines)
	local toDo, done, failed, withSpawns, withoutSpawns = 0, 0, 0, 0, 0
	local instance, timed, escort = 0, 0, 0
	local timedQuests = ns.routes.TimedQuests()
	for questID, quest in pairs(ns.routes.QuestLog()) do
		if type(quest) == "table" then
			local state = ns.routes.QuestState(quest)
			-- A failed quest never goes first
			if state ~= -1 and timedQuests[questID] then
				timed = timed + 1
			elseif state ~= -1 and ns.routes.IsEscort(questID) then
				escort = escort + 1
			end
			if state == 1 then
				done = done + 1
			elseif state == -1 then
				failed = failed + 1
			elseif ns.routes.IsInstanceQuest(questID) then
				instance = instance + 1
			else
				toDo = toDo + 1
				ns.routes.ForEachObjective(quest, function(_, objective)
					if type(objective) == "table" and not objective.Completed then
						if ns.routes.HasSpawns(objective) then
							withSpawns = withSpawns + 1
						else
							withoutSpawns = withoutSpawns + 1
						end
					end
				end)
			end
		end
	end
	lines[#lines + 1] = string.format(
		"Quests in Questie's quest log: %d to do, %d done (turn-ins), %d failed, %d dungeon or raid (objectives left off the route)",
		toDo,
		done,
		failed,
		instance
	)
	lines[#lines + 1] = string.format(
		"Objectives still to do: %d with spawns placed, %d without (left off the route)",
		withSpawns,
		withoutSpawns
	)
	lines[#lines + 1] = string.format("Going first: %d timed quests, %d escort quests (not timed)", timed, escort)
end

--[[
	Each clock that puts a quest first (routes.TimedQuests): a quest timer, a quest item that runs out
	(Routes-Timed-Items.lua), or a quest that hands out a timed quest's item and borrows its clock
	(Routes-Sub-Quests.lua). The timer warnings print in chat as a clock drops to 5 and to 1 minute, once a
	clock, so a borrowed one gets none (Timer-Warnings.lua)
]]
local function RouteTimedLines(lines)
	local routes = ns.routes
	local timed, borrowed = routes.TimedQuests()
	local byItem = routes.TimedItemQuests()
	local log = routes.QuestLog()
	local subQuests = routes.SubQuests(log)
	local questIDs = {}
	for questID in pairs(timed) do
		questIDs[#questIDs + 1] = questID
	end
	table.sort(questIDs)
	lines[#lines + 1] = string.format("Clocks running: %d", #questIDs)
	for _, questID in ipairs(questIDs) do
		local from = "a quest timer"
		if borrowed and borrowed[questID] then
			from =
				string.format("borrowed from quest %s, so no timer warnings of its own", tostring(subQuests[questID]))
		elseif byItem[questID] then
			from = "its quest item"
		end
		local quest = log[questID]
		lines[#lines + 1] = string.format(
			"  %d %s: %s seconds left, from %s",
			questID,
			tostring(type(quest) == "table" and quest.name or ""),
			tostring(timed[questID]),
			from
		)
	end
	-- Quests done first for a quest whose item they hand out (Routes-Sub-Quests.lua)
	local subIDs = {}
	for subID, parentID in pairs(subQuests) do
		subIDs[#subIDs + 1] = string.format("%d for %d", subID, parentID)
	end
	table.sort(subIDs)
	lines[#lines + 1] = string.format(
		"Quests done first for another quest's item: %s",
		#subIDs > 0 and table.concat(subIDs, ", ") or "(none)"
	)
	-- An item a quest needs and the bags don't hold, gone after where Questie says it's got (Routes-Missing-Items.lua)
	local missing = {}
	for _, node in ipairs(routes.nodes or {}) do
		if node.item and node.key == node.questID .. ":item" .. node.item then
			missing[#missing + 1] = string.format("%d for %d", node.item, node.questID)
		end
	end
	table.sort(missing)
	lines[#lines + 1] = string.format(
		"Missing quest items on the route to get: %s",
		#missing > 0 and table.concat(missing, ", ") or "(none)"
	)
	--[[
		An objective with nowhere to go, made from items that drop, planned at those items' places instead,
		as item for quest (Routes-Nodes.lua's SourceItemNodes)
	]]
	local fromSources = {}
	for _, node in ipairs(routes.nodes or {}) do
		if type(node.key) == "string" and node.key:find(":s%d+$") and type(node.objective) == "table" then
			fromSources[#fromSources + 1] =
				string.format("%s for %s", tostring(node.objective.itemID), tostring(node.questID))
		end
	end
	table.sort(fromSources)
	lines[#lines + 1] = string.format(
		"Items to make an objective from, on the route: %s",
		#fromSources > 0 and table.concat(fromSources, ", ") or "(none)"
	)
end

-- Each task of a stop, or of what the arrow shows, as the arrow and the map's markers list them
local function TaskLines(lines, tasks)
	for _, task in ipairs(tasks) do
		lines[#lines + 1] = string.format(
			"  %s %s: %s%s",
			tostring(task.questID or ""),
			tostring(task.questName or ""),
			ns.routes.TaskText(task),
			task.party and " (a party member's quest)" or ""
		)
	end
end

local function RouteStopLines(lines, label, stop)
	if not stop then
		lines[#lines + 1] = string.format("%s: (none)", label)
		return
	end
	lines[#lines + 1] = string.format(
		"%s: %d tasks, %s, %.0f yards across",
		label,
		#stop.tasks,
		stop.corpse and "your corpse" or (stop.area and "an area" or "one place"),
		(stop.radius or 0) * 2
	)
	TaskLines(lines, stop.tasks)
end

--[[
	The Hearthstone on the route (Routes-Hearth.lua): its town, the spot noted for the character as they stood
	in it, which the route needs, and how far away that is (it's used from 600 yards), whether the Hearthstone
	is in the bags and ready, and whether the last plan could use it and does
]]
local function HearthLines(lines)
	local town = _G.GetBindLocation and _G.GetBindLocation()
	local spot = ns.db and ns.db.char.hearthSpot
	local x, y, instance = ns.routes.PlayerPosition()
	local noted = type(spot) == "table" and spot.name == town
	lines[#lines + 1] = string.format(
		"Hearthstone town: %s; its spot noted: %s",
		tostring(town),
		noted and WorldPosition(spot.x, spot.y, spot.instance) or "no, so no Hearth waypoint until you stand in it"
	)
	if noted and x and spot.instance == instance then
		lines[#lines + 1] =
			string.format("  You are %.0f yards from it", math.sqrt((x - spot.x) ^ 2 + (y - spot.y) ^ 2))
	end
	local itemID = ns.HEARTHSTONE_ITEM_ID
	local countRead, count = pcall(C_Item.GetItemCount, itemID)
	local cooldownRead, _, duration = pcall(C_Container.GetItemCooldown, itemID)
	lines[#lines + 1] = string.format(
		"Hearthstone %s in the bags: %s; cooldown: %s",
		tostring(itemID),
		(countRead and ns.IsReadable(count)) and tostring(count) or "(unreadable)",
		(cooldownRead and ns.IsReadable(duration)) and string.format("%s seconds", tostring(duration)) or "(unreadable)"
	)
	local start = ns.routes.start
	--[[
		Only a town the route goes to is used: in the zone, on the player's side of a city's walls, or in a capital
		the route goes to. An ignored Hearth waypoint stays off for that zone and town
	]]
	if noted then
		local key = string.format("hearth:%s:%s", tostring(start and start.zone or ns.routes.PlayerZone()), spot.name)
		lines[#lines + 1] = MapLine("  Its map, which the route must go to", spot.mapID)
		lines[#lines + 1] = string.format("  Ignored for this zone: %s", YesNo(ns.routes.skipped[key]))
	end
	local used = false
	for _, stop in ipairs(ns.routes.stops or {}) do
		used = used or stop.hearth == true
	end
	lines[#lines + 1] = string.format(
		"  The last plan could hearth / does: %s / %s",
		YesNo(type(start) == "table" and start.hearth ~= nil),
		YesNo(used)
	)
end

--[[
	The caves on the route (Routes-Caves.lua): the one the player's place on the map is in or over, whether the
	game has them indoors, which is what tells the two apart, the one that puts them in, and the last plan's
]]
local function CaveLines(lines)
	local routes = ns.routes
	local function Name(cave)
		return cave and string.format("cave %d, %d entrances", cave.id, #cave.entrances) or "(none)"
	end
	-- An ignored cave counts as open ground: walked straight into, and never the one you're in
	local ignored = {}
	for id in pairs(routes.SkippedCaves() or {}) do
		ignored[#ignored + 1] = tostring(id)
	end
	table.sort(ignored)
	lines[#lines + 1] = string.format(
		"Caves listed for this game: %d; ignored by you: %s",
		CountKeys(ns.CAVES or {}),
		#ignored > 0 and table.concat(ignored, ", ") or "(none)"
	)
	local indoors = IsIndoors()
	lines[#lines + 1] = string.format(
		"Cave at your spot / indoors / so you're in: %s / %s / %s",
		Name(routes.CaveAt(routes.PlayerPosition())),
		ns.IsReadable(indoors) and YesNo(indoors) or "(unreadable)",
		Name(routes.PlayerCave())
	)
	local waypoints = 0
	for _, stop in ipairs(routes.stops or {}) do
		waypoints = waypoints + (stop.tasks[1] and stop.tasks[1].cave and 1 or 0)
	end
	lines[#lines + 1] = string.format(
		"  The last plan set out from: %s; cave entrance waypoints on it: %d",
		Name(routes.start and routes.start.cave),
		waypoints
	)
end

local function ArrowLines(lines)
	local routes = ns.routes
	local arrow = _G.PrettyWideQuestLogRouteArrow
	-- The arrow shows with a first stop on the route, out of a raid group and an instance as the settings hide it there (Routes-Arrow.lua)
	lines[#lines + 1] = string.format("Quest Arrow: %s", Shown(arrow))
	RouteSetting(lines, "Hide in raid groups", "hideInRaids")
	RouteSetting(lines, "Hide in instances", "hideInInstances")
	local _, instanceType = IsInInstance()
	lines[#lines + 1] =
		string.format("In a raid group / instance type: %s / %s", YesNo(IsInRaid()), tostring(instanceType))
	-- Without the player's position on this continent or their facing the arrow hides, leaving the text (Routes-Arrow.lua)
	lines[#lines + 1] = string.format("Your facing: %s", tostring(GetPlayerFacing()))
	-- Its color follows the facing, or while backing up or strafing the way the player moves (Routes-Arrow.lua)
	lines[#lines + 1] = string.format("Arrow colored by: %s", tostring(routes.arrowColoredBy or "(not yet)"))
	-- TomTom's own quest arrow stands down while this one shows (Routes-TomTom.lua)
	lines[#lines + 1] = string.format(
		"TomTom loaded / its quest arrow stood down: %s / %s",
		YesNo(routes.IsTomTomLoaded()),
		YesNo(routes.IsTomTomQuestArrowSuppressed())
	)
	--[[
		One menu open at a time across every Gogo add-on: a menu here holds GogoMenuKitOwner while it shows,
		and another add-on's menu opening closes it (Routes-Arrow-Menu-Panel.lua)
	]]
	local menuOwner = _G.GogoMenuKitOwner
	local ownerRead, ownerOpen = false, nil
	if type(menuOwner) == "table" and type(menuOwner.isOpen) == "function" then
		ownerRead, ownerOpen = pcall(menuOwner.isOpen)
	end
	lines[#lines + 1] = string.format(
		"Menu held across Gogo add-ons: %s",
		type(menuOwner) ~= "table" and "(none)"
			or string.format("one, open: %s", ownerRead and YesNo(ownerOpen) or "(can't tell)")
	)
	-- Around an objective, the eye lists every objective there, by turns with the arrow to the next destination
	local target = routes.arrowTarget
	if type(target) == "table" and type(target.tasks) == "table" then
		lines[#lines + 1] = string.format(
			"Arrow showing: %s, %d tasks",
			target.x and "the next destination" or "the objective areas you're in",
			#target.tasks
		)
		TaskLines(lines, target.tasks)
	else
		lines[#lines + 1] = "Arrow showing: (nothing)"
	end
	-- In a dungeon with quests left the eye lists them, even with Hide in instances on (Routes-Arrow.lua)
	local dungeonQuests = routes.arrowDungeonQuests
	lines[#lines + 1] = string.format(
		"Dungeon Objectives under the eye: %s",
		type(dungeonQuests) == "table" and string.format("%d quests", #dungeonQuests)
			or "(not in a dungeon or raid with quests left)"
	)
	if arrow then
		local point, _, relativePoint, x, y = arrow:GetPoint(1)
		lines[#lines + 1] = string.format(
			"Quest Arrow anchor: %s to %s, %s, %s, scale %s",
			tostring(point),
			tostring(relativePoint),
			tostring(x),
			tostring(y),
			tostring(arrow:GetScale())
		)
	end
	local saved = routes.ArrowPoint()
	lines[#lines + 1] = string.format(
		"Quest Arrow saved spot: %s",
		type(saved) == "table"
				and table.concat(
					{ tostring(saved[1]), tostring(saved[3]), tostring(saved[4]), tostring(saved[5]) },
					", "
				)
			or "(none, so near the top middle of the screen)"
	)
	RouteSetting(lines, "Arrow size", "arrowScale")
	RouteSetting(lines, "Lock the arrow", "lockArrow")
	RouteSetting(lines, "Show distance", "showDistance")
	RouteSetting(lines, "Show quests under the arrow", "showQuests")
	-- Hidden while the Quest Arrow is on (Routes-Blizzard-Tracker.lua); Questie's own tracker hides it too
	local trackerName, trackerHidden, trackerWaiting = routes.BlizzardTrackerState()
	lines[#lines + 1] = string.format(
		"Blizzard's quest tracker (%s): hidden by the Quest Arrow: %s; on screen: %s%s",
		trackerName or "not found",
		YesNo(trackerHidden),
		YesNo(trackerName and _G[trackerName]:IsShown() and _G[trackerName]:GetAlpha() > 0),
		trackerWaiting and "; waiting for combat to end" or ""
	)
	HearthLines(lines)
	CaveLines(lines)
	RouteSetting(lines, "Quests listed at most", "questsListed")
	RouteSetting(lines, "Show quest item buttons", "showItemButtons")
	-- The Use Item buttons beside the listed quests, and whether any wait on combat to move (Routes-Arrow-Items.lua)
	local itemButtons, waiting = routes.ItemButtonsState()
	lines[#lines + 1] = string.format(
		"Quest item buttons: %s%s",
		#itemButtons > 0 and table.concat(itemButtons, ", ") or "(none)",
		waiting and ", waiting for combat to end" or ""
	)
	local key = GetBindingKey(routes.USE_ITEM_COMMAND)
	lines[#lines + 1] = string.format("Use Quest Item key: %s", key and tostring(key) or "(not bound)")
	--[[
		Where the buttons' items come from (Routes-Arrow-Item-Choice.lua): the client's own quest item, from
		Wrath on, and the items Questie's database names for the quest
	]]
	lines[#lines + 1] = string.format(
		"Client's own quest items (GetQuestLogSpecialItemInfo): %s",
		YesNo(type(_G.GetQuestLogSpecialItemInfo) == "function")
	)
	local questieDB = ns.ImportQuestieModule("QuestieDB")
	lines[#lines + 1] = string.format(
		"Questie quest data for the buttons (QuestieDB.GetQuest): %s",
		(questieDB and type(questieDB.GetQuest) == "function") and "found" or "not found, so only the client's own"
	)
	RouteSetting(lines, "Show next objective", "showNextObjective")
	-- The Quests panel's settings, which Accept Quests goes by too, then two with no control in the options
	RouteSetting(lines, "Quests, Plan Ahead", "planAhead")
	RouteSetting(lines, "Quests, Lowest Quest Level", "lowestQuestLevel")
	RouteSetting(lines, "Quests, Highest Quest Level", "highestQuestLevel")
	RouteSetting(lines, "Quests, Elite or Group", "pickUpElite")
	RouteSetting(lines, "Quests, Dungeon", "pickUpDungeon")
	RouteSetting(lines, "Quests, Raid", "pickUpRaid")
	RouteSetting(lines, "Quests, PvP", "pickUpPvP")
	RouteSetting(lines, "Quests, Escort Quests", "pickUpEscort")
	RouteSetting(lines, "Quests, Objectives in Another Zone", "pickUpOtherZone")
	RouteSetting(lines, "Pick-up search range (no control)", "localQuestRange")
	RouteSetting(lines, "Route focus (no control)", "routeFocus")
	-- How many quests Questie offers, and how many the route picks up nearby (Routes-Pick-Ups.lua)
	local availableQuests = ns.ImportQuestieModule("AvailableQuests")
	local available = availableQuests and availableQuests.__availableQuests
	local offered = 0
	for _ in pairs(type(available) == "table" and available or {}) do
		offered = offered + 1
	end
	local pickUps, predicted = 0, 0
	for _, node in ipairs(ns.routes and ns.routes.nodes or {}) do
		if node.kind == "pickUp" then
			pickUps = pickUps + 1
		end
		if node.predicted then
			predicted = predicted + 1
		end
	end
	lines[#lines + 1] = string.format(
		"Quests Questie shows as available: %s; on the route to pick up, within %d yards: %d; on the map only: %d",
		type(available) == "table" and tostring(offered) or "not found",
		ns.routes and ns.routes.LocalQuestRange() or 0,
		pickUps,
		ns.routes and #ns.routes.mapOnlyPickUps or 0
	)
	--[[
		Pick-ups stop once the quest log is full: the client's own limit where it says, else MAX_QUESTS,
		else 20, less the quests in Questie's log (Routes-Pick-Ups.lua)
	]]
	local most = 20
	if C_QuestLog and type(C_QuestLog.GetMaxNumQuestsCanAccept) == "function" then
		local ok, value = pcall(C_QuestLog.GetMaxNumQuestsCanAccept)
		most = ok and tonumber(value) or most
	elseif tonumber(MAX_QUESTS) then
		most = tonumber(MAX_QUESTS)
	end
	local taken = 0
	for _, quest in pairs(ns.routes and ns.routes.QuestLog() or {}) do
		if type(quest) == "table" then
			taken = taken + 1
		end
	end
	lines[#lines + 1] = string.format("Quest log room for pick-ups: %d free of %d", math.max(most - taken, 0), most)
	-- Waypoints of quests not taken yet, planned with Plan Ahead on All Quests in Zone (Routes-Chains.lua)
	lines[#lines + 1] = string.format("Waypoints planned ahead for quests not taken yet: %d", predicted)
	-- Follow-ups are found by reading every quest Questie lists; without that list nothing is planned ahead (Routes-Chains.lua)
	local questPointers = questieDB and questieDB.QuestPointers
	lines[#lines + 1] = string.format(
		"Questie's quest list for finding follow-ups (QuestieDB.QuestPointers): %s",
		type(questPointers) == "table" and (tostring(CountKeys(questPointers)) .. " quests")
			or "not found, so nothing is planned ahead"
	)
	-- A party member's race is matched to a follow-up through Questie's race masks (Routes-Chains.lua)
	local raceMasks = LibQuestieDB and LibQuestieDB.Enum and LibQuestieDB.Enum.raceMaskById
	lines[#lines + 1] = string.format(
		"Questie race masks for party members' follow-ups (LibQuestieDB): %s",
		type(raceMasks) == "table" and "found" or "not found, so a quest for some races only is left off for them"
	)
	--[[
		Flight paths to discover (Routes-Flights.lua): whether the character's are tracked yet, how many it
		has, how many flight masters of its faction Questie lists, how many the route goes to, and what the
		last flight map said, its places lining up with the world's or not
	]]
	RouteSetting(lines, "Quests, Undiscovered Flight Paths", "showFlightPaths")
	local flights = 0
	for _, node in ipairs(ns.routes and ns.routes.nodes or {}) do
		if node.kind == "flightPath" then
			flights = flights + 1
		end
	end
	lines[#lines + 1] = string.format(
		"Flight paths tracked: %s; known: %d; flight masters of your faction in Questie: %d; on the route: %d",
		YesNo(ns.routes and ns.routes.IsFlightTracked()),
		ns.routes and ns.routes.KnownFlightCount() or 0,
		ns.routes and #ns.routes.FlightMasters() or 0,
		flights
	)
	local flightMap = ns.routes and ns.routes.lastFlightMap
	lines[#lines + 1] = flightMap
			and string.format(
				"Last flight map (map %s): %d known shown, places line up: %s, matched to flight masters: %d",
				tostring(flightMap.mapID),
				flightMap.shown,
				YesNo(flightMap.linedUp),
				flightMap.matched
			)
		or "Last flight map: none opened this session"
end

local function ZoneMapLines(lines)
	lines[#lines + 1] = string.format("World map: %s", Shown(WorldMapFrame))
	local canMeasure = WorldMapFrame and type(WorldMapFrame.EnumeratePinsByTemplate) == "function"
	if canMeasure then
		local mapID = WorldMapFrame:GetMapID()
		lines[#lines + 1] = MapLine("World map showing", mapID)
		-- The route is drawn on whatever map the world map shows; a stop off that map gets no marker
		lines[#lines + 1] = string.format(
			"Route drawn on it: %d line, %d stop markers",
			PinCount(WorldMapFrame, ROUTE_LINE_TEMPLATE),
			PinCount(WorldMapFrame, ROUTE_STOP_TEMPLATE)
		)
		--[[
			A continent's or the world's map shows markers only with its own switch on, and there a disc for
			each zone with quests to pick up in place of their markers (Routes-Core.lua, Routes-Map-Zones.lua)
		]]
		lines[#lines + 1] = string.format(
			"A continent's or the world's map: %s; markers shown on it: %s",
			YesNo(ns.routes.IsWideMap(mapID)),
			YesNo(ns.routes.IsMapShownOn(mapID))
		)
	end
	-- None while Plan Ahead is Only My Quests or Questie's available quests can't be read (Routes-Map-Zones.lua)
	lines[#lines + 1] = string.format(
		"Quests to pick up on the last map's zone discs or other zone markers: %d",
		CountKeys(ns.routes.zoneDiscQuests or {})
	)
	-- In the map button stack Questie and RareScanner share, else on its own at the top left (Routes-Map-Toggle.lua)
	local mapButtons = LibStub and LibStub("Krowi_WorldMapButtons-1.4", true)
	lines[#lines + 1] = string.format(
		"Route button's stack of map buttons (Krowi_WorldMapButtons-1.4): %s",
		mapButtons and "found"
			or string.format(
				"not found; its own button at the map's top left built: %s",
				YesNo(_G.PrettyWideQuestLogRouteMapToggle)
			)
	)
	--[[
		Open the Zone Map Full Size turns the map's own miniWorldMap setting off (0), never in combat, as the
		map closes and as settings change (Routes-Map-Size.lua)
	]]
	lines[#lines + 1] = string.format("miniWorldMap CVar: %s", tostring(GetCVar("miniWorldMap")))
	RouteSetting(lines, "Maps, Open the Zone Map Full Size", "fullSizeMap")
	RouteSetting(lines, "Hide quest icons for the route (Questie's, Blizzard's)", "hideQuestieIcons")
	-- Blizzard's quest markers and objective areas (WoW Forever), hidden for the route on the map alone (Routes-Map-Blizzard-Quests.lua)
	lines[#lines + 1] = string.format("questPOI CVar: %s", tostring(GetCVar("questPOI")))
	local layers = ns.routes.BlizzardQuestLayers()
	lines[#lines + 1] = string.format(
		"Blizzard's quest layers found: %d marker, %d objective area; pins hidden now: %d",
		layers.markers,
		layers.areas,
		layers.hidden
	)
	-- A stop marker shows Questie's icon for its task, from Questie's icon set (Routes-Map.lua)
	lines[#lines + 1] = string.format(
		"Questie's icon set for the stop markers: %s",
		(type(Questie) == "table" and type(Questie.usedIcons) == "table") and "found" or "not found"
	)
	RouteSetting(lines, "Marker size (zone map)", "markerScale")
	-- Show on Zone Map is these two: off with None, back on by the map's marker toggle (Routes-Map-Toggle.lua)
	RouteSetting(lines, "Maps, Show on Zone Map (false is None)", "showZoneMapMarkers")
	-- The zone map draws this many waypoints ahead, close ones counting as one, then a "…" marker; 0 is all (Routes-Map.lua)
	RouteSetting(lines, "Maps, Show on Zone Map, waypoints ahead (0 is all)", "waypointsShown")
	-- A quest not taken yet gets no marker, though the line still bends there (Routes-Map.lua)
	RouteSetting(lines, "Maps, Hide Waypoints You Can't Do Yet", "hidePlannedMarkers")
	-- The markers on continent and world maps, and on the minimap (Routes-Minimap.lua)
	RouteSetting(lines, "Maps, Show Waypoint Markers on Continent and World Maps", "showWideMapMarkers")
	RouteSetting(lines, "Marker size (continent and world maps)", "wideMarkerScale")
	RouteSetting(lines, "Maps, Show Waypoint Markers on the Mini-map", "showMinimapMarkers")
	RouteSetting(lines, "Marker size (minimap)", "minimapMarkerScale")
	-- The minimap's markers are placed through Questie's copy of HereBeDragons-Pins (Routes-Minimap.lua)
	lines[#lines + 1] = string.format(
		"Questie's HereBeDragons-Pins for the minimap markers: %s",
		ns.QuestieHereBeDragonsPins() and "found" or "not found (needs Questie 12.21.0 or later), so none show"
	)
	RouteSetting(lines, "Line drawn (no control)", "showLine")
	RouteSetting(lines, "Line speed", "lineSpeed")
	RouteSetting(lines, "Line opacity", "lineOpacity")
	-- Questie's icons the route stands in for are hidden again each time Questie redraws, through these (Routes-Map.lua)
	local pins = ns.QuestieHereBeDragonsPins()
	local provider = pins and pins.worldmapProvider
	lines[#lines + 1] = string.format(
		"Questie's world map RefreshAllData / AddWorldMapIconMap: %s",
		type(provider) == "table"
				and string.format(
					"%s / %s",
					YesNo(type(provider.RefreshAllData) == "function"),
					YesNo(type(pins.AddWorldMapIconMap) == "function")
				)
			or "not found (Questie before 12.21.0, or not loaded)"
	)
	local _, placed = ns.QuestieWorldMapIcons()
	if placed then
		local shown, hiddenByRoute = 0, 0
		for icon in pairs(placed) do
			if icon.hiddenByRoute then
				hiddenByRoute = hiddenByRoute + 1
			elseif icon:IsShown() then
				shown = shown + 1
			end
		end
		lines[#lines + 1] =
			string.format("Questie icons on the map shown: %d showing, %d hidden by the route", shown, hiddenByRoute)
	end
end

local function PartyLines(lines)
	-- A party member's quests come from their Questie, in a party but not a raid group (Routes-Party.lua)
	Setting(lines, "Group Questing switch (off, the two below do nothing)", "enableQualityOfLife")
	RouteSetting(lines, "Party Members' Quests", "partyQuests")
	-- Joining up (Routes-Group-Up.lua): whether the player is heading to the group, no names or places. Never without a route wanted (above)
	RouteSetting(lines, "Group Up", "groupUp")
	lines[#lines + 1] = string.format(
		"Party members' quests wanted on the route, which Group Up needs too: %s",
		YesNo(ns.routes.WantsPartyQuests())
	)
	if ns.routes.GroupUpState then
		-- Never in an instance either, where nothing marks a place to meet
		lines[#lines + 1] =
			string.format("Joining up: %s; in an instance: %s", ns.routes.GroupUpState(), YesNo((IsInInstance())))
	end
	lines[#lines + 1] = string.format("In a party, not a raid group: %s", YesNo(IsInGroup() and not IsInRaid()))
	--[[
		What the game tells the quest list's party count (Forever-Quest-List.lua): how many members share a quest
		with the player, and how many answers it kept secret. Counts only, no names
	]]
	if IsInGroup() then
		local quests = {} -- Quest ID to log index, from the game's own log
		for index = 1, ns.GetNumQuestLogEntries() do
			local entry = ns.GetQuestLogEntry(index)
			if entry and not entry.isHeader and entry.questID then
				quests[entry.questID] = index
			end
		end
		local members, sharing = GetNumSubgroupMembers(), 0
		local secretOnQuest, secretName, secretClass = 0, 0, 0
		for index = 1, members do
			local unit = "party" .. index
			local shares, secret = false, false
			for questID, logIndex in pairs(quests) do
				local onQuest = ns.IsUnitOnQuest(unit, questID, logIndex)
				if not ns.IsReadable(onQuest) then
					secret = true
				elseif onQuest then
					shares = true
				end
			end
			sharing = sharing + (shares and 1 or 0)
			secretOnQuest = secretOnQuest + (secret and 1 or 0)
			secretName = secretName + (ns.IsReadable(GetUnitName(unit, true)) and 0 or 1)
			secretClass = secretClass + (ns.IsReadable((select(2, UnitClass(unit)))) and 0 or 1)
		end
		lines[#lines + 1] = string.format(
			"Party members on any of your quests: %d of %d (secret: on-quest %d, name %d, class %d)",
			sharing,
			members,
			secretOnQuest,
			secretName,
			secretClass
		)
	end
	local comms = ns.ImportQuestieModule("QuestieComms")
	local logs = comms and comms.remoteQuestLogs
	if type(logs) ~= "table" then
		lines[#lines + 1] = "Questie's party quest logs: not found"
		return
	end
	local own, others = ns.routes.QuestLog(), 0
	for questID in pairs(logs) do
		if type(questID) == "number" and not own[questID] then
			others = others + 1
		end
	end
	lines[#lines + 1] =
		string.format("Quests the party's Questie has shared: %d, %d of them not in your log", CountKeys(logs), others)
	-- Questie's own spawn lists place a party member's objectives; without them those objectives have no place (Routes-Party.lua)
	local questieQuest = ns.ImportQuestieModule("QuestieQuest")
	local builders = questieQuest
		and type(questieQuest.private) == "table"
		and questieQuest.private.objectiveSpawnListCallTable
	lines[#lines + 1] = string.format(
		"Questie objective spawn lists for party quests: %s",
		type(builders) == "table" and "found" or "not found, so party members' objectives are left off"
	)
end

--[[
	The state behind "there's no route", "the Quest Arrow is missing or won't point" and "the route isn't
	on the map" reports: the switches, what a plan needs from Questie and the client, the route as
	planned, the arrow and the world map. Reads only: nothing is planned, skipped or moved
]]
function ns:BuildRoutesContextReport()
	local lines = { GetClientHeader(), "" }
	local routes = ns.routes
	if not routes then
		lines[#lines + 1] = "Routes: not loaded (its TOC line, Features/Routes/Routes.xml, is missing)"
		return table.concat(lines, "\n")
	end

	-- Nothing plans or draws unless the map's route or the Quest Arrow is on (Routes-Core.lua)
	lines[#lines + 1] = string.format("Saved settings loaded: %s", YesNo(ns.db))
	RouteSetting(lines, "Quest Route switch (anything on the maps)", "showMap")
	RouteSetting(lines, "Quest Arrow switch", "showArrow")
	lines[#lines + 1] = string.format("Route wanted: %s", YesNo(routes.IsWanted()))

	-- A plan reads Questie's quest log, database and map library once Questie has started (Routes-Questie.lua)
	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format("Questie: %s", Loaded(ns.QUESTIE_ADDON_NAME))
	lines[#lines + 1] =
		string.format("Questie started: %s", tostring(type(Questie) == "table" and Questie.started or nil))
	lines[#lines + 1] = string.format(
		"Questie's HereBeDragons: %s",
		QuestieLibraryFound(ns.QuestieHereBeDragons(), "HereBeDragonsQuestie-2.0")
	)
	lines[#lines + 1] =
		string.format("QuestiePlayer module: %s", ns.ImportQuestieModule("QuestiePlayer") and "found" or "not found")
	lines[#lines + 1] = string.format("Questie ready for a route: %s", YesNo(routes.IsQuestieReady()))
	lines[#lines + 1] = string.format("Questie lookups a plan uses: %s", QuestieQueries(ROUTE_QUESTIE_QUERIES))
	-- An objective's spawns go on the route only through ZoneDB's lookup, and only those in your phase (Routes-Blobs.lua)
	local zoneDB = ns.ImportQuestieModule("ZoneDB")
	local phasing = ns.ImportQuestieModule("Phasing")
	lines[#lines + 1] = string.format(
		"Questie ZoneDB GetUiMapIdByAreaId: %s",
		(zoneDB and type(zoneDB.GetUiMapIdByAreaId) == "function") and "found"
			or "not found, so no objective has a place"
	)
	lines[#lines + 1] = string.format(
		"Questie Phasing IsSpawnVisible: %s",
		(phasing and type(phasing.IsSpawnVisible) == "function") and "found" or "not found, so every spawn counts"
	)
	RouteQuestLines(lines)
	RouteTimedLines(lines)
	-- Each quest's items still to get, as quest:item+item; one with nowhere to get it here adds nothing (Routes-Missing-Items.lua)
	lines[#lines + 1] = string.format("Quest items still to get: %s", tostring(routes.MissingItemSignature()))
	-- What the route picks up follows the player's level (Routes-Pick-Ups.lua)
	lines[#lines + 1] = string.format("Level: %d of %d", UnitLevel("player"), GetMaxPlayerLevel())

	-- A plan sets out from the player, or a ghost's corpse, and waits out combat (Routes-Nodes.lua, Routes-Core.lua)
	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format("Your position: %s", WorldPosition(routes.PlayerPosition()))
	lines[#lines + 1] = MapLine("Your zone, the one the route covers", routes.PlayerZone())
	local ghost = UnitIsGhost("player")
	lines[#lines + 1] = string.format("A ghost: %s", YesNo(ghost))
	if ghost then
		local x, y, instance = routes.CorpsePosition()
		lines[#lines + 1] = string.format(
			"  Corpse: %s",
			x and WorldPosition(x, y, instance) or "(the client won't say, so the route sets out from you)"
		)
	end
	-- Dead or a ghost, where the heading isn't noted (Routes-Heading.lua)
	lines[#lines + 1] = string.format("Dead or a ghost: %s", YesNo(UnitIsDeadOrGhost("player")))
	lines[#lines + 1] = string.format("In combat, where planning waits: %s", YesNo(InCombatLockdown()))
	-- A plan runs a few milliseconds a frame, and one a map click asked for waits until the clicks stop (Routes-Planner.lua)
	local planning, held, afterCombat = routes.PlanState()
	lines[#lines + 1] = string.format(
		"Planning now: %s; waiting for clicks on the map to stop: %s; a plan waiting for combat to end: %s",
		YesNo(planning),
		YesNo(held),
		YesNo(afterCombat)
	)
	-- On a flight path nothing plans and the Quest Arrow hides, until the player lands (Routes-Core.lua, Routes-Arrow.lua)
	lines[#lines + 1] = string.format("On a flight path: %s", YesNo(routes.IsOnTaxi()))
	--[[
		Each flight is timed for the route to weigh it by (Routes-Flights.lua): only one taken soon after a
		flight map opened at a flight master, only while the route is wanted, and kept only once it lands by
		another flight master
	]]
	local flownSeconds = ns.db and ns.db.global.routesFlownSeconds
	local timedFrom, timedFlights = 0, 0
	for _, landings in pairs(type(flownSeconds) == "table" and flownSeconds or {}) do
		timedFrom = timedFrom + 1
		timedFlights = timedFlights + (type(landings) == "table" and CountKeys(landings) or 0)
	end
	lines[#lines + 1] =
		string.format("Flights timed, every character's: %d, from %d flight masters", timedFlights, timedFrom)
	local mapNpcID, mapOpenedAt, takeOffNpcID, takeOffAt = routes.FlightTimingState()
	lines[#lines + 1] = string.format(
		"Flight map last opened at flight master: %s; flight being timed: %s",
		mapNpcID and string.format("%s, %.0f seconds ago", tostring(mapNpcID), GetTime() - mapOpenedAt) or "(none)",
		takeOffNpcID and string.format("from %s, %.0f seconds so far", tostring(takeOffNpcID), GetTime() - takeOffAt)
			or "(none)"
	)

	-- The route as last planned
	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format("Stops on the route: %d", #routes.stops)
	local start = routes.start
	lines[#lines + 1] = string.format(
		"Planned from: %s",
		start and (WorldPosition(start.x, start.y, start.instance) .. (start.corpse and ", your corpse" or ""))
			or "(not planned since the last zone change)"
	)
	--[[
		With Plan Ahead on All Quests in Zone, a quest whose giver or turn-in is only in one of the faction's
		capitals is a trip there and back (Routes-Capitals.lua): the capitals the route goes to and the flight
		masters it can fly between, and, inside a capital, the zone the player came from, whose quests given
		there go on the route
	]]
	if start then
		lines[#lines + 1] = start.city and MapLine("Planned inside a city's walls", start.city)
			or "Planned inside a city's walls: no"
		local capitals = {}
		for mapID in pairs(type(start.capitals) == "table" and start.capitals or {}) do
			local info = C_Map.GetMapInfo(mapID)
			capitals[#capitals + 1] = string.format("%s (%s)", tostring(mapID), tostring(info and info.name))
		end
		table.sort(capitals)
		-- A flight timed from a flight master counts its seconds, any other its length (Routes-Solver.lua)
		local flights, capitalFlights, timedFlightMasters = 0, 0, 0
		for _, flight in ipairs(type(start.flights) == "table" and start.flights or {}) do
			flights = flights + 1
			if flight.capital then
				capitalFlights = capitalFlights + 1
			end
			if flight.flown then
				timedFlightMasters = timedFlightMasters + 1
			end
		end
		lines[#lines + 1] = string.format(
			"Capitals the route goes to: %s; flight masters it can fly between: %d, %d of them in a capital, %d with flights timed from them",
			#capitals > 0 and table.concat(capitals, ", ") or "(none)",
			flights,
			capitalFlights,
			timedFlightMasters
		)
	end
	lines[#lines + 1] =
		MapLine("Zone of the last plan outside a city, whose capital quests go on the route", routes.TripZone())
	--[[
		The capitals that trip went to, saved for the character, and the one waypoint back to its zone once a
		capital has nothing left: shown now, or ignored, which leaves the route empty (Routes-Capitals.lua)
	]]
	local trip = ns.db and ns.db.char.routesTrip
	local tripCapitals = {}
	for mapID in pairs(type(trip) == "table" and trip.capitals or {}) do
		tripCapitals[#tripCapitals + 1] = tostring(mapID)
	end
	table.sort(tripCapitals)
	local backKey = start and start.city and string.format("back:%s:%s", start.city, tostring(routes.TripZone()))
	lines[#lines + 1] = string.format(
		"  Capitals of that trip: %s; only the way back left: %s; way back ignored: %s",
		#tripCapitals > 0 and table.concat(tripCapitals, ", ") or "(none)",
		YesNo(routes.stops[1] and routes.stops[1].wayBack),
		backKey and YesNo(routes.skipped[backKey]) or "(not in a capital)"
	)
	lines[#lines + 1] = string.format(
		"Objectives on the ignore list: %d",
		type(routes.skipped) == "table" and CountKeys(routes.skipped) or 0
	)
	--[[
		Pick-ups put on the route with a right-click; one put on from another zone's map waits there until
		the player gets to that zone (Routes-Ignore.lua)
	]]
	local added, addedElsewhere = 0, 0
	for _, entry in pairs(type(routes.added) == "table" and routes.added or {}) do
		added = added + 1
		if type(entry) == "table" and not routes.IsChangeHere(entry.zone) then
			addedElsewhere = addedElsewhere + 1
		end
	end
	lines[#lines + 1] = string.format(
		"Pick-ups put on the route by hand: %d, %d of them waiting for another zone",
		added,
		addedElsewhere
	)
	--[[
		Quests hidden with Hide Quest lose their giver's marker on both maps and their pick-up on the route,
		until Restore Hidden Quests brings back the zone's (Routes-Ignore.lua)
	]]
	local hiddenQuests = ns.db and ns.db.char.hiddenQuests
	lines[#lines + 1] = string.format(
		"Quests hidden from their givers: %d, %d of them in your zone",
		type(hiddenQuests) == "table" and CountKeys(hiddenQuests) or 0,
		routes.HiddenQuestCount(routes.PlayerZone())
	)
	RouteStopLines(lines, "First stop", routes.stops[1])
	-- Planned first until the player turns away, gets there or finishes it (Routes-Heading.lua)
	local heading = routes.heading
	lines[#lines + 1] = string.format(
		"Heading for: %s",
		type(heading) == "table"
				and string.format("%s, nearest so far %.0f yards", tostring(heading.key), heading.nearest or 0)
			or "(nothing picked by heading)"
	)

	lines[#lines + 1] = ""
	ArrowLines(lines)
	lines[#lines + 1] = ""
	ZoneMapLines(lines)
	lines[#lines + 1] = ""
	PartyLines(lines)

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Display Context
--------------------------------------------------------------------------------

-- Answers "the quest log is off-screen / the wrong size" reports: screen size, UI scale, and the window.
function ns:BuildDisplayContextReport()
	local lines = { GetClientHeader(), "" }

	local width, height = GetPhysicalScreenSize()
	lines[#lines + 1] = string.format("Physical screen size: %s x %s", tostring(width), tostring(height))
	lines[#lines + 1] = string.format("UIParent scale: %s", tostring(UIParent and UIParent:GetScale()))
	-- uiScale is ignored while useUiScale is 0; the game then picks the scale itself.
	lines[#lines + 1] = string.format("useUiScale CVar: %s", tostring(GetCVar("useUiScale")))
	lines[#lines + 1] = string.format("uiScale CVar: %s", tostring(GetCVar("uiScale")))

	lines[#lines + 1] = ""
	local window = ns.questLogFrame or QuestLogFrame
	if window then
		lines[#lines + 1] = string.format("Quest log shown: %s", tostring(window:IsShown()))
		lines[#lines + 1] =
			string.format("Quest log size: %s x %s", tostring(window:GetWidth()), tostring(window:GetHeight()))
		-- A narrower window means something resized it after the add-on widened it
		lines[#lines + 1] = string.format("Quest log width expected: %s", tostring(ns.LAYOUT.BASE_WIDTH))
		lines[#lines + 1] = string.format("Quest log effective scale: %s", tostring(window:GetEffectiveScale()))
		local point, _, relativePoint, x, y = window:GetPoint(1)
		lines[#lines + 1] = string.format(
			"Quest log anchor: %s to %s, %s, %s",
			tostring(point),
			tostring(relativePoint),
			tostring(x),
			tostring(y)
		)
	end

	local saved = ns.db and ns.db.global
	-- The window only takes the saved height when it opens, and the clamp to the screen can shorten it.
	lines[#lines + 1] = string.format(
		"Saved height: %s (applied when the quest log opens, limited to the screen)",
		tostring(saved and saved.height)
	)
	-- The Window Scale setting; the effective scale above multiplies it by the UI scale
	lines[#lines + 1] = string.format("Saved window scale: %s", tostring(saved and saved.scale))
	lines[#lines + 1] = string.format("Saved map scale: %s", tostring(saved and saved.mapScale))
	local savedPoint = saved and saved.point
	lines[#lines + 1] = string.format(
		"Saved position: %s",
		type(savedPoint) == "table"
				and string.format(
					"%s to %s, %s, %s",
					tostring(savedPoint[1]),
					tostring(savedPoint[3]),
					tostring(savedPoint[4]),
					tostring(savedPoint[5])
				)
			or "(none)"
	)

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Event Log Filters
--------------------------------------------------------------------------------

local IsPlain = ns.IsDiagnosticPlain

--[[
	Quest-Reward-Pick.lua and Quest-Reward-Coin.lua weigh the choices again on any item that arrives while
	one of them hadn't loaded. That wait is kept inside those files, so the log keeps every arrival while two
	or more reward choices show: on the quest giver's page, or in Blizzard's quest log on Classic Era and TBC
]]
local function RewardChoicesShown()
	if QuestInfoRewardsFrame and QuestInfoRewardsFrame:IsVisible() and GetNumQuestChoices() >= 2 then
		return true
	end
	return _G.QuestLog_UpdateQuestDetails ~= nil
		and QuestLogFrame ~= nil
		and QuestLogFrame:IsVisible()
		and GetNumQuestLogChoices() >= 2
end

--[[
	Events that carry a message id, classified per firing by the exact test each handler makes, so the log
	never drifts from it. UI_INFO_MESSAGE fires for every yellow line in the middle of the screen, each quest
	kill and item among them, and Routes acts on one alone: Routes-Flights.lua's OnUiInfoMessage matches the
	line against this client's own ERR_NEWTAXIPATH. GET_ITEM_INFO_RECEIVED fires for every item any add-on or
	window asks the game for, keyed by item ID: Zone-Info-Data.lua's ItemArrived acts only on the items it's
	waiting on, which the log reads before the handler clears them, and the reward files only while reward
	choices show. QUEST_DATA_LOAD_RESULT fires for every quest any add-on or window asks the game for, keyed
	by quest ID: Forever-Quest-Log.lua's OnQuestDataLoadResult acts only on the quest open from its chain. A
	secret line can't be compared, so it is never one of these
]]
ns.DIAGNOSTIC_MESSAGE_EVENTS = {
	UI_INFO_MESSAGE = {
		id = 1,
		correlates = function(_, message)
			return ERR_NEWTAXIPATH ~= nil and IsPlain(message) and message == ERR_NEWTAXIPATH
		end,
	},
	GET_ITEM_INFO_RECEIVED = {
		id = 1,
		correlates = function(itemID)
			local waiting = ns.zoneInfoData and ns.zoneInfoData.pendingItems
			return type(waiting) == "table" and waiting[itemID] == true or RewardChoicesShown()
		end,
	},
	QUEST_DATA_LOAD_RESULT = {
		id = 1,
		correlates = function(questID)
			local chainQuestID = ns.questLog and ns.questLog.chainQuestID
			return chainQuestID ~= nil and IsPlain(questID) and questID == chainQuestID
		end,
	},
}

--[[
	BAG_UPDATE_COOLDOWN carries no id and fires whenever an item's cooldown changes in the bags; Routes acts
	on it only while a quest item button shows beside the Quest Arrow, to redraw its cooldown
	(Routes-Arrow-Items.lua's OnBagUpdateCooldown)
]]
ns.DIAGNOSTIC_GATED_EVENTS = {
	BAG_UPDATE_COOLDOWN = {
		reason = "no quest item buttons showing",
		acts = function()
			return ns.routes ~= nil and #ns.routes.ItemButtonsState() > 0
		end,
	},
}

--------------------------------------------------------------------------------
-- Reports
--------------------------------------------------------------------------------

ns.DIAGNOSTIC_REPORTS_OWN = {
	settings = {
		{
			id = "questLog",
			title = "Quest Log Context",
			description = "Shows which quest log loaded, your settings, the selected quest, the quest in the details and what a chain's quest outside your log still needs, the reward choice picked, its glow and the coin on the one worth the most, what Automation would do at the quest giver you're talking to, and every add-on or open window that can change what the quest log shows.",
			build = function()
				return ns:BuildQuestLogContextReport()
			end,
		},
		{
			id = "tracking",
			title = "Tracking Context",
			description = "Shows the tracking marks setting, how full the watch list is, and whether Questie's tracker is in charge of tracking.",
			build = function()
				return ns:BuildTrackingContextReport()
			end,
		},
		{
			id = "sharing",
			title = "Sharing Context",
			description = "Shows what Share Quests can share right now, whether a quest you pick up would be shared and how many are waiting their turn, when the last share went out, every switch and setting that decides whether a failed share sends a whisper, and, inside a dungeon, which quests count for it, the announcement as it would go out and the quests for it you haven't picked up.",
			build = function()
				return ns:BuildSharingContextReport()
			end,
		},
		{
			id = "map",
			title = "Quest Map Context",
			description = "Shows whether the map beside the quest log is open, the zone it shows, whether its unexplored areas can be filled in, whether Questie, or the quest's own chain, has markers for the quest it follows, and what Zone Info needs to list a zone's quests and items.",
			build = function()
				return ns:BuildMapContextReport()
			end,
		},
		{
			id = "tooltips",
			title = "Quest Tooltips Context",
			description = "Shows the Quest Tooltips switch, whether Questie's tooltips were taken over, the Questie settings they follow, and what they need to list your party's progress.",
			build = function()
				return ns:BuildQuestTooltipsContextReport()
			end,
		},
		{
			id = "routes",
			title = "Routes Context",
			description = "Shows the Quest Route and Quest Arrow switches, what a route needs from Questie and from where you stand, the timed quests and their warnings, the flights timed for it, the route as last planned with any trip to a capital, and where the Quest Arrow and the zone map's route stand.",
			build = function()
				return ns:BuildRoutesContextReport()
			end,
		},
		{
			id = "display",
			title = "Display Context",
			description = "Shows your screen size, UI scale and the quest log's saved size and position.",
			build = function()
				return ns:BuildDisplayContextReport()
			end,
		},
	},
	localization = {
		{
			id = "messages",
			title = "Message Length",
			description = "Builds each whisper "
				.. ns.L["ADDON_TITLE"]
				.. " can send, with the longest quest title in your log, the dungeon announcement for every quest in your log, and Zone Info's Ask for Shares line naming them, and shows each one's length against the chat limit. Nothing is sent.",
			build = function()
				return ns:BuildMessageLengthReport()
			end,
			count = { "OVER", ns.DiagnosticsStrings.MESSAGES_ALL_FIT, ns.DiagnosticsStrings.MESSAGES_SOME_OVER },
		},
	},
}
