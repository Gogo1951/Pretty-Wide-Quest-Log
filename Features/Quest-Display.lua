local _, ns = ...
local L = ns.L

--[[
	How the quest log window names a quest: its title in the list, tagged with its level and kind, the legend for
	those tags, and its quest ID. Its objective lines are drawn in Quest-Objectives.lua, its text's styling
	is in Quest-Info-Style.lua, and its rewards in Forever-Quest-Details.lua and Forever-Quest-Details-Rewards.lua
]]

--------------------------------------------------------------------------------
-- Quest Text
--------------------------------------------------------------------------------

--[[
	Letters after the level in the quest list, by quest tag. Elite quests without a tag of their own get E.
	Tag 1 is Elite on Classic Era and WoW Forever but Group on TBC, so the tags live in each flavor's folder
	(ns.QUEST_TAG_SUFFIXES)
]]
local QUEST_TAG_SUFFIX = {}
for tagID, kind in pairs(ns.QUEST_TAG_SUFFIXES) do
	QUEST_TAG_SUFFIX[tagID] = L["QUEST_SUFFIX_" .. kind]
end
local ELITE_SUFFIX = L["QUEST_SUFFIX_ELITE"]

function ns.QuestSuffix(tagID, isElite)
	return (tagID and QUEST_TAG_SUFFIX[tagID]) or (isElite and ELITE_SUFFIX) or ""
end

--[[
	"Letters after the level show the quest type. D dungeon, R raid, E elite, P PvP." Each letter this client can show, with
	what it stands for, for the Show Quest Levels tooltips. E is always in, as an elite quest without a tag
	of its own gets it on any client
]]
local LEGEND_ORDER = { "DUNGEON", "RAID", "GROUP", "ELITE", "PVP" }

local questLevelLegend
do
	local shown = { ELITE = true }
	for _, kind in pairs(ns.QUEST_TAG_SUFFIXES) do
		shown[kind] = true
	end
	local entries = {}
	for _, kind in ipairs(LEGEND_ORDER) do
		if shown[kind] then
			entries[#entries + 1] =
				L["QUEST_LEVEL_LEGEND_ENTRY"]:format(L["QUEST_SUFFIX_" .. kind], L["QUEST_TYPE_" .. kind])
		end
	end
	questLevelLegend = L["QUEST_LEVEL_LEGEND"]:format(table.concat(entries, L["LIST_SEPARATOR"]))
end

function ns.QuestLevelLegend()
	return questLevelLegend
end

-- "[13]", or "[13D]" for a dungeon quest, and so on
function ns.LevelTag(level, suffix)
	return format("[%d%s]", level or 0, suffix or "")
end

-- "13", or "13D" for a dungeon quest: the level badge before a title in the quest log window's list
function ns.LevelBadgeText(level, suffix)
	return format("%d%s", level or 0, suffix or "")
end

function ns.LevelTitle(level, title, suffix)
	return ns.LevelTag(level, suffix) .. " " .. (title or "")
end

function ns.QuestListTitle(level, title, suffix)
	if ns.db.profile.showQuestLevels then
		return ns.LevelTitle(level, title, suffix)
	end
	return title or ""
end

--------------------------------------------------------------------------------
-- Quest Color
--------------------------------------------------------------------------------

--[[
	WoW Forever rates each quest itself, as its quest log colors it, and the rating can differ from the one the
	level gives: a quest the log shows green could show gray by level. The rating is asked only for a quest in
	the log or one whose data has loaded, since an unloaded one can rate yellow. Returns the color, and its
	highlight where the client gives one; nothing for any other quest, or on the other clients
]]
function ns.QuestGameColor(questID)
	local rated = questID
		and GetDifficultyColor
		and C_PlayerInfo
		and C_PlayerInfo.GetContentDifficultyQuestForPlayer
		and (
			(C_QuestLog.GetLogIndexForQuestID and C_QuestLog.GetLogIndexForQuestID(questID))
			or (HaveQuestData and HaveQuestData(questID))
		)
	local difficulty = rated and C_PlayerInfo.GetContentDifficultyQuestForPlayer(questID)
	if difficulty then
		return GetDifficultyColor(difficulty)
	end
	return nil
end

-- A quest's color as the game rates it (ns.QuestGameColor), else by its level
function ns.QuestColor(questID, level)
	local color, highlight = ns.QuestGameColor(questID)
	if color then
		return color, highlight
	end
	return GetQuestDifficultyColor(level or 0)
end

local function QuestIDText(questID)
	return format(L["QUEST_ID"], questID)
end

local function ColorQuestID(text, source)
	local r, g, b = source:GetTextColor()
	text:SetTextColor(r, g, b)
	local label = QuestIDText(text.questID)
	if text.linksToWowhead then
		label = format(
			"|T%s:0:0:0:%d:32:32:0:32:0:32:%d:%d:%d|t %s",
			ns.WOWHEAD_LINK_ICON,
			-ns.LAYOUT.LINK_ICON_DROP,
			r * 255,
			g * 255,
			b * 255,
			label
		)
	end
	text:SetText(label)
end

--[[
	Shows a quest ID in a FontString, in the same font and color as source (the description) but
	smaller. One that links to Wowhead starts with a chain link, in the same color. Skins (ElvUI) recolor
	the description in hooks that may run after this, so the first quest shown would keep Blizzard's
	parchment color. It follows each later recoloring of source instead
]]
function ns.StyleQuestID(text, questID, source)
	local file, size, flags = source:GetFont()
	if file and size then
		text:SetFont(file, size - ns.LAYOUT.QUEST_ID_FONT_SHRINK, flags)
	end
	text.questID = questID
	ColorQuestID(text, source)
	if not text.followsSourceColor then
		text.followsSourceColor = true
		hooksecurefunc(source, "SetTextColor", function()
			ColorQuestID(text, source)
		end)
	end
end
