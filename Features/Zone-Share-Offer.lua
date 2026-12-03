local _, ns = ...

--[[
	Every client: when someone joins the party, a chat line and sound say how many of the player's zone quests
	they're missing; nothing is sent or shared. Each member is checked once per group, kept through a reload;
	never in a dungeon (the dungeon share has it) or a raid group
]]

--------------------------------------------------------------------------------
-- The Check
--------------------------------------------------------------------------------

-- nil when their quests can't be seen; quests they've done count as missing, as nothing says which those are
local function MissingQuests(unit, zoneQuests)
	local routes = ns.routes
	local name = routes and routes.UnitFullName(unit)
	local hasQuestie = name ~= nil and routes.MemberHasQuestie(name)
	local visible = UnitIsVisible(unit)
	local gameSees = ns.IsReadable(visible) and visible == true
	if not (hasQuestie or gameSees) then
		return nil
	end
	-- An index client can't find a quest under a collapsed zone
	return ns.WithEveryZoneOpen(function()
		local missing = {}
		for _, quest in ipairs(zoneQuests) do
			if quest.pushable then
				local answer = ns.IsUnitOnQuest(unit, quest.questID, ns.GetLogIndexForQuestID(quest.questID))
				local readable = ns.IsReadable(answer)
				local onQuest = readable and answer and true or false
				if not onQuest and hasQuestie then
					onQuest = routes.QuestieHasUnitOnQuest(unit, quest.questID)
				end
				-- A secret answer, without Questie to say, is never counted as missing
				if not onQuest and (hasQuestie or readable) then
					missing[#missing + 1] = quest.questID
				end
			end
		end
		return missing
	end)
end

-- Returns "done" or "wait", the Sharing Context reason, then the zone's name and missing quest IDs
local function CheckMember(unit, check)
	local zone = ns.CurrentZone()
	if not zone then
		-- In a dungeon the dungeon share has it; elsewhere the client won't say where the player is yet
		local _, instanceType = GetInstanceInfo()
		if instanceType == "party" or instanceType == "raid" then
			return "done", "you're in a dungeon"
		end
		return "wait", "your zone unknown"
	end
	local theirs = ns.routes.UnitZone(unit)
	if theirs == nil then
		return "wait", "their zone unknown"
	elseif theirs ~= zone.zoneMapID then
		return "done", string.format("in another zone (%s, you're in %s)", tostring(theirs), tostring(zone.zoneMapID))
	end
	check.zoneQuests = check.zoneQuests or ns.ZoneQuests(zone)
	local missing = MissingQuests(unit, check.zoneQuests)
	if missing == nil then
		return "wait", "their quests can't be seen (not in sight, no Questie log)"
	elseif #missing == 0 then
		return "done", "has every quest you could share in " .. zone.name
	end
	return "done", string.format("missing %d of your quests in %s", #missing, zone.name), zone.name, missing
end

--------------------------------------------------------------------------------
-- The Notice
--------------------------------------------------------------------------------

local function PlaySoundEnabled()
	return ns.db.profile.zoneShareOfferSound
end

-- On the Master channel so it's heard with sound effects off; Options previews it too
function ns.PlayZoneShareAlert()
	PlaySoundFile(ns.ZONE_SHARE_ALERT_SOUND, "Master")
end

-- Everyone one Scan noted; tells once, after its last member settles, each missing quest counted once
local function NewBatch()
	return { pending = 0, zones = {}, order = {} }
end

local function AddMissing(batch, zoneName, questIDs)
	local zone = batch.zones[zoneName]
	if not zone then
		zone = { quests = {}, count = 0 }
		batch.zones[zoneName] = zone
		batch.order[#batch.order + 1] = zoneName
	end
	for _, questID in ipairs(questIDs) do
		if not zone.quests[questID] then
			zone.quests[questID] = true
			zone.count = zone.count + 1
		end
	end
end

local function Tell(batch)
	if #batch.order == 0 then
		return
	end
	for _, zoneName in ipairs(batch.order) do
		ns:PrintMessage(ns.BuildZoneShareNotice(batch.zones[zoneName].count, zoneName)) -- Announcements.lua
	end
	if PlaySoundEnabled() then
		ns.PlayZoneShareAlert()
	end
end

--------------------------------------------------------------------------------
-- The Party
--------------------------------------------------------------------------------

local function IsEnabled()
	local profile = ns.db.profile
	return profile.enableQualityOfLife and profile.zoneShareOffer
end

-- By GUID; never a raid group's
local function PartyUnits()
	local units = {}
	if IsInRaid() then
		return units
	end
	for index = 1, GetNumSubgroupMembers() do
		local unit = "party" .. index
		local guid = UnitGUID(unit)
		if ns.IsReadable(guid) and guid then
			units[guid] = unit
		end
	end
	return units
end

-- By GUID: when the check is due, or true once done; also kept in ns.db.char.zoneShareOffered so a reload checks no one twice
local members = {}
local batchOf = {}
-- For the Sharing Context report
local outcomes = {}
local ticker
-- Nothing noted before the first loading screen, nor after a login or reload in a group until Questie was asked for the party's logs
local ready = false

local function Saved()
	return ns.db and ns.db.char.zoneShareOffered
end

-- Kept with the reason, so the Sharing Context report can say why after a reload
local function MarkDone(guid, reason)
	members[guid] = true
	local saved = Saved()
	if saved then
		saved[guid] = reason or true
	end
end

local function Settle(guid, zoneName, questIDs)
	local batch = batchOf[guid]
	if not batch then
		return
	end
	batchOf[guid] = nil
	if zoneName then
		AddMissing(batch, zoneName, questIDs)
	end
	batch.pending = batch.pending - 1
	if batch.pending == 0 then
		Tell(batch)
	end
end

local function Stop()
	if ticker then
		ticker:Cancel()
		ticker = nil
	end
end

local function Check()
	if not (IsEnabled() and IsInGroup() and not IsInRaid()) then
		Stop()
		return
	end
	local units, now, waiting, check = PartyUnits(), GetTime(), false, {}
	for guid, due in pairs(members) do
		if type(due) == "number" then
			local unit = units[guid]
			if not unit then
				members[guid] = nil
				Settle(guid)
			elseif now >= due then
				local connected = UnitIsConnected(unit)
				local result, reason, zoneName, questIDs
				if ns.IsReadable(connected) and not connected then
					result, reason = "done", "offline"
				else
					result, reason, zoneName, questIDs = CheckMember(unit, check)
				end
				if result == "done" then
					MarkDone(guid, reason)
					Settle(guid, zoneName, questIDs)
				elseif now - due >= ns.ZONE_OFFER_MAX_WAIT then
					reason = "gave up: " .. reason
					MarkDone(guid, reason)
					Settle(guid)
				else
					waiting = true
				end
				outcomes[guid] = { unit = unit, reason = reason, time = now }
			else
				waiting = true
			end
		end
	end
	if not waiting then
		Stop()
	end
end

local function Scan()
	if not ready or not IsInGroup() or IsInRaid() then
		return
	end
	local enabled, saved = IsEnabled(), Saved() or {}
	local due, batch = GetTime() + ns.ZONE_OFFER_DELAY, nil
	for guid in pairs(PartyUnits()) do
		if members[guid] == nil then
			-- With the setting off, those already here are never checked once it's turned on
			if saved[guid] then
				members[guid] = true
			elseif not enabled then
				MarkDone(guid, "the setting was off when they joined")
			else
				members[guid] = due
				batch = batch or NewBatch()
				batch.pending = batch.pending + 1
				batchOf[guid] = batch
			end
		end
	end
	for _, value in pairs(members) do
		if type(value) == "number" then
			if not ticker then
				ticker = C_Timer.NewTicker(ns.DUNGEON_CHECK_INTERVAL, Check)
			end
			return
		end
	end
end

-- Questie asks for party logs only on joining a group, so after a login or reload in one it's asked here once started
local function RequestPartyLogsThenScan()
	if type(Questie) ~= "table" then
		ready = true
		Scan()
		return
	end
	local since, waiter = GetTime(), nil
	waiter = C_Timer.NewTicker(1, function()
		local started = type(Questie) == "table" and Questie.started
		if not started and GetTime() - since < ns.ZONE_OFFER_QUESTIE_WAIT then
			return
		end
		waiter:Cancel()
		if started and IsInGroup() and type(Questie.SendMessage) == "function" then
			pcall(Questie.SendMessage, Questie, "QC_ID_REQUEST_FULL_QUESTLIST")
		end
		ready = true
		Scan()
	end)
end

-- The owner of this file's handlers for events other files handle too (Core.lua)
ns.zoneShareOffer = {}

function ns.zoneShareOffer:OnPlayerEnteringWorld(isInitialLogin, isReloadingUi)
	if not (isInitialLogin or isReloadingUi) then
		Scan()
		return
	end
	-- A login is joining the group afresh; a reload keeps who's been checked
	if isInitialLogin or not IsInGroup() then
		wipe(ns.db.char.zoneShareOffered)
	end
	if IsEnabled() and IsInGroup() and not IsInRaid() then
		RequestPartyLogsThenScan()
		return
	end
	ready = true
	Scan()
end

-- Joining a group is arriving; Questie asks for the new party's logs itself
function ns.zoneShareOffer:OnGroupJoined()
	ready = true
	Scan()
end

function ns.zoneShareOffer:OnGroupRosterUpdate()
	Scan()
end

function ns.zoneShareOffer:OnGroupLeft()
	members, batchOf, outcomes = {}, {}, {}
	if Saved() then
		wipe(Saved())
	end
	Stop()
end

--------------------------------------------------------------------------------
-- Sharing Context
--------------------------------------------------------------------------------

-- For the Sharing Context report
function ns.ZoneShareOfferStatus()
	local lines, now = {}, GetTime()
	for guid, unit in pairs(PartyUnits()) do
		local state = members[guid]
		local status = state == true and "done"
			or type(state) == "number" and (state > now and string.format("due in %ds", math.ceil(state - now)) or "trying")
			or "not seen yet"
		local outcome, saved = outcomes[guid], Saved() and Saved()[guid]
		local detail = outcome
				and string.format(" (last try %ds ago: %s)", math.floor(now - outcome.time), outcome.reason)
			or type(saved) == "string" and string.format(" (before the reload: %s)", saved)
			or ""
		lines[#lines + 1] = string.format("%s: %s%s", unit, status, detail)
	end
	table.sort(lines)
	return lines, ready, ticker ~= nil
end
