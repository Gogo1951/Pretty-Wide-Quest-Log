local _, ns = ...

--------------------------------------------------------------------------------
-- Sorting
--------------------------------------------------------------------------------

--[[
	Both quest logs sort the same records: quests carry sortLevel, sortKey and sortIndex (their quest log
	index), zones carry title, sortIndex, sortKey and averageLevel
]]

-- Alphabetical by full name, as Blizzard's quest log lists zones, so The Hinterlands goes under T
function ns.NameSortKey(title)
	return strlower(title or "")
end

function ns.AverageLevel(quests)
	if #quests == 0 then
		return nil
	end
	local total = 0
	for _, quest in ipairs(quests) do
		total = total + quest.sortLevel
	end
	return total / #quests
end

-- Ties keep the quest log's order: table.sort isn't stable
function ns.SortQuests(quests, questSort, completedFirst)
	table.sort(quests, function(a, b)
		if completedFirst and a.isComplete ~= b.isComplete then
			return a.isComplete == true
		end
		if questSort == "ALPHABETICAL" then
			if a.sortKey ~= b.sortKey then
				return a.sortKey < b.sortKey
			end
		elseif a.sortLevel ~= b.sortLevel then
			if questSort == "LEVEL_HIGHEST_FIRST" then
				return a.sortLevel > b.sortLevel
			end
			return a.sortLevel < b.sortLevel
		end
		return a.sortIndex < b.sortIndex
	end)
end

--[[
	By text, as no quest log gives headers a map ID (GAME NAMES). Inside a dungeon the zone text can be
	spelled differently, so any name its quests are filed under matches too
]]
function ns.IsCurrentZone(title)
	if title == nil then
		return false
	end
	if title == GetRealZoneText() then
		return true
	end
	local names = ns.CurrentDungeonNames and ns.CurrentDungeonNames()
	return names ~= nil and names[title] == true
end

function ns.ZoneHeaderText(title)
	if ns.IsCurrentZone(title) then
		return title .. " " .. ns.CURRENT_ZONE_MARK
	end
	return title
end

local function CompareZones(a, b, zoneSort, currentZoneFirst)
	if currentZoneFirst and a.isCurrent ~= b.isCurrent then
		return a.isCurrent
	end
	if zoneSort ~= "ALPHABETICAL" and a.averageLevel ~= b.averageLevel then
		-- A zone whose level isn't known goes after the rest
		if not (a.averageLevel and b.averageLevel) then
			return a.averageLevel ~= nil
		end
		if zoneSort == "LEVEL_LOWEST_FIRST" then
			return a.averageLevel < b.averageLevel
		end
		return a.averageLevel > b.averageLevel
	end
	if a.sortKey ~= b.sortKey then
		return a.sortKey < b.sortKey
	end
	return a.sortIndex < b.sortIndex
end

--[[
	frozen (zone title -> rank, from the first sort since the window opened) keeps zones where they were,
	so a turn-in doesn't shuffle them under the cursor; zones it doesn't know go after
]]
function ns.SortZones(zones, zoneSort, currentZoneFirst, frozen)
	for _, zone in ipairs(zones) do
		zone.isCurrent = ns.IsCurrentZone(zone.title)
	end
	table.sort(zones, function(a, b)
		local rankA, rankB = frozen and frozen[a.title or ""], frozen and frozen[b.title or ""]
		if rankA and rankB then
			return rankA < rankB
		elseif rankA or rankB then
			return rankA ~= nil
		end
		return CompareZones(a, b, zoneSort, currentZoneFirst)
	end)
	if not frozen then
		frozen = {}
		for rank, zone in ipairs(zones) do
			frozen[zone.title or ""] = rank
		end
	end
	return frozen
end
