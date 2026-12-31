local _, ns = ...
local L = ns.L
local Kit = ns.OptionsKit

--------------------------------------------------------------------------------
-- Registration
--------------------------------------------------------------------------------

--[[
	Called from Core once AceDB:New has run, before any feature sets up, since the Profiles builder reads
	ns.db. The game lists panels in the order they're registered
]]
function ns.RegisterOptionsPanels()
	local frames = {}
	local function Keep(frame)
		frames[#frames + 1] = frame
	end

	Keep(Kit.RegisterPanel("General", ns.BuildGeneralOptions, L["ADDON_TITLE"]))

	-- The Quests and Maps panels' settings are all Routes' own, so they're there where Routes is loaded
	if ns.routes then
		local quests = Kit.RegisterPanel("Quests", ns.BuildQuestsOptions, L["TAB_QUESTS"])
		if quests and quests.obj and quests.obj.SetTitle then
			quests.obj:SetTitle(L["TAB_QUESTS_TITLE"]) -- The page says more than its name in the list has room for
		end
		Keep(quests)
		Keep(Kit.RegisterPanel("Maps", ns.BuildMapsOptions, L["TAB_MAPS"]))
	end

	Keep(Kit.RegisterPanel("Automation", ns.BuildAutomationOptions, L["AUTOMATION"]))
	Keep(Kit.RegisterPanel("GroupQuesting", ns.BuildGroupQuestingOptions, L["GROUP_QUESTING"]))

	Keep(Kit.RegisterPanel("Profiles", ns.BuildProfilesOptions, ns.BuildProfilesOptions().name))
	Keep(Kit.RegisterPanel("FeedbackSupport", ns.BuildFeedbackSupportOptions, L["OPTIONS_FEEDBACK"]))
	Keep(Kit.RegisterPanel("Diagnostics", ns.BuildDiagnosticsOptions, ns.DiagnosticsStrings.TAB))

	-- The Wide Quest Log switch's reload prompt (Options-Utilities.lua), over every panel
	ns.WatchOptionsForReload(frames)
end

--------------------------------------------------------------------------------
-- Slash Commands
--------------------------------------------------------------------------------

SLASH_PRETTYWIDEQUESTLOGOPTIONS1 = "/pwql"
SlashCmdList.PRETTYWIDEQUESTLOGOPTIONS = function()
	ns:OpenOptionsPanel()
end
