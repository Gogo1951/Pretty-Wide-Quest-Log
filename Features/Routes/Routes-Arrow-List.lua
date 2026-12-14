local _, ns = ...

--[[
	Routes: the quest list under the Quest Arrow, laid out on the arrow's own frame (Routes-Arrow.lua): the
	quests at the waypoint, what's on the way under "While You're Here", and the Next Objective
]]

local routes = ns.routes
local L = ns.L

local SPACE = ns.LAYOUT.SPACE
local parts, layout = routes.arrowParts, routes.ARROW_LAYOUT
local frame, distance, note = parts.frame, parts.distance, parts.note
local nextArrow, nextDistance = parts.nextArrow, parts.nextDistance
local WIDTH, ARROW_SIZE = layout.WIDTH, layout.ARROW_SIZE
local OBJECTIVE_WIDTH = 256 -- An objective's text wraps past this
local NEXT_ARROW_SIZE, EYE_TEXTURE = layout.NEXT_ARROW_SIZE, layout.EYE_TEXTURE
local ARROW_TEXTURE = layout.ARROW_TEXTURE
local DIM_ALPHA = layout.DIM_ALPHA
local ICON_SIZE = 16 -- The small eye beside "While You're Here", and the arrow on each quest's title: a quarter of the big one, on the doubling scale

--------------------------------------------------------------------------------
-- The quests at the stop
--------------------------------------------------------------------------------

