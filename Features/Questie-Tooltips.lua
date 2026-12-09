local _, ns = ...

--[[
	Every client: a tooltip's quest lines laid out as the Quest Arrow lists a waypoint (Routes-Stop-Lines.lua).
	Questie's handlers are wrapped at file load, before QuestieTooltips:Initialize hooks them, so its hooks take
	the wrapped ones; Plater and the like call GetTooltip outside them and get Questie's lines as ever.
	questTooltips is read at each hover, so the switch needs no reload
]]

local QuestieTooltips = ns.ImportQuestieModule("QuestieTooltips")
local handlers = QuestieTooltips and QuestieTooltips.private
if not (handlers and type(QuestieTooltips.GetTooltip) == "function") then
	return
end

local L = ns.L

local ROW_INDENT = " " -- One space a row, as every list under a heading in the add-on's tooltips is indented

-- The keys ("m_2952") Questie would have shown lines for while one of its handlers runs; nil otherwise
local held

local function Questie(name)
	return ns.ImportQuestieModule(name)
end

local function Profile()
	return _G.Questie and _G.Questie.db and _G.Questie.db.profile or {}
end

-- Whether Enable Quest Tooltips is on; false before the saved settings load
local function On()
	return ns.db and ns.db.profile.questTooltips and true or false
end

local function ColorCode(red, green, blue)
	return string.format("|cff%02x%02x%02x", red * 255, green * 255, blue * 255)
end

--------------------------------------------------------------------------------
-- Gathering
--------------------------------------------------------------------------------

-- Questie's drop chance as it rounds it: whole above 10%, then one, two or three decimals
local function DropText(rate)
	if rate >= 10 then
		return string.format("%.0f%%", rate)
	elseif rate >= 2 then
		return string.format("%.1f%%", rate)
	elseif rate >= 0.01 then
		return string.format("%.2f%%", rate)
	end
	return string.format("%.3f%%", rate)
end

local function Quest(quests, questID)
	local quest = quests[questID]
	if not quest then
		quest = { own = {}, players = {} }
		quests[questID] = quest
	end
	return quest
end

-- A player's rows under a quest, made the first time: name is as Questie keys them, display as shown
local function PlayerRows(quest, name, display, red, green, blue)
	local player = quest.players[name]
	if not player then
		player = { display = display, color = ColorCode(red, green, blue), rows = {} }
		quest.players[name] = player
	end
	return player.rows
end

-- An object's name can stand for several keys (Basic Campfire) with the same quest's rows; list each once
local function HasIndex(rows, index)
	for _, row in ipairs(rows) do
		if row.index == index then
			return true
		end
	end
	return false
end

-- What the player's objective is called on this tooltip: for a spell cast on a mob, the item it's cast with
local function OwnObjectiveName(objective, sourceID)
	local spawn = objective.Type == "spell" and type(objective.spawnList) == "table" and objective.spawnList[sourceID]
	local itemID = type(spawn) == "table" and spawn.ItemId
	local QuestieDB = Questie("QuestieDB")
	if itemID and QuestieDB then
		local found, name = pcall(QuestieDB.QueryItemSingle, itemID, "name")
		if found and type(name) == "string" then
			return name
		end
	end
	return ns.routes.ObjectiveName(objective)
end

-- The player's own: the quests this gives or takes, and their objectives here, as Questie registers them
local function AddOwn(quests, key)
	local entries = QuestieTooltips.lookupByKey and QuestieTooltips.lookupByKey[key]
	if type(entries) ~= "table" then
		return
	end
	local profile = Profile()
	local givers = {}
	if profile.showQuestsInNpcTooltip then
		for _, entry in pairs(entries) do
			if entry.name then
				givers[entry.questId] = true
				local quest = Quest(quests, entry.questId)
				if entry.type == "Finisher" then
					quest.turnIn = true
				else
					quest.pickUp = true
				end
			end
		end
	end
	local ActiveQuests = Questie("ActiveQuests")
	local QuestieDB = Questie("QuestieDB")
	local sourceID = tonumber(key:sub(3))
	for _, entry in pairs(entries) do
		local objective = entry.objective
		if
			objective
			and not givers[entry.questId]
			and ActiveQuests
			and type(ActiveQuests.Get) == "function"
			and ActiveQuests.Get(entry.questId)
			and objective.Index
		then
			local quest = Quest(quests, entry.questId)
			if not quest.own[objective.Index] then
				local drop
				local rate = profile.enableTooltipDroprates
					and QuestieDB
					and type(QuestieDB.GetItemDroprate) == "function"
					and objective.Type ~= "spell"
					and QuestieDB.GetItemDroprate(objective.Id, sourceID)
				if type(rate) == "table" and type(rate[1]) == "number" then
					drop = DropText(rate[1])
				end
				quest.own[objective.Index] = {
					name = OwnObjectiveName(objective, sourceID),
					have = objective.Collected,
					need = objective.Needed,
					done = objective.Completed
						or (objective.Needed ~= nil and (objective.Collected or 0) >= objective.Needed),
					drop = drop,
				}
			end
		end
	end
