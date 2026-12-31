local _, ns = ...

--[[
	Every client: which party members have a quest, for the quest list's rows (Forever-Quest-List.lua):
	the count beside a quest's title, and the menu of names on resting on it
]]

--[[
	Whether a party unit has a quest. The game only answers for members in range, so where it says no (or keeps
	the answer secret) a share from the member's Questie counts too (Routes-Party.lua). The second return is
	whether a "no" is unknown rather than known: the answer stayed secret, or the member is out of range
]]
local function IsPartyMemberOnQuest(unit, questID, questLogIndex)
	local onQuest = ns.IsUnitOnQuest(unit, questID, questLogIndex)
	local readable = ns.IsReadable(onQuest)
	if readable and onQuest then
		return true, false
	end
	if ns.routes and ns.routes.QuestieHasUnitOnQuest(unit, questID) then
		return true, false
	end
	local visible = UnitIsVisible(unit)
	return false, not (readable and ns.IsReadable(visible) and visible)
end

--[[
	How many party members have a quest, their names (class-colored where the class is readable), and whether
	any member's answer is unknown (IsPartyMemberOnQuest). Only the player's party (their raid subgroup in a
	raid). A secret name or class only leaves the member's name off the menu
]]
local function GetPartyOnQuest(questID, questLogIndex)
	local count, names, anyUnknown = 0, {}, false
	if not IsInGroup() then
		return count, names, anyUnknown
	end
	for index = 1, GetNumSubgroupMembers() do
		local unit = "party" .. index
		local onQuest, unknown = IsPartyMemberOnQuest(unit, questID, questLogIndex)
		if onQuest then
			count = count + 1
			local name = GetUnitName(unit, true)
			local _, class = UnitClass(unit)
			if ns.IsReadable(name) and name then
				local color = ns.IsReadable(class) and class and RAID_CLASS_COLORS[class]
				names[#names + 1] = color and color:WrapTextInColorCode(name) or name
			end
		elseif unknown then
			anyUnknown = true
		end
	end
	return count, names, anyUnknown
end

-- How many party members have a quest, for the row's count: GetPartyOnQuest without the menu's names
function ns.CountPartyOnQuest(questID, questLogIndex)
	local count = 0
	if not IsInGroup() then
		return count
	end
	for index = 1, GetNumSubgroupMembers() do
		if IsPartyMemberOnQuest("party" .. index, questID, questLogIndex) then
			count = count + 1
		end
	end
	return count
end

--[[
	The menu's rows: the quest's title in color, then the party members who have it, under the client's own
	labels. With any answer unknown (secret, or a member out of range), "none" would be a guess, so nothing
	shows. Nothing either once the row, which the list recycles, shows another quest
]]
local function PartyMenuEntries(row, questID, color)
	local data = row.data
	if not (data and data.questID == questID and IsInGroup()) then
		return nil
	end
	local count, names, anyUnknown = GetPartyOnQuest(questID, data.questLogIndex)
	if count == 0 and (anyUnknown or not PARTY_QUEST_STATUS_NONE) then
		return nil
	end
	if count > 0 and not PARTY_QUEST_STATUS_ON then
		return nil
	end
	local rows = ns.routes.MapMenuRows()
	local tagID, elite = ns.GetQuestTagByID(questID)
	local title = ns.QuestListTitle(data.difficultyLevel or data.level, data.title, ns.QuestSuffix(tagID, elite))
	rows:AddLine(title, color.r, color.g, color.b)
	rows:MakeHeader()
	local red, green, blue = ns.GetColorRGB("BODY")
	if count > 0 then
		rows:AddSection(PARTY_QUEST_STATUS_ON)
		for _, name in ipairs(names) do
			rows:AddLine(" " .. name, red, green, blue)
		end
	else
		rows:AddLine(PARTY_QUEST_STATUS_NONE, red, green, blue)
	end
	return rows.entries
end

--[[
	While in a group, resting on a quest's row opens a menu to read of the party members who have it, as
	Blizzard's own quest log rows list them on Classic Era and TBC. It closes the row's right-click menu
	(Forever-Quest-List-Menu.lua), so one shows at a time
]]
function ns.ShowPartyOnQuest(row, color)
	if not IsInGroup() then
		return
	end
	local questID = row.data.questID
	ns.routes.OpenMapMenu(row, questID, function()
		return PartyMenuEntries(row, questID, color)
	end, nil, ns.CloseQuestMenu, true)
end
