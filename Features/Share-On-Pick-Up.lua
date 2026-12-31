local _, ns = ...

--[[
	Every client: Share Quests You Pick Up. Never during another run of shares (ns.sharingQuests), and never
	once someone in the party has the quest, so a quest shared to you isn't passed back. Quests taken close
	together go out ns.GetShareInterval() seconds apart, and one taken in combat once combat ends
]]

-- Seconds after the quest is taken: the quest log has it and the party's Questie has heard of it by then
local SHARE_DELAY = 1

-- The party members who don't have the quest, and their names as the chat line prints them
local function MembersWhoNeed(questID)
	local units, names = {}, {}
	for index = 1, GetNumSubgroupMembers() do
		local unit = "party" .. index
		if ns.PartyNeedsQuest(questID, ns.GetLogIndexForQuestID(questID), { unit }) then
			local name = UnitName(unit)
			if ns.IsReadable(name) and name then
				local _, classFile = UnitClass(unit)
				units[#units + 1] = unit
				names[#names + 1] = ns.PrintedName(name, ns.IsReadable(classFile) and classFile or nil)
			end
		end
	end
	return units, names
end

local function SomeoneHas(questID)
	for index = 1, GetNumSubgroupMembers() do
		local unit = "party" .. index
		local connected = UnitIsConnected(unit)
		if
			ns.IsReadable(connected)
			and connected
			and not ns.PartyNeedsQuest(questID, ns.GetLogIndexForQuestID(questID), { unit })
		then
			return true
		end
	end
	return false
end

-- Share Quests You Pick Up, off with the Group Questing switch (enableQualityOfLife) in front of it
local function IsOn()
	local profile = ns.db.profile
	return profile.enableQualityOfLife and profile.shareOnPickUp
end

local function ShareTaken(questID)
	if not IsOn() then
		return -- Turned off while the quest waited
	end
	if not IsInGroup() or IsInRaid() or ns.sharingQuests then
		return
	end
	-- A quest under a collapsed zone is missing from the log on the index clients, so every zone is opened first
	local needing = ns.WithEveryZoneOpen(function()
		if not (ns.GetLogIndexForQuestID(questID) and ns.IsPushableQuest(questID)) or SomeoneHas(questID) then
			return nil
		end
		local units, names = MembersWhoNeed(questID)
		return { units = units, names = names }
	end)
	if not needing or #needing.units == 0 then
		return
	end
	local units, names = needing.units, needing.names
	ns.ShareQuests({ questID }, units)
	local title = ns.GetQuestTitleByID(questID) or tostring(questID)
	ns:PrintMessage(ns.BuildPickUpSharePrint(questID, title, names)) -- Announcements.lua
end

--[[
	Every quest taken, until its turn to be shared: once combat ends (ns.ShareAfterCombat), any other run is
	over and the last share is ns.GetShareInterval() seconds old. Each is asked about again at its turn, and
	one that needs no share holds nothing up
]]
local waiting = {}

local function ShareWaiting()
	if InCombatLockdown() then
		ns.ShareAfterCombat(ShareWaiting)
		return
	end
	if ns.sharingQuests then
		C_Timer.After(ns.GetShareInterval(), ShareWaiting)
		return
	end
	if #waiting == 0 then
		return
	end
	local seconds = ns.SecondsUntilNextShare()
	if seconds > 0 then
		C_Timer.After(seconds, ShareWaiting)
		return
	end
	securecall(ShareTaken, table.remove(waiting, 1)) -- An error in one still leaves the rest their turn
	if #waiting > 0 then
		ShareWaiting()
	end
end

-- Only an empty queue starts ShareWaiting, so there's never a second one running
local function Wait(questID)
	for _, waitingID in ipairs(waiting) do
		if waitingID == questID then
			return
		end
	end
	waiting[#waiting + 1] = questID
	if #waiting == 1 then
		ShareWaiting()
	end
end

-- How many quests taken are waiting to be shared, in combat or not (Manifests.lua)
function ns.PickUpsWaitingForCombat()
	return #waiting
end

ns.shareOnPickUp = {}

-- Core's EVENTS (owner "shareOnPickUp"). QUEST_ACCEPTED has the quest ID last: after the quest log index on clients that send one
function ns.shareOnPickUp:OnQuestAccepted(...)
	local questID = select(select("#", ...), ...)
	if type(questID) ~= "number" or questID <= 0 or not IsOn() then
		return
	end
	C_Timer.After(SHARE_DELAY, function()
		Wait(questID)
	end)
end