end

-- Whom Questie shows another player's progress for: a group member, or a nearby player sharing with you
local function OtherPlayer(name, questID)
	local QuestiePlayer = Questie("QuestiePlayer")
	local QuestieComms = Questie("QuestieComms")
	local member = QuestiePlayer
		and type(QuestiePlayer.GetPartyMemberByName) == "function"
		and QuestiePlayer:GetPartyMemberByName(name)
	if member then
		local red, green, blue = ns.routes.ClassColor(name)
		return red, green, blue, false
	end
	local logs = QuestieComms and QuestieComms.remoteQuestLogs
	if
		QuestieComms
		and type(QuestieComms.remotePlayerEnabled) == "table"
		and QuestieComms.remotePlayerEnabled[name]
		and type(logs) == "table"
		and logs[questID]
		and logs[questID][name]
		and (not Profile().onlyPartyShared or UnitInParty(name))
	then
		local class = QuestieComms.remotePlayerClasses and QuestieComms.remotePlayerClasses[name]
		local color = type(class) == "string" and RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
		if color then
			return color.r, color.g, color.b, true
		end
	end
end

local function DisplayName(name, nearby)
	local short = Ambiguate(name, "short")
	if not nearby then
		return short
	end
	local l10n = Questie("l10n")
	local found, label = pcall(l10n, "Nearby")
	return found and type(label) == "string" and string.format("%s (%s)", short, label) or short
end

-- Everyone else's progress on the quests here, as their Questie shares it
local function AddShared(quests, key)
	local QuestieComms = Questie("QuestieComms")
	local data = QuestieComms and QuestieComms.data
	if
		not (
			IsInGroup()
			and data
			and type(data.KeyExists) == "function"
			and type(data.GetTooltip) == "function"
			and data:KeyExists(key)
		)
	then
		return
	end
	local me = GetUnitName("player", true)
	for questID, players in pairs(data:GetTooltip(key)) do
		for name, objectives in pairs(players) do
			local red, green, blue, nearby
			if name ~= me then
				red, green, blue, nearby = OtherPlayer(name, questID)
			end
			if red then
				local quest = Quest(quests, questID)
				local rows = PlayerRows(quest, name, DisplayName(name, nearby), red, green, blue)
				for index, objective in pairs(objectives) do
					if type(index) == "number" and type(objective) == "table" and not HasIndex(rows, index) then
						local have, need = objective.fulfilled, objective.required
						rows[#rows + 1] = {
							index = index,
							text = objective.text,
							have = have,
							need = need,
							done = objective.finished or (need ~= nil and (have or 0) >= need),
						}
					end
				end
			end
		end
	end
end

-- WoW Forever's own party progress, for members without Questie; the count is in the text, "2/12 Belt"
local function NativeName(text)
	return text:match("^%s*%d+%s*/%s*%d+%s+(.+)$") or text:match("^(.-):%s*%d+%s*/%s*%d+%s*$") or text
end

local function AddNative(quests, tooltip)
	local Forever = Questie("Forever")
	if not (IsInGroup() and Forever and type(tooltip.GetPrimaryTooltipData) == "function") then
		return
	end
	-- Forever.GetNativePartyProgress gives nothing for lines WoW Forever keeps secret
	local read, progress = pcall(function()
		local data = tooltip:GetPrimaryTooltipData()
		return ns.IsReadable(data) and type(data) == "table" and Forever.GetNativePartyProgress(data.lines) or nil
	end)
	if not (read and type(progress) == "table") then
		return
	end
	for questID, members in pairs(progress) do
		for name, objectives in pairs(members) do
			local quest = Quest(quests, questID)
			if quest.players[name] == nil and objectives[1] then
				local red, green, blue = ns.routes.ClassColor(name)
				local rows = PlayerRows(quest, name, Ambiguate(name, "short"), red, green, blue)
				for index, objective in ipairs(objectives) do
					local have, need = objective.fulfilled, objective.required
					rows[#rows + 1] = {
						index = index,
						native = true,
						text = NativeName(objective.text),
						have = have,
						need = need,
						done = need ~= nil and (have or 0) >= need,
					}
				end
			end
		end
	end
