local _, ns = ...

--[[
	Routes: the world map's menu, on the Quest Arrow menu's plate (Routes-Arrow-Menu-Panel.lua), in place of a
	marker's tooltip so its clicks are rows a controller's cursor reaches too
]]

local routes = ns.routes

local SPACE = ns.LAYOUT.SPACE
local panels = routes.arrowMenuPanels

local CLOSE_DELAY = 0.4 --Seconds the menu stays once the cursor leaves it and its marker, forgiving a slip
local REFRESH_INTERVAL = 0.5 -- Seconds between checks for its rows changing, as progress counts up

-- Over the world map, whichever strata it's drawn in
local menu = panels.NewPanel("PrettyWideQuestLogRouteMapMenu", nil, "FULLSCREEN_DIALOG")

local owner, subject, Build, OnClose
local lastOver, sinceRefresh = 0, 0

--------------------------------------------------------------------------------
-- Rows, written as a tooltip's lines
--------------------------------------------------------------------------------

local function Color(red, green, blue)
	return red and { red, green, blue } or nil
end

--[[
	Takes a tooltip's AddLine and AddDoubleLine, so a stop's tooltip lines (routes.AddStopTooltip) become the
	menu's rows: a blank line a spacer, a line with no color gold, as a tooltip's is. A tooltip line's leading
	spaces, one per level, become the row's indent, so it sits a menu's step in per level instead
]]
local rowsMixin = {}

-- A line's text without its leading spaces, and how many there were as an indent level (nil for none)
local function Indented(text)
	if type(text) ~= "string" then
		return text, nil
	end
	local spaces, rest = text:match("^( *)(.*)$")
	return rest, #spaces > 0 and #spaces or nil
end

function rowsMixin:NumLines()
	return #self.entries
end

