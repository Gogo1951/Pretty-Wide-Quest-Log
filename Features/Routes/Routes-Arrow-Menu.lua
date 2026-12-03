local _, ns = ...

-- Routes: the Quest Arrow's menu, laid out as WIM's whisper list is: what its rows are, opening and closing it

local routes = ns.routes
local L = ns.L

local SPACE = ns.LAYOUT.SPACE

-- The menu's plate and its flyout's, and laying out their rows (Routes-Arrow-Menu-Panel.lua)
local panels = routes.arrowMenuPanels
local menu, submenu = panels.menu, panels.submenu
local Fill, OpenSubmenu, CloseSubmenu = panels.Fill, panels.OpenSubmenu, panels.CloseSubmenu

local CLOSE_DELAY = 0.5 -- Seconds the menu stays once the cursor leaves it and the arrow, forgiving a slip
local REFRESH_INTERVAL = 0.5 -- Seconds between checks for its rows changing

--------------------------------------------------------------------------------
-- What's on it
--------------------------------------------------------------------------------

--[[
	The waypoint's tasks still to do in the arrow's quest order, none for the corpse. Ignored ones are skipped:
	an ignored task stays at its waypoint until the next plan, which in combat waits for the fight to end
]]
local function MenuTasks(view)
	local tasks = {}
	if not view or view.corpse then
		return tasks
	end
	local byObjective, turnIns, pickUps, flightPaths = {}, {}, {}, {}
	for _, task in ipairs(view.tasks) do
		if task.key and routes.IsTaskLeft(task) and not routes.skipped[task.key] then
			if task.objective then
				byObjective[task.objective] = task
			elseif task.kind == "turnIn" then
				turnIns[task.questID] = task
			elseif task.kind == "pickUp" then
				pickUps[task.questID] = task
			elseif task.kind == "flightPath" or task.kind == "fly" or task.kind == "exit" then
				flightPaths[task.key] = task -- A flight path to discover or a flight to take, neither a quest's
			end
		end
	end
	for _, entry in ipairs(routes.QuestsAt(view, routes.PositionAt(view))) do
		if flightPaths[entry.task.key] then
			tasks[#tasks + 1] = flightPaths[entry.task.key]
		end
		for _, objective in ipairs(routes.QuestObjectives(entry)) do
			if byObjective[objective] then
				tasks[#tasks + 1] = byObjective[objective]
			end
		end
		if turnIns[entry.task.questID] then
			tasks[#tasks + 1] = turnIns[entry.task.questID]
		end
		if pickUps[entry.task.questID] then
			tasks[#tasks + 1] = pickUps[entry.task.questID]
		end
	end
	return tasks
end

-- The objective the arrow shows first, the top of what it lists, or nil with nothing there to ignore
local function ArrowObjective()
	return MenuTasks(routes.arrowTarget)[1]
end

-- Nothing while it says Join Up with Group, which the setting turns off, not a click
function routes.IgnoreArrowObjective()
	if routes.groupUpTarget then
		return
	end
	local task = ArrowObjective()
	if task then
		routes.IgnoreTask(task)
	end
end

local function Colored(text, red, green, blue)
	return string.format("|cff%02x%02x%02x%s|r", red * 255, green * 255, blue * 255, text)
end

local EntriesKey = panels.EntriesKey

-- One choice of several, as Menu-Kit's are
local function ChoiceEntry(left, chosen, action, tooltip)
	return {
		kind = "choice",
		left = left,
		indent = 1,
		checked = chosen,
		leftColor = chosen and "VALUE" or "BODY",
		action = action,
		tooltip = tooltip,
	}
end

-- Off grays the name too, so what's off sits back
local function ToggleEntry(left, on, action, indent, tooltip)
	return {
		kind = "toggle",
		left = left,
		indent = indent or 1,
		leftColor = not on and "MUTED" or nil,
		right = on and L["ROUTES_MENU_ON"] or L["ROUTES_MENU_OFF"],
		rightColor = on and "ON" or "MUTED",
		action = action,
		tooltip = tooltip,
	}
end

-- A switch's or choice's tooltip: its name and description as Options shows them
local function OptionTip(nameKey, description)
	return { title = L[nameKey], body = description or L[nameKey .. "_DESCRIPTION"] }
end

-- The tooltips quote the Quest Arrow's own lines, as Options' do (Options-Quest-Arrow.lua)
local SHOW_DISTANCE_TEXT = L["SHOW_DISTANCE_DESCRIPTION"]:format(L["ROUTES_OBJECTIVE_AREA"], L["ROUTES_ARRIVED"])
local SHOW_NEXT_TEXT =
	L["SHOW_NEXT_OBJECTIVE_DESCRIPTION"]:format(L["ROUTES_OBJECTIVE_AREA"], L["ROUTES_NEXT_OBJECTIVE"])

-- Show's flyout: what only the arrow draws, each switch the same setting Options switches (Options-Quest-Arrow.lua)
local SHOW_SWITCHES = {
	{
		key = "showDistance",
		nameKey = "ROUTES_MENU_SHOWN_DISTANCE",
		tip = OptionTip("SHOW_DISTANCE", SHOW_DISTANCE_TEXT),
	},
	{ key = "showQuests", nameKey = "ROUTES_MENU_SHOWN_QUESTS", tip = OptionTip("SHOW_ARROW_QUESTS") },
	{ key = "showItemButtons", nameKey = "ROUTES_MENU_SHOWN_ITEM_BUTTONS", tip = OptionTip("SHOW_ITEM_BUTTONS") },
	-- Menu only, with no Options switch: off by default while it's being finished
	{
		key = "showTargetButtons",
		nameKey = "ROUTES_MENU_SHOWN_TARGET_BUTTON",
		tip = OptionTip("ROUTES_MENU_SHOWN_TARGET_BUTTON", L["ROUTES_MENU_TARGET_BUTTON_TIP"]),
	},
	{
		key = "showNextObjective",
		nameKey = "ROUTES_NEXT_OBJECTIVE",
		tip = OptionTip("SHOW_NEXT_OBJECTIVE", SHOW_NEXT_TEXT),
	},
}

-- Show's label: how many of its switches are on and off, "3 On, 2 Off", as Menu-Kit's More Features count
-- colors it (On count ON, comma TEXT, Off count MUTED)
local function ShowCounts()
	local on = 0
	for _, switch in ipairs(SHOW_SWITCHES) do
		if routes.Settings()[switch.key] then
			on = on + 1
		end
	end
	return L["ROUTES_MENU_COUNTS"]:format(
		ns.GetColor("ON") .. L["ROUTES_MENU_COUNT_ON"]:format(on) .. "|r",
		ns.GetColor("MUTED") .. L["ROUTES_MENU_COUNT_OFF"]:format(#SHOW_SWITCHES - on) .. "|r"
	)
end

-- The small red mark beside an ignored name under the mouse: a click takes it off the ignore list
local REMOVE_MARK = "|TInterface\\RaidFrame\\ReadyCheck-NotReady:0|t"

-- What to Route's Plan Ahead choices, in Options' order (Options-Routes-Map.lua)
local PLAN_AHEAD_CHOICES = {
	{ value = "yours", nameKey = "PLAN_AHEAD_YOURS" },
	{ value = "nearby", nameKey = "PLAN_AHEAD_NEARBY" },
	{ value = "zone", nameKey = "PLAN_AHEAD_ZONE" },
}

local function PlanAheadName()
	local planAhead = routes.PlanAhead()
	for _, choice in ipairs(PLAN_AHEAD_CHOICES) do
		if choice.value == planAhead then
			return L[choice.nameKey]
		end
	end
end

--[[
	Rows { kind, left, right, leftColor, rightColor, hover, action, submenu }; kind is "header", "spacer",
	"section", "separator", "action", "toggle", "choice", "status" (a toggle that can't be switched now) or
	"hint". hover { right, rightColor } is the right side under the mouse; submenu names a label's flyout
	(panels.submenus). Returns them and EntriesKey's key
]]
local function Entries()
	local entries = {}
	local function Add(entry)
		entries[#entries + 1] = entry
	end
	local function Separator()
		Add({ kind = "separator" })
	end
	local function Section(left, right)
		Add({ kind = "section", left = left, right = right, rightColor = "MUTED" })
	end
	local function Submenu(left, name, value, valueColor)
		Add({
			kind = "section",
			left = left,
			right = value and tostring(value) or nil,
			rightColor = valueColor or "VALUE",
			submenu = name,
		})
	end

	Add({ kind = "header", left = L["TAB_QUEST_ARROW"], right = L["ADDON_SHORT_NAME"], rightColor = "MUTED" })
	Add({ kind = "spacer" })

	-- The arrow's tasks, then its Next Objective's, so the next waypoint can be left off early; each task once
	local offered, ignoreRows = {}, {}
	for pass = 1, 2 do -- Not ipairs: with nothing at the arrow, its Next Objective still gets its rows
		local isNext = pass == 2
		local view = isNext and routes.arrowNext or routes.arrowTarget
		for _, task in ipairs(MenuTasks(view)) do
			if not offered[task.key] then
				offered[task.key] = true
				ignoreRows[#ignoreRows + 1] = {
					kind = "action",
					left = routes.TaskLabel(task),
					indent = 1,
					right = isNext and L["ROUTES_MENU_NEXT"] or nil,
					rightColor = "MUTED",
					hover = { right = L["ROUTES_MENU_IGNORE"], rightColor = "MUTED" },
					tooltip = { title = routes.TaskLabel(task), body = L["ROUTES_MENU_IGNORE_TIP"], bodyColor = "HELP" },
					action = function()
						routes.IgnoreTask(task)
					end,
				}
			end
		end
	end
	if #ignoreRows > 0 then
		Section(L["ROUTES_MENU_SECTION_CURRENT"])
		for _, row in ipairs(ignoreRows) do
			Add(row)
		end
		Add({ kind = "spacer" })
	end

	-- Route and Show, each a flyout of its switches (RouteEntries, ShowEntries); Route says What to Route's choice
	Submenu(L["ROUTES_MENU_SECTION_ROUTE"], "route", PlanAheadName())
	Submenu(L["ROUTES_MENU_SECTION_SHOW"], "show", ShowCounts(), "TEXT")

	local ignored = routes.IgnoredTasks()
	if #ignored > 0 then
		Submenu(L["ROUTES_MENU_IGNORED"], "ignored", #ignored)
	end

	-- Click hint rows, each usable too (README-Notes → Quest Arrow and map marker menus name every click)
	Add({ kind = "spacer" })
	Separator()
	-- A click that can't be used now stays, gray, its tooltip saying why (Style Guide → MENUS)
	local locked = routes.Settings().lockArrow
	Add({
		kind = "hint",
		left = L["ROUTES_DRAG_MOVE"],
		right = L["ROUTES_CLICK_DRAG"],
		rightColor = "MUTED",
		drag = not locked,
		disabled = locked,
		tooltip = locked and { title = L["ROUTES_DRAG_MOVE"], body = L["ROUTES_MENU_LOCKED"] } or nil,
	})
	local canIgnore = not routes.groupUpTarget and ArrowObjective() ~= nil
	Add({
		kind = "hint",
		left = L["ROUTES_RIGHT_CLICK_IGNORE"],
		right = L["ROUTES_CLICK_RIGHT"],
		rightColor = "MUTED",
		action = canIgnore and routes.IgnoreArrowObjective or nil,
		disabled = not canIgnore,
		tooltip = not canIgnore
				and { title = L["ROUTES_RIGHT_CLICK_IGNORE"], body = L["ROUTES_MENU_NOTHING_TO_IGNORE"] }
			or nil,
	})
	Add({
		kind = "hint",
		left = L["ROUTES_MIDDLE_CLICK_RESET_ZONE"],
		right = L["ROUTES_CLICK_MIDDLE"],
		rightColor = "MUTED",
		action = routes.ResetZone,
		-- What it puts back and takes off here, said before the click, which acts at once
		tooltip = { title = L["ROUTES_MIDDLE_CLICK_RESET_ZONE"], body = routes.ZoneResetTip(), bodyColor = "HELP" },
	})
	Add({
		kind = "hint",
		left = L["ROUTES_MENU_OPTIONS"],
		right = L["ROUTES_CLICK"],
		rightColor = "MUTED",
		action = function()
			menu:Hide()
			ns:OpenOptionsPanel("QuestArrow")
		end,
	})

	return entries, EntriesKey(entries)
end

-- Every row keeps the check's room, so the switches' names line up with the choices'
local function RouteEntries()
	local settings = routes.Settings()
	local entries = {}
	entries[#entries + 1] = { kind = "section", left = L["WHAT_TO_ROUTE_HEADER"] }
	local planAhead = routes.PlanAhead()
	for _, choice in ipairs(PLAN_AHEAD_CHOICES) do
		entries[#entries + 1] = ChoiceEntry(L[choice.nameKey], planAhead == choice.value, function()
			if routes.PlanAhead() ~= choice.value then
				routes.SetSetting("planAhead", choice.value)
				routes.RequestPlan()
			end
		end, OptionTip(choice.nameKey))
	end
	entries[#entries + 1] = { kind = "spacer" }
	entries[#entries + 1] = { kind = "section", left = L["ROUTES_MENU_SECTION_ALSO_ROUTE"] }
	entries[#entries + 1] = ToggleEntry(L["ROUTES_MENU_SHOWN_FLIGHTS"], settings.showFlightPaths, function()
		routes.SetSetting("showFlightPaths", not routes.Settings().showFlightPaths)
		routes.RequestPlan()
	end, nil, OptionTip("SHOW_FLIGHT_PATHS"))
	if routes.IsInParty() then
		local on = settings.partyQuests
		entries[#entries + 1] = ToggleEntry(L["ROUTES_MENU_SHOWN_PARTY"], on, function()
			routes.SetPartyQuests(not routes.Settings().partyQuests)
		end, nil, OptionTip("PARTY_QUESTS"))
		-- A member left off for a reason gets a gray status row, nothing to click, keeping the switch's place
		for _, member in ipairs(on and routes.PartyMembers(true) or {}) do
			local included = routes.ignoredMembers[member.name] == nil
			local name = Colored(member.name, routes.ClassColor(member.unit))
			local left = string.format(L["ROUTES_MENU_MEMBER_OBJECTIVES"], name)
			local reason = member.offline and L["ROUTES_MENU_OFFLINE"]
				or not routes.MemberHasQuestie(member.name) and L["ROUTES_MENU_NO_QUESTIE"]
				or routes.IsUnitOutOfZone(member.unit) and L["ROUTES_MENU_OUT_OF_ZONE"]
				or nil
			if reason then
				entries[#entries + 1] =
					{ kind = "status", left = left, indent = 2, right = reason, rightColor = "MUTED" }
			else
				entries[#entries + 1] = ToggleEntry(left, included, function()
					routes.SetMemberIgnored(member.name, included)
				end, 2)
			end
		end
	else
		-- Out of a party it has nothing to route: gray, saying why, rather than gone
		entries[#entries + 1] = {
			kind = "toggle",
			left = L["ROUTES_MENU_SHOWN_PARTY"],
			indent = 1,
			right = L["ROUTES_MENU_OFF"],
			disabled = true,
			tooltip = { title = L["ROUTES_MENU_SHOWN_PARTY"], body = L["ROUTES_MENU_PARTY_SOLO"] },
		}
	end
	for _, entry in ipairs(entries) do
		if entry.kind ~= "section" and entry.kind ~= "spacer" then
			entry.checkRoom = true
		end
	end
	return entries, EntriesKey(entries)
end

local function ShowEntries()
	local entries = {}
	for _, switch in ipairs(SHOW_SWITCHES) do
		entries[#entries + 1] = ToggleEntry(L[switch.nameKey], routes.Settings()[switch.key], function()
			routes.SetSetting(switch.key, not routes.Settings()[switch.key])
		end, nil, switch.tip)
	end
	return entries, EntriesKey(entries)
end

local function IgnoredEntries()
	local entries = {}
	for _, entry in ipairs(routes.IgnoredTasks()) do
		entries[#entries + 1] = {
			kind = "action",
			left = entry.label,
			hover = { right = REMOVE_MARK, rightColor = "TEXT" },
			tooltip = { title = entry.label, body = L["ROUTES_MENU_PUT_BACK_TIP"], bodyColor = "HELP" },
			action = function()
				routes.UnignoreTask(entry.key)
			end,
		}
	end
	return entries, EntriesKey(entries)
end

-- Each flyout's rows, by the name its label carries, for the flyout to fill itself from (Routes-Arrow-Menu-Panel.lua)
panels.submenus = { route = RouteEntries, show = ShowEntries, ignored = IgnoredEntries }

-- The open flyout closes once its label is gone, as Ignored's does once nothing is ignored
function routes.RefreshArrowMenu()
	if not menu:IsShown() then
		return
	end
	local open = submenu:IsShown() and submenu.name
	for _, row in pairs(menu.submenuRows or {}) do
		row:UnlockHighlight()
	end
	Fill(menu, Entries())
	local row = open and menu.submenuRows[open]
	if row then
		OpenSubmenu(row)
	else
		CloseSubmenu()
	end
end

--------------------------------------------------------------------------------
-- Opening and closing
--------------------------------------------------------------------------------

-- Under the arrow's list, or above the arrow in the lower half of the screen, so it opens toward the middle
local function Place()
	local arrow = routes.arrowFrame
	menu:ClearAllPoints()
	local _, centerY = arrow:GetCenter()
	local scale = arrow:GetEffectiveScale() / UIParent:GetEffectiveScale()
	if not centerY or centerY * scale > UIParent:GetHeight() / 2 then
		menu:SetPoint("TOP", arrow, "BOTTOM", 0, -SPACE.TIGHT)
	else
		menu:SetPoint("BOTTOM", arrow, "TOP", 0, SPACE.TIGHT)
	end
end

local lastOver, sinceRefresh = 0, 0

menu:SetScript("OnUpdate", function(self, elapsed)
	if not routes.arrowFrame:IsVisible() then
		self:Hide()
		return
	end
	local now = GetTime()
	-- Read from the cursor's position, so a controller's on-screen cursor keeps it open too
	if routes.IsCursorOver(self) or routes.IsMouseOverArrow() or routes.IsCursorOver(submenu) then
		lastOver = now
	elseif now - lastOver > CLOSE_DELAY then
		self:Hide()
		return
	end
	sinceRefresh = sinceRefresh + elapsed
	if sinceRefresh >= REFRESH_INTERVAL then
		sinceRefresh = 0
		routes.RefreshArrowMenu()
	end
end)

function routes.ShowArrowMenu()
	lastOver, sinceRefresh = GetTime(), 0
	if not menu:IsShown() then
		menu.shownKey = nil
		Place()
		menu:Show()
	end
	routes.RefreshArrowMenu()
end

function routes.HideArrowMenu()
	menu:Hide()
end

function routes.IsArrowMenuShown()
	return menu:IsShown()
end

-- A new plan, or a setting switched: the rows change with them
routes.AddListener(routes.RefreshArrowMenu)
