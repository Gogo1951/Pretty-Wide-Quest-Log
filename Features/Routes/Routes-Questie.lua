local _, ns = ...

-- Routes: what the route reads from Questie and the client, and the signature that says when to plan again

local routes = ns.routes

local GetHereBeDragons = routes.HereBeDragons

-- Once Questie has started, its quest log and database are ready to read
function routes.IsQuestieReady()
	return Questie and Questie.started and GetHereBeDragons() and true or false
end

--------------------------------------------------------------------------------
-- Questie's quest log
--------------------------------------------------------------------------------

-- Each quest in Questie's quest log that its database knows, quest ID to Questie's quest
local function QuestLog()
	local log, acceptances = ns.QuestieLogEntries()
	if not acceptances then
		return log or {}
	end
	local quests = {}
	for questID, acceptance in pairs(log) do
		if type(acceptance) == "table" and type(acceptance.quest) == "table" then
			quests[questID] = acceptance.quest
		end
	end
	return quests
end
routes.QuestLog = QuestLog

-- 1 done, -1 failed, 0 not yet, as Questie counts it
local function QuestState(quest)
	if type(quest.IsComplete) ~= "function" then
		return 0
	end
	local ok, state = pcall(quest.IsComplete, quest)
	return ok and state or 0
end
routes.QuestState = QuestState

-- Questie can still list a quest just turned in or abandoned, or a party member's; where the client can't say, Questie's log stands
local function IsOnQuest(questID)
	if C_QuestLog and type(C_QuestLog.IsOnQuest) == "function" then
		local ok, on = pcall(C_QuestLog.IsOnQuest, questID)
		if ok and type(on) == "boolean" then
			return on
		end
	end
	if type(GetQuestLogIndexByID) == "function" then
		local ok, index = pcall(GetQuestLogIndexByID, questID)
		if ok and type(index) == "number" then
			return index > 0
		end
	end
	return true
end
routes.IsOnQuest = IsOnQuest

-- Each objective in the quest log's list, then Questie's own extra ones (such as a portal to close)
local function ForEachObjective(quest, callback)
	for index, objective in pairs(type(quest.Objectives) == "table" and quest.Objectives or {}) do
		callback("o" .. tostring(index), objective)
	end
	for index, objective in pairs(type(quest.SpecialObjectives) == "table" and quest.SpecialObjectives or {}) do
		callback("s" .. tostring(index), objective)
	end
end
routes.ForEachObjective = ForEachObjective

--[[
	Most Classic escorts (Free From the Hold among them) have no Questie escort tag, so the PARTY_ACCEPT (2) quest
	flag counts too. Remembered until the quest log changes (routes.ForgetQuestTags): a tag loads with the quest
]]
local PARTY_ACCEPT = 2
local escortQuests = {}

local function HasFlag(flags, flag)
	return type(flags) == "number" and flags % (flag * 2) >= flag
end

local function IsEscort(questID)
	if escortQuests[questID] ~= nil then
		return escortQuests[questID]
	end
	local QuestieDB = ns.ImportQuestieModule("QuestieDB")
	if not QuestieDB then
		return false
	end
	local escort = false
	local escortTag = type(QuestieDB.questTagIds) == "table" and QuestieDB.questTagIds.ESCORT
	if escortTag and type(QuestieDB.GetQuestTagInfo) == "function" then
		local ok, tagID = pcall(QuestieDB.GetQuestTagInfo, questID)
		escort = ok and tagID == escortTag
	end
	if not escort and type(QuestieDB.QueryQuestSingle) == "function" then
		local ok, flags = pcall(QuestieDB.QueryQuestSingle, questID, "questFlags")
		escort = ok and HasFlag(flags, PARTY_ACCEPT)
	end
	escortQuests[questID] = escort
	return escort
end
routes.IsEscort = IsEscort

--[[
	Quest ID to seconds left. GetQuestIndexForTimer finds a timer's quest without touching the log's selection.
	Asked fresh each time: a timer starts and ends with no change Questie sees. Timed items count too, the
	sooner time winning (routes.TimedItemQuests, Routes-Timed-Items.lua)
]]
local function TimedQuests()
	local timed = {}
	if C_QuestLog and C_QuestLog.GetQuestTimers then
		for _, info in ipairs(C_QuestLog.GetQuestTimers() or {}) do
			if type(info) == "table" and info.questID then
				timed[info.questID] = tonumber(info.questTimer) or 0
			end
		end
	elseif GetQuestTimers and GetQuestIndexForTimer and GetQuestLogTitle then
		local seconds = { GetQuestTimers() }
		for timer = 1, #seconds do
			local index = GetQuestIndexForTimer(timer)
			local questID = index and select(8, GetQuestLogTitle(index))
			if questID then
				timed[questID] = tonumber(seconds[timer]) or 0
			end
		end
	end
	for questID, seconds in pairs(routes.TimedItemQuests()) do
		timed[questID] = math.min(timed[questID] or seconds, seconds)
	end
	--[[
		A quest handing out an item a timed quest needs takes its time (Routes-Sub-Quests.lua). Returned second:
		those with no clock of their own, so Timer-Warnings.lua names each clock once
	]]
	local borrowed = {}
	local log = QuestLog()
	for subID, parentID in pairs(routes.SubQuests(log)) do
		local seconds = timed[parentID]
		if seconds and type(log[subID]) == "table" then
			if timed[subID] == nil then
				borrowed[subID] = true
			end
			timed[subID] = math.min(timed[subID] or seconds, seconds)
		end
	end
	return timed, borrowed
