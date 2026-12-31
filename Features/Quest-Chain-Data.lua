local _, ns = ...

-- Every client: the selected quest's chain, from Questie's quest database, for the quest details' chain section (Quest-Chain.lua).

--------------------------------------------------------------------------------
-- Questie
--------------------------------------------------------------------------------

local questieModules = {}
local function QuestieModule(name)
	questieModules[name] = questieModules[name] or ns.ImportQuestieModule(name)
	return questieModules[name]
end

-- One field of a quest's record in Questie's database, or nil while Questie isn't loaded or isn't ready
local function Query(questID, field)
	local questieDB = QuestieModule("QuestieDB")
	if not (questieDB and type(questieDB.QueryQuestSingle) == "function") then
		return nil
	end
	local found, value = pcall(questieDB.QueryQuestSingle, questID, field)
	return found and value or nil
end

--[[
	A quest's tag, from Questie's corrected list when it has one, else the client's, and whether it's elite,
	always the client's: a tag's name is never compared, since it reads differently in every language
]]
local function QuestTag(questID)
	local clientTagID, isElite = ns.GetQuestTagByID(questID)
	local questieDB = QuestieModule("QuestieDB")
	if questieDB and type(questieDB.GetQuestTagInfo) == "function" then
		local found, tagID = pcall(questieDB.GetQuestTagInfo, questID)
		if found and tagID then
			return tagID, isElite
		end
	end
	return clientTagID, isElite
end

--------------------------------------------------------------------------------
-- The Chain
--------------------------------------------------------------------------------

local MAX_PARTS = 25 -- A walk this long has met a loop in the data

-- The part before a quest in a straight chain: its only prerequisite, which names it as the next part
local function PreviousPart(questID)
	local group = Query(questID, "preQuestGroup")
	if type(group) == "table" and next(group) then
		return nil
	end
	local single = Query(questID, "preQuestSingle")
	if type(single) ~= "table" or #single ~= 1 then
		return nil
	end
	if Query(single[1], "nextQuestInChain") == questID then
		return single[1]
	end
end

local function NextPart(questID)
	local nextID = Query(questID, "nextQuestInChain")
	if type(nextID) == "number" and nextID ~= 0 then
		return nextID
	end
end

--[[
	The last chain found, as the quest details repaint in bursts and Questie's data doesn't change in a
	session. Only a chain found is kept: before Questie's database is ready a quest is in none
]]
local lastChain = {}

--[[
	The quest IDs of the chain through questID, first part first, and questID's place in it; nil when
	the quest is in no chain Questie knows. Where a chain branches, only its straight run is followed.
	Callers only read them: the section shows the parts and counts the position in its heading
]]
function ns.GetQuestChain(questID)
	if lastChain.questID == questID then
		return lastChain.parts, lastChain.position
	end
	local parts, seen = { questID }, { [questID] = true }
	local previous = PreviousPart(questID)
	while previous and not seen[previous] and #parts < MAX_PARTS do
		table.insert(parts, 1, previous)
		seen[previous] = true
		previous = PreviousPart(previous)
	end
	local position = #parts
	local nextID = NextPart(questID)
	while nextID and not seen[nextID] and #parts < MAX_PARTS do
		parts[#parts + 1] = nextID
		seen[nextID] = true
		nextID = NextPart(nextID)
	end
	if #parts < 2 then
		return nil
	end
	lastChain.questID, lastChain.parts, lastChain.position = questID, parts, position
	return parts, position
end

-- A part's level badge ("60D", the quest log's tag without its brackets) and its name ("Agent of Hydraxis"), with Questie's level for it
local function PartLabel(questID)
	local title = ns.GetQuestTitleByID(questID) or Query(questID, "name") or tostring(questID)
	local level = Query(questID, "questLevel")
	if type(level) ~= "number" or level <= 0 then
		return nil, title
	end
	return format("%d%s", level, ns.QuestSuffix(QuestTag(questID))), title, level
end

