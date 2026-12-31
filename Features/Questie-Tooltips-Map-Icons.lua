local _, ns = ...

-- The quest block Questie-Tooltips.lua lays out; nil when Questie's tooltips aren't there
local block = ns.questieTooltipBlock
if not block then
	return
end

local function Questie(name)
	return ns.ImportQuestieModule(name)
end

-- Whether Quest Tooltips is on; false before the saved settings load
local function On()
	return ns.db and ns.db.profile.questTooltips and true or false
end

local AddQuest = block.AddQuest
local AddGiverLine = block.AddGiverLine
local Named = block.Named
local PlayerRows = block.PlayerRows
local HasIndex = block.HasIndex
local NativeName = block.NativeName
local DisplayName = block.DisplayName
local Plain = block.Plain
local Trim = block.Trim
local ROW_INDENT = block.ROW_INDENT

--------------------------------------------------------------------------------
-- Questie's Map Icon Tooltips
--------------------------------------------------------------------------------

--[[
	Questie's icons on the minimap and the world map: their tooltip, laid out the same way, every time; Shift
	adds nothing. Questie still gathers what the tooltip lists, the icons around the hovered one
	(MapIconTooltip.ShowOnTooltip, which leaves them on the tooltip as npcAndObjectOrder, questOrder and
	manualOrder), and only how it's drawn (the tooltip's _Rebuild, which Questie calls again when a modifier
	key changes) is ours. Each giver's name heads their quests, as several givers in a town share one tooltip
	and the map doesn't show who stands there; under it each quest is one line, one space in: "Turn in" where
	it's in the log, "Pick up" otherwise. Givers go by their lowest-level quest. An active quest's objectives
	are the ones its lines name, matched to Questie's objectives by name, with everyone's progress under each.
	Journey's townsfolk notes stay as Questie writes them. Should ours fail or have nothing to draw, Questie's
	own is drawn
]]

local MapIconTooltip = Questie("MapIconTooltip")

local function GetQuestieQuest(questID)
	local QuestieDB = Questie("QuestieDB")
	local found, quest = pcall(function()
		return QuestieDB.GetQuest(questID)
	end)
	return found and type(quest) == "table" and quest or {}
end

-- Whom a map icon's tooltip lists another player's progress for, as Questie does: anyone it has a log of
local function MapPlayer(name)
	local QuestiePlayer = Questie("QuestiePlayer")
	if QuestiePlayer and QuestiePlayer:GetPartyMemberByName(name) then
		local red, green, blue = ns.routes.ClassColor(name)
		return red, green, blue, false
	end
	local QuestieComms = Questie("QuestieComms")
	local class = QuestieComms and QuestieComms.remotePlayerClasses and QuestieComms.remotePlayerClasses[name]
	local color = type(class) == "string" and RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
	if color then
		return color.r, color.g, color.b, true
	end
	local red, green, blue = ns.GetColorRGB("HELP")
	return red, green, blue, false
end

