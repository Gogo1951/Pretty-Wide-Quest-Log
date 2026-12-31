local _, ns = ...
local L = ns.L
local Kit = ns.OptionsKit

-- Every string the kit draws (Options-Kit.lua)
Kit.SetText({
	example = L["SAMPLE_EXAMPLE"],
	soundPreview = L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"],
	inCombat = L["CHAT_OPTIONS_IN_COMBAT"],
	reset = L["OPTIONS_RESET"],
})

--------------------------------------------------------------------------------
-- Features
--------------------------------------------------------------------------------

-- Group Questing's settings take effect at once: the dungeon quests' checks, and the party's quests on the route
function ns.ApplyGroupQuestingSettings()
	if ns.dungeonQuests then
		ns.dungeonQuests.Watch()
	end
	if ns.routes then
		ns.routes.ApplySettings()
	end
end

--[[
	The main panel's Features switches, two to a line, in this order; Automation's and Group Questing's are at
	the top of their own panels too. The Wide Quest Log's takes effect at the next /reload, which the Options
	window offers on close (below). The two Routes switches are listed only where Routes (Features/Routes) is
	loaded, and write through it, which redraws what follows them (Routes-Core.lua)
]]
local function Feature(setting, name, caption, apply)
	return {
		store = "profile",
		setting = setting,
		name = name,
		caption = caption or name, -- Only a panel's own switch draws its caption
		desc = "FEATURE_" .. name .. "_DESCRIPTION",
		apply = apply,
	}
end

local function RoutesFeature(key, name)
	return Feature("routes." .. key, name, nil, function(value)
		ns.routes.SetSetting(key, value)
	end)
end

