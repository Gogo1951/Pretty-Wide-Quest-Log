local _, ns = ...
local L = ns.L
local Kit = ns.OptionsKit

--[[
	The Automation panel: what the add-on clicks for the player at a quest giver (Quest-Giver-Auto.lua,
	Quest-Reward-Pick.lua). Each setting is read as a quest giver's page opens, so only the panel's own switch
	needs applying (ns.FEATURES, Options-Utilities.lua)
]]

-- While the switch at the top of the panel is off, everything under it is hidden
local function Hidden()
	return not ns.db.profile.enableAutomation
end

function ns.BuildAutomationOptions()
	local enable = Kit.FeatureSwitch("enableAutomation", 3)
	enable.desc = L["ENABLE_AUTOMATION_DESCRIPTION"]

	local args = {
		descIntro = Kit.Desc(L["TAB_AUTOMATION_DESCRIPTION"], 1),
		spaceIntro = Kit.Spacer(2),
		enableAutomation = enable,
		spaceEnable = Kit.Spacer(4, Hidden),
		autoAccept = ns.OptionsToggle("autoAccept", "AUTO_ACCEPT", 5, Hidden),
		spaceAutoAccept = Kit.Spacer(5.1, Hidden),
		autoTurnIn = ns.OptionsToggle("autoTurnIn", "AUTO_TURN_IN", 5.2, Hidden),
		spaceAutoTurnIn = Kit.Spacer(5.3, Hidden),
		pickBestReward = ns.OptionsToggle("pickBestReward", "PICK_BEST_REWARD", 5.4, Hidden),
		spaceShift = Kit.Spacer(5.5, Hidden),
		descShift = Kit.Desc(Kit.Color("HELP", L["AUTOMATION_HOLD_SHIFT"]), 5.6, Hidden),
	}
	return { type = "group", name = L["AUTOMATION"], args = args }
end