-- The quest's objectives (Objectives, then Questie's own SpecialObjectives) that the lines name
local function NamedObjectives(questieQuest, texts)
	local found = {}
	local function Scan(list, special)
		local n = 0
		for _, objective in pairs(type(list) == "table" and list or {}) do
			n = n + 1
			local description = type(objective) == "table"
				and type(objective.Description) == "string"
				and ns.LowerASCII(objective.Description)
			if description and description ~= "" then
				for _, text in ipairs(texts) do
					if text.lower:find(description, 1, true) then
						local key = special and 100 + n or objective.Index
						if key then
							found[#found + 1] = { objective = objective, key = key, special = special }
						end
						break
					end
				end
			end
		end
	end
	Scan(questieQuest.Objectives, false)
	Scan(questieQuest.SpecialObjectives, true)
	return found
end

-- An active quest as the blocks above take it, from its lines on Questie's tooltip ("2/8 Trophy Swoop Quill")
local function MapQuest(questID, textList)
	local texts = {}
	for _, textData in pairs(textList) do
		for text in pairs(type(textData) == "table" and textData or {}) do
			if type(text) == "string" then
				local plain = Trim(Plain(text))
				texts[#texts + 1] = { plain = plain, lower = ns.LowerASCII(plain) }
			end
		end
	end
	local quest = { own = {}, players = {} }
	local questieQuest = GetQuestieQuest(questID)
	local ActiveQuests = Questie("ActiveQuests")
	local mine = ActiveQuests and ActiveQuests.Get(questID)
	local matched = NamedObjectives(questieQuest, texts)
	if mine then
		for _, match in ipairs(matched) do
			local objective = match.objective
			local need = objective.Needed
			quest.own[match.key] = {
				name = ns.routes.ObjectiveName(objective),
				have = objective.Collected,
				need = need,
				done = objective.Completed or (need ~= nil and (objective.Collected or 0) >= need),
			}
		end
		if #matched == 0 then
			-- Nothing matched by name: each line's own name and count, less a player's name after it
			for n, text in ipairs(texts) do
				local line = text.plain:gsub("[ \t]*%b()[ \t]*$", "")
				local have, need = line:match("(%d+)[ \t]*/[ \t]*(%d+)")
				have, need = tonumber(have), tonumber(need)
				quest.own[1000 + n] =
					{ name = NativeName(line), have = have, need = need, done = need ~= nil and have >= need }
			end
		end
	end

	local QuestieComms = Questie("QuestieComms")
	local found, shared = pcall(function()
		return QuestieComms:GetQuest(questID)
	end)
	local me = GetUnitName("player", true)
	for name, objectives in pairs(found and type(shared) == "table" and shared or {}) do
		if type(name) == "string" and name ~= me and type(objectives) == "table" then
			local red, green, blue, nearby = MapPlayer(name)
			local rows = PlayerRows(quest, name, DisplayName(name, nearby), red, green, blue)
			for _, match in ipairs(matched) do
				local entry = not match.special and objectives[match.key]
				if type(entry) == "table" and not HasIndex(rows, match.key) then
					local have, need = entry.fulfilled, entry.required
					rows[#rows + 1] = {
						index = match.key,
						text = match.objective.Description,
						have = have,
						need = need,
						done = entry.finished or (need ~= nil and (have or 0) >= need),
					}
				end
			end
		end
	end
	return quest
end

-- Journey's townsfolk notes, as Questie writes them
local function AddManual(tooltip, manualOrder, onWorldMap)
	for title, data in pairs(manualOrder) do
		if tooltip:NumLines() > 0 then
			tooltip:AddLine(" ")
		end
		tooltip:AddLine(title)
		for _, line in ipairs(type(data.Body) == "table" and data.Body or {}) do
			if type(line) == "string" then
				tooltip:AddLine(line)
			elseif type(line) == "table" then
				tooltip:AddDoubleLine(line[1], "|cFFffffff" .. tostring(line[2]) .. "|r")
			end
		end
		if onWorldMap and not data.disableShiftToRemove then
			local l10n = Questie("l10n")
			local found, hint = pcall(l10n, "Shift-click to hide")
			if found and type(hint) == "string" then
				tooltip:AddLine(hint, ns.GetColorRGB("MUTED"))
			end
		end
	end
end

-- The givers in order of their lowest-level quest, then by name; rank is each giver quest's place by level
local function SortedGivers(byGiver, rank)
	local list = {}
	for name, set in pairs(byGiver) do
		local first = math.huge
		for questID in pairs(set) do
			first = math.min(first, rank[questID] or math.huge)
		end
		list[#list + 1] = { name = name, set = set, first = first }
	end
	table.sort(list, function(a, b)
		if a.first ~= b.first then
			return a.first < b.first
		end
		return a.name < b.name
	end)
	return list
end

-- Draws the tooltip; returns whether it drew anything
local function DrawMapTooltip(tooltip)
	local quests, givers, active, byGiver, nameless = {}, {}, {}, {}, {}
	local ActiveQuests = Questie("ActiveQuests")
	-- Questie keys each giver's quests by the giver's name (MapIconTooltip.ShowOnTooltip: iconData.Name)
	for giverName, byTitle in pairs(tooltip.npcAndObjectOrder or {}) do
		local name = type(giverName) == "string" and Trim(Plain(giverName)) or ""
		local set = name ~= "" and (byGiver[name] or {}) or nameless
		if name ~= "" then
			byGiver[name] = set
		end
		for _, tip in pairs(type(byTitle) == "table" and byTitle or {}) do
			local questID = type(tip) == "table" and tip.questId
			if questID then
				local quest = quests[questID] or { own = {}, players = {} }
				quests[questID] = quest
				givers[questID] = quest
				set[questID] = quest
				if ActiveQuests and ActiveQuests.Get(questID) then
					quest.turnIn = true
				else
					quest.pickUp = true
				end
			end
		end
	end
	for questID, textList in pairs(tooltip.questOrder or {}) do
		if not quests[questID] and type(textList) == "table" then
			quests[questID] = MapQuest(questID, textList)
			active[questID] = quests[questID]
		end
	end

	local named = Named(quests)
	local QuestieLib = Questie("QuestieLib")
	local function ByLevel(set)
		return next(set) and QuestieLib:SortQuestIDsByLevel(set, true) or {}
	end

	local rank = {}
	for index, questID in ipairs(ByLevel(givers)) do
		rank[questID] = index
	end
	for _, giver in ipairs(SortedGivers(byGiver, rank)) do
		if tooltip:NumLines() > 0 then
			tooltip:AddLine(" ")
		end
		tooltip:AddLine(giver.name, ns.GetColorRGB("TEXT"))
		for _, questID in ipairs(ByLevel(giver.set)) do
			AddGiverLine(tooltip, questID, giver.set[questID], ROW_INDENT)
		end
	end
	-- A giver whose name can't be read: its quests as lines of their own, with no name
	for _, set in ipairs({ nameless, active }) do
		for _, questID in ipairs(ByLevel(set)) do
			AddQuest(tooltip, questID, set[questID], named)
		end
	end
	AddManual(tooltip, tooltip.manualOrder or {}, tooltip.miniMapIcon == false)
	return tooltip:NumLines() > 0
end

if MapIconTooltip and type(MapIconTooltip.ShowOnTooltip) == "function" then
	local ours = setmetatable({}, { __mode = "k" }) -- Our _Rebuilds, so a show Questie skipped isn't wrapped twice
	local ShowOnTooltip = MapIconTooltip.ShowOnTooltip
	MapIconTooltip.ShowOnTooltip = function(icon, tooltip, ...)
		ShowOnTooltip(icon, tooltip, ...)
		local questieRebuild = tooltip and tooltip._Rebuild
		if not On() or type(questieRebuild) ~= "function" or ours[questieRebuild] or not tooltip.ShownAsMapIcon then
			return
		end
		-- Townsfolk notes (vendors, repairs, trainers) keep Questie's own tooltip, whole
		if next(tooltip.manualOrder or {}) then
			return
		end
		-- Questie's own draws once the switch is turned off, as on a tooltip already open
		local function Rebuild(self)
			self:ClearLines()
			if not On() then
				questieRebuild(self)
				return
			end
			local ok, drawn = pcall(DrawMapTooltip, self)
			if not (ok and drawn) then
				self:ClearLines()
				questieRebuild(self)
			end
		end
		ours[Rebuild] = true
		tooltip._Rebuild = Rebuild
		Rebuild(tooltip)
		tooltip:Show()
	end
end
