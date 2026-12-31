local _, ns = ...
local L = ns.L
local Kit = ns.OptionsKit

--[[
	The Quests panel, registered where Routes (Features/Routes) is loaded: which quests the route guides the
	player to pick up, and which ones Accept Quests takes (Routes-Pick-Up-Rules.lua). Quests in the log are
	always on the route
]]

--------------------------------------------------------------------------------
-- Quest Levels
--------------------------------------------------------------------------------

--[[
	Levels above or below the player, not colors, which differ from game to game. 0 is Highest Quest Level's
	Your Level (nothing above the player) and Lowest Quest Level's No Limit (gray quests too)
]]
local LOWEST_LEVEL_STEPS = { 3, 6, 9, 0 }
local HIGHEST_LEVEL_STEPS = { 0, 3, 6, 9 }

-- steps of formatKey ("%d Levels Above You" or below), with 0 named by zeroKey
local function LevelRow(order, key, nameKey, formatKey, steps, zeroKey)
	local values = {}
	for _, levels in ipairs(steps) do
		values[levels] = levels == 0 and L[zeroKey] or L[formatKey]:format(levels)
	end
	return ns.OptionsRoutesSelectRow(order, key, nameKey, values, steps)
end

-- "At level 24, that's quests from level 18 to 27.", as the two dropdowns above it stand
local function LevelRangeText()
	local settings = ns.routes.Settings()
	local level = UnitLevel("player")
	local below, above = settings.lowestQuestLevel, settings.highestQuestLevel
	local lowest = below == 0 and 1 or math.max(1, level - below)
	return L["QUEST_LEVELS_RANGE"]:format(level, lowest, level + above)
end

--------------------------------------------------------------------------------
-- Quest Types
--------------------------------------------------------------------------------

--[[
	As this game tags quests (ns.QUEST_TAG_SUFFIXES): Elite on Era and Forever, Group from TBC on, both the
	tag with ID 1; Dungeon named with Heroic where the game has heroic quests (tag 85)
]]
local function EliteNameKey()
	return (ns.QUEST_TAG_SUFFIXES or {})[1] == "GROUP" and "PICK_UP_GROUP" or "PICK_UP_ELITE"
end

local function DungeonNameKey()
	return (ns.QUEST_TAG_SUFFIXES or {})[85] and "PICK_UP_DUNGEON_HEROIC" or "PICK_UP_DUNGEON"
end

local function QuestTypes()
	return {
		{ key = "pickUpElite", nameKey = EliteNameKey(), descKey = "PICK_UP_ELITE_DESCRIPTION" },
		{ key = "pickUpDungeon", nameKey = DungeonNameKey(), descKey = "PICK_UP_INSTANCE_DESCRIPTION" },
		{ key = "pickUpRaid", nameKey = "PICK_UP_RAID", descKey = "PICK_UP_INSTANCE_DESCRIPTION" },
		{ key = "pickUpPvP", nameKey = "PICK_UP_PVP" },
		{ key = "pickUpEscort", nameKey = "LOCAL_ESCORT_QUESTS" },
		{ key = "pickUpOtherZone", nameKey = "LOCAL_OTHER_ZONE_QUESTS" },
	}
end

-- Unchecked, a type leaves the map as well as the route, but another zone's quests stay on it in gray
local function Toggles(rows)
	local toggles = {}
	for index, questType in ipairs(rows) do
		local toggle = ns.OptionsRoutesToggle(questType.key, questType.nameKey, nil, questType.descKey)
		local staysOnMap = questType.key == "pickUpOtherZone"
		toggle.desc = toggle.desc .. " " .. L[staysOnMap and "OTHER_ZONE_UNCHECKED" or "QUEST_TYPES_UNCHECKED"]
		toggles[index] = toggle
	end
	return toggles
end

--------------------------------------------------------------------------------
-- Quests Panel
--------------------------------------------------------------------------------

local PLAN_AHEAD_ORDER = { "yours", "nearby", "zone" }

--[[
	Quest Route's and Quest Arrow's switches are on the main page, and either one uses this page. With both off,
	a silver line says so; Accept Quests, on Automation, still takes the levels and types chosen here
]]
local function RouteOffText()
	if ns.routes.IsWanted() then
		return nil
	end
	local profile = ns.db.profile
	local accepts = profile.enableAutomation and profile.autoAccept
	local line = accepts and L["QUESTS_ROUTE_OFF_ACCEPT"] or L["QUESTS_ROUTE_OFF"]
	return line:format(Kit.Color("TITLE", L["QUEST_ROUTE"]), Kit.Color("TITLE", L["QUEST_ARROW"]))
end

function ns.BuildQuestsOptions()
	local args = {
		descIntro = Kit.Desc(L["WHAT_TO_ROUTE_DESCRIPTION"], 1),
		needsQuestie = ns.RoutesNeedQuestieLine(2),
		spaceRouteOff = Kit.Spacer(2.5, function()
			return ns.routes.IsWanted()
		end),
		routeOff = Kit.StatusLine(RouteOffText, 3),

		lowestQuestLevel = LevelRow(
			11,
			"lowestQuestLevel",
			"LOCAL_QUEST_LEVEL",
			"LOCAL_LEVELS_BELOW",
			LOWEST_LEVEL_STEPS,
			"LOCAL_LEVELS_NO_LIMIT"
		),
		spaceLowest = Kit.Spacer(11.1),
		highestQuestLevel = LevelRow(
			11.2,
			"highestQuestLevel",
			"LOCAL_HIGHEST_QUEST_LEVEL",
			"LOCAL_LEVELS_ABOVE",
			HIGHEST_LEVEL_STEPS,
			"LOCAL_LEVELS_YOUR_LEVEL"
		),
		spaceHighest = Kit.Spacer(11.3),
		levelRange = Kit.StatusLine(LevelRangeText, 11.4),

		questTypes = Kit.Pairs(21, nil, Toggles(QuestTypes())),

		planAhead = ns.OptionsRoutesSelectRow(31, "planAhead", "PLAN_AHEAD_HEADER", {
			yours = L["PLAN_AHEAD_YOURS"],
			nearby = L["PLAN_AHEAD_NEARBY"],
			zone = L["PLAN_AHEAD_ZONE"],
		}, PLAN_AHEAD_ORDER, "PLAN_AHEAD_DESCRIPTION"),
		spacePlanAhead = Kit.Spacer(31.5),
		-- Also a switch in the Quest Arrow menu's Plan
		showFlightPaths = ns.OptionsRoutesToggle("showFlightPaths", "SHOW_FLIGHT_PATHS", 32),
	}
	Kit.Section(args, "Levels", 10, L["QUEST_LEVELS_HEADER"])
	Kit.Section(args, "Types", 20, L["QUEST_TYPES_HEADER"])
	Kit.Section(args, "Route", 30, L["YOUR_ROUTE_HEADER"])
	return { type = "group", name = L["TAB_QUESTS_TITLE"], args = args }
end
