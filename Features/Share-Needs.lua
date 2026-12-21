local _, ns = ...

--[[
	Every client: who in the group needs a quest shared, for Share Quests, the dungeon share and Share
	Quests You Pick Up to leave out those who have it, and on the quest ID clients, sharing one quest
]]

--------------------------------------------------------------------------------
-- Who Needs a Share
--------------------------------------------------------------------------------

local function GroupUnits()
	local units = {}
	if IsInRaid() then
		for index = 1, GetNumGroupMembers() do
			local unit = "raid" .. index
			-- WoW Forever can keep it secret in combat; then the unit counts as another member
			local isPlayer = UnitIsUnit(unit, "player")
			if not (ns.IsReadable(isPlayer) and isPlayer) then
				units[#units + 1] = unit
			end
		end
	else
		for index = 1, GetNumSubgroupMembers() do
			units[#units + 1] = "party" .. index
		end
	end
	return units
end

--[[
	Whether a member is known to have a quest already: the game says so (only for members in range), or
	their Questie has shared that they do (Routes-Party.lua), from any distance
]]
local function IsKnownOnQuest(unit, questID, questLogIndex)
	local onQuest = ns.IsUnitOnQuest(unit, questID, questLogIndex)
	if ns.IsReadable(onQuest) and onQuest then
		return true
	end
	return ns.routes ~= nil and ns.routes.QuestieHasUnitOnQuest(unit, questID)
end

--[[
	Whether sharing a quest would reach anyone who doesn't have it yet: some online member among units
	(every other group member when none are given) isn't known to have it. A member the game can't answer
	for, out of range or kept secret, without Questie saying, counts as needing it, so a share is only left
	out when everyone it could reach already has the quest. A caller that knows the quest's log index
	passes it, for clients that look a unit's quests up by index (ns.IsUnitOnQuest)
]]
function ns.PartyNeedsQuest(questID, questLogIndex, units)
	for _, unit in ipairs(units or GroupUnits()) do
		local connected = UnitExists(unit) and UnitIsConnected(unit)
		local offline = ns.IsReadable(connected) and not connected
		if not offline and not IsKnownOnQuest(unit, questID, questLogIndex) then
			return true
		end
	end
	return false
end

--------------------------------------------------------------------------------
-- Sharing One Quest
--------------------------------------------------------------------------------

-- The quest ID clients share through Blizzard's own share call, in combat too; the rest use Quest-Log-API.lua's
if C_QuestLog.GetInfo then
	function ns.ShareQuest(questID)
		ns.TrackerTaintStep("QuestMapQuestOptions_ShareQuest", QuestMapQuestOptions_ShareQuest, questID)
	end
end

--------------------------------------------------------------------------------
-- Sharing After Combat
--------------------------------------------------------------------------------

--[[
	The game blocks a share no click asked for in combat, so automatic and bulk shares hand their next step
	here and it runs once combat ends, in the order handed over. A Share Quest button's single share goes
	out at once (ns.ShareQuest)
]]
local afterCombat = {}

function ns.ShareAfterCombat(work)
	afterCombat[#afterCombat + 1] = work
end

-- How many share steps are waiting for combat to end (Manifests.lua)
function ns.SharesWaitingForCombat()
	return #afterCombat
end

-- Core's EVENTS (owner "shareCombatWait")
ns.shareCombatWait = {}

function ns.shareCombatWait:OnPlayerRegenEnabled()
	local waiting = afterCombat
	afterCombat = {}
	for _, work in ipairs(waiting) do
		securecall(work)
	end
end
