local _, ns = ...

--[[
	Routes: the Quest Arrow's menu, laid out as WIM's whisper list is: a dark plate with angled corners and a
	row for each thing to do. It opens off the Options line the arrow shows while it's active, beside the
	line as a flyout opens beside its label (Active, and the Options line, below). Escape closes it; the arrow
	going inactive and the start of combat close it too.
]]

local routes = ns.routes
local L = ns.L

local SPACE = ns.LAYOUT.SPACE

-- The menu's plate and its flyout's, and laying out their rows (Routes-Arrow-Menu-Panel.lua)
local panels = routes.arrowMenuPanels
local menu, submenu = panels.menu, panels.submenu
local Fill, OpenSubmenu, CloseSubmenu = panels.Fill, panels.OpenSubmenu, panels.CloseSubmenu

local CLOSE_DELAY = 0.4 --Seconds the menu stays once the cursor leaves it and the arrow, forgiving a slip
local UNENGAGED_CLOSE = 0.2 -- Instead, for a menu a rest opened that the cursor never moved onto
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
			elseif task.kind == "flightPath" or task.kind == "fly" or task.kind == "hearth" or task.kind == "exit" then
				flightPaths[task.key] = task -- A flight path to discover, a flight to take or the Hearthstone, none a quest's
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

--[[
	Right-click on the arrow (Routes-Arrow.lua): leaves the objective it shows first off the route. Nothing
	while it says Group Up, which the setting turns off, not a click
]]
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

--[[
	One choice of several, as Menu-Kit's are: the chosen one light yellow with a check on its left, matching
	the value on the row that opened it, the others white, each keeping the check's room
]]
local function ChoiceEntry(left, chosen, action)
	return {
		kind = "choice",
		left = left,
		indent = 1,
		checked = chosen,
		leftColor = chosen and "VALUE" or "BODY",
		action = action,
	}
end

-- A switch: On in green, or Off with its name gray too, so what's off sits back
local function ToggleEntry(left, on, action, indent)
	return {
		kind = "toggle",
		left = left,
		indent = indent or 1,
		leftColor = not on and "MUTED" or nil,
		right = on and L["ROUTES_MENU_ON"] or L["ROUTES_MENU_OFF"],
		rightColor = on and "ON" or "MUTED",
		action = action,
	}
end

-- Arrow's flyout: what only the arrow draws
local SHOW_SWITCHES = {
	{ key = "showQuests", nameKey = "ROUTES_MENU_SHOWN_QUESTS" },
	{ key = "showDistance", nameKey = "ROUTES_MENU_SHOWN_DISTANCE" },
	{ key = "showItemButtons", nameKey = "ROUTES_MENU_SHOWN_ITEM_BUTTONS" },
	-- Off by default while it's being finished
	{ key = "showTargetButtons", nameKey = "ROUTES_MENU_SHOWN_TARGET_BUTTON" },
	{ key = "showNextObjective", nameKey = "ROUTES_MENU_SHOWN_NEXT" },
}

-- Arrow's label: how many of its switches are off and on, "2 Off | 3 On", built as Menu-Kit's More Features
-- count is (Off count MUTED, bar TEXT, On count ON); all on shows only the On count, all off only the Off count
local function ShowCounts()
	local on = 0
	for _, switch in ipairs(SHOW_SWITCHES) do
		if routes.Settings()[switch.key] then
			on = on + 1
		end
	end
	local off = #SHOW_SWITCHES - on
	local onText = ns.GetColor("ON") .. L["ROUTES_MENU_COUNT_ON"]:format(on) .. "|r"
	local offText = ns.GetColor("MUTED") .. L["ROUTES_MENU_COUNT_OFF"]:format(off) .. "|r"
	if off == 0 then
		return onText
	elseif on == 0 then
		return offText
	end
	return offText .. " " .. ns.GetColor("TEXT") .. "||" .. "|r" .. " " .. onText
end

-- The small red mark beside an ignored name under the mouse: a click takes it off the ignore list
local REMOVE_MARK = "|TInterface\\RaidFrame\\ReadyCheck-NotReady:0|t"