end

--------------------------------------------------------------------------------
-- The Block
--------------------------------------------------------------------------------

local function QuestTitle(questID)
	local QuestieDB = Questie("QuestieDB")
	local found, quest = pcall(function()
		return QuestieDB.GetQuest(questID)
	end)
	quest = found and type(quest) == "table" and quest or {}
	return ns.routes.QuestTitle({ questID = questID, questName = quest.name or tostring(questID), quest = quest })
end

-- The quest log's check once done, or a blank the same size so the text lines up, then the text
local function Checked(done, text)
	return ns.CheckIcon(GameTooltipText, done) .. " " .. text
end

local function WithDrop(heading)
	return heading.drop and (heading.name .. " " .. ns.GetColor("MUTED") .. heading.drop .. "|r") or heading.name
end

local function AddCounted(tooltip, left, row)
	local red, green, blue = ns.GetColorRGB(row.done and "HELP" or "TEXT")
	if row.need then
		tooltip:AddDoubleLine(left, ns.routes.CountText(row.have, row.need), red, green, blue, red, green, blue)
	else
		tooltip:AddLine(left, red, green, blue)
	end
end

--[[
	Questie's shares go by the objective's place in the quest, so a member's row joins the player's objective
	there; WoW Forever's own rows have no place, so they go by name
]]
local function Objectives(questID, quest)
	local objectives, byKey, byName = {}, {}, {}
	local function Heading(key, name)
		local heading = byKey[key] or byName[name]
		if not heading then
			heading = { name = name, players = {}, order = type(key) == "number" and key or 1000 + #objectives }
			objectives[#objectives + 1] = heading
			byKey[key] = heading
			byName[name] = heading
		end
		return heading
	end

	local red, green, blue = ns.routes.ClassColor("player")
	local me = ColorCode(red, green, blue) .. (ns.routes.UnitFullName("player") or UnitName("player")) .. "|r"
	for index, row in pairs(quest.own) do
		local heading = Heading(index, row.name)
		heading.drop = row.drop
		heading.players[1] = { display = me, row = row }
	end

	local others = {}
	for _, player in pairs(quest.players) do
		others[#others + 1] = player
	end
	table.sort(others, function(a, b)
		return a.display < b.display
	end)
	for _, player in ipairs(others) do
		for _, row in ipairs(player.rows) do
			local heading
			if row.native then
				heading = Heading("native:" .. row.text, row.text)
			else
				local own = quest.own[row.index]
				local name = own and own.name
					or ns.routes.ObjectiveName({ Description = row.text, questId = questID, Index = row.index })
				heading = Heading(row.index, name)
			end
			heading.players[#heading.players + 1] = { display = player.color .. player.display .. "|r", row = row }
		end
	end

	table.sort(objectives, function(a, b)
		return a.order < b.order
	end)
	return objectives
end

-- As the Quest Arrow lists it: alone, one line per objective; named, who has it under each objective
local function AddObjectives(tooltip, questID, quest, named)
	for i, heading in ipairs(Objectives(questID, quest)) do
		if not named then
			local row = heading.players[1].row
			AddCounted(tooltip, ROW_INDENT .. Checked(row.done, WithDrop(heading)), row)
		else
			if i > 1 then
				tooltip:AddLine(" ")
			end
			tooltip:AddLine(ROW_INDENT .. WithDrop(heading), ns.GetColorRGB("TEXT"))
			for _, player in ipairs(heading.players) do
				-- The check lines up under the objective's name, as in the quest log
				AddCounted(tooltip, ROW_INDENT .. Checked(player.row.done, player.display), player.row)
			end
		end
	end
end

local function HasRows(quest)
	if next(quest.own) then
		return true
	end
	for _, player in pairs(quest.players) do
		if #player.rows > 0 then
			return true
		end
	end
	return false
end

-- In a group, so an objective only the player has still reads as theirs; alone, only if someone else is listed
local function Named(quests)
	if IsInGroup() then
		return true
	end
	for _, quest in pairs(quests) do
		for _, player in pairs(quest.players) do
			if #player.rows > 0 then
				return true
			end
		end
	end
	return false
end

-- A giver's quest as its one line after prefix: "Turn in" in gold, or "Pick up" in its level color
local function AddGiverLine(tooltip, questID, quest, prefix)
	local title, red, green, blue = QuestTitle(questID)
	if quest.turnIn then
		tooltip:AddLine(prefix .. string.format(L["ROUTES_TURN_IN_QUEST"], title), ns.GetColorRGB("TITLE"))
	else
		tooltip:AddLine(prefix .. string.format(L["ROUTES_PICK_UP_QUEST"], title), red, green, blue)
	end
end

-- One quest, a blank line before it: a giver's one line, or the title and its objectives
local function AddQuest(tooltip, questID, quest, named)
	if not (quest.pickUp or quest.turnIn or HasRows(quest)) then
		return
	end
	if tooltip:NumLines() > 0 then
		tooltip:AddLine(" ")
	end
	if quest.turnIn or quest.pickUp then
		AddGiverLine(tooltip, questID, quest, "")
	else
		local title, red, green, blue = QuestTitle(questID)
		tooltip:AddLine(title, red, green, blue)
		AddObjectives(tooltip, questID, quest, named)
	end
end

local function AddBlock(tooltip, keys)
	local quests = {}
	for _, key in ipairs(keys) do
		AddOwn(quests, key)
		AddShared(quests, key)
	end
	local prefix = keys[1]:sub(1, 2)
	if prefix == "m_" or prefix == "o_" then
		AddNative(quests, tooltip)
	end

	local named = Named(quests)
	local QuestieLib = Questie("QuestieLib")
	local order = QuestieLib
			and type(QuestieLib.SortQuestIDsByLevel) == "function"
			and QuestieLib:SortQuestIDsByLevel(quests, true)
		or {}
	for _, questID in ipairs(order) do
		AddQuest(tooltip, questID, quests[questID], named)
	end
end

--------------------------------------------------------------------------------
-- Questie's Handlers
--------------------------------------------------------------------------------

-- Inside a handler, Questie's lines are held back, noted only when it would have shown some
local GetTooltip = QuestieTooltips.GetTooltip
QuestieTooltips.GetTooltip = function(key, playerZone, ...)
	if not held then
		return GetTooltip(key, playerZone, ...)
	end
	local lines = GetTooltip(key, playerZone, ...)
	if type(lines) == "table" and next(lines) then
		held[#held + 1] = key
	end
	return nil
end

-- Counted as Questie counts them: up to the first line with no text, a secret one counting as filled
local function CountTooltipLines()
	local count = 0
	while true do
		local line = _G["GameTooltipTextLeft" .. (count + 1)]
		local text = line and line:GetText()
		if not (issecretvalue and issecretvalue(text)) and text == nil then
			return count
		end
		count = count + 1
	end
end

--[[
	Questie's errors are rethrown once the lines stop being held back. recount: Questie saves its line count
	before the block exists and would otherwise skip a redraw of the same tooltip, losing the block
]]
local function Wrap(name, TooltipOf, recount)
	local handler = handlers[name]
	if type(handler) ~= "function" then
		return
	end
	handlers[name] = function(...)
		if not On() then
			return handler(...)
		end
		held = {}
		local ok, failure = pcall(handler, ...)
		local keys = held
		held = nil
		if not ok then
			error(failure, 0)
		end
		local tooltip = TooltipOf(...)
		if #keys > 0 and tooltip and not tooltip:IsForbidden() then
			pcall(AddBlock, tooltip, keys)
			if recount then
				QuestieTooltips.lastGametooltipCount = CountTooltipLines()
			end
		end
	end
end

Wrap("AddUnitDataToTooltip", function(tooltip)
	return tooltip
end, true)
Wrap("AddItemDataToTooltip", function(tooltip)
	return tooltip
end, true)
Wrap("AddObjectDataToTooltip", function()
	return GameTooltip
end)

--------------------------------------------------------------------------------
-- Shared With the Minimap's and the Map Icons' Tooltips
--------------------------------------------------------------------------------

-- A line's text without its color codes
local function Plain(text)
	return (text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""))
end

local function Trim(text)
	return (text:gsub("^%s+", ""):gsub("%s+$", ""))
end

-- Questie-Tooltips-Minimap.lua and Questie-Tooltips-Map-Icons.lua lay their quests out with these
ns.questieTooltipBlock = {
	AddQuest = AddQuest,
	AddGiverLine = AddGiverLine,
	Named = Named,
	PlayerRows = PlayerRows,
	HasIndex = HasIndex,
	NativeName = NativeName,
	DisplayName = DisplayName,
	Plain = Plain,
	Trim = Trim,
	ROW_INDENT = ROW_INDENT,
}
