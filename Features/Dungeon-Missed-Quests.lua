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

local function QuestLine(questID, title)
	local giver, zone = ns.zoneInfoData.QuestGiver(questID)
	local link = ns.routes.QuestLink(questID, "[" .. title .. "]")
	local line = link
	if giver and zone then
		line = L["DUNGEON_MISSED_QUEST"]:format(link, giver, zone)
	elseif giver then
		line = L["DUNGEON_MISSED_QUEST_NO_ZONE"]:format(link, giver)
	end
	if ns.zoneInfoData.IsShareableQuest(questID) then
		line = L["DUNGEON_MISSED_SHARABLE"]:format(line)
	end
	return line
end
ns.DungeonMissedQuestLine = QuestLine -- For its Example in the options (Options-Quality-of-Life.lua)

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
			local found, title = pcall(database.QueryQuestSingle, questID, "name")
			title = found and type(title) == "string" and title or tostring(questID)
			missed[#missed + 1] = { questID = questID, title = title }
		end
	end
	table.sort(missed, function(a, b)
		return a.title < b.title
	end)
	for index, quest in ipairs(missed) do
		missed[index] = QuestLine(quest.questID, quest.title)
	end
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
		ns:PrintMessage(L["DUNGEON_MISSED_QUESTS"]:format(dungeon.name))
		for _, line in ipairs(missed) do
			ns:PrintMessage(line)
		end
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