--[[
	Lines of the quest list, made as needed and kept: each a quest's title, a timed quest's time left, an
	objective, the name of someone who still needs it, the count of quests not listed, or a heading ("While
	You're Here", "Next Objective"). Each has a left side, a count on the right where it has one, and a small icon where it has one
]]
local lines = {}
local pointing = {} -- The lines with an arrow to turn, each quest's title, with line.point where it points
routes.arrowPointingLines = pointing -- Point turns them (Routes-Arrow.lua)
local nextGutter = 0 -- How far the Next Objective's lines sit right of the block's edge, past its arrow and distance

local function Line(index, kind)
	local line = lines[index]
	if not line then
		line = frame:CreateFontString(nil, "OVERLAY")
		line:SetJustifyH("LEFT")
		line:SetWordWrap(false)
		line.count = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		line.count:SetJustifyH("RIGHT")
		line.count:SetWordWrap(false)
		line.icon = frame:CreateTexture(nil, "OVERLAY")
		line.icon:SetSize(ICON_SIZE, ICON_SIZE)
		lines[index] = line
	end
	line:SetFontObject(kind == "title" and "GameFontNormal" or "GameFontHighlight") -- Same size, titles gold and objectives white
	line.kind = kind
	line:Show()
	return line
end

-- A font string's line height, whether or not it holds text now
local function LineHeight(fontString)
	local _, size = fontString:GetFont()
	return size or 12
end

--[[
	How far in a line starts from the list's left edge: objectives indented under their quest, names under
	those, and the Next Objective's lines right of its arrow column. The count of quests not listed stands
	for whole quests, so it's flush with their titles
]]
local function Indent(line)
	local column = line.next and nextGutter or 0
	if line.kind == "title" or line.kind == "section" or line.kind == "more" then
		return column
	elseif line.kind == "name" then
		return column + 2 * SPACE.NEAR
	end
	return column + SPACE.NEAR
end

--[[
	The distance line keeps its room while blank, so the list doesn't jump on arrival. The frame takes the
	mouse only over the arrow and the block, not the empty width either side
]]
local listedCount, listedNote -- The last list's line count and note, which with pending tells a change
local pending = {}
local nextShown = false -- Whether the Next Objective is laid out, which ListQuests returns

--[[
	Where each quest's title sits, for the item buttons beside it (Routes-Arrow-Items.lua): rows, each
	{ questID, top, room, dim } in the frame's own units from its top, room being how far down the quest's
	lines reach (16 more is clear before what comes next); left, the block's left edge from the frame's left; and
	version, counted up on every layout. The Next Objective's quest has none, as it isn't where the player is yet
]]
local titleRows = { rows = {}, left = 0, version = 0 }
routes.arrowTitleRows = titleRows

--------------------------------------------------------------------------------
-- Hearth to the town where only turn-ins are left
--------------------------------------------------------------------------------

local HEARTHSTONE = ns.HEARTHSTONE_ITEM_ID -- Data/{Game}/Game-IDs-{Game}.lua
local HEARTH_NEAR = 200 -- Yards from where the player stood in the Hearthstone's town that count as in it
local HEARTH_FAR = 600 -- Yards from that town the player is at least, so the Hearthstone saves a walk
routes.HEARTH_ROW = "hearth" -- The Hearth line's place in titleRows, where its Hearthstone button goes

local function Yards(ax, ay, bx, by)
	local dx, dy = ax - bx, ay - by
	return math.sqrt(dx * dx + dy * dy)
end

--[[
	The game names the bind town (GetBindLocation) but not where it is, so the spot is learned each time the
	character stands in it (char.hearthSpot), and nothing shows until it has. Only a subzone match moves a
	saved spot: a capital's bind name is the whole city's, and its zone match would follow the player around it
]]
local function HearthTown()
	local town = GetBindLocation and GetBindLocation()
	local char = ns.db and ns.db.char
	if type(town) ~= "string" or town == "" or not char then
		return nil
	end
	local x, y, instance = routes.PlayerPosition()
	if not x then
		return nil
	end
	local saved = char.hearthSpot and char.hearthSpot.name == town
	if GetSubZoneText() == town or (not saved and GetZoneText() == town) then
		char.hearthSpot = { name = town, x = x, y = y, instance = instance }
	end
	local spot = char.hearthSpot
	if not (spot and spot.name == town and spot.instance == instance) then
		return nil
	end
	if Yards(x, y, spot.x, spot.y) < HEARTH_FAR or #routes.stops == 0 then
		return nil
	end
	for _, stop in ipairs(routes.stops) do
		if stop.instance ~= spot.instance or Yards(stop.x, stop.y, spot.x, spot.y) > HEARTH_NEAR then
			return nil
		end
		for _, task in ipairs(stop.tasks) do
			if task.kind ~= "turnIn" and routes.IsTaskLeft(task) and not routes.skipped[task.key] then
				return nil
			end
		end
	end
	local ok, count = pcall(C_Item.GetItemCount, HEARTHSTONE)
	if not (ok and type(count) == "number" and count > 0) then
		return nil
	end
	local cooldownOK, start, duration = pcall(C_Container.GetItemCooldown, HEARTHSTONE)
	if not cooldownOK or not ns.IsReadable(start, duration) then
		return nil
	end
	if type(duration) == "number" and duration > 2 then
		return nil
	end
	return town
end
routes.HEARTHSTONE = HEARTHSTONE

--[[
	passing: listed dimmed under "While You're Here". nextStop: where the route goes after, dimmed, its arrow
	and distance in a left column. meet: joining up's point (Routes-Group-Up.lua), listed in place of view.
	underArrow: the big arrow points at view. Runs every second, so timers count down. Returns whether the
	Next Objective is laid out, so Point turns its arrow
]]
local function ListQuests(view, noteText, passing, nextStop, meet, underArrow)
	local settings = routes.Settings()
	--[[
		The lines first, so a second with nothing changed lays nothing out again. Each line is checked
		against the last list's line in its place, field by field, rather than written out as text to compare,
		as this runs every second; a point counts as moved past a tenth of a yard
	]]
	local count, changed = 0, false
	local function Add(kind, text, red, green, blue, right, dim, icon, isNext, questID, point)
		count = count + 1
		local entry = pending[count]
		if not entry then
			entry = {}
			pending[count] = entry
			changed = true
		end
		dim, isNext = dim and true or false, isNext and true or false
		local pointX = point and math.floor(point.x * 10 + 0.5)
		local pointY = point and math.floor(point.y * 10 + 0.5)
		if
			entry.kind ~= kind
			or entry.text ~= text
			or entry.right ~= right
			or entry.dim ~= dim
			or entry.icon ~= icon
			or entry.next ~= isNext
			or entry.questID ~= questID
			or entry.pointX ~= pointX
			or entry.pointY ~= pointY
			or entry.red ~= red
			or entry.green ~= green
			or entry.blue ~= blue
		then
			changed = true
		end
		entry.kind, entry.text, entry.right, entry.dim, entry.icon = kind, text, right, dim, icon
		entry.next, entry.questID, entry.point = isNext, questID, point
		entry.pointX, entry.pointY = pointX, pointY
		entry.red, entry.green, entry.blue = red, green, blue
	end
	local timed = routes.TimedQuests()
	local function AddTimer(questID, dim, isNext)
		local seconds = questID and timed[questID]
		if not (seconds and seconds > 0) then
			return
		end
		local red, green, blue = ns.GetColorRGB(seconds < 60 and "QUEST_TIMER_LOW" or "INFO")
		Add("timer", SecondsToTime(math.floor(seconds)), red, green, blue, nil, dim, nil, isNext)
	end
	--[[
		A stop's quests, dimmed under "While You're Here" when on the way. Each quest's title has its own
		little arrow, to the middle of its objective area, or to the giver of one to pick up
		(routes.ForEachStopLine), so in an area with several the player sees which way each one is. Under the
		big arrow, the first quest has none, nor its room: the big arrow is its arrow. Under the eye it keeps its own
	]]
	local listedQuests = {} -- The quests listed under the arrow itself, so Timed Quests doesn't list them again
	local function AddStop(stop, dim, skipFirst)
		routes.ForEachStopLine(
			stop,
			settings.questsListed,
			function(kind, text, red, green, blue, right, questID, point)
				local icon = point and "arrow" or nil
				if skipFirst and kind == "title" then
					icon, point, skipFirst = nil, nil, false
				end
				local seconds = kind == "title" and not dim and questID and timed[questID]
				if seconds and seconds > 0 then
					Add("section", L["ROUTES_TIMED_QUESTS"], ns.GetColorRGB("INFO"))
				end
				Add(kind, text, red, green, blue, right, dim, icon, nil, questID, point)
				if kind == "title" then
					AddTimer(questID, dim)
					if questID and not dim then
						listedQuests[questID] = true
					end
				end
			end
		)
	end
	--[[
		A quest away from the route: its objectives left, or once done "Turn in" in the turn-in's gold.
		withParty: with Show Party Objectives, a done objective the party needs too, and who still needs each
	]]
	local function AddQuestLeft(questID, quest, withParty)
		local task = { quest = quest, questID = questID, questName = quest.name or tostring(questID) }
		local entry = { task = task, here = {} }
		local members = withParty and routes.ShowsParty() and routes.MemberProgress(questID) or nil
		if members and #members == 0 then
			members = nil
		end
		local left, needs = {}, {}
		for _, objective in ipairs(routes.QuestObjectives(entry)) do
			if type(objective) == "table" then
				local rows = members and routes.StillNeeded(entry, objective, members) or {}
				if not objective.Completed or #rows > 0 then
					left[#left + 1] = objective
					needs[objective] = rows
				end
			end
		end
		if #left == 0 then
			local red, green, blue = ns.GetColorRGB("TITLE")
			local text = string.format(L["ROUTES_TURN_IN_QUEST"], routes.QuestTitle(task))
			Add("title", text, red, green, blue, nil, false, nil, nil, questID)
			AddTimer(questID, false)
			return
		end
		local text, red, green, blue = routes.QuestTitle(task)
		Add("title", text, red, green, blue, nil, false, nil, nil, questID)
		AddTimer(questID, false)
		for _, objective in ipairs(left) do
			local rows = needs[objective]
			local progress = #rows == 0 and objective.Needed and routes.CountText(objective.Collected, objective.Needed)
			red, green, blue = ns.GetColorRGB("TEXT")
			Add("objective", routes.ObjectiveName(objective), red, green, blue, progress or nil)
			for _, row in ipairs(rows) do
				red, green, blue = routes.ClassColor(row.unit)
				-- First name only: "Gogodruid Gogo" shows as "Gogodruid"
				local first = row.name:match("^(%S+)") or row.name
				Add("name", first, red, green, blue, row.need and routes.CountText(row.have, row.need))
			end
		end
	end
	-- Every timed quest not listed above, in any zone, least time left first
	local function AddTimedQuests()
		local log, order = routes.QuestLog(), {}
		for questID, seconds in pairs(timed) do
			if seconds > 0 and not listedQuests[questID] and type(log[questID]) == "table" then
				order[#order + 1] = questID
			end
		end
		if #order == 0 then
			return
		end
		table.sort(order, function(a, b)
			if timed[a] ~= timed[b] then
				return timed[a] < timed[b]
			end
			return a < b
		end)
		Add("section", L["ROUTES_TIMED_QUESTS"], ns.GetColorRGB("INFO"))
		for _, questID in ipairs(order) do
			AddQuestLeft(questID, log[questID])
		end
	end
	-- In a dungeon or raid (Routes-Arrow.lua): each log quest with something left there, then the timed ones
	local function AddDungeonQuests(questIDs)
		local log = routes.QuestLog()
		for _, questID in ipairs(questIDs) do
			if type(log[questID]) == "table" then
				AddQuestLeft(questID, log[questID], true)
				listedQuests[questID] = true
			end
		end
		AddTimedQuests()
	end
	-- Only turn-ins left, in the Hearthstone's town: "Hearth to Sentinel Hill" first, its Hearthstone beside it
	local dungeonQuests = routes.arrowDungeonQuests -- In a dungeon or raid (Routes-Arrow.lua)
	local hearthTown = settings.showQuests and not meet and not dungeonQuests and HearthTown()
	if hearthTown then
		local red, green, blue = ns.GetColorRGB("TITLE")
		Add(
			"title",
			string.format(L["ROUTES_HEARTH_TO"], hearthTown),
			red,
			green,
			blue,
			nil,
			false,
			nil,
			nil,
			routes.HEARTH_ROW
		)
	end
	if dungeonQuests then
		if settings.showQuests then
			AddDungeonQuests(dungeonQuests)
		end
	elseif meet then
		Add("title", L["ROUTES_GROUP_UP"], ns.GetColorRGB("TITLE"))
		if settings.showQuests then
			AddTimedQuests()
		end
	elseif settings.showQuests and not view then
		AddTimedQuests() -- Nothing on the route here, only timed quests elsewhere
	elseif settings.showQuests and view then
		AddStop(view, false, underArrow)
		AddTimedQuests()
		if passing then
			local red, green, blue = ns.GetColorRGB("HELP")
			Add("section", L["ROUTES_WHILE_HERE"], red, green, blue, nil, true, "eye")
			AddStop(passing, true)
		end
	end
	if nextStop then
		local red, green, blue = ns.GetColorRGB("HELP")
		Add("section", L["ROUTES_NEXT_OBJECTIVE"], red, green, blue, nil, true, nil, true)
		-- Its first quest only, with its objectives and, in a party, who needs each: the rest once there
		routes.ForEachStopLine(nextStop, 1, function(kind, text, lineRed, lineGreen, lineBlue, right, questID)
			if kind ~= "more" then
				Add(kind, text, lineRed, lineGreen, lineBlue, right, true, nil, true)
			end
			if kind == "title" then
				AddTimer(questID, true, true)
			end
		end)
	end
	if not changed and count == listedCount and noteText == listedNote then
		return nextShown
	end
	listedCount, listedNote = count, noteText

	note:SetText(noteText or "")
	note:SetTextColor(ns.GetColorRGB("HELP"))
	note:SetShown(noteText ~= nil)
	local y = ARROW_SIZE + SPACE.LINE + LineHeight(distance)
	if noteText then
		y = y + SPACE.LINE + LineHeight(note)
	end

	-- The Next Objective's column: as wide as the longest distance, so it holds still as it counts down
	local nextColumn, nextTop = 0, nil
	nextGutter = 0
	if nextStop then
		nextDistance:SetText(routes.YardsText(9999))
		nextColumn = math.ceil(math.max(NEXT_ARROW_SIZE, nextDistance:GetStringWidth() or 0))
		nextGutter = nextColumn + SPACE.GROUP
		nextDistance:SetText("")
	end

	local used, blockWidth, previous = 0, 0, nil
	wipe(pointing)
	for index = 1, count do
		local entry = pending[index]
		local kind = entry.kind
		used = used + 1
		local line = Line(used, kind)
		line.next = entry.next
		--[[
			16 above each quest, heading and the count of quests not listed, 8 under a heading as the quest
			page leaves under its headings, and 4 between a quest's lines. In a party an objective and the
			names under it are a group, so 8 above an objective that follows another's names
		]]
		if used == 1 or kind == "section" or kind == "more" then
			line.gap = SPACE.GROUP
		elseif previous == "section" or (kind == "objective" and previous == "name") then
			line.gap = SPACE.NEAR
		elseif kind == "title" then
			line.gap = SPACE.GROUP
		else
			line.gap = SPACE.LINE
		end
		previous = kind
		line:SetWordWrap(false)
		line:SetWidth(0) -- Unbounded while it's measured, then held to the frame below
		line:SetText(entry.text)
		line:SetTextColor(entry.red, entry.green, entry.blue)
		local alpha = entry.dim and DIM_ALPHA or 1
		line:SetAlpha(alpha)
		line.count:SetAlpha(alpha)
		line.icon:SetAlpha(alpha)
		line.iconWidth = entry.icon and (ICON_SIZE + SPACE.LINE) or 0
		line.point = nil
		if entry.icon == "eye" then
			line.icon:SetTexture(EYE_TEXTURE)
			line.icon:SetRotation(0)
			line.icon:SetVertexColor(ns.GetColorRGB("INFO"))
			line.icon:Show()
		elseif entry.icon == "arrow" then
			-- Hidden until Point turns it toward its place, so it never shows pointing the wrong way
			line.icon:SetTexture(ARROW_TEXTURE)
			line.icon:Hide()
			line.point = entry.point
			pointing[#pointing + 1] = line
		else
			line.icon:Hide()
		end
		local textWidth = line:GetStringWidth() or 0
		if kind == "objective" then
			textWidth = math.min(textWidth, OBJECTIVE_WIDTH) -- Longer objectives wrap rather than widen the list
		end
		local width = Indent(line) + line.iconWidth + textWidth
		line.countWidth = 0
		if entry.right then
			line.count:SetText(entry.right)
			line.count:SetTextColor(ns.GetColorRGB("HELP"))
			line.count:Show()
			line.countWidth = (line.count:GetStringWidth() or 0) + SPACE.GROUP
		else
			line.count:Hide()
		end
		blockWidth = math.max(blockWidth, width + line.countWidth)
	end
	blockWidth = math.min(math.ceil(blockWidth), WIDTH) -- Whole pixels, so the widest line isn't cut short by a fraction
	local left = math.max(0, (WIDTH - blockWidth) / 2)
	-- An objective too long for the block wraps onto more lines, its count level with the first
	for i = 1, used do
		local line = lines[i]
		y = y + line.gap
		line.top = y
		if line.next and not nextTop then
			nextTop = y
		end
		local x = left + Indent(line)
		line:ClearAllPoints()
		line.count:ClearAllPoints()
		line.icon:ClearAllPoints()
		if line.iconWidth > 0 then
			line.icon:SetPoint("TOPLEFT", frame, "TOPLEFT", x, -(line.top + (LineHeight(line) - ICON_SIZE) / 2))
			x = x + line.iconWidth
		end
		line:SetPoint("TOPLEFT", frame, "TOPLEFT", x, -line.top)
		line:SetWidth(math.max(1, blockWidth - (x - left) - line.countWidth))
		line.height = LineHeight(line)
		if line.kind == "objective" then
			line:SetWordWrap(true)
			line.height = math.max(line.height, math.ceil(line:GetStringHeight() or 0))
		end
		line.count:SetPoint("TOPRIGHT", frame, "TOPLEFT", left + blockWidth, -line.top)
		y = y + line.height
	end
	for i = used + 1, #lines do
		lines[i]:Hide()
		lines[i].count:Hide()
		lines[i].icon:Hide()
	end

	-- The arrow level with "Next Objective", the distance under it as under the big one, both centered in the column
	nextShown = nextTop ~= nil
	nextArrow:ClearAllPoints()
	nextDistance:ClearAllPoints()
	if nextShown then
		local middle = left + nextColumn / 2
		nextArrow:SetPoint("TOP", frame, "TOPLEFT", middle, -nextTop)
		nextDistance:SetPoint("TOP", frame, "TOPLEFT", middle, -(nextTop + NEXT_ARROW_SIZE + SPACE.LINE))
		nextDistance:SetAlpha(DIM_ALPHA)
		y = math.max(y, nextTop + NEXT_ARROW_SIZE + SPACE.LINE + LineHeight(nextDistance))
	end
	nextArrow:SetShown(nextShown)
	nextDistance:SetShown(nextShown)

	-- Each quest's title, and how far down its lines reach before the next quest, heading or count
	wipe(titleRows.rows)
	local lastRow
	for i = 1, used do
		local line, entry = lines[i], pending[i]
		if entry.kind == "title" or entry.kind == "section" or entry.kind == "more" then
			lastRow = nil
		end
		if entry.kind == "title" and entry.questID and not entry.next then
			lastRow = { questID = entry.questID, top = line.top, room = 0, dim = entry.dim }
			titleRows.rows[#titleRows.rows + 1] = lastRow
		end
		if lastRow then
			lastRow.room = line.top + line.height - lastRow.top
		end
	end
	titleRows.left = left
	titleRows.version = titleRows.version + 1

	frame:SetHeight(y)
	local inset = math.max(0, (WIDTH - math.max(blockWidth, ARROW_SIZE)) / 2)
	frame:SetHitRectInsets(inset, inset, 0, 0)
	frame.hitInset = inset
	return nextShown
end

-- Point lists the quests as they change (Routes-Arrow.lua)
routes.ListArrowQuests = ListQuests