-- Plan's Route choices, in Options' order and with Options' names (Options-Quests.lua)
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
	Show on Zone Map's choices, as the Maps page has them (Options-Maps.lua): the next 5, 10 or 20 or the whole
	route (0), then None, the zone map's markers off (showZoneMapMarkers). Continent and world maps keep their own switch
]]
local MAP_COUNTS = { 5, 10, 20, 0 }

local function MapCountName(count)
	return count == 0 and L["WAYPOINTS_SHOWN_ALL"] or L["WAYPOINTS_SHOWN_NEXT"]:format(count)
end

-- The count the zone map draws, or nil while it draws none
local function ZoneMapCount()
	local settings = routes.Settings()
	if not (settings.showMap and settings.showZoneMapMarkers) then
		return nil
	end
	return settings.waypointsShown or 0
end

local function MapShownName()
	local count = ZoneMapCount()
	return count and MapCountName(count) or L["ROUTES_MENU_NONE"]
end

-- A count turns Quest Route (showMap) on if Options had it off, as the world map's route button does
local function SetMapShown(count)
	if count then
		routes.SetSetting("waypointsShown", count)
		if not routes.Settings().showMap then
			routes.SetSetting("showMap", true)
		end
	end
	routes.SetSetting("showZoneMapMarkers", count ~= nil)
	ns.RefreshSettings() -- The Quest Route switch and the Maps panel's Show on Zone Map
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
	local function Submenu(left, name, value, valueColor)
		Add({
			kind = "section",
			left = left,
			right = value and tostring(value) or nil,
			rightColor = valueColor or "VALUE",
			submenu = name,
		})
	end

	-- No title: it opens off the arrow's Options line, as Buff Duty's Options menu has none
	-- Plan, Arrow, Show on Zone Map and Ignore, each a flyout (RouteEntries, ShowEntries, MapEntries, IgnoredEntries)
	Submenu(L["ROUTES_MENU_SECTION_ROUTE"], "route", PlanAheadName())
	Submenu(L["ROUTES_MENU_SECTION_SHOW"], "show", ShowCounts(), "TEXT")
	Submenu(L["WAYPOINTS_SHOWN"], "map", MapShownName())
	-- Always there, saying None in its flyout while nothing is ignored
	local ignored = #routes.IgnoredTasks()
	Submenu(L["ROUTES_MENU_IGNORED"], "ignored", ignored > 0 and ignored or nil)

	-- Click hint rows, each usable too (README-Notes → Quest Arrow and map marker menus name every click)
	Add({ kind = "spacer" })
	Separator()
	-- A click that can't be used now stays, gray (Style Guide → MENUS)
	local locked = routes.Settings().lockArrow
	Add({
		kind = "hint",
		left = L["ROUTES_DRAG_MOVE"],
		right = L["ROUTES_CLICK_DRAG"],
		rightColor = "MUTED",
		drag = not locked,
		disabled = locked,
	})
	local canIgnore = not routes.groupUpTarget and ArrowObjective() ~= nil
	Add({
		kind = "hint",
		left = L["ROUTES_MENU_IGNORE_CURRENT"],
		right = L["ROUTES_CLICK_RIGHT"],
		rightColor = "MUTED",
		action = canIgnore and routes.IgnoreArrowObjective or nil,
		disabled = not canIgnore,
	})
	Add({
		kind = "hint",
		left = L["ROUTES_MIDDLE_CLICK_RESET_ZONE"],
		right = L["ROUTES_CLICK_MIDDLE"],
		rightColor = "MUTED",
		action = routes.ResetZone,
	})
	Add({
		kind = "hint",
		left = L["ROUTES_MENU_OPTIONS"],
		right = L["ROUTES_CLICK_LEFT"],
		rightColor = "MUTED",
		action = function()
			menu:Hide()
			ns:OpenOptionsPanel()
		end,
	})

	return entries, EntriesKey(entries)
end

