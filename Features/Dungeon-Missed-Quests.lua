local _, ns = ...

--[[
	Every client, with Questie: Missed Dungeon Quests, one chat line on the way in. Once per visit: a login
	or reload inside says nothing, nor does a loading screen inside the same dungeon
]]

local L = ns.L

-- Seconds after the loading screen: Questie works out what's available a little after it
local CHECK_DELAY = 3

local lastKey -- The dungeon told about, until the player leaves it

local function QuestieDB()
	local database = ns.ImportQuestieModule("QuestieDB")
	return database and type(database.QueryQuestSingle) == "function" and database or nil
end

local function Query(query, id, field)
	local found, value = pcall(query, id, field)
	return found and value or nil
end

-- The first NPC or object that starts the quest, by name
local function GiverName(database, questID)
	local startedBy = Query(database.QueryQuestSingle, questID, "startedBy")
	if type(startedBy) ~= "table" then
		return nil
	end
	for kind, query in pairs({ [1] = database.QueryNPCSingle, [2] = database.QueryObjectSingle }) do
		local ids = startedBy[kind]
		local id = type(ids) == "table" and ids[1]
		if id and type(query) == "function" then
			local name = Query(query, id, "name")
			if type(name) == "string" and name ~= "" then
				return name
			end
		end
	end
	return nil
end

-- "Title (Giver)" for each quest the player could take for the dungeon and doesn't have, A to Z
local function MissedQuests(dungeon)
	local AvailableQuests = ns.ImportQuestieModule("AvailableQuests")
	local available = AvailableQuests and AvailableQuests.__availableQuests
	local database = QuestieDB()
	if type(available) ~= "table" or not database then
		return {}
	end
	local missed = {}
	for questID in pairs(available) do
		if
			type(questID) == "number"
			and not ns.GetLogIndexForQuestID(questID)
			and not ns.IsEventQuest(questID)
			and ns.QuestieQuestIn(questID, dungeon)
		then
			local title = Query(database.QueryQuestSingle, questID, "name") or tostring(questID)
			local giver = GiverName(database, questID)
			missed[#missed + 1] = giver and L["DUNGEON_MISSED_QUEST"]:format(title, giver) or title
		end
	end
	table.sort(missed)
	return missed
end

local function Tell()
	local profile = ns.db.profile
	if not (profile.enableQualityOfLife and profile.dungeonMissed) then
		return
	end
	local dungeon = ns.CurrentDungeon()
	if not dungeon or dungeon.key ~= lastKey then
		return
	end
	local missed = MissedQuests(dungeon)
	if #missed > 0 then
		ns:PrintMessage(L["DUNGEON_MISSED_QUESTS"]:format(dungeon.name, table.concat(missed, L["LIST_SEPARATOR"])))
	end
end

ns.dungeonMissed = {}

-- Core's EVENTS (owner "dungeonMissed")
function ns.dungeonMissed:OnPlayerEnteringWorld(isInitialLogin, isReloadingUi)
	local dungeon = ns.CurrentDungeon()
	if not dungeon then
		lastKey = nil
		return
	end
	if dungeon.key == lastKey then
		return
	end
	lastKey = dungeon.key
	if isInitialLogin or isReloadingUi then
		return
	end
	C_Timer.After(CHECK_DELAY, Tell)
end