function rowsMixin:Add(entry)
	self.entries[#self.entries + 1] = entry
end

function rowsMixin:AddLine(text, red, green, blue, wrap)
	if text == " " then
		self:Add({ kind = "spacer" })
		return
	end
	local left, indent = Indented(text)
	self:Add({
		kind = "status",
		left = left,
		indent = indent,
		leftColor = Color(red, green, blue) or "TITLE",
		wrap = wrap or nil,
	})
end

function rowsMixin:AddDoubleLine(left, right, red, green, blue, rightRed, rightGreen, rightBlue)
	local text, indent = Indented(left)
	self:Add({
		kind = "status",
		left = text,
		indent = indent,
		leftColor = Color(red, green, blue) or "TITLE",
		right = right,
		rightColor = Color(rightRed, rightGreen, rightBlue) or "TEXT",
	})
end

-- A group's small gold label, a spacer above it unless it opens the menu or already follows one
function rowsMixin:AddSection(text)
	local last = self.entries[#self.entries]
	if last and last.kind ~= "spacer" then
		self:Add({ kind = "spacer" })
	end
	self:Add({ kind = "section", left = text })
end

--[[
	Each hint { click, what it does, action } is a row; a nil click leaves the right empty, as only the
	route's markers name their clicks (README-Notes.md)
]]
function rowsMixin:AddHints(hints)
	if #self.entries > 0 then
		self:Add({ kind = "spacer" })
	end
	self:Add({ kind = "separator" })
	for _, hint in ipairs(hints) do
		self:Add({
			kind = "hint",
			left = hint[2],
			right = hint[1],
			rightColor = "MUTED",
			action = hint[3],
		})
	end
end

--[[
	Makes the first row the menu's header, as every menu opens: what was hovered on the left, keeping its own
	color, PWQL on the right in gray, then a spacer
]]
function rowsMixin:MakeHeader()
	local first = self.entries[1]
	if not (first and first.left) then
		return
	end
	first.kind = "header"
	first.right, first.rightColor = ns.L["ADDON_SHORT_NAME"], "MUTED"
	first.wrap = nil
	local second = self.entries[2]
	if not (second and second.kind == "spacer") then
		table.insert(self.entries, 2, { kind = "spacer" })
	end
end

-- isMenu tells a line written for a tooltip that it's a menu row, so a count can take a menu's value color
function routes.MapMenuRows()
	return Mixin({ entries = {}, isMenu = true }, rowsMixin)
end

--------------------------------------------------------------------------------
-- Opening and closing
--------------------------------------------------------------------------------

-- Fills the menu from its builder; one that returns nothing, its marker handed to something else, closes it
local function Refresh()
	local entries = Build and Build()
	if not entries or #entries == 0 then
		menu:Hide()
		return false
	end
	panels.Fill(menu, entries, panels.EntriesKey(entries))
	return true
end

-- A clicked row closes the menu, or shows what it changed for a switch that keeps it open (entry.keepOpen)
menu.OnAction = function(row)
	if row and row.keepOpen then
		Refresh()
	else
		menu:Hide()
	end
end

-- SPACE.TIGHT beside the marker, as a tooltip anchored to its right is; to its left where the screen hasn't the room
local function Place()
	menu:ClearAllPoints()
	local right = owner:GetRight() or 0
	local scale = owner:GetEffectiveScale() / menu:GetEffectiveScale()
	if right * scale + SPACE.TIGHT + menu:GetWidth() > UIParent:GetWidth() then
		menu:SetPoint("TOPRIGHT", owner, "TOPLEFT", -SPACE.TIGHT, 0)
	else
		menu:SetPoint("TOPLEFT", owner, "TOPRIGHT", SPACE.TIGHT, 0)
	end
end

-- A zone's disc takes hovers without clicks (AddZonePin, Routes-Map.lua), which keeps its menu open
local function TakesMouse(marker)
	if marker.IsMouseMotionEnabled then
		return marker:IsMouseMotionEnabled()
	end
	return marker:IsMouseEnabled()
end

menu:SetScript("OnUpdate", function(self, elapsed)
	if not (owner and owner:IsVisible() and TakesMouse(owner)) then
		self:Hide()
		return
	end
	local now = GetTime()
	-- Read from the cursor's position, so a controller's on-screen cursor keeps it open too
	if routes.IsCursorOver(self) or routes.IsCursorOver(owner) then
		lastOver = now
	elseif now - lastOver > CLOSE_DELAY then
		self:Hide()
		return
	end
	sinceRefresh = sinceRefresh + elapsed
	if sinceRefresh >= REFRESH_INTERVAL then
		sinceRefresh = 0
		Refresh()
	end
end)

menu:HookScript("OnHide", function()
	local close = OnClose
	owner, subject, Build, OnClose = nil, nil, nil, nil
	if close then
		close()
	end
end)

local function Open(pin, what, build, onClose, onOpen)
	menu:Hide() -- Another marker's: it closes first, its onClose with it
	owner, subject, Build, OnClose = pin, what, build, onClose
	menu.shownKey = nil
	if not Refresh() then
		owner, subject, Build, OnClose = nil, nil, nil, nil -- Never shown, so no OnHide to forget them
		return
	end
	Place()
	lastOver, sinceRefresh = GetTime(), 0
	menu:Show()
	if onOpen then
		onOpen()
	end
end

--[[
	Opens the menu beside a marker: build returns its rows, or nothing once the marker shows something else;
	onOpen runs once it shows and onClose as it closes. The same marker for the same thing, hovered again,
	keeps the menu as it is. While no map menu is open it waits for the cursor to rest on the marker, or a
	Left-Click on it (routes.OpenOnRest, Routes-Arrow-Menu-Panel.lua); once one is open, hovering another
	marker swaps to its menu at once. restOnly is for a button or a row whose click is its own: it always waits
	for the rest, and a Left-Click never opens it
]]
function routes.OpenMapMenu(pin, what, build, onClose, onOpen, restOnly)
	if menu:IsShown() and owner == pin and subject == what then
		lastOver = GetTime()
		return
	end
	if menu:IsShown() and not restOnly then
		Open(pin, what, build, onClose, onOpen)
		return
	end
	routes.OpenOnRest(pin, function()
		Open(pin, what, build, onClose, onOpen)
	end, nil, not restOnly)
end

--[[
	A menu to read that says what a button does, on a rest only: title as its header, then getText()'s line. It
	closes, or never opens, while getText returns nothing
]]
function routes.OpenNoteMenu(button, what, title, getText, onClose, onOpen)
	routes.OpenMapMenu(button, what, function()
		local text = getText()
		if not text then
			return nil
		end
		local rows = routes.MapMenuRows()
		rows:AddLine(title)
		rows:MakeHeader()
		local red, green, blue = ns.GetColorRGB("BODY")
		rows:AddLine(text, red, green, blue, true)
		return rows.entries
	end, onClose, onOpen, true)
end

function routes.CloseMapMenu()
	menu:Hide()
end
