local _, ns = ...

--[[
	Routes: party members' quests (partyQuests) from Questie's shared logs (QuestieComms.remoteQuestLogs), their
	spawns from Questie's own spawn list builders. Party only: a raid's quests would swamp the route.
]]

local routes = ns.routes

-- Kept while some member has them, so their objectives, and the blobs cached by objective, last between plans
local partyQuests = {}

local function IsInParty()
	return IsInGroup() and not IsInRaid()
end

local function ShortName(name)
	return Ambiguate(name, "short")
end

--[[
	A unit's name as Questie keys its shared logs: on WoW Forever first name + surname (UnitName's second
	return, where other clients put the realm), elsewhere the first name alone.
]]
function routes.UnitFullName(unit)
	local first, second = UnitName(unit)
	if not (ns.IsReadable(first) and type(first) == "string") then
		return nil
	end
	if ns.FLAVOR == "Camelot" and ns.IsReadable(second) and type(second) == "string" and second ~= "" then
		return first .. " " .. second
	end
	return first
end

-- The party unit for a Questie shared-log name, or nil
local function UnitFor(name)
	local short = ShortName(name)
	for i = 1, 4 do
		local unit = "party" .. i
		local full = UnitExists(unit) and routes.UnitFullName(unit)
		if full and (full == name or ShortName(full) == short) then
			return unit
		end
	end
end

function routes.IsMemberOutOfZone(name)
	local unit = UnitFor(name)
	return unit ~= nil and routes.IsUnitOutOfZone(unit)
end

-- Cached a frame, as the Quest Arrow asks per objective; a connection kept secret in combat counts as offline
local presence, presenceTime = {}, nil
local function IsPresent(name)
	local now = GetTime()
	if presenceTime ~= now then
		wipe(presence)
		presenceTime = now
	end
	local present = presence[name]
	if present == nil then
		local unit = UnitFor(name)
		local connected = unit and UnitIsConnected(unit)
		present = unit ~= nil and ns.IsReadable(connected) and connected == true and not routes.IsUnitOutOfZone(unit)
		presence[name] = present
	end
	return present
end

-- Not ignored, present, and not hiding the quest: Questie lets a member hide one from the party
local function IsSharing(name, questID, visibility)
	if routes.ignoredMembers[ShortName(name)] then
		return false
	end
	if not IsPresent(name) then
		return false
	end
	if visibility and type(visibility.ShouldShowPartyObjective) == "function" then
		local ok, shown = pcall(visibility.ShouldShowPartyObjective, visibility, name, questID)
		if ok and shown == false then
			return false
		end
	end
	return true
end

-- What an objective is after, by name, for one whose quest data gives no text
local function TargetName(QuestieDB, objectiveType, id)
	local query
	if objectiveType == "monster" or objectiveType == "killcredit" then
		query = QuestieDB.QueryNPCSingle
	elseif objectiveType == "object" then
		query = QuestieDB.QueryObjectSingle
	elseif objectiveType == "item" then
		query = QuestieDB.QueryItemSingle
	end
	if type(query) == "function" and id then
		local ok, name = pcall(query, id, "name")
		if ok and type(name) == "string" then
			return name
		end
	end
end

-- Every spawn of what an objective is after, as Questie lists them for the player's own objectives
local function SpawnList(objective, objectiveData)
	local QuestieQuest = ns.ImportQuestieModule("QuestieQuest")
	local builders = QuestieQuest
		and type(QuestieQuest.private) == "table"
		and QuestieQuest.private.objectiveSpawnListCallTable
	local build = type(builders) == "table" and builders[objectiveData.Type]
	if type(build) ~= "function" then
		return {}
	end
	local ok, list = pcall(build, objectiveData.Id, objective, objectiveData)
	return ok and type(list) == "table" and list or {}
end

