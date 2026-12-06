local _, ns = ...
local L = ns.L
local Kit = ns.OptionsKit

-- The NPC Dialogue panel: none of it follows the Quest Log switch, so it works with Blizzard's quest log too

local function CleanupOff()
	return not ns.db.profile.giverCleanup
end

local function Toggle(key, nameKey, order)
	return {
		type = "toggle",
		name = L[nameKey],
		desc = L[nameKey .. "_DESCRIPTION"],
		width = "full",
		order = order,
		get = function()
			return ns.db.profile[key]
		end,
		set = function(_, value)
			ns.db.profile[key] = value
			ns.ApplyQuestGiverCleanup()
			ns.RefreshSettings()
		end,
	}
end

-- Show Quest Levels works only with the cleanup on, so it sits under it, indented, and leaves with it
local function GiverLevelsRow(order)
	local toggle = Toggle("giverLevels", "SHOW_QUEST_LEVELS")
	toggle.desc = L["GIVER_LEVELS_DESCRIPTION"]:format(ns.LevelTag(40, L["QUEST_SUFFIX_DUNGEON"]))
		.. " "
		.. ns.QuestLevelLegend()
	return Kit.SubToggleRow(order, CleanupOff, toggle)
end

-- The dialogue's font is part of the cleanup's styling, so it waits for the cleanup's switch, and says so
local function FontNeedsCleanupText()
	if CleanupOff() then
		return L["FONT_DIALOGUE_NEEDS_CLEANUP"]
	end
end

-- A reward setting: the pick (Quest-Reward-Pick.lua) and the coin (Quest-Reward-Coin.lua) read it as each page opens
local function RewardToggle(key, nameKey, order)
	return {
		type = "toggle",
		name = L[nameKey],
		desc = L[nameKey .. "_DESCRIPTION"],
		width = "full",
		order = order,
		get = Kit.Get("profile", key),
		set = Kit.Set("profile", key),
	}
end

function ns.BuildNPCDialogueOptions()
	local args = {
		descIntro = Kit.Desc(L["TAB_NPC_DIALOGUE_DESCRIPTION"], 1),
		giverCleanup = Toggle("giverCleanup", "GIVER_CLEANUP", 15),
		giverLevelsRow = GiverLevelsRow(15.2),
		spacePickBestReward = Kit.Spacer(15.5),
		pickBestReward = RewardToggle("pickBestReward", "PICK_BEST_REWARD", 16),
		spaceMarkBestReward = Kit.Spacer(16.5),
		markBestReward = RewardToggle("markBestReward", "MARK_BEST_REWARD", 17),
		-- Read as each page opens (Quest-Giver-Auto.lua)
		spaceAutoAccept = Kit.Spacer(17.5),
		autoAccept = Toggle("autoAccept", "AUTO_ACCEPT", 18),
		spaceAutoTurnIn = Kit.Spacer(18.5),
		autoTurnIn = Toggle("autoTurnIn", "AUTO_TURN_IN", 19),
	}
	Kit.Section(args, "QuestGivers", 10, L["QUEST_GIVERS_HEADER"], L["QUEST_GIVERS_DESCRIPTION"])
	--[[
		The font's controls hide while the cleanup is off; its heading and the line saying why stay, so the
		section still says where it went
	]]
	ns.AddFontOptions(args, "dialogue", 20, CleanupOff)
	args.spaceFont0.hidden, args.headerFont.hidden, args.spaceFont1.hidden = nil, nil, nil
	args.noteFont = Kit.StatusLine(FontNeedsCleanupText, 23.5)
	return { type = "group", name = L["TAB_NPC_DIALOGUE"], args = args }
end