--[[
	The color the quest log gives a part: for a part in the log on WoW Forever, how hard the server rates
	it for the player, as Forever-Quest-List.lua colors it. The server rates only quests in the log, so any
	other part, and every part on Classic, goes by its level against the player's. Nil when neither is known
]]
local function PartColor(questID, level)
	local difficulty = C_PlayerInfo
		and C_PlayerInfo.GetContentDifficultyQuestForPlayer
		and C_QuestLog.GetLogIndexForQuestID
		and C_QuestLog.GetLogIndexForQuestID(questID)
		and C_PlayerInfo.GetContentDifficultyQuestForPlayer(questID)
	if difficulty and GetDifficultyColor then
		return GetDifficultyColor(difficulty)
	end
	if level then
		return GetQuestDifficultyColor(level)
	end
end

ns.QuestChainPartLabel = PartLabel -- For the chain section's rows (Quest-Chain.lua)
ns.QuestChainPartColor = PartColor

--------------------------------------------------------------------------------
-- A Part's Details
--------------------------------------------------------------------------------

--[[
	The chain the details show, and the shown quest's place in it: while a part of it is open
	(ns.ShowChainQuest), the chain it was opened from, since a chain found from one of its later parts can
	miss the parts before a branch; else the selected quest's
]]
function ns.GetShownQuestChain()
	local state = ns.questLog
	if not state.chainQuestID then
		if not state.selectedQuestID then
			return nil
		end
		return ns.GetQuestChain(state.selectedQuestID)
	end
	for index, partID in ipairs(state.chainParts) do
		if partID == state.chainQuestID then
			return state.chainParts, index
		end
	end
end

-- A part's data is asked for once; QUEST_DATA_LOAD_RESULT draws the details again (Forever-Quest-Log.lua)
local askedFor = {}
local function AskForQuest(questID)
	if not askedFor[questID] and C_QuestLog.RequestLoadQuestByID then
		askedFor[questID] = true
		C_QuestLog.RequestLoadQuestByID(questID)
	end
end

