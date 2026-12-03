local _, ns = ...

--[[
	Every client: Share Quests You Pick Up. Never during another run of shares (ns.sharingQuests), and never
	once someone in the party has the quest, so a quest shared to you isn't passed back
]]

local L = ns.L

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

local function ShareTaken(questID)
	local profile = ns.db.profile
	if not (profile.enableQualityOfLife and profile.shareOnPickUp) then
		return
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
	local link = ns.routes.QuestLink(questID, "[" .. title .. "]")
	ns:PrintMessage(L["SHARE_ON_PICK_UP_PRINT"]:format(link, table.concat(names, L["LIST_SEPARATOR"])))
end

ns.shareOnPickUp = {}

-- Core's EVENTS (owner "shareOnPickUp"). QUEST_ACCEPTED has the quest ID last: after the quest log index on clients that send one
function ns.shareOnPickUp:OnQuestAccepted(...)
	local questID = select(select("#", ...), ...)
	if type(questID) ~= "number" or questID <= 0 then
		return
	end
	C_Timer.After(SHARE_DELAY, function()
		ShareTaken(questID)
	end)
end