ns.FEATURES = { Feature("enableWideQuestLog", "WIDE_QUEST_LOG") }
if ns.routes then
	ns.FEATURES[#ns.FEATURES + 1] = RoutesFeature("showMap", "QUEST_ROUTE")
	ns.FEATURES[#ns.FEATURES + 1] = RoutesFeature("showArrow", "QUEST_ARROW")
end
-- Read at each hover (Questie-Tooltips.lua), so it needs no apply
ns.FEATURES[#ns.FEATURES + 1] = Feature("questTooltips", "QUEST_TOOLTIPS")
ns.FEATURES[#ns.FEATURES + 1] = Feature("enableAutomation", "AUTOMATION", "ENABLE_AUTOMATION", function(value)
	ns.db.profile.enableAutomation = value
	ns.ApplyFeatureEvents() -- The quest giver events only it handles (Core.lua)
end)
ns.FEATURES[#ns.FEATURES + 1] = Feature(
	"enableQualityOfLife",
	"GROUP_QUESTING",
	"ENABLE_GROUP_QUESTING",
	function(value)
		ns.db.profile.enableQualityOfLife = value
		ns.ApplyGroupQuestingSettings()
	end
)

--------------------------------------------------------------------------------
-- Settings
--------------------------------------------------------------------------------

--[[
	A profile setting's switch, its tooltip nameKey's own _DESCRIPTION. onSet, if given, runs after a change;
	hidden, if given, hides it
]]
function ns.OptionsToggle(key, nameKey, order, hidden, onSet)
	return {
		type = "toggle",
		name = L[nameKey],
		desc = L[nameKey .. "_DESCRIPTION"],
		width = "full",
		order = order,
		hidden = hidden,
		get = Kit.Get("profile", key),
		set = Kit.Set("profile", key, onSet),
	}
end

local function RoutesGet(key)
	return function()
		return ns.routes.Settings()[key]
	end
end

local function RoutesSet(key)
	return function(_, value)
		ns.routes.SetSetting(key, value)
		ns.RefreshSettings()
	end
end

--[[
	A Routes setting's switch, for a panel that's there only with Routes. descKey is its tooltip where that
	isn't nameKey's own _DESCRIPTION; hidden, if given, hides it
]]
function ns.OptionsRoutesToggle(key, nameKey, order, descKey, hidden)
	return {
		type = "toggle",
		name = L[nameKey],
		desc = L[descKey or (nameKey .. "_DESCRIPTION")],
		width = "full",
		order = order,
		hidden = hidden,
		get = RoutesGet(key),
		set = RoutesSet(key),
	}
end

--[[
	A Routes setting's dropdown beside its caption: values by value, in sorting's order. descKey as above
]]
function ns.OptionsRoutesSelectRow(order, key, nameKey, values, sorting, descKey)
	return Kit.LabelRow(order, nil, L[nameKey], {
		type = "select",
		desc = L[descKey or (nameKey .. "_DESCRIPTION")],
		values = values,
		sorting = sorting,
		get = RoutesGet(key),
		set = RoutesSet(key),
	})
end

--[[
	The route is planned from Questie's quest data, so without Questie there's none: a silver line under the
	Quests and Maps panels' intros says why nothing shows
]]
function ns.RoutesNeedQuestieLine(order)
	return Kit.StatusLine(function()
		if not C_AddOns.IsAddOnLoaded(ns.QUESTIE_ADDON_NAME) then
			return L["ROUTES_NEED_QUESTIE"]
		end
	end, order)
end

--------------------------------------------------------------------------------
-- Example Lines
--------------------------------------------------------------------------------

-- The flavor's sample quests as the features take them; a title the client hasn't loaded yet is asked for
function ns.SampleQuests()
	local quests = {}
	for _, questID in ipairs(ns.SAMPLE_QUEST_IDS) do
		local title = ns.GetQuestTitleByID(questID)
		if not title then
			if C_QuestLog.RequestLoadQuestByID then
				C_QuestLog.RequestLoadQuestByID(questID)
			end
			title = L["SAMPLE_QUEST_LOADING"]:format(questID)
		end
		quests[#quests + 1] = { questID = questID, title = title }
	end
	return quests
end

--[[
	An Example closing its control's field set, shown only while hidden() is false and the client has sample
	quests. getLine returns the finished line (Kit.SentLine, Kit.PrintedLine)
]]
function ns.OptionsExample(order, hidden, getLine)
	return Kit.Example(order, function()
		return hidden() or #ns.SAMPLE_QUEST_IDS == 0
	end, getLine)
end

--------------------------------------------------------------------------------
-- Reload Prompt
--------------------------------------------------------------------------------

--[[
	Whether the Wide Quest Log switch asks for the other quest log than this session runs: it applies only as
	the saved settings load (Core.lua), so it waits for a reload. A client with no wide quest log yet has none
	to wait for
]]
function ns.IsQuestLogReloadPending()
	return ns.hasWideQuestLog == true and (ns.db.profile.enableWideQuestLog and true or false) ~= ns.wideQuestLogActive
end

StaticPopupDialogs.PRETTYWIDEQUESTLOG_RELOAD = {
	text = L["RELOAD_PROMPT"],
	button1 = RELOADUI,
	button2 = CANCEL,
	OnAccept = function()
		ReloadUI()
	end,
	timeout = 0,
	whileDead = true,
	hideOnEscape = true,
	preferredIndex = 3,
}

-- The topmost frame under UIParent holding the panel: the Options window, once the panel is shown in it
local function OptionsWindow(panel)
	local window = panel
	while window:GetParent() and window:GetParent() ~= UIParent do
		window = window:GetParent()
	end
	return window
end

--[[
	When the Options window closes with the profile asking for the other quest log, offer the reload that
	switches it. Comparing against this session's state covers a profile switch too, and stays quiet after a
	switch flipped back.

	The game's Options window may not exist yet when this file loads, so it is hooked the first time one
	of the add-on's panels shows inside it. Watching the window rather than the panels means the prompt
	still comes when the player has moved on to another category before closing.
]]
function ns.WatchOptionsForReload(panels)
	local hookedWindow
	local function PromptIfClosed()
		if ns.IsQuestLogReloadPending() then
			StaticPopup_Show("PRETTYWIDEQUESTLOG_RELOAD")
		end
	end
	for _, panel in ipairs(panels) do
		panel:HookScript("OnShow", function()
			local window = OptionsWindow(panel)
			if window ~= hookedWindow then
				hookedWindow = window
				window:HookScript("OnHide", function()
					C_Timer.After(0, PromptIfClosed)
				end)
			end
		end)
	end
end
