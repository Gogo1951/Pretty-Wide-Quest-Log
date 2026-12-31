local _, ns = ...

-- WoW Forever: the quest log calls behind Share Quests (Zone-Share.lua) and the dungeon quests, by quest ID.

local state = ns.questLog

--------------------------------------------------------------------------------
-- Finding Quests
--------------------------------------------------------------------------------

-- The quest selected in Blizzard's quest log, as its quest ID and title; nothing while none is selected
local function SelectedQuest()
	local questID = C_QuestLog.GetSelectedQuest()
	return questID, questID and C_QuestLog.GetTitleForQuestID(questID)
end

-- The quest a share goes out for: the log entry QuestLogPushQuest is given, or the selected quest when it's given none
function ns.SharedQuest(questLogIndex)
	if not questLogIndex then
		return SelectedQuest()
	end
	local entry = C_QuestLog.GetInfo(questLogIndex)
	if entry and not entry.isHeader and entry.questID then
		return entry.questID, C_QuestLog.GetTitleForQuestID(entry.questID)
	end
end

--[[
	The quests in a zone the game lets you share, as quest IDs, and how many quests the zone holds. The
	quest log lists a collapsed zone's quests too, so the zone stays as it is
]]
function ns.ShareableZoneQuests(zoneTitle)
	local questIDs, total, inZone = {}, 0, false
	for index = 1, C_QuestLog.GetNumQuestLogEntries() do
		local entry = C_QuestLog.GetInfo(index)
		if entry and entry.isHeader then
			inZone = entry.title == zoneTitle
		elseif entry and inZone and not entry.isHidden and not entry.isTask then
			total = total + 1
			if C_QuestLog.IsPushableQuest(entry.questID) then
				questIDs[#questIDs + 1] = entry.questID
			end
		end
	end
	return questIDs, total
end

--[[
	Every quest in the log, as { questID, title, zoneTitle, isComplete, isFailed, pushable }, pushable
	being whether the game lets you share it
]]
function ns.LogQuests()
	local quests, zoneTitle = {}, nil
	for index = 1, C_QuestLog.GetNumQuestLogEntries() do
		local entry = C_QuestLog.GetInfo(index)
		if entry and entry.isHeader then
			zoneTitle = entry.title
		elseif entry and not entry.isHidden and not entry.isTask then
			local questID = entry.questID
			quests[#quests + 1] = {
				questID = questID,
				title = entry.title,
				zoneTitle = zoneTitle,
				isComplete = C_QuestLog.IsComplete(questID) and true or false,
				isFailed = C_QuestLog.IsFailed(questID) and true or false,
				pushable = C_QuestLog.IsPushableQuest(questID) and true or false,
			}
		end
	end
	return quests
end

-- Of questIDs, those someone among units (every other group member when none are given) still needs (ns.PartyNeedsQuest), in the same order
function ns.QuestsPartyNeeds(questIDs, units)
	local needed = {}
	for _, questID in ipairs(questIDs) do
		if ns.PartyNeedsQuest(questID, nil, units) then
			needed[#needed + 1] = questID
		end
	end
	return needed
end

-- The quest log here finds every quest by ID whether its zone is open or not
function ns.WithEveryZoneOpen(work)
	return work()
end

--------------------------------------------------------------------------------
-- Acting on Quests
--------------------------------------------------------------------------------

--[[
	The share call acts on Blizzard's selected quest, so each quest is selected in turn and the quest selected
	in the list is selected again afterwards, even while the details show another of its chain
]]
local function RestoreSelection()
	if state.selectedQuestID then
		ns.SelectQuest(state.selectedQuestID)
	end
	ns.RequestUpdate()
end

--[[
	Shares each quest, ns.GetShareInterval() apart as it was when the run began; the game reports each
	result in chat. A quest is asked about again at its turn, and one everyone among units (every other
	group member when none are given) has by then is passed over without waiting, so a quest picked up
	from someone else meanwhile isn't offered again. ns.sharingQuests is set until the last one goes, so a
	second run can't start alongside; each share runs through securecall, so one that errors is reported
	and the run still reaches its end. Leaving the group ends the run, and so does isWanted, where given and
	asked before each share, once it says no
]]
local function ShareOne(questID, units)
	if
		questID
		and C_QuestLog.GetLogIndexForQuestID(questID)
		and C_QuestLog.IsPushableQuest(questID)
		and ns.PartyNeedsQuest(questID, nil, units)
	then
		ns.SelectQuest(questID)
		ns.TrackerTaintStep("QuestLogPushQuest", QuestLogPushQuest)
		RestoreSelection()
		return true
	end
	return false
end

function ns.ShareQuests(questIDs, units, isWanted)
	ns.sharingQuests = true
	local interval = ns.GetShareInterval()
	local function Share(position)
		if not IsInGroup() or (isWanted and not isWanted()) then
			ns.sharingQuests = nil
			return
		end
		-- In combat the rest of the run, this share included, waits for combat to end (ns.ShareAfterCombat)
		if InCombatLockdown() then
			ns.ShareAfterCombat(function()
				Share(position)
			end)
			return
		end
		-- An error inside returns nothing, which counts as shared, so the pace holds
		local shared = securecall(ShareOne, questIDs[position], units) ~= false
		if position >= #questIDs then
			ns.sharingQuests = nil
		elseif shared then
			C_Timer.After(interval, function()
				Share(position + 1)
			end)
		else
			Share(position + 1)
		end
	end
	Share(1)
end
