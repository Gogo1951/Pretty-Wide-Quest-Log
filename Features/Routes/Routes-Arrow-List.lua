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
	Lists the stop's quests under the arrow and sizes the frame to fit. The lines are left-aligned with
	each other and the block centered under the arrow, as wide as its widest line, each on one line, cut
	short past WIDTH; the counts line up on the block's right edge, at least SPACE.GROUP from what's left
	of them. The distance line keeps its room while blank, so the list doesn't jump on arrival. The frame
	takes the mouse only over the arrow and the block, not the empty width either side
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
	The town the Hearthstone goes to, when everything left on the route is a turn-in there, the player is
	HEARTH_FAR or more away and the Hearthstone is in the bags and ready; nil otherwise. The game names the
	town (GetBindLocation) but not where it is, so the player's position is kept, for the character, each time
	they stand in a place of that name (char.hearthSpot), and nothing shows until they have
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
	if GetSubZoneText() == town or GetZoneText() == town then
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
	view is what the list is about; note goes under "Current Objective Area"; passing is a stop's worth of
	objectives on the way, listed dimmed under "While You're Here"; nextStop is where the route goes after
	the area: dimmed, its arrow and distance in a column on the left, and on the right "Next Objective",
	its first quest and what's to do there, as the list writes a quest. A timed quest's time left goes on
	its own line under its title, wherever it's listed, as the quest log writes it ("28 Min 46 Sec"): blue,
	red in its last minute. The list is written every second, so it counts down. Returns whether the Next
	Objective is laid out, so Point turns its arrow.

	Joining up (Routes-Group-Up.lua): meet is the place the arrow points to, a party member or the middle of
	everyone, listed in place of the view as "Join Up with Group"

	underArrow: the big arrow points at the view, not the eye, so its first quest goes without a little arrow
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
		Under the big arrow the first quest gets no little arrow, nor its room: the big arrow is its arrow. Under
		the eye it keeps its own. A timed quest at the waypoint gets the "Timed Quests" heading over its title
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
		A quest as the list writes one away from the route: its title, its time left under it, then what's
		left of it, its objectives with their counts, or once they're done, "Turn in" it in the turn-in's gold
	]]
	local function AddQuestLeft(questID, quest)
		local task = { quest = quest, questID = questID, questName = quest.name or tostring(questID) }
		local left = {}
		for _, objective in ipairs(routes.QuestObjectives({ task = task, here = {} })) do
			if type(objective) == "table" and not objective.Completed then
				left[#left + 1] = objective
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
			local progress = objective.Needed and routes.CountText(objective.Collected, objective.Needed)
			red, green, blue = ns.GetColorRGB("TEXT")
			Add("objective", routes.ObjectiveName(objective), red, green, blue, progress or nil)
		end
	end
	--[[
		Every quest on a ticking clock not listed above, wherever it's done, this zone or another: under
		"Timed Quests" in blue, the one with the least time left first, each as the list writes a quest, its time left
		under its title, then what's left of it, its objectives with their counts, or once they're done, "Turn
		in" it in the turn-in's gold
	]]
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
	--[[
		In a dungeon or raid (Routes-Arrow.lua), under the eye: each quest in the log with something left to
		do there, in quest log order, as the list writes a quest, then the timed quests not among them
	]]
	local function AddDungeonQuests(questIDs)
		local log = routes.QuestLog()
		for _, questID in ipairs(questIDs) do
			if type(log[questID]) == "table" then
				AddQuestLeft(questID, log[questID])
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
			y = y + SPACE.GROUP
		elseif previous == "section" or (kind == "objective" and previous == "name") then
			y = y + SPACE.NEAR
		elseif kind == "title" then
			y = y + SPACE.GROUP
		else
			y = y + SPACE.LINE
		end
		previous = kind
		line.top = y
		if entry.next and not nextTop then
			nextTop = y
		end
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
		local width = Indent(line) + line.iconWidth + (line:GetStringWidth() or 0)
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
		y = y + LineHeight(line)
	end
	blockWidth = math.min(math.ceil(blockWidth), WIDTH) -- Whole pixels, so the widest line isn't cut short by a fraction
	local left = math.max(0, (WIDTH - blockWidth) / 2)
	for i = 1, used do
		local line = lines[i]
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
		line.count:SetPoint("TOPRIGHT", frame, "TOPLEFT", left + blockWidth, -line.top)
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
			lastRow.room = line.top + LineHeight(line) - lastRow.top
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
