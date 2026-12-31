local _, ns = ...

--[[
	Every client: the window's quest list as entries, the zones and quests that show in the
	order the saved sort settings ask for (no control in Options). Forever-Quest-List.lua draws them
]]

--------------------------------------------------------------------------------
-- Sorting
--------------------------------------------------------------------------------

-- Zone ranks frozen while the window stays open (ns.SortZones)
local zoneOrder

--[[
	Whether a quest entry is complete or failed: the entry's own field where it carries one, as Classic Era,
	TBC and Mists' do, else asked by quest ID, which there would walk the whole log for every quest
]]
local function EntryIsComplete(entry)
	if entry.isComplete ~= nil then
		return entry.isComplete
	end
	return ns.IsQuestComplete(entry.questID)
end

local function EntryIsFailed(entry)
	if entry.isFailed ~= nil then
		return entry.isFailed
	end
	return ns.IsQuestFailed(entry.questID)
end

--------------------------------------------------------------------------------
-- Searching
--------------------------------------------------------------------------------

-- Folded (ns.FoldSearchText); set by Forever-Quest-List.lua
ns.questListSearch = ""

-- ns.LowerASCII folds only A to Z, so the two-byte UTF-8 Latin (À to Þ, not ×) and Cyrillic (А to Я, Ё) capitals fold here
local function FoldCyrillicLow(second)
	return "\208" .. string.char(second:byte() + 32)
end

local function FoldCyrillicHigh(second)
	return "\209" .. string.char(second:byte() - 32)
end

local function FoldLatin(second)
	if second == "\151" then
		return "\195\151"
	end
	return "\195" .. string.char(second:byte() + 32)
end

function ns.FoldSearchText(text)
	text = ns.LowerASCII(text)
	text = text:gsub("\195([\128-\158])", FoldLatin)
	text = text:gsub("\208\129", "\209\145")
	text = text:gsub("\208([\144-\159])", FoldCyrillicLow)
	text = text:gsub("\208([\160-\175])", FoldCyrillicHigh)
	return text
end

local function Has(text, search)
	return type(text) == "string" and ns.FoldSearchText(text):find(search, 1, true) ~= nil
end

--[[
	Each quest's summary, description and reward names, folded, by quest ID for the session: they don't
	change while the quest is in the log. Reading them selects the quest (ns.WithQuestSelected), so each is
	read once, never in combat, and a quest with a reward item the client hasn't loaded yet is read again
	on a later search, at most this often
]]
local DETAILS_RETRY_SECONDS = 2
local detailsText = {}

