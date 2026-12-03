local _, ns = ...
local L = ns.L

--[[
	Every client, party only: announces once per dungeon per group, shares once per member per dungeon. Both wait
	for every online member in range or ns.DUNGEON_SHARE_MAX_WAIT (WoW Forever hides range, so at once there).
	Leaving the group starts over. Which dungeon and quests: Dungeon-Quest-Lookup.lua.
]]

--------------------------------------------------------------------------------
-- Announcement
--------------------------------------------------------------------------------

local function QuestsToDo(quests)
	local toDo = {}
	for _, quest in ipairs(quests) do
		if not (quest.isComplete or quest.isFailed) then
			toDo[#toDo + 1] = quest
		end
	end
	return toDo
end

-- Each message is ns:Announce's format key and arguments, split only between quests so no link breaks
local function DungeonAnnouncementArguments(dungeonQuests)
	local quests = QuestsToDo(dungeonQuests)
	local count = #quests
	local function Arguments(isFirst, parts)
		local list = table.concat(parts, L["LIST_SEPARATOR"])
		if not isFirst then
			return { "DUNGEON_QUESTS_ANNOUNCE_CONTINUED", list }
		elseif count == 1 then
			return { "DUNGEON_QUESTS_ANNOUNCE_ONE", list }
		end
		return { "DUNGEON_QUESTS_ANNOUNCE", count, list }
	end
	local function Build(isFirst, parts)
		return ns:BuildAnnounceMessage(unpack(Arguments(isFirst, parts)))
	end

	local messages, parts = {}, {}
	for _, quest in ipairs(quests) do
		local reference = ns.FittingQuestReference(function(candidate)
			return Build(#messages == 0 and #parts == 0, { candidate })
		end, quest.questID, quest.title)
		parts[#parts + 1] = reference
		if #parts > 1 and #Build(#messages == 0, parts) > ns.CHAT_MESSAGE_MAX_LENGTH then
			parts[#parts] = nil
			messages[#messages + 1] = Arguments(#messages == 0, parts)
			parts = { reference }
		end
	end
	if #parts > 0 then
		messages[#messages + 1] = Arguments(#messages == 0, parts)
	end
	return messages
end

-- The announcement as the messages it sends, for the Options example and the diagnostics reports
function ns.BuildDungeonAnnouncement(dungeonQuests)
	local messages = {}
	for _, arguments in ipairs(DungeonAnnouncementArguments(dungeonQuests)) do
		messages[#messages + 1] = ns:BuildAnnounceMessage(unpack(arguments))
	end
	return messages
end

-- False only during chat lockdown (WoW Forever), so the next check tries again
local function Announce(quests)
	if C_ChatInfo.InChatMessagingLockdown() then
		return false
	end
	local channel = ns:GetGroupChatChannel()
	if channel then
		for _, arguments in ipairs(DungeonAnnouncementArguments(quests)) do
			ns:Announce(channel, nil, unpack(arguments))
		end
	end
	return true
end

--------------------------------------------------------------------------------
-- Sharing
--------------------------------------------------------------------------------

-- Shares the pushable quests units still need (ns.PartyNeedsQuest), as Share Quests does; the caller waits out a run
local function Share(quests, dungeon, units)
	local pushable = {}
	for _, quest in ipairs(quests) do
		if quest.pushable then
			pushable[#pushable + 1] = quest.questID
		end
	end
	local questIDs = #pushable > 0 and ns.QuestsPartyNeeds(pushable, units) or pushable
	if #questIDs == 0 then
		return
	end
	ns:PrintMessage(ns.BuildSharePrint(#questIDs, dungeon.name))
	ns.ShareQuests(questIDs, units)
end

--------------------------------------------------------------------------------
-- The Party
--------------------------------------------------------------------------------

-- Whether a party member is within range of a share; always on WoW Forever, which hides party range from add-ons
local function IsInRange(unit)
	if ns.FLAVOR == "Camelot" then
		return true
	end
	local inRange, checked = UnitInRange(unit)
	return inRange and checked ~= false and true or false
end

--[[
	Online members by GUID. A slot not filled in yet (around a loading screen) is left out, so it never reads as
	someone leaving and coming back.
]]
local function PartyMembers()
	local members = {}
	for index = 1, GetNumSubgroupMembers() do
		local unit = "party" .. index
		local guid, connected = UnitGUID(unit), UnitIsConnected(unit)
		if ns.IsReadable(guid, connected) and guid and connected then
			members[guid] = { unit = unit, inRange = IsInRange(unit) }
		end
	end
	return members
end

--------------------------------------------------------------------------------
-- What This Group Has Had
--------------------------------------------------------------------------------

-- By dungeon key: whether it was announced, and the party members (by GUID) its quests were shared with
local dungeons = {}

local function DungeonState(key)
	local state = dungeons[key]
	if not state then
		state = { sharedWith = {} }
		dungeons[key] = state
	end
	return state
end

--------------------------------------------------------------------------------
-- In a Dungeon
--------------------------------------------------------------------------------

local function IsEnabled()
	local profile = ns.db.profile
	return profile.enableQualityOfLife and (profile.dungeonAnnounce or profile.dungeonShare)
end

local function PartyDungeon()
	if not (IsEnabled() and IsInGroup() and not IsInRaid()) then
		return nil
	end
	return ns.CurrentDungeon()
end

local ticker
-- The dungeon being waited in for the party to gather, and since when
local waitKey, waitStart
--[[
	After a login or reload inside, a group already in at that loading screen counts as served, as seen over
	ns.DUNGEON_LOGIN_GRACE from the first member (the roster fills in late). One formed after is arriving.
]]
local adoptPending, adoptUntil, groupedAtLogin

local function StopWatching()
	if ticker then
		ticker:Cancel()
		ticker = nil
	end
	waitKey, waitStart = nil, nil
end

--[[
	Those already shared with are never waited on, so anyone out of range is shared with on coming in range.
	Stops once nothing is left; Watch restarts it on a loading screen or group change.
]]
local function Check()
	local dungeon = PartyDungeon()
	if not dungeon then
		StopWatching()
		return
	end
	local state = DungeonState(dungeon.key)
	local members = PartyMembers()

	-- A group formed after the login or reload is arriving
	if adoptPending and not groupedAtLogin then
		adoptPending, adoptUntil = false, nil
	end
	if adoptPending then
		if next(members) then
			adoptUntil = adoptUntil or GetTime() + ns.DUNGEON_LOGIN_GRACE
		end
		if not adoptUntil or GetTime() < adoptUntil then
			state.announced = true
			for guid in pairs(members) do
				state.sharedWith[guid] = true
			end
			return
		end
		adoptPending, adoptUntil = false, nil
	end

	local profile = ns.db.profile
	local announce = profile.dungeonAnnounce and not state.announced
	local everyoneInRange, waitingFor, newInRange = true, false, {}
	for guid, member in pairs(members) do
		local needsShare = profile.dungeonShare and not state.sharedWith[guid]
		if announce or needsShare then
			everyoneInRange = everyoneInRange and member.inRange
		end
		if needsShare then
			waitingFor = true
			if member.inRange then
				newInRange[#newInRange + 1] = guid
			end
		end
	end
	if not (announce or waitingFor) then
		StopWatching()
		return
	end
	if waitKey ~= dungeon.key or not waitStart then
		waitKey, waitStart = dungeon.key, GetTime()
	end
	if not everyoneInRange and GetTime() - waitStart < ns.DUNGEON_SHARE_MAX_WAIT then
		return
	end
	local share = #newInRange > 0
	if not (announce or share) then
		-- Only those out of range still need the shares: a fresh wait for them
		waitKey, waitStart = nil, nil
		return
	elseif share and not announce and ns.sharingQuests then
		return
	end

	local quests = ns.DungeonQuests(dungeon)
	if announce then
		state.announced = Announce(quests)
	end
	if share then
		if ns.sharingQuests then
			return
		end
		local units = {}
		for _, guid in ipairs(newInRange) do
			state.sharedWith[guid] = true
			units[#units + 1] = members[guid].unit
		end
		Share(quests, dungeon, units)
	end
	waitKey, waitStart = nil, nil
end

local function Watch()
	if not ticker and PartyDungeon() then
		ticker = C_Timer.NewTicker(ns.DUNGEON_CHECK_INTERVAL, Check)
	end
end

function ns:OnPlayerEnteringWorld(isInitialLogin, isReloadingUi)
	adoptPending, adoptUntil = isInitialLogin or isReloadingUi, nil
	groupedAtLogin = IsInGroup()
	Watch()
end

-- A group formed inside the dungeon, which counts as arriving even after a login or reload there
function ns:OnGroupJoined()
	Watch()
end

-- The owner of this file's second handler for an event another file handles too (Core.lua)
ns.dungeonQuests = {}

-- A setting or profile change inside a dungeon starts the checks at once, not at the next loading screen
ns.dungeonQuests.Watch = Watch

-- Someone joined, or a raid group became a party; whether anyone new needs the shares is Check's
function ns.dungeonQuests:OnGroupRosterUpdate()
	Watch()
end

function ns:OnGroupLeft()
	dungeons = {}
	StopWatching()
end

--------------------------------------------------------------------------------
-- Sharing Context
--------------------------------------------------------------------------------

-- For the Sharing Context report
function ns.DungeonShareStatus(dungeon)
	local state = dungeons[dungeon.key] or { sharedWith = {} }
	local members = {}
	for guid, member in pairs(PartyMembers()) do
		member.shared = state.sharedWith[guid] == true
		members[#members + 1] = member
	end
	table.sort(members, function(a, b)
		return a.unit < b.unit
	end)
	return {
		announced = state.announced == true,
		members = members,
		waited = waitKey == dungeon.key and waitStart and GetTime() - waitStart or nil,
		watching = ticker ~= nil,
	}
end
