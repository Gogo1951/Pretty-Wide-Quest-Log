local _, ns = ...

--[[
	Every client: Share Quests You Pick Up. Never during another run of shares (ns.sharingQuests), and never
	once someone in the party has the quest, so a quest shared to you isn't passed back. A quest taken in
	combat is shared once combat ends
]]

-- Seconds after the quest is taken: the quest log has it and the party's Questie has heard of it by then
local SHARE_DELAY = 1

local function MembersWhoNeed(questID)
	local units, names = {}, {}
	for index = 1, GetNumSubgroupMembers() do
		local unit = "party" .. index
		if ns.PartyNeedsQuest(questID, ns.GetLogIndexForQuestID(questID), { unit }) then
			local name = UnitName(unit)
			if ns.IsReadable(name) and name then
				units[#units + 1] = unit
				names[#names + 1] = name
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
	Quests taken in combat, shared once combat ends (ns.ShareAfterCombat), one every ns.GetShareInterval()
	seconds and each asked about again at its turn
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
	local questID = table.remove(waiting, 1)
	if not questID then
		return
	end
	ShareTaken(questID)
	if #waiting > 0 then
		C_Timer.After(ns.GetShareInterval(), ShareWaiting)
	end
end

local function Wait(questID)
	for _, waitingID in ipairs(waiting) do
		if waitingID == questID then
			return
		end
	end
	waiting[#waiting + 1] = questID
	if #waiting == 1 then
		ns.ShareAfterCombat(ShareWaiting)
	end
end

-- How many quests taken in combat are waiting to be shared (Manifests.lua)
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
		if InCombatLockdown() or #waiting > 0 then
			Wait(questID)
		else
			ShareTaken(questID)
		end
	end)
end
