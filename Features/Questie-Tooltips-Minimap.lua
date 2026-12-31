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
local Named = block.Named
local PlayerRows = block.PlayerRows
local HasIndex = block.HasIndex
local NativeName = block.NativeName
local Plain = block.Plain
local Trim = block.Trim

--------------------------------------------------------------------------------
-- The Minimap's Own Quest Tooltip
--------------------------------------------------------------------------------

--[[
	WoW Forever's minimap writes a tooltip of its own over a quest's objective area (its blob), on GameTooltip:
	the quest's title, then "- 0/8 Trophy Swoop Quill" for each objective there. It's taken as the minimap's
	when the minimap owns the tooltip or the mouse is over the minimap. It's laid out the same way as
	Questie-Tooltips.lua's blocks. Each title is matched to a quest in the log by its text, each objective line
	to the quest's objective (Questie's) by its name, which gives the party's progress under it. Lines that
	aren't a quest's (a party member, a herb) stay as they are, where they are. Nothing changes unless a quest
	matched, so a tooltip already laid out, which no longer reads as the minimap's, is left alone
]]

-- The tooltip's lines, each { text, red, green, blue }: a line set with SetText can hold several
local function TooltipLines(tooltip)
	local lines = {}
	local name = tooltip:GetName()
	for i = 1, tooltip:NumLines() do
		local fontString = _G[name .. "TextLeft" .. i]
		local text = fontString and fontString:GetText()
		if not ns.IsReadable(text) then
			return nil
		end
		if type(text) == "string" then
			local red, green, blue = fontString:GetTextColor()
			for line in (text .. "\n"):gmatch("(.-)\n") do
				lines[#lines + 1] = { text = line, red = red, green = green, blue = blue }
			end
		end
	end
	return lines
end

local function LogTitles()
	local titles = {}
	for i = 1, ns.GetNumQuestLogEntries() do
		local entry = ns.GetQuestLogEntry(i)
		if entry and not entry.isHeader and entry.title and entry.questID then
			titles[entry.title] = entry.questID
		end
	end
	return titles
end

-- The quest's objective a minimap line names, by its name in Questie's data
local function MatchObjective(questieQuest, name)
	local wanted = ns.LowerASCII(name)
	for _, objective in ipairs(type(questieQuest.Objectives) == "table" and questieQuest.Objectives or {}) do
		local description = type(objective.Description) == "string" and ns.LowerASCII(objective.Description)
		if description and description ~= "" and (description == wanted or wanted:find(description, 1, true)) then
			return objective
		end
	end
end

-- A quest as the blocks above take it, from its objective lines on the minimap
local function MinimapQuest(questID, objectiveLines)
	local quest = { own = {}, players = {} }
	local QuestieDB = Questie("QuestieDB")
	local found, questieQuest = pcall(function()
		return QuestieDB.GetQuest(questID)
	end)
	questieQuest = found and type(questieQuest) == "table" and questieQuest or {}
	local members = ns.routes.MemberProgress(questID)
	for n, line in ipairs(objectiveLines) do
		local text = NativeName(line)
		local objective = MatchObjective(questieQuest, text)
		if objective and objective.Index then
			if objective.Update then
				pcall(objective.Update, objective)
			end
			local need = objective.Needed
			quest.own[objective.Index] = {
				name = ns.routes.ObjectiveName(objective),
				have = objective.Collected,
				need = need,
				done = objective.Completed or (need ~= nil and (objective.Collected or 0) >= need),
			}
			for _, member in ipairs(members) do
				local remote = ns.routes.MemberObjective(questieQuest, member, objective)
				if remote then
					local red, green, blue = ns.routes.ClassColor(member.name)
					local rows = PlayerRows(quest, member.name, member.shortName, red, green, blue)
					if not HasIndex(rows, objective.Index) then
						rows[#rows + 1] = {
							index = objective.Index,
							have = remote.fulfilled,
							need = remote.required,
							done = remote.finished
								or (remote.required ~= nil and (remote.fulfilled or 0) >= remote.required),
						}
					end
				end
			end
		else
			-- Not in Questie's data: the line's own name and count
			local have, need = line:match("(%d+)[ \t]*/[ \t]*(%d+)")
			have, need = tonumber(have), tonumber(need)
			quest.own[1000 + n] = { name = text, have = have, need = need, done = need ~= nil and have >= need }
		end
	end
	return quest
end

local restyling = false

local function RestyleMinimapTooltip(tooltip)
	if restyling or tooltip:IsForbidden() then
		return
	end
	local owner = tooltip:GetOwner()
	local ownedByMinimap = ns.IsReadable(owner) and owner == Minimap
	if not (ownedByMinimap or (Minimap and Minimap:IsMouseOver())) then
		return
	end
	local lines = TooltipLines(tooltip)
	if not lines then
		return
	end

	-- In order: each quest with its objective lines, and every other line as it was
	local titles, groups, quests, current = LogTitles(), {}, {}, nil
	for _, line in ipairs(lines) do
		local plain = Trim(Plain(line.text))
		local objectiveText = plain:match("^%-[ \t]*(.+)$")
		if current and objectiveText then
			current.objectives[#current.objectives + 1] = objectiveText
		elseif titles[plain] then
			current = { questID = titles[plain], objectives = {} }
			groups[#groups + 1] = current
		else
			current = nil
			groups[#groups + 1] = { line = line }
		end
	end
	for _, group in ipairs(groups) do
		if group.questID then
			quests[group.questID] = MinimapQuest(group.questID, group.objectives)
		end
	end
	if not next(quests) then
		return
	end

	local named = Named(quests)
	restyling = true
	tooltip:ClearLines()
	for _, group in ipairs(groups) do
		if group.questID then
			AddQuest(tooltip, group.questID, quests[group.questID], named)
		else
			tooltip:AddLine(group.line.text, group.line.red, group.line.green, group.line.blue)
		end
	end
	tooltip:Show()
	restyling = false
end

-- A failure here never breaks the minimap's tooltip: it stays the game's own, as it does while the switch is off
local function SafeRestyle(tooltip)
	if not On() then
		return
	end
	local ok = pcall(RestyleMinimapTooltip, tooltip)
	if not ok then
		restyling = false
	end
end
hooksecurefunc(GameTooltip, "SetText", SafeRestyle)
hooksecurefunc(GameTooltip, "Show", SafeRestyle)

--[[
	The objective area's tooltip doesn't always come through SetText or Show above, so while the mouse is over
	the minimap the tooltip is looked at every frame too. It's read again only when its first line or its line
	count changes, as when the game writes its own text over ours
]]
local lastFirst, lastCount
local firstLine = _G[GameTooltip:GetName() .. "TextLeft1"]
GameTooltip:HookScript("OnUpdate", function(tooltip)
	if not (On() and Minimap and Minimap:IsMouseOver()) then
		lastFirst = nil
		return
	end
	local first = firstLine and firstLine:GetText()
	if not ns.IsReadable(first) then
		return
	end
	local count = tooltip:NumLines()
	if first == lastFirst and count == lastCount then
		return
	end
	SafeRestyle(tooltip)
	lastFirst, lastCount = firstLine:GetText(), tooltip:NumLines()
end)
