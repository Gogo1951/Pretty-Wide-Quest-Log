local _, ns = ...
local L = ns.L
local Kit = ns.OptionsKit

-- A key binding row: its caption in the label column, the bound key, and Set Key, filling the row
local KEY_STATUS_WIDTH = 0.75
local KEY_BUTTON_WIDTH = 0.55

--------------------------------------------------------------------------------
-- Main Panel
--------------------------------------------------------------------------------

local function BindingStatus(command)
	local key = GetBindingKey(command)
	if not key then
		return Kit.Color("MUTED", NOT_BOUND)
	end
	return Kit.Color("TEXT", GetBindingText(key))
end

--[[
	The Quest Arrow's Use Quest Item key, where Routes is loaded. A binding can't be set from an AceConfig
	panel, so the row shows the key and Set Key opens the game's list (ns:OpenKeyBindings, Key-Bindings.lua)
]]
local function AddKeyBindings(args, order)
	if not ns.routes then
		return
	end
	local command = ns.routes.USE_ITEM_COMMAND
	Kit.Section(args, "KeyBindings", order, L["OPTIONS_KEY_BINDINGS_HEADER"])
	args.rowKeyBinding = Kit.Row(order + 1, nil, {
		Kit.Label(Kit.Color("INFO", L["BINDING_USE_QUEST_ITEM"])),
		{
			type = "description",
			name = function()
				return BindingStatus(command)
			end,
			fontSize = "medium",
			width = KEY_STATUS_WIDTH,
		},
		{
			type = "execute",
			name = L["OPTIONS_KEY_SET"],
			desc = L["OPTIONS_KEY_SET_DESCRIPTION"],
			width = KEY_BUTTON_WIDTH,
			func = function()
				ns:OpenKeyBindings()
			end,
		},
	})
end

-- The Wide Quest Log's own setting leaves with its switch above
local function WideQuestLogOff()
	return not ns.db.profile.enableWideQuestLog
end

function ns.BuildGeneralOptions()
	local args = {
		descIntro = Kit.Desc(L["OPTIONS_DESCRIPTION"], 1),
		spaceIntro = Kit.Spacer(2),
		showWelcome = ns.OptionsToggle("showWelcome", "ENABLE_WELCOME_MESSAGE", 3),
		features = Kit.FeatureSwitches(11),
		-- An open quest log shows or drops the button at once
		showExpandAll = ns.OptionsToggle("showExpandAll", "SHOW_EXPAND_ALL", 21, WideQuestLogOff, function()
			ns.RequestUpdate()
		end),
	}
	Kit.Section(args, "Features", 10, L["OPTIONS_FEATURES_HEADER"])
	Kit.Section(args, "WideQuestLog", 20, L["WIDE_QUEST_LOG"], nil, WideQuestLogOff)
	AddKeyBindings(args, 80)
	return { type = "group", name = L["ADDON_TITLE"], args = args }
end