-- Every row keeps the check's room, so the switches' names line up with the choices'
local function RouteEntries()
	local settings = routes.Settings()
	local entries = {}
	entries[#entries + 1] = { kind = "section", left = L["ROUTES_MENU_ROUTE_HEADER"] }
	local planAhead = routes.PlanAhead()
	for _, choice in ipairs(PLAN_AHEAD_CHOICES) do
		entries[#entries + 1] = ChoiceEntry(L[choice.nameKey], planAhead == choice.value, function()
			if routes.PlanAhead() ~= choice.value then
				routes.SetSetting("planAhead", choice.value)
				routes.RequestPlan()
			end
		end)
	end
	entries[#entries + 1] = { kind = "spacer" }
	entries[#entries + 1] = { kind = "section", left = L["ROUTES_MENU_SECTION_ALSO_ROUTE"] }
	entries[#entries + 1] = ToggleEntry(L["SHOW_FLIGHT_PATHS"], settings.showFlightPaths, function()
		routes.SetSetting("showFlightPaths", not routes.Settings().showFlightPaths)
		routes.RequestPlan()
	end)
	if routes.IsInParty() and ns.db.profile.enableQualityOfLife then
		local on = settings.partyQuests
		entries[#entries + 1] = ToggleEntry(L["PARTY_QUESTS"], on, function()
			routes.SetPartyQuests(not routes.Settings().partyQuests)
		end)
		--[[
			Why a member's objectives aren't on the route, in gray: Offline; No Questie, for one sharing none;
			Out of Zone, left off until they're back. None has anything to click, and the switch keeps its
			place for when that changes
		]]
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
		-- Out of a party, or with Group Questing off, it has nothing to route: gray rather than gone
		entries[#entries + 1] = {
			kind = "toggle",
			left = L["PARTY_QUESTS"],
			indent = 1,
			right = L["ROUTES_MENU_OFF"],
			disabled = true,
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
		end)
	end
	return entries, EntriesKey(entries)
end

local function MapEntries()
	local entries = {}
	local shown = ZoneMapCount()
	for _, count in ipairs(MAP_COUNTS) do
		entries[#entries + 1] = ChoiceEntry(MapCountName(count), shown == count, function()
			SetMapShown(count)
		end)
	end
	entries[#entries + 1] = ChoiceEntry(L["ROUTES_MENU_NONE"], shown == nil, function()
		SetMapShown(nil)
	end)
	return entries, EntriesKey(entries)
end

local function IgnoredEntries()
	local entries = {}
	if #routes.IgnoredTasks() == 0 then
		entries[1] = { kind = "status", left = L["ROUTES_MENU_NONE"], leftColor = "MUTED" }
	end
	for _, entry in ipairs(routes.IgnoredTasks()) do
		entries[#entries + 1] = {
			kind = "action",
			left = entry.label,
			hover = { right = REMOVE_MARK, rightColor = "TEXT" },
			action = function()
				routes.UnignoreTask(entry.key)
			end,
		}
	end
	return entries, EntriesKey(entries)
end

-- Each flyout's rows, by the name its label carries, for the flyout to fill itself from (Routes-Arrow-Menu-Panel.lua)
panels.submenus = { route = RouteEntries, show = ShowEntries, map = MapEntries, ignored = IgnoredEntries }

-- The open flyout closes once its label is gone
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
-- Active, and the Options line
--------------------------------------------------------------------------------

--[[
	The arrow takes focus as Good to Go's Buff Duty window does. Inactive, hovering it opens nothing. A rest on
	it (routes.OpenOnRest) or a Left-Click that wasn't a drag (Routes-Arrow.lua) makes it active, and an
	Options line shows under its list; the line opens the menu beside it on a rest, or at once on a click. It
	goes inactive CLOSE_DELAY after the cursor leaves the arrow, the line and the menu (UNENGAGED_CLOSE when a
	rest opened the menu and the cursor never moved onto it), as it hides, and as combat starts
	(Routes-Arrow-Menu-Panel.lua), taking the line and the menu with it
]]
local arrow = routes.arrowFrame
local optionsLine = panels.AddOptionsLine(arrow, OPTIONS)
local active, lastOver, sinceRefresh = false, 0, 0
local rested, engaged = false, false -- A rest opened the menu; the cursor has been on it since

-- From the list down to the line: a line's own room, then a blank line as tall as a menu's spacer
local OPTIONS_GAP = SPACE.NEAR + SPACE.GROUP

-- The gap itself, never taking the mouse: the cursor crossing it, however slowly, keeps the arrow active
local optionsGap = CreateFrame("Frame", nil, optionsLine)
optionsGap:SetPoint("BOTTOMLEFT", optionsLine, "TOPLEFT")
optionsGap:SetPoint("BOTTOMRIGHT", optionsLine, "TOPRIGHT")
optionsGap:SetHeight(OPTIONS_GAP)

-- Under the list, its label lined up with the list's left edge and its arrow with the counts' right
local function PlaceOptionsLine()
	local inset = (arrow.hitInset or 0) - panels.LINE_TEXT_INSET
	local spare = routes.ARROW_LAYOUT.WIDTH - 2 * inset - optionsLine.minWidth
	if spare < 0 then
		inset = inset + spare / 2
	end
	if inset == optionsLine.inset then
		return
	end
	optionsLine.inset = inset
	optionsLine:ClearAllPoints()
	optionsLine:SetPoint("TOPLEFT", arrow, "BOTTOMLEFT", inset, -OPTIONS_GAP)
	optionsLine:SetPoint("TOPRIGHT", arrow, "BOTTOMRIGHT", -inset, -OPTIONS_GAP)
end

local function Place()
	menu:ClearAllPoints()
	panels.PlaceFlyout(optionsLine, menu)
end

-- The line stays lit while its menu is open, as a label's does
local function ShowMenu()
	if not active then
		return
	end
	if not menu:IsShown() then
		menu.shownKey, sinceRefresh = nil, 0
		Place()
		menu:Show()
		optionsLine:LockHighlight()
	end
	routes.RefreshArrowMenu()
end

menu:HookScript("OnHide", function()
	optionsLine:UnlockHighlight()
	rested, engaged = false, false
end)

-- Another add-on's menu opening makes the arrow inactive too, as combat does (Routes-Arrow-Menu-Panel.lua)
menu.Blur = function()
	routes.BlurArrow()
end

function routes.ActivateArrow()
	lastOver = GetTime()
	if active or not arrow:IsVisible() then
		return
	end
	active = true
	optionsLine.inset = nil
	PlaceOptionsLine()
	optionsLine:Show()
end

function routes.BlurArrow()
	if not active then
		return
	end
	active = false
	routes.CancelRest(optionsLine)
	menu:Hide()
	optionsLine:Hide()
end

function routes.IsArrowActive()
	return active
end

-- The Options line's bottom in the arrow's units from its top, for the shade to reach round, or nil while hidden
function routes.ArrowOptionsBottom()
	if not optionsLine:IsShown() then
		return nil
	end
	return arrow:GetHeight() + OPTIONS_GAP + optionsLine:GetHeight(), optionsLine.inset
end

optionsLine:SetScript("OnEnter", function(self)
	if not menu:IsShown() then
		routes.OpenOnRest(self, function()
			local wasShown = menu:IsShown()
			ShowMenu()
			rested = not wasShown and menu:IsShown()
		end)
	end
end)
-- A press opens it at once through the rest's watch, so the click after it marks it as clicked open
optionsLine:SetScript("OnClick", function(self)
	routes.CancelRest(self)
	rested = false
	ShowMenu()
end)

arrow:HookScript("OnHide", routes.BlurArrow)

-- The watch on the arrow while it's active, and the menu's rows kept current while it's open
local watcher = CreateFrame("Frame", nil, arrow)
watcher:SetScript("OnUpdate", function(_, elapsed)
	if not active then
		return
	end
	PlaceOptionsLine() -- The list grows and shrinks as the player works
	local now = GetTime()
	-- Read from the cursor's position, so a controller's on-screen cursor keeps it active too
	local onMenu = routes.IsCursorOver(menu) or routes.IsCursorOver(submenu)
	if onMenu then
		engaged = true
	end
	local delay = (rested and not engaged) and UNENGAGED_CLOSE or CLOSE_DELAY
	local onLine = routes.IsCursorOver(optionsLine) or routes.IsCursorOver(optionsGap)
	if onMenu or onLine or routes.IsMouseOverArrow() or arrow.moving then
		lastOver = now
	elseif now - lastOver > delay then
		routes.BlurArrow()
		return
	end
	if menu:IsShown() then
		sinceRefresh = sinceRefresh + elapsed
		if sinceRefresh >= REFRESH_INTERVAL then
			sinceRefresh = 0
			routes.RefreshArrowMenu()
		end
	end
end)

function routes.HideArrowMenu()
	menu:Hide()
end

function routes.IsArrowMenuShown()
	return menu:IsShown()
end

-- A new plan, or a setting switched: the rows change with them
routes.AddListener(routes.RefreshArrowMenu)