local function AddName(parts, reward)
	local name = reward.name
	if not name and reward.itemID then
		name = C_Item.GetItemInfo(reward.itemID)
	end
	if name then
		parts[#parts + 1] = name
		return true
	end
	return false
end

local function ReadDetailsText(questID)
	local details = ns.WithQuestSelected(questID, function()
		return ns.GetSelectedQuestDetails(questID)
	end)
	if not details then
		return nil, false
	end
	local parts = { details.objectivesText or "", details.description or "" }
	local complete = true
	for _, list in ipairs({ details.choices, details.rewards, details.spells }) do
		for _, reward in ipairs(list) do
			complete = AddName(parts, reward) and complete
		end
	end
	return ns.FoldSearchText(table.concat(parts, "\n")), complete
end

local function DetailsText(questID)
	local cached = detailsText[questID]
	local now = GetTime()
	if cached and (cached.complete or now - cached.time < DETAILS_RETRY_SECONDS) or InCombatLockdown() then
		return cached and cached.text
	end
	local ok, text, complete = pcall(ReadDetailsText, questID)
	if ok and text then
		detailsText[questID] = { text = text, complete = complete, time = now }
		return text
	end
	return cached and cached.text
end

local function MatchesSearch(entry, search)
	if Has(entry.title, search) or Has(entry.zone, search) then
		return true
	end
	local text = entry.questID and DetailsText(entry.questID)
	if text and text:find(search, 1, true) then
		return true
	end
	local getObjectives = C_QuestLog and C_QuestLog.GetQuestObjectives
	local ok, objectives = false, nil
	if getObjectives and entry.questID then
		ok, objectives = pcall(getObjectives, entry.questID)
	end
	for _, objective in ipairs(ok and type(objectives) == "table" and objectives or {}) do
		if Has(objective.text, search) then
			return true
		end
	end
	return false
end

--[[
	Visibility as the map's quest list: no hidden quests, world quests or bonus objectives, and zones only
	when something under them would show. Quests outside any zone come first, then the zones in the
	zoneSort order, each after a blank spacer (zoneGap) but the first. Within each, quests go in the
	questSort order. Returns the entries, every quest showing with its zone open (in list order), the log's
	total and every ready quest (the last two whatever the search). Each zone also carries readyCount and
	questCount, whatever the search
]]
function ns.BuildQuestListEntries()
	local entries, zones = {}, {}
	local header

	ns.ShowEveryQuestLogEntry()
	for index = 1, ns.GetNumQuestLogEntries() do
		local entry = ns.GetQuestLogEntry(index)
		if entry and entry.isHeader then
			header = entry
			header.quests = {}
			header.sortKey = ns.NameSortKey(header.title)
			header.sortIndex = header.questLogIndex
			zones[#zones + 1] = header
		elseif entry and not entry.isHidden and not entry.isTask and (not entry.isBounty or EntryIsComplete(entry)) then
			entry.sortLevel = entry.difficultyLevel or entry.level or 0
			entry.sortIndex = entry.questLogIndex
			entry.sortKey = ns.NameSortKey(entry.title)
			entry.isComplete = EntryIsComplete(entry)
			entry.isFailed = EntryIsFailed(entry)
			entry.zone = header and header.title
			if header then
				header.quests[#header.quests + 1] = entry
			else
				entries[#entries + 1] = entry
			end
		end
	end

	-- Every quest the log holds, matched or not, and each zone's ready and all quests for its count
	local total = #entries
	for _, zone in ipairs(zones) do
		total = total + #zone.quests
		local readyCount = 0
		for _, quest in ipairs(zone.quests) do
			if quest.isComplete then
				readyCount = readyCount + 1
			end
		end
		zone.readyCount, zone.questCount = readyCount, #zone.quests
	end

	-- Quests ready to turn in that the search hides, still counted on the Ready to Turn In line
	local readyHidden = {}
	local search = ns.questListSearch
	if search ~= "" then
		local function Matching(quests)
			local kept = {}
			for _, quest in ipairs(quests) do
				if MatchesSearch(quest, search) then
					kept[#kept + 1] = quest
				elseif quest.isComplete then
					readyHidden[#readyHidden + 1] = quest
				end
			end
			return kept
		end
		entries = Matching(entries)
		for _, zone in ipairs(zones) do
			zone.quests = Matching(zone.quests)
		end
	end

	local questSort, completedFirst = ns.db.profile.questSort, ns.db.profile.completedFirst
	ns.SortQuests(entries, questSort, completedFirst) -- Quests outside any zone
	for _, zone in ipairs(zones) do
		zone.averageLevel = ns.AverageLevel(zone.quests)
		ns.SortQuests(zone.quests, questSort, completedFirst)
	end
	zoneOrder = ns.SortZones(zones, ns.db.profile.zoneSort, ns.db.profile.currentZoneFirst, zoneOrder)

	local quests = {}
	for _, quest in ipairs(entries) do
		quests[#quests + 1] = quest
	end
	for _, zone in ipairs(zones) do
		for _, quest in ipairs(zone.quests) do
			quests[#quests + 1] = quest
		end
		if #zone.quests > 0 then
			if #entries > 0 and ns.db.profile.zoneGap then
				entries[#entries + 1] = { isSpacer = true }
			end
			entries[#entries + 1] = zone
			if not zone.isCollapsed then
				for _, quest in ipairs(zone.quests) do
					entries[#entries + 1] = quest
				end
			end
		end
	end

	local ready = {}
	for _, quest in ipairs(quests) do
		if quest.isComplete then
			ready[#ready + 1] = quest
		end
	end
	for _, quest in ipairs(readyHidden) do
		ready[#ready + 1] = quest
	end

	return entries, quests, total, ready
end

-- The next list sorts its zones afresh: after a settings change, and once the window closes
function ns.ResetZoneOrder()
	zoneOrder = nil
end