--[[
	The part's objective lines, as GetSelectedQuestDetails gives a logged quest's. The game counts a
	turned-in quest from zero again, so its lines read done, each count at its full number
]]
local function PartObjectives(questID)
	local lines = {}
	local turnedIn = C_QuestLog.IsQuestFlaggedCompleted(questID)
	local found, objectives = false, nil
	if C_QuestLog.GetQuestObjectives then
		found, objectives = pcall(C_QuestLog.GetQuestObjectives, questID)
	end
	for _, objective in ipairs(found and type(objectives) == "table" and objectives or {}) do
		local text = objective.text
		if text and text ~= "" and objective.type ~= "spell" and objective.type ~= "log" then
			if turnedIn then
				text = text:gsub("%d+(%s*/%s*)(%d+)", "%2%1%2", 1)
			end
			lines[#lines + 1] = { text = text, finished = (turnedIn or objective.finished) and true or false }
		end
	end
	return lines
end

-- A number from Questie's QuestXP module, or 0
local function QuestieNumber(method, ...)
	local questXP = QuestieModule("QuestXP")
	if not (questXP and type(questXP[method]) == "function") then
		return 0
	end
	local found, value = pcall(questXP[method], ...)
	return found and tonumber(value) or 0
end

--[[
	Questie names the quests that reward an item, not a quest's items, so every item is read once a session,
	REWARD_BUDGET_MS a frame, the first time a part still ahead is opened, and the details are drawn again
	once that's done. rewardItems is { [questID] = { itemID, ... } }, nil until then
]]
local REWARD_BUDGET_MS = 4
local rewardItems, rewardJob

local function ReadRewardItems(itemIDs, ReadItem)
	local found = {}
	local sliceStarted = debugprofilestop()
	for itemID in pairs(itemIDs) do
		local quests = ReadItem(itemID, "questRewards")
		for _, questID in ipairs(type(quests) == "table" and quests or {}) do
			found[questID] = found[questID] or {}
			table.insert(found[questID], itemID)
		end
		if debugprofilestop() - sliceStarted > REWARD_BUDGET_MS then
			coroutine.yield()
			sliceStarted = debugprofilestop()
		end
	end
	return found
end

local rewardReader = CreateFrame("Frame")
rewardReader:Hide()
rewardReader:SetScript("OnUpdate", function(self)
	local ok, result = coroutine.resume(rewardJob)
	if coroutine.status(rewardJob) ~= "dead" then
		return
	end
	self:Hide()
	rewardJob = nil
	rewardItems = ok and result or {} -- After an error, none this session rather than the same error again
	if ok then
		ns.RequestUpdate()
	else
		geterrorhandler()(result)
	end
end)

local function StartReadingRewardItems()
	local questieDB = QuestieModule("QuestieDB")
	if rewardJob or not (Questie and Questie.started and questieDB and type(questieDB.ItemPointers) == "table") then
		return
	end
	-- GetRaw keeps nothing of what it reads, where QueryItemSingle would hold on to every item for the session
	local library = QuestieModule("LibQuestieDB")
	local ReadItem = library and library.Item and library.Item.GetRaw or questieDB.QueryItemSingle
	if type(ReadItem) ~= "function" then
		return
	end
	rewardJob = coroutine.create(function()
		return ReadRewardItems(questieDB.ItemPointers, ReadItem)
	end)
	rewardReader:Show()
end

-- For Quest Log Context (Diagnostics/Manifests.lua): the reward items once read, and whether they're being read now
function ns.ChainRewardItems()
	return rewardItems, rewardJob ~= nil
end

--[[
	The items a part still ahead may reward, as reward buttons' data (Quest-Details-Data.lua) with no quest log
	index. Questie doesn't say whether they're all given or one is chosen, nor how many of each
]]
local function PossibleRewards(questID)
	local rewards = {}
	if C_QuestLog.IsQuestFlaggedCompleted(questID) then
		return rewards
	end
	if not rewardItems then
		StartReadingRewardItems()
		return rewards
	end
	local itemIDs = rewardItems[questID] or {}
	table.sort(itemIDs)
	for _, itemID in ipairs(itemIDs) do
		-- Nothing for an item this client doesn't have
		if C_Item.GetItemInfoInstant(itemID) then
			local name, _, quality = C_Item.GetItemInfo(itemID)
			rewards[#rewards + 1] = {
				kind = "item",
				itemID = itemID,
				name = name,
				quality = quality,
				texture = C_Item.GetItemIconByID(itemID),
			}
		end
	end
	return rewards
end

--[[
	A part that isn't in the quest log, in the shape of ns.GetSelectedQuestDetails: its objectives text,
	experience and gold from Questie and its objective lines from the game. The game gives a quest's
	description only while it's in the log, so there is none, and its items are possibleRewards
]]
function ns.GetChainQuestDetails(questID)
	AskForQuest(questID)
	local _, title = PartLabel(questID)
	local objectivesText = Query(questID, "objectivesText")
	if type(objectivesText) == "table" then
		objectivesText = table.concat(objectivesText, "\n")
	end
	return {
		title = title,
		failed = false,
		objectivesText = objectivesText,
		groupSize = 0,
		requiredMoney = 0,
		objectives = PartObjectives(questID),
		choices = {},
		rewards = {},
		possibleRewards = PossibleRewards(questID),
		spells = {},
		money = QuestieNumber("GetQuestRewardMoney", questID),
		experience = QuestieNumber("GetQuestLogRewardXP", QuestieModule("QuestXP"), questID, false),
		honor = 0,
	}
end

--------------------------------------------------------------------------------
-- A Part on the Map
--------------------------------------------------------------------------------

--[[
	Adds an icon for each spawn in a Questie spawn table ({ [areaID] = { { x, y, phase }, ... } }, x and y
	0-100) that Questie's phasing shows. A dungeon's spawns, which Questie keeps at -1, -1, go at its
	entrances, as Questie draws their icons there
]]
local function AddSpawnIcons(icons, spawns, data)
	local zoneDB, phasing = QuestieModule("ZoneDB"), QuestieModule("Phasing")
	if not (zoneDB and zoneDB.GetUiMapIdByAreaId and type(spawns) == "table") then
		return
	end
	local function Add(areaID, x, y)
		local mapID = areaID and zoneDB:GetUiMapIdByAreaId(areaID)
		if x and y and ns.questMap.CanShowMap(mapID) then
			icons[#icons + 1] = { data = data, uiMapID = mapID, x = x / 100, y = y / 100 }
		end
	end
	for areaID, list in pairs(spawns) do
		local inside = false
		for _, spawn in ipairs(type(list) == "table" and list or {}) do
			local x, y = spawn[1], spawn[2]
			if x == -1 or y == -1 then
				inside = true
			elseif not (phasing and phasing.IsSpawnVisible) or phasing.IsSpawnVisible(spawn[3]) then
				Add(areaID, x, y)
			end
		end
		local entrances = inside and zoneDB.GetDungeonLocation and zoneDB:GetDungeonLocation(areaID)
		for _, entrance in ipairs(type(entrances) == "table" and entrances or {}) do
			Add(entrance[1], entrance[2], entrance[3])
		end
	end
end

local function QueryEntity(method, id, field)
	local query = QuestieModule("QuestieDB")[method]
	if type(query) ~= "function" then
		return nil
	end
	local found, value = pcall(query, id, field)
	return found and value or nil
end

-- An icon where each objective is done. Questie's own spawnList shape, for the map's areas (Questie-Map-Areas.lua)
local function AddObjectiveIcons(icons, questID, quest)
	local questieLib = QuestieModule("QuestieLib")
	for _, spec in ipairs(ns.routes.ObjectiveSpecs(QuestieModule("QuestieDB"), questID)) do
		local objective = { Description = spec.text, Icon = spec.icon, spawnList = {} }
		-- A color of its own, as Questie gives each objective of a quest in the log
		if questieLib and type(questieLib.ColorWheel) == "function" then
			objective.Color = questieLib:ColorWheel()
		end
		for index, source in ipairs(spec.sources) do
			local spawns = type(source[1]) == "table" and source[1] or {}
			local name = source[2] or spec.text
			objective.spawnList[index] = { Name = name, Icon = spec.icon, Spawns = spawns }
			AddSpawnIcons(icons, spawns, {
				Id = questID,
				Type = "objective",
				Icon = spec.icon,
				Name = name,
				ObjectiveData = objective,
				QuestData = quest,
			})
		end
	end
end

--[[
	An icon at everyone and everything that takes the quest, less those hostile to the player's faction
	unless they're the only ones, as Questie draws its turn-ins
]]
local function AddTurnInIcons(icons, questID, quest)
	local finishedBy = Query(questID, "finishedBy")
	if type(finishedBy) ~= "table" then
		return
	end
	local function AddFrom(ids, method)
		for _, id in ipairs(ids) do
			AddSpawnIcons(icons, QueryEntity(method, id, "spawns"), {
				Id = questID,
				Type = "complete",
				Name = QueryEntity(method, id, "name"),
				QuestData = quest,
			})
		end
	end
	local npcs = type(finishedBy[1]) == "table" and finishedBy[1] or {}
	local hostile = UnitFactionGroup("player") == "Horde" and "A" or "H"
	local friendly = {}
	for _, id in ipairs(npcs) do
		if QueryEntity("QueryNPCSingle", id, "friendlyToFaction") ~= hostile then
			friendly[#friendly + 1] = id
		end
	end
	AddFrom(#friendly > 0 and friendly or npcs, "QueryNPCSingle")
	AddFrom(type(finishedBy[2]) == "table" and finishedBy[2] or {}, "QueryObjectSingle")
end

-- The last part's icons: the map asks at every redraw, and the same objective tables keep their areas cached
local lastIcons = {}

--[[
	The docked map's icons for the part of a chain open in the details, as if the player were on it: where
	its objectives are, or its turn-in when it has none on a map. Each is { data, uiMapID, x, y }, data in
	the shape of a Questie icon's and x and y 0-1. Nil for any other quest, one in the log, whose icons
	Questie draws itself, and one Questie can't place
]]
function ns.GetChainPartIcons(questID)
	if not questID or questID ~= ns.questLog.chainQuestID or ns.GetLogIndexForQuestID(questID) then
		return nil
	end
	if lastIcons.questID == questID then
		return lastIcons.icons
	end
	if not Query(questID, "name") then
		return nil -- Questie isn't loaded or isn't ready
	end
	local _, title = PartLabel(questID)
	local icons, quest = {}, { Id = questID, name = title }
	AddObjectiveIcons(icons, questID, quest)
	if #icons == 0 then
		AddTurnInIcons(icons, questID, quest)
	end
	if #icons == 0 then
		return nil
	end
	lastIcons.questID, lastIcons.icons = questID, icons
	return icons
end