end
routes.TimedQuests = TimedQuests

--[[
	An instance quest's objectives stay off the route; its turn-in is on it where the NPC is outdoors
	(routes.IsInstanceMap). Questie keeps "no tag" for good once its retry fails, so the client's tag is asked
	too, and an answer is remembered only once either has a tag: until then the signature plans again when it loads
]]
local INSTANCE_KINDS = { DUNGEON = true, RAID = true }
local instanceQuests = {}
local questTagKinds = {} -- Quest ID to its tag's kind (ns.QUEST_TAG_SUFFIXES), or false for none

local function QuestieTag(questID)
	local QuestieDB = ns.ImportQuestieModule("QuestieDB")
	if QuestieDB and type(QuestieDB.GetQuestTagInfo) == "function" then
		local ok, tagID = pcall(QuestieDB.GetQuestTagInfo, questID)
		return ok and tagID or nil
	end
end

local function IsInstanceQuest(questID)
	if instanceQuests[questID] ~= nil then
		return instanceQuests[questID]
	end
	local tagID = QuestieTag(questID) or ns.GetQuestTagByID(questID)
	if not tagID then
		return false
	end
	local kinds = ns.QUEST_TAG_SUFFIXES or {}
	local found = INSTANCE_KINDS[kinds[tagID]] == true
	instanceQuests[questID] = found
	return found
end

-- A quest's tag can load with the quest log, so the answers are asked again after it changes
function routes.ForgetQuestTags()
	wipe(escortQuests)
	wipe(instanceQuests)
	wipe(questTagKinds)
end
routes.IsInstanceQuest = IsInstanceQuest

-- A tag's kind on this game (ns.QUEST_TAG_SUFFIXES), for What to Route's quest types (Routes-Pick-Ups.lua); remembered once it has one
function routes.QuestTagKind(questID)
	local known = questTagKinds[questID]
	if known ~= nil then
		return known or nil
	end
	local tagID = QuestieTag(questID) or ns.GetQuestTagByID(questID)
	if not tagID then
		return nil
	end
	local kind = (ns.QUEST_TAG_SUFFIXES or {})[tagID]
	questTagKinds[questID] = kind or false
	return kind
end

local function HasSpawns(objective)
	return type(objective.spawnList) == "table" and next(objective.spawnList) ~= nil
end
routes.HasSpawns = HasSpawns

-- What the route depends on, as text: it plans again when this changes. Nil until Questie is ready
function routes.Signature()
	if not routes.IsQuestieReady() then
		return nil
	end
	local parts = {}
	local timed = TimedQuests()
	for questID, quest in pairs(QuestLog()) do
		if type(quest) == "table" then
			local bits = {}
			local needs = routes.PartyNeeds(questID)
			ForEachObjective(quest, function(key, objective)
				local helps = needs and objective.Completed and objective.Index and needs[objective.Index]
				bits[#bits + 1] = key
					.. (objective.Completed and "+" or "-")
					.. (HasSpawns(objective) and "s" or "")
					.. (helps and "h" or "")
			end)
			table.sort(bits)
			parts[#parts + 1] = tostring(questID)
				.. (IsInstanceQuest(questID) and "i" or "")
				.. (timed[questID] and "t" or "")
				.. "="
				.. tostring(QuestState(quest))
				.. ":"
				.. table.concat(bits, ",")
		end
	end
	-- From what members have shared, never routes.PartyQuests, whose spawn lists are slow (worked out once, as an objective first appears)
	for questID, progress in pairs(routes.PartyProgress(QuestLog())) do
		local bits = {}
		for index, entry in pairs(progress) do
			bits[#bits + 1] = index .. (#entry.needed == 0 and "+" or "-")
		end
		table.sort(bits)
		parts[#parts + 1] = "party:"
			.. questID
			.. (IsInstanceQuest(questID) and "i" or "")
			.. ":"
			.. table.concat(bits, ",")
	end
	-- Not those kept for another zone, planned once the player gets there (routes.IsChangeHere)
	for key, entry in pairs(routes.skipped) do
		if routes.IsChangeHere(entry.zone) then
			parts[#parts + 1] = "skip:" .. key
		end
	end
	for name in pairs(routes.ignoredMembers) do
		parts[#parts + 1] = "ignore:" .. name
	end
	-- A member in another zone is left out as an ignored one is, until they're back
	for _, member in ipairs(routes.PartyMembers()) do
		if routes.IsUnitOutOfZone(member.unit) then
			parts[#parts + 1] = "away:" .. member.name
		end
	end
	table.sort(parts)
	parts[#parts + 1] = routes.PlansZone() and "predictive" or "done-only"
	parts[#parts + 1] = routes.LocalQuestSignature()
	parts[#parts + 1] = routes.FlightPathSignature()
	parts[#parts + 1] = routes.FlyingSignature()
	parts[#parts + 1] = routes.MissingItemSignature() -- Routes-Missing-Items.lua
	parts[#parts + 1] = tostring(routes.PlayerZone())
	parts[#parts + 1] = routes.CitySignature()
	parts[#parts + 1] = UnitIsGhost("player") and "ghost" or "alive"
	return table.concat(parts, ";")
end
