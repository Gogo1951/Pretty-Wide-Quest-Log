local _, ns = ...

-- Classic Era, TBC and Mists: the quest log calls behind Share Quests (Zone-Share.lua) and the dungeon quests

--------------------------------------------------------------------------------
-- Finding Quests
--------------------------------------------------------------------------------

local function SelectedQuest()
	local title, _, _, isHeader, _, _, _, questID = GetQuestLogTitle(GetQuestLogSelection())
	if title and not isHeader then
		return questID, title
	end
end

-- The quest a share goes out for: the log entry QuestLogPushQuest is given, or the selected quest when it's given none
function ns.SharedQuest(questLogIndex)
	if not questLogIndex then
		return SelectedQuest()
	end
	local title, _, _, isHeader, _, _, _, questID = GetQuestLogTitle(questLogIndex)
	if title and not isHeader then
		return questID, title
	end
end

local function FindZoneHeader(zoneTitle)
	for index = 1, GetNumQuestLogEntries() do
		local title, _, _, isHeader, isCollapsed = GetQuestLogTitle(index)
		if isHeader and title == zoneTitle then
			return index, isCollapsed
		end
	end
end

--[[
	Only the selected quest can be asked about, and a collapsed zone lists nothing: open it, select each,
	close it, then restore the selection by index, as WithQuestSelected in Quest-Log-API.lua does
]]
function ns.ShareableZoneQuests(zoneTitle)
	local headerIndex, collapsed = FindZoneHeader(zoneTitle)
	if not headerIndex then
		return {}, 0
	end
	local selected = GetQuestLogSelection()
	if collapsed then
		ExpandQuestHeader(headerIndex)
	end

	local questIDs, total = {}, 0
	for index = headerIndex + 1, GetNumQuestLogEntries() do
		local _, _, _, isHeader, _, _, _, questID = GetQuestLogTitle(index)
		if isHeader then
			break
		end
		total = total + 1
		SelectQuestLogEntry(index)
		if questID and GetQuestLogPushable() then
			questIDs[#questIDs + 1] = questID
		end
	end

	if collapsed then
		CollapseQuestHeader(headerIndex)
	end
	SelectQuestLogEntry(selected)
	return questIDs, total
end

-- Re-collapses bottom-up so the indexes above hold, then restores the selection by index
local function WithEveryZoneOpen(work)
	local selected = GetQuestLogSelection()
	local closed = {}
	for index = 1, GetNumQuestLogEntries() do
		local title, _, _, isHeader, isCollapsed = GetQuestLogTitle(index)
		if isHeader and isCollapsed then
			closed[title or ""] = true
		end
	end
	if next(closed) then
		ExpandQuestHeader(0)
	end

	local result = work()

	if next(closed) then
		for index = GetNumQuestLogEntries(), 1, -1 do
			local title, _, _, isHeader = GetQuestLogTitle(index)
			if isHeader and closed[title or ""] then
				CollapseQuestHeader(index)
			end
		end
	end
	SelectQuestLogEntry(selected)
	return result
end

-- Each { questID, title, zoneTitle, isComplete, isFailed, pushable }
function ns.LogQuests()
	return WithEveryZoneOpen(function()
		local quests, zoneTitle = {}, nil
		for index = 1, GetNumQuestLogEntries() do
			local title, _, _, isHeader, _, isComplete, _, questID = GetQuestLogTitle(index)
			if isHeader then
				zoneTitle = title
			elseif questID then
				SelectQuestLogEntry(index)
				quests[#quests + 1] = {
					questID = questID,
					title = title,
					zoneTitle = zoneTitle,
					isComplete = (isComplete or 0) > 0,
					isFailed = (isComplete or 0) < 0,
					pushable = GetQuestLogPushable() and true or false,
				}
			end
		end
		return quests
	end)
end

-- Every zone opened: units are looked up by quest log index here
function ns.QuestsPartyNeeds(questIDs, units)
	return WithEveryZoneOpen(function()
		local needed = {}
		for _, questID in ipairs(questIDs) do
			if ns.PartyNeedsQuest(questID, ns.GetLogIndexForQuestID(questID), units) then
				needed[#needed + 1] = questID
			end
		end
		return needed
	end)
end

-- Runs work with every zone open, for a caller that finds quests by log index (Zone-Share-Offer.lua)
ns.WithEveryZoneOpen = WithEveryZoneOpen

--------------------------------------------------------------------------------
-- Acting on Quests
--------------------------------------------------------------------------------

-- Rechecked at its turn, so one picked up from someone meanwhile isn't offered again
local function ShareOne(questID, units)
	local shared = WithEveryZoneOpen(function()
		local index = questID and ns.GetLogIndexForQuestID(questID)
		if index then
			SelectQuestLogEntry(index)
			if GetQuestLogPushable() and ns.PartyNeedsQuest(questID, index, units) then
				QuestLogPushQuest()
				return true
			end
		end
		return false
	end)
	if QuestLogFrame:IsShown() then
		QuestLog_Update()
	end
	return shared
end

function ns.ShareQuests(questIDs, units)
	ns.sharingQuests = true
	local interval = ns.GetShareInterval()
	local function Share(position)
		if not IsInGroup() then
			ns.sharingQuests = nil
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