-- A color for an objective, as Questie gives each of the player's own
local function NewColor()
	local QuestieLib = ns.ImportQuestieModule("QuestieLib")
	if QuestieLib and type(QuestieLib.ColorWheel) == "function" then
		local ok, color = pcall(QuestieLib.ColorWheel, QuestieLib)
		if ok and type(color) == "table" then
			return color
		end
	end
end

--[[
	Sharing members' progress by objective: required, the fewest collected, and who still needs it. except, a
	short name, is left out: the player, for their own quest.
]]
local function GatherProgress(questID, players, visibility, except)
	local progress, sharing = {}, false
	for name, objectives in pairs(players) do
		if
			type(name) == "string"
			and type(objectives) == "table"
			and ShortName(name) ~= except
			and IsSharing(name, questID, visibility)
		then
			sharing = true
			for index, remote in pairs(objectives) do
				if type(index) == "number" and type(remote) == "table" then
					local entry = progress[index] or { needed = {} }
					progress[index] = entry
					entry.required = tonumber(remote.required) or entry.required
					if not remote.finished then
						entry.needed[#entry.needed + 1] = ShortName(name)
						local has = tonumber(remote.fulfilled) or 0
						entry.collected = entry.collected and math.min(entry.collected, has) or has
					end
				end
			end
		end
	end
	return sharing and progress or nil
end

--[[
	A party quest shaped as Questie's log entry for the player's own; yields after each new objective, as
	Questie's spawn list builder is the slow part.
]]
local function PartyQuest(questID, players, QuestieDB, visibility, yield)
	local progress = GatherProgress(questID, players, visibility)
	if not progress then
		return nil
	end
	local quest = partyQuests[questID]
	if not quest then
		local ok, data = pcall(QuestieDB.GetQuest, questID)
		if not (ok and type(data) == "table") then
			return nil
		end
		quest = {
			Id = questID,
			name = data.name,
			level = data.level,
			Objectives = {},
			objectiveData = type(data.ObjectiveData) == "table" and data.ObjectiveData or {},
			party = true,
		}
		partyQuests[questID] = quest
	end
	for index, entry in pairs(progress) do
		local data = quest.objectiveData[index]
		if type(data) == "table" and data.Type then
			local objective = quest.Objectives[index]
			if not objective then
				local text = type(data.Text) == "string" and data.Text ~= "" and data.Text or nil
				objective = {
					Index = index,
					questId = questID,
					Type = data.Type,
					Id = data.Id,
					Icon = data.Icon,
					Description = text or TargetName(QuestieDB, data.Type, data.Id) or "",
					Color = NewColor(),
					party = true,
				}
				objective.spawnList = SpawnList(objective, data)
				quest.Objectives[index] = objective
				if yield then
					yield()
				end
			end
			objective.Needed = entry.required
			objective.Collected = entry.collected or entry.required
			objective.Completed = #entry.needed == 0
			table.sort(entry.needed)
			objective.members = entry.needed
		end
	end
	return quest
end

--[[
	For Forever-Quest-List-Party.lua, Share-Needs.lua, Zone-Share-Offer.lua and PartyCountOnQuest, whatever
	partyQuests: the game answers only for members in range, Questie's shares reach any distance.
]]
function routes.QuestieHasUnitOnQuest(unit, questID)
	local QuestieComms = ns.ImportQuestieModule("QuestieComms")
	local logs = QuestieComms and QuestieComms.remoteQuestLogs
	local members = type(logs) == "table" and logs[questID]
	local full = type(members) == "table" and routes.UnitFullName(unit)
	if not full then
		return false
	end
	local short = ShortName(full)
	for name in pairs(members) do
		if type(name) == "string" and (name == full or ShortName(name) == short) then
			return true
		end
	end
	return false
end

-- Questie's party quest logs, by quest ID, while the setting is on and the player is in a party
local function RemoteLogs()
	local QuestieComms = ns.ImportQuestieModule("QuestieComms")
	local logs = QuestieComms and QuestieComms.remoteQuestLogs
	if routes.Settings().partyQuests and IsInParty() and type(logs) == "table" then
		return logs
	end
end

-- The party's quests not in ownLog, by quest ID; yield spreads a party just joined over frames
function routes.PartyQuests(ownLog, yield)
	local found = {}
	local logs = RemoteLogs()
	local QuestieDB = ns.ImportQuestieModule("QuestieDB")
	if logs and QuestieDB and type(QuestieDB.GetQuest) == "function" then
		local visibility = ns.ImportQuestieModule("CommsVisibility")
		-- Listed first: Questie can add to its logs while a yield waits, which a pairs walk can't take
		local questIDs = {}
		for questID, players in pairs(logs) do
			if type(questID) == "number" and not ownLog[questID] and type(players) == "table" then
				questIDs[#questIDs + 1] = questID
			end
		end
		for _, questID in ipairs(questIDs) do
			local players = logs[questID]
			if type(players) == "table" then
				found[questID] = PartyQuest(questID, players, QuestieDB, visibility, yield)
			end
		end
	end
	for questID in pairs(partyQuests) do
		if not found[questID] then
			partyQuests[questID] = nil
		end
	end
	return found
end

-- PartyQuests' progress without Questie's database, so it's cheap enough for every change check
function routes.PartyProgress(ownLog)
	local found = {}
	local logs = RemoteLogs()
	if logs then
		local visibility = ns.ImportQuestieModule("CommsVisibility")
		for questID, players in pairs(logs) do
			if type(questID) == "number" and not ownLog[questID] and type(players) == "table" then
				found[questID] = GatherProgress(questID, players, visibility)
			end
		end
	end
	return found
end

--[[
	Objective indexes of the player's own quest someone in the party still needs, or nil. The route keeps a
	done objective while they do, so the player helps rather than runs off to turn in (Routes-Nodes.lua).
]]
function routes.PartyNeeds(questID)
	local logs = RemoteLogs()
	local players = logs and logs[questID]
	if type(players) ~= "table" then
		return nil
	end
	local self = routes.UnitFullName("player")
	local progress =
		GatherProgress(questID, players, ns.ImportQuestieModule("CommsVisibility"), self and ShortName(self))
	local needs
	for index, entry in pairs(progress or {}) do
		if #entry.needed > 0 then
			needs = needs or {}
			needs[index] = true
		end
	end
	return needs
end

-- Asked every second per helping task (Routes-Nodes.lua): cheap, at most four members' shares
function routes.IsHelpNeeded(task)
	local objective = task.objective
	local needs = objective and objective.Index and routes.PartyNeeds(task.questID)
	return needs ~= nil and needs[objective.Index] == true
end

-- The key Questie's party map icons are told apart by: the quest, and the objective's place in it
function routes.PartyObjectiveKey(questID, index)
	return "party:" .. tostring(questID) .. ":" .. tostring(index)
end

function routes.IsInParty()
	return IsInParty()
end

function routes.ShowsParty()
	return routes.Settings().partyQuests and IsInParty() or false
end

--[[
	Online party members { unit, name }, sorted by name; includeOffline adds the rest with offline set, and
	unknown too where the connection is kept secret in combat.
]]
function routes.PartyMembers(includeOffline)
	local members = {}
	if not IsInParty() then
		return members
	end
	for i = 1, 4 do
		local unit = "party" .. i
		local name = UnitExists(unit) and routes.UnitFullName(unit)
		if name and name ~= UNKNOWNOBJECT then
			local connected = UnitIsConnected(unit)
			local online = ns.IsReadable(connected) and connected == true
			if online or includeOffline then
				members[#members + 1] = {
					unit = unit,
					name = name,
					offline = not online or nil,
					unknown = not ns.IsReadable(connected) or nil,
				}
			end
		end
	end
	table.sort(members, function(a, b)
		return a.name < b.name
	end)
	return members
end

--[[
	Everyone else's short names, offline too, for telling who left. nil while any name is unknown (just after a
	roster change) or secret in combat, so nobody reads as gone.
]]
function routes.GroupNames()
	local names = {}
	local raid = IsInRaid()
	for i = 1, raid and 40 or 4 do
		local unit = (raid and "raid" or "party") .. i
		local isPlayer = UnitExists(unit) and UnitIsUnit(unit, "player")
		if not ns.IsReadable(isPlayer) then
			return nil
		end
		if UnitExists(unit) and not isPlayer then
			local name = routes.UnitFullName(unit)
			if not name or name == UNKNOWNOBJECT then
				return nil
			end
			names[ShortName(name)] = true
		end
	end
	return names
end

-- The members whose shared logs have a quest, as short names: whom ignoring one of its party objectives is for
function routes.PartyQuestHolders(questID)
	local holders = {}
	local logs = RemoteLogs()
	local players = logs and logs[questID]
	if type(players) == "table" then
		for name in pairs(players) do
			if type(name) == "string" then
				holders[#holders + 1] = ShortName(name)
			end
		end
	end
	return holders
end

-- Units of the members holding a quest, whose level, race and class decide its follow-ups (Routes-Chains.lua)
function routes.PartyQuestHolderUnits(questID)
	local units = {}
	local logs = RemoteLogs()
	local players = logs and logs[questID]
	if type(players) == "table" then
		for name in pairs(players) do
			local unit = type(name) == "string" and UnitFor(name)
			if unit then
				units[#units + 1] = unit
			end
		end
	end
	table.sort(units)
	return units
end

-- Whether anyone in the party has shared that they have a quest, with Party Objectives on
function routes.PartyHasQuest(questID)
	local logs = RemoteLogs()
	return logs ~= nil and type(logs[questID]) == "table" and next(logs[questID]) ~= nil
end

-- Zone-Info.lua's party count, as the quest list counts: whatever partyQuests, nobody who has left
function routes.PartyCountOnQuest(questID)
	local count = 0
	for i = 1, GetNumSubgroupMembers() do
		if routes.QuestieHasUnitOnQuest("party" .. i, questID) then
			count = count + 1
		end
	end
	return count
end

--[[
	Whether a member has shared anything over Questie, a quest or their class. One with Questie but no quests,
	or just joined before their first share, reads as without it.
]]
function routes.MemberHasQuestie(name)
	local QuestieComms = ns.ImportQuestieModule("QuestieComms")
	if not QuestieComms then
		return false
	end
	local short = ShortName(name)
	local function Holds(byName)
		if type(byName) ~= "table" then
			return false
		end
		if byName[name] ~= nil then
			return true
		end
		for key in pairs(byName) do
			if type(key) == "string" and ShortName(key) == short then
				return true
			end
		end
		return false
	end
	if Holds(QuestieComms.remotePlayerClasses) then
		return true
	end
	for _, players in pairs(type(QuestieComms.remoteQuestLogs) == "table" and QuestieComms.remoteQuestLogs or {}) do
		if Holds(players) then
			return true
		end
	end
	return false
end

-- Sharing members holding a quest, each { name, shortName, objectives } as Questie shares them, sorted
function routes.MemberProgress(questID)
	local members = {}
	local QuestieComms = ns.ImportQuestieModule("QuestieComms")
	local logs = IsInParty() and QuestieComms and QuestieComms.remoteQuestLogs
	local players = type(logs) == "table" and logs[questID]
	if type(players) ~= "table" then
		return members
	end
	local visibility = ns.ImportQuestieModule("CommsVisibility")
	local self = routes.UnitFullName("player")
	for name, objectives in pairs(players) do
		if type(name) == "string" and type(objectives) == "table" and IsSharing(name, questID, visibility) then
			local shortName = ShortName(name)
			if shortName ~= self then
				members[#members + 1] = { name = name, shortName = shortName, objectives = objectives }
			end
		end
	end
	table.sort(members, function(a, b)
		return a.shortName < b.shortName
	end)
	return members
end
