local ADDON_NAME, ns = ...

-- luacheck: globals GogoMenuKitOwner

--[[
	Routes: the plates the Quest Arrow's menu is drawn on (Routes-Arrow-Menu.lua), laid out as WIM's whisper
	list is and to Style Guide → MENUS, with Menu-Kit's sizes: a dark plate with angled corners and a row for
	each line, the text EDGE in from the plate on every side, and the flyout a label opens overlapping the
	menu, on a plate of its own. Each row is a kind the menu's rows name ("header", "section", "action" and
	the rest), laid out to its text; what the rows say, and opening and closing the menu, are the menu's
]]

local routes = ns.routes

local SPACE = ns.LAYOUT.SPACE

--[[
	The plate's art, drawn at half its size so the edges stay sharp: PLATE_SIZE pixels square, the plate
	itself PLATE_MARGIN in from each edge and the rest its shadow, each corner piece PLATE_CORNER across
]]
local PLATE_TEXTURE = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Route-Menu"
local PLATE_SIZE = 128
local PLATE_MARGIN = { left = 12, right = 12, top = 10, bottom = 14 }
local PLATE_CORNER = 32
local PLATE_SCALE = 0.5

local MIN_WIDTH = 128
local MAX_WIDTH = 320 -- No menu or flyout is wider: a longer row wraps instead, as Menu-Kit's do
local WRAP_WIDTH = 256 -- A wrapping row's text, a sentence such as the "…" marker's (Routes-Map-Menu.lua)
local EDGE = SPACE.GROUP -- From the plate's edge to the text, on every side
local ROW_INSET = SPACE.NEAR -- From the plate's edge to a row's highlight
local TEXT_INSET = EDGE - ROW_INSET -- From a row's edge to its text
local PANEL_INSET = EDGE - SPACE.NEAR -- Above the first row and below the last: a row's own SPACE.NEAR makes up EDGE
local ROW_PAD = SPACE.NEAR -- Above and below every row's line: a 12-point line makes a 28-tall row (Style Guide → MENUS → Rows)
local OPTION_INDENT = SPACE.NEAR -- A row under a heading sits this far further in per level (entry.indent)
local CHECK_TEXTURE = "Interface\\Buttons\\UI-CheckBox-Check"
--[[
	A flyout overlaps its menu, as the game's own do: its edge sits FLYOUT_OVERLAP inside the menu's, where a
	row's highlight ends and clear of its arrow, and it rises FLYOUT_RISE so its first row meets the row that
	opened it (Menu-Kit's Kit.FLYOUT_OVERLAP and Kit.FLYOUT_RISE)
]]
local FLYOUT_OVERLAP = ROW_INSET
local FLYOUT_RISE = PANEL_INSET
--[[
	A flyout's label draws Menu-Kit's chevron in an arrow column of its own at the right, a line tall, SPACE.LINE
	past what's set inside it. Every row's right side ends where the column begins, on a plate with any arrow
]]
local ARROW_TEXTURE = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Menu-Arrow"
local HIGHLIGHT_ALPHA = 0.16
local PLATE_ALPHA = 0.8 -- The plate's art is black: a little of the world shows through, so it reads lighter

--------------------------------------------------------------------------------
-- The plate
--------------------------------------------------------------------------------

-- Nine pieces: the corners at their own size, keeping the angle and shadow, the edges and middle stretched
local function AddPlate(panel)
	local plate = CreateFrame("Frame", nil, panel)
	plate:SetPoint("TOPLEFT", -PLATE_MARGIN.left * PLATE_SCALE, PLATE_MARGIN.top * PLATE_SCALE)
	plate:SetPoint("BOTTOMRIGHT", PLATE_MARGIN.right * PLATE_SCALE, -PLATE_MARGIN.bottom * PLATE_SCALE)
	plate:SetFrameLevel(panel:GetFrameLevel()) -- Under the rows
	plate:SetAlpha(PLATE_ALPHA)

	local near, far = PLATE_CORNER / PLATE_SIZE, 1 - PLATE_CORNER / PLATE_SIZE
	local corner = PLATE_CORNER * PLATE_SCALE

	local function Piece(left, right, top, bottom)
		local texture = plate:CreateTexture(nil, "BACKGROUND")
		texture:SetTexture(PLATE_TEXTURE)
		texture:SetTexCoord(left, right, top, bottom)
		return texture
	end

	local topLeft = Piece(0, near, 0, near)
	topLeft:SetSize(corner, corner)
	topLeft:SetPoint("TOPLEFT")
	local topRight = Piece(far, 1, 0, near)
	topRight:SetSize(corner, corner)
	topRight:SetPoint("TOPRIGHT")
	local bottomLeft = Piece(0, near, far, 1)
	bottomLeft:SetSize(corner, corner)
	bottomLeft:SetPoint("BOTTOMLEFT")
	local bottomRight = Piece(far, 1, far, 1)
	bottomRight:SetSize(corner, corner)
	bottomRight:SetPoint("BOTTOMRIGHT")

	local top = Piece(near, far, 0, near)
	top:SetPoint("TOPLEFT", topLeft, "TOPRIGHT")
	top:SetPoint("BOTTOMRIGHT", topRight, "BOTTOMLEFT")
	local bottom = Piece(near, far, far, 1)
	bottom:SetPoint("TOPLEFT", bottomLeft, "TOPRIGHT")
	bottom:SetPoint("BOTTOMRIGHT", bottomRight, "BOTTOMLEFT")
	local left = Piece(0, near, near, far)
	left:SetPoint("TOPLEFT", topLeft, "BOTTOMLEFT")
	left:SetPoint("BOTTOMRIGHT", bottomLeft, "TOPRIGHT")
	local right = Piece(far, 1, near, far)
	right:SetPoint("TOPLEFT", topRight, "BOTTOMLEFT")
	right:SetPoint("BOTTOMRIGHT", bottomRight, "TOPRIGHT")
	local middle = Piece(near, far, near, far)
	middle:SetPoint("TOPLEFT", topLeft, "BOTTOMRIGHT")
	middle:SetPoint("BOTTOMRIGHT", bottomRight, "TOPLEFT")
end

-- Every menu and flyout made here, for combat to close (routesMenus:OnPlayerRegenDisabled)
local allPanels = {}

--[[
	One menu at a time, across every Gogo add-on (Style Guide → MENUS → Opening and Closing): every menu here
	(not a flyout, which goes with its menu) holds GogoMenuKitOwner while it shows, the one global every
	add-on's copy of Menu-Kit shares. Showing one closes, or makes inactive, whatever another add-on had open,
	and theirs closes this one the same way. The record has Menu-Kit's shape, so either side can close the
	other: { menu = true, blur, isOpen, isOver, contains(frame) } (Menu-Kit's Claim and Release)
]]
local function OwnerRecord(panel)
	local function Holds(frame)
		return frame ~= nil and (frame == panel or (panel.flyout ~= nil and frame == panel.flyout))
	end
	return {
		menu = true,
		blur = function()
			if panel.Blur then
				panel.Blur()
			end
			panel:Hide()
		end,
		isOpen = function()
			return panel:IsShown()
		end,
		isOver = function()
			return routes.IsCursorOver(panel) or routes.IsCursorOver(panel.flyout)
		end,
		contains = function(frame)
			return Holds(frame) or (frame ~= nil and frame.GetParent ~= nil and Holds(frame:GetParent()))
		end,
	}
end

local function Claim(record)
	local owner = GogoMenuKitOwner
	if owner == record then
		return
	end
	if owner and owner.blur then
		owner.blur()
	end
	GogoMenuKitOwner = record
end

local function Release(record)
	if GogoMenuKitOwner == record then
		GogoMenuKitOwner = nil
	end
end

local function NewPanel(name, level, strata)
	local panel = CreateFrame("Frame", name, UIParent)
	allPanels[#allPanels + 1] = panel
	local record = OwnerRecord(panel)
	panel:HookScript("OnShow", function(self)
		if not self.owner then -- A flyout, whose menu holds it (AddFlyout)
			Claim(record)
		end
	end)
	panel:HookScript("OnHide", function()
		Release(record)
	end)
	panel:SetFrameStrata(strata or "DIALOG")
	if level then
		panel:SetFrameLevel(level)
	end
	panel:SetClampedToScreen(true)
	panel:EnableMouse(true)
	panel:Hide()
	panel.rows = {}
	AddPlate(panel)
	tinsert(UISpecialFrames, name)
	return panel
end

-- Its rows come from panel.flyouts[entry.submenu], or panels.submenus on the arrow's menu
local function AddFlyout(panel, name)
	local flyout = NewPanel(name, panel:GetFrameLevel() + 20, panel:GetFrameStrata())
	panel.flyout, flyout.owner = flyout, panel
	panel:HookScript("OnHide", function()
		flyout:Hide()
	end)
	return flyout
end

local menu = NewPanel("PrettyWideQuestLogRouteMenu")
local submenu = AddFlyout(menu, "PrettyWideQuestLogRouteSubmenu")

--[[
	Also builds the world map's menu (Routes-Map-Menu.lua), the docked map's zone menu (Questie-Map.lua),
	the Rerouting bar's plate (Routes-Map-Reroute.lua) and the docked map's panel's plate (Quest-Map.lua)
]]
local panels = {
	menu = menu,
	submenu = submenu,
	submenus = {},
	NewPanel = NewPanel,
	AddFlyout = AddFlyout,
	AddPlate = AddPlate,
}
routes.arrowMenuPanels = panels

-- A key for a panel's rows that changes only when what they say does
function panels.EntriesKey(entries)
	local parts = {}
	for index, entry in ipairs(entries) do
		parts[index] = entry.kind
			.. "|"
			.. (entry.left or "")
			.. "|"
			.. (entry.right or "")
			.. "|"
			.. tostring(entry.disabled)
			.. "|"
			.. tostring(entry.checked)
	end
	return table.concat(parts, "\n")
end

--------------------------------------------------------------------------------
-- Laying it out
--------------------------------------------------------------------------------

local function Paint(fontString, text, colorKey, fontObject)
	if fontObject then
		fontString:SetFontObject(fontObject)
	end
	fontString:SetText(text or "")
	if type(colorKey) == "table" then -- { red, green, blue }, as a tooltip line's
		fontString:SetTextColor(unpack(colorKey))
	elseif colorKey then
		fontString:SetTextColor(ns.GetColorRGB(colorKey))
	end
	fontString:SetShown(text ~= nil)
end

-- How a row reads, or under the mouse its hover: the name brightened and the hover's right side
local function Dress(row, over)
	local look, hover = row.look, over and row.hover
	Paint(row.left, look.left, hover and "TEXT" or look.leftColor)
	if hover then
		Paint(row.right, hover.right, hover.rightColor)
	else
		Paint(row.right, look.right, look.rightColor)
	end
end

local OpenSubmenu, CloseSubmenu -- Below, once the rows are laid out

--[[
	Style Guide → MENUS → Sub-menus: a label opens its flyout once the cursor has rested on it FLYOUT_DELAY, so a
	sweep down the menu flashes nothing open, or at once on a click. While the cursor heads for an open flyout,
	inside the triangle from its last point on the label to the flyout's near corners (AIM_PAD past each), the
	rows it crosses neither light nor close the flyout, until it rests AIM_REST or leaves the triangle. Read
	from GetCursorPosition once a frame, so a controller's cursor gets it too (Menu-Kit's Menu:AimingAt)
]]
local FLYOUT_DELAY = 0.09
local AIM_PAD = 4
local AIM_REST = 0.25

local aimWatcher = CreateFrame("Frame")
aimWatcher:Hide()
local waitRow, waitStart -- A row the cursor is on that hasn't acted yet: a label waiting, or a row it aimed across
local aimPanel, aimRow, aimX, aimY -- The panel whose flyout is open, its label, and the cursor's last point on it
local lastMove, lastX, lastY = 0, nil, nil

local function Side(px, py, ax, ay, bx, by)
	return (px - bx) * (ay - by) - (ax - bx) * (py - by)
end

local function InTriangle(px, py, ax, ay, bx, by, cx, cy)
	-- A flat triangle holds no area, so nothing is inside it, not even the line it lies on
	if Side(cx, cy, ax, ay, bx, by) == 0 then
		return false
	end
	local d1 = Side(px, py, ax, ay, bx, by)
	local d2 = Side(px, py, bx, by, cx, cy)
	local d3 = Side(px, py, cx, cy, ax, ay)
	local negative = d1 < 0 or d2 < 0 or d3 < 0
	local positive = d1 > 0 or d2 > 0 or d3 > 0
	return not (negative and positive)
end

-- True while the cursor is on its way into panel's open flyout. In screen pixels, as GetCursorPosition reads
local function Aiming(panel)
	local flyout = panel.flyout
	if aimPanel ~= panel or not aimX or not (flyout and flyout:IsShown()) then
		return false
	end
	if GetTime() - lastMove >= AIM_REST then
		return false
	end
	local left, right, top, bottom = flyout:GetLeft(), flyout:GetRight(), flyout:GetTop(), flyout:GetBottom()
	if not (left and panel:GetLeft()) then
		return false
	end
	local scale = flyout:GetEffectiveScale()
	local nearX = (left > panel:GetLeft() and left or right) * scale
	local pad = AIM_PAD * scale
	local x, y = GetCursorPosition()
	return InTriangle(x, y, aimX, aimY, nearX, top * scale + pad, nearX, bottom * scale - pad)
end

-- What hovering a row does once it acts: its hover look, and its flyout opened or another's closed
local function Enter(row)
	row.highlight:SetAlpha(1)
	if row.hover then
		Dress(row, true)
	end
	local panel = row:GetParent()
	if row.submenu then
		OpenSubmenu(row)
	elseif panel.flyout then
		CloseSubmenu(panel)
	end
end

aimWatcher:SetScript("OnUpdate", function()
	local now = GetTime()
	local x, y = GetCursorPosition()
	if not lastX or math.abs(x - lastX) + math.abs(y - lastY) >= 1 then
		lastMove = now
	end
	lastX, lastY = x, y
	if aimRow and aimRow:IsVisible() and aimRow:IsMouseOver() then
		aimX, aimY = x, y
	end
	local row = waitRow
	if row then
		if not (row:IsVisible() and row:IsMouseOver()) then
			waitRow = nil
			row.highlight:SetAlpha(1)
		elseif Aiming(row:GetParent()) then
			waitStart = now -- A label's wait starts once the aim ends
		elseif not row.submenu or now - waitStart >= FLYOUT_DELAY then
			waitRow = nil
			Enter(row)
		end
	end
	if not waitRow and not (aimPanel and aimPanel.flyout and aimPanel.flyout:IsShown()) then
		aimWatcher:Hide()
	end
end)

local function Row(panel, index)
	local row = panel.rows[index]
	if not row then
		row = CreateFrame("Button", nil, panel)
		row:RegisterForClicks("LeftButtonUp")
		row.highlight = row:CreateTexture(nil, "HIGHLIGHT")
		row.highlight:SetAllPoints()
		local red, green, blue = ns.GetColorRGB("TITLE")
		row.highlight:SetColorTexture(red, green, blue, HIGHLIGHT_ALPHA)
		row.left = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		row.left:SetJustifyH("LEFT")
		row.left:SetWordWrap(false)
		row.right = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		row.right:SetJustifyH("RIGHT")
		row.right:SetWordWrap(false)
		row.arrow = row:CreateTexture(nil, "OVERLAY")
		row.arrow:SetTexture(ARROW_TEXTURE)
		-- A choice not picked keeps the check's room, empty
		row.check = row:CreateTexture(nil, "OVERLAY")
		row.check:SetTexture(CHECK_TEXTURE)
		row.line = row:CreateTexture(nil, "ARTWORK")
		row.line:SetHeight(1)
		row.line:SetPoint("LEFT", TEXT_INSET, 0)
		row.line:SetPoint("RIGHT", -TEXT_INSET, 0)
		red, green, blue = ns.GetColorRGB("SEPARATOR")
		row.line:SetColorTexture(red, green, blue, 0.35)
		row:SetScript("OnClick", function(self)
			if self.disabled then
				return
			elseif self.submenu then
				if waitRow == self then
					waitRow = nil
				end
				self.highlight:SetAlpha(1)
				OpenSubmenu(self)
			elseif self.action then
				self.action()
				ns.RefreshSettings()
				-- Another plate decides in OnAction: close, or repaint for entry.keepOpen
				if panel.OnAction then
					panel.OnAction(self)
				else
					routes.RefreshArrowMenu()
				end
			end
		end)
		--[[
			A flyout's label opens it after FLYOUT_DELAY, any other row closes it at once, its own rows leave it
			open; a row the cursor crosses on its way into the open flyout waits, unlit, until the aim ends
		]]
		row:SetScript("OnEnter", function(self)
			local aiming = Aiming(panel)
			if not self.submenu and not aiming then
				Enter(self)
				return
			end
			if aiming then
				self.highlight:SetAlpha(0)
			end
			waitRow, waitStart = self, GetTime()
			aimWatcher:Show()
		end)
		row:SetScript("OnLeave", function(self)
			self.highlight:SetAlpha(1)
			if self.hover then
				Dress(self, false)
			end
		end)
		row:SetScript("OnDragStart", function(self)
			if self.drag and not self.disabled then
				routes.DragArrowFromMenu()
			end
		end)
		panel.rows[index] = row
	end
	row:Show()
	return row
end

--[[
	Style Guide → MENUS: a group's label sits SPACE.GROUP above instead of ROW_PAD; a flyout's label is a
	row like any other, so every row to click is the same height; a label is told apart by its gold alone.
	Rows past maxHeight go in columns (a continent's zones, Questie-Map.lua)
]]
local function Layout(panel, entries)
	local width, y = MIN_WIDTH, PANEL_INSET
	local rows = panel.rows
	local heights = {}
	panel.submenuRows = {}
	local hasArrows = false
	for _, entry in ipairs(entries) do
		hasArrows = hasArrows or entry.submenu ~= nil
	end
	for index, entry in ipairs(entries) do
		local row = Row(panel, index)
		local kind = entry.kind
		local clickable = kind == "action"
			or kind == "toggle"
			or kind == "choice"
			or entry.submenu ~= nil
			or entry.action ~= nil
		-- A gray row (entry.disabled) does nothing
		if entry.disabled then
			clickable = false
		end
		row.disabled = entry.disabled
		row.highlight:SetShown(clickable)
		row:EnableMouse(clickable or entry.drag)
		if entry.drag then
			row:RegisterForDrag("LeftButton")
		else
			row:RegisterForDrag()
		end
		row.drag = entry.drag
		row.line:SetShown(kind == "separator")
		row.arrow:Hide()
		row.check:Hide()
		row.hover = entry.hover
		row.submenu = entry.submenu
		if entry.submenu then
			panel.submenuRows[entry.submenu] = row
		end
		local height
		if kind == "separator" or kind == "spacer" then
			Paint(row.left, nil)
			Paint(row.right, nil)
			height = kind == "spacer" and SPACE.GROUP or SPACE.NEAR
		else
			row.left:SetFontObject(kind == "header" and "GameFontNormal" or "GameFontHighlight")
			row.right:SetFontObject("GameFontHighlight")
			local leftColor = entry.disabled and "MUTED"
				or entry.leftColor
				or (kind == "header" or kind == "section") and "TITLE"
				or kind == "hint" and "INFO"
				or "TEXT"
			local rightColor = entry.disabled and "MUTED" or entry.rightColor or (kind == "hint" and "INFO") or "TEXT"
			row.look = { left = entry.left, leftColor = leftColor, right = entry.right, rightColor = rightColor }
			local _, size = row.left:GetFont()
			local above = ROW_PAD
			if kind == "section" and not entry.submenu then
				local before = entries[index - 1]
				above = (before == nil or before.kind == "spacer") and ROW_PAD or SPACE.GROUP
			end
			row.above = above
			height = (size or 12) + above + ROW_PAD
			-- Measured on one line first, to see whether it fits
			row.left:SetWordWrap(false)
			row.left:SetWidth(0)
			-- The hover's right side measured too, so the remove mark never crowds the name
			local rightWidth = 0
			if row.hover then
				Dress(row, true)
				rightWidth = row.right:GetStringWidth() or 0
			end
			Dress(row, false)
			if entry.right then
				rightWidth = math.max(rightWidth, row.right:GetStringWidth() or 0)
			end
			local textWidth = row.left:GetStringWidth() or 0
			local arrowSize = size or 12
			local arrowRoom = hasArrows and SPACE.LINE + arrowSize or 0
			local rightRoom = (rightWidth > 0 or entry.submenu) and SPACE.GROUP + rightWidth or 0
			-- entry.checkRoom keeps a choice's check room, to line up with choices above
			local indent = (entry.indent or 0) * OPTION_INDENT
			local checkRoom = (kind == "choice" or entry.checkRoom) and arrowSize + SPACE.LINE or 0
			local textLeft = TEXT_INSET + indent + checkRoom
			local insets = 2 * (TEXT_INSET + ROW_INSET) + arrowRoom + indent + checkRoom
			--[[
				A wrapping row: a sentence WRAP_WIDTH wide, or a name too long for MAX_WIDTH in what's left beside
				its right side, as many lines tall as it takes, its first line at the top
			]]
			local wrapWidth = entry.wrap and WRAP_WIDTH or nil
			if not wrapWidth and textWidth + rightRoom + insets > MAX_WIDTH then
				wrapWidth = MAX_WIDTH - rightRoom - insets
			end
			row.left:ClearAllPoints()
			row.right:ClearAllPoints()
			row.arrow:ClearAllPoints()
			row.arrow:SetSize(arrowSize, arrowSize)
			if wrapWidth then
				row.left:SetWordWrap(true)
				row.left:SetWidth(wrapWidth)
				--[[
					Laid out again at that width. The same text set again is skipped and keeps its one-line layout,
					cut off with "…", so it's cleared first
				]]
				local text = row.left:GetText()
				row.left:SetText("")
				row.left:SetText(text)
				row.left:SetPoint("TOPLEFT", textLeft, -above)
				row.right:SetPoint("TOPRIGHT", -(TEXT_INSET + arrowRoom), -above)
				row.arrow:SetPoint("TOPRIGHT", -TEXT_INSET, -above)
				textWidth = math.min(textWidth, wrapWidth)
				height = math.max(height, (row.left:GetStringHeight() or 0) + above + ROW_PAD)
			else
				-- Centered on the line, not the row, so a label's extra room is all above it
				local drop = (above - ROW_PAD) / 2
				row.left:SetPoint("LEFT", textLeft, -drop)
				row.right:SetPoint("RIGHT", -(TEXT_INSET + arrowRoom), -drop)
				row.arrow:SetPoint("RIGHT", -TEXT_INSET, -drop)
			end
			row.arrow:SetShown(entry.submenu ~= nil)
			if kind == "choice" then
				row.check:ClearAllPoints()
				row.check:SetSize(arrowSize, arrowSize)
				row.check:SetPoint("RIGHT", row.left, "LEFT", -SPACE.LINE, 0)
				row.check:SetShown(entry.checked == true)
				row.check:SetDesaturated(entry.disabled == true)
			end
			width = math.max(width, math.min(textWidth + rightRoom + insets, MAX_WIDTH))
			if row.hover and routes.IsCursorOver(row) then
				Dress(row, true)
			end
		end
		row:SetHeight(height)
		heights[index] = height
		y = y + height
	end
	for index = #entries + 1, #rows do
		rows[index]:Hide()
	end
	width = math.ceil(width)
	local columns = panel.maxHeight and y + PANEL_INSET > panel.maxHeight
	local x, columnY, tallest = 0, PANEL_INSET, PANEL_INSET
	for index = 1, #entries do
		local row, height = rows[index], heights[index]
		if columns and columnY > PANEL_INSET and columnY + height + PANEL_INSET > panel.maxHeight then
			x, columnY = x + width, PANEL_INSET
		end
		row:ClearAllPoints()
		if columns then
			row:SetPoint("TOPLEFT", panel, "TOPLEFT", x + ROW_INSET, -columnY)
			row:SetWidth(width - 2 * ROW_INSET)
		else
			row:SetPoint("TOPLEFT", panel, "TOPLEFT", ROW_INSET, -columnY)
			row:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -ROW_INSET, -columnY)
		end
		columnY = columnY + height
		tallest = math.max(tallest, columnY)
	end
	panel:SetSize(x + width, tallest + PANEL_INSET)
end

-- Actions rebound every time: a new plan makes new tasks and counts under unchanged text
local function Fill(panel, entries, key)
	if key ~= panel.shownKey then
		panel.shownKey = key
		Layout(panel, entries)
	end
	for index, entry in ipairs(entries) do
		panel.rows[index].action = entry.action
		panel.rows[index].keepOpen = entry.keepOpen
	end
end

-- Right of its panel, or left where the screen hasn't the room
local function PlaceSubmenu(row, owner, flyout)
	flyout:ClearAllPoints()
	-- From the row's edge, which sits ROW_INSET inside the panel's
	local offset = ROW_INSET - FLYOUT_OVERLAP
	-- So the flyout's first row stays level with a label's text
	local top = FLYOUT_RISE - ((row.above or ROW_PAD) - ROW_PAD)
	local right = owner:GetRight() or 0
	local scale = owner:GetEffectiveScale() / UIParent:GetEffectiveScale()
	if (right - FLYOUT_OVERLAP + flyout:GetWidth()) * scale > UIParent:GetWidth() then
		flyout:SetPoint("TOPRIGHT", row, "TOPLEFT", -offset, top)
	else
		flyout:SetPoint("TOPLEFT", row, "TOPRIGHT", offset, top)
	end
end

function OpenSubmenu(row)
	local owner = row:GetParent()
	local flyout = owner.flyout
	if not flyout then
		return
	end
	local entries, key = (owner.flyouts or panels.submenus)[row.submenu]()
	if #entries == 0 then
		CloseSubmenu(owner)
		return
	end
	if flyout.name ~= row.submenu then
		CloseSubmenu(owner) -- Another label's: its highlight goes, and the rows are laid out afresh
	end
	if not flyout:IsShown() then
		flyout.shownKey = nil
	end
	flyout.name = row.submenu
	Fill(flyout, entries, key or panels.EntriesKey(entries))
	PlaceSubmenu(row, owner, flyout)
	flyout:Show()
	row:LockHighlight()
	-- The safe triangle starts from where the cursor is now, if it's on the label
	if aimRow ~= row then
		aimPanel, aimRow = owner, row
		aimX, aimY = nil, nil
		if row:IsMouseOver() then
			aimX, aimY = GetCursorPosition()
		end
	end
	aimWatcher:Show()
end

-- The panel's flyout, the arrow's menu's where none is named
function CloseSubmenu(owner)
	owner = owner or menu
	for _, row in pairs(owner.submenuRows or {}) do
		row:UnlockHighlight()
	end
	if owner.flyout then
		owner.flyout.name = nil
		owner.flyout:Hide()
	end
	if aimPanel == owner then
		aimPanel, aimRow, aimX, aimY = nil, nil, nil, nil
	end
end

panels.Fill, panels.OpenSubmenu, panels.CloseSubmenu = Fill, OpenSubmenu, CloseSubmenu

--[[
	A line that opens a menu beside it as a label opens its flyout, overlapping it the same way: the Quest
	Arrow's Options line opens its menu so (Routes-Arrow-Menu.lua)
]]
panels.PlaceFlyout = function(row, flyout)
	PlaceSubmenu(row, row, flyout)
end

--[[
	A window's Options line, as Good to Go's Buff Duty window draws its own: a row as tall as a menu's, its
	label in blue TEXT_INSET in from the row's edge, Menu-Kit's chevron at its right, and a menu row's
	highlight under the cursor. The owner places it and sets what hover and a click do
]]
panels.LINE_TEXT_INSET = TEXT_INSET

function panels.AddOptionsLine(parent, label)
	local line = CreateFrame("Button", nil, parent)
	line:RegisterForClicks("LeftButtonUp")
	line.highlight = line:CreateTexture(nil, "HIGHLIGHT")
	line.highlight:SetAllPoints()
	local red, green, blue = ns.GetColorRGB("TITLE")
	line.highlight:SetColorTexture(red, green, blue, HIGHLIGHT_ALPHA)
	line.left = line:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	line.left:SetJustifyH("LEFT")
	line.left:SetWordWrap(false)
	line.left:SetPoint("LEFT", TEXT_INSET, 0)
	line.left:SetText(label)
	line.left:SetTextColor(ns.GetColorRGB("INFO"))
	local _, size = line.left:GetFont()
	size = size or 12
	line.arrow = line:CreateTexture(nil, "OVERLAY")
	line.arrow:SetTexture(ARROW_TEXTURE)
	line.arrow:SetSize(size, size)
	line.arrow:SetPoint("RIGHT", -TEXT_INSET, 0)
	line:SetHeight(size + 2 * ROW_PAD)
	-- Its label, the gap a label leaves before its arrow, and the arrow, inside the text insets
	line.minWidth = math.ceil((line.left:GetStringWidth() or 0) + SPACE.GROUP + size + 2 * TEXT_INSET)
	line:Hide()
	return line
end

--------------------------------------------------------------------------------
-- Opening on a Rest or a Click
--------------------------------------------------------------------------------

--[[
	Nothing opens on a passing cursor (Style Guide → MENUS → Opening and Closing): a menu off the Quest Arrow,
	a map marker, a button or a line opens once the cursor rests on it, REST_OPEN seconds with under
	REST_TRAVEL points of travel in each REST_SAMPLE, or at once on a Left-Click. Read from GetCursorPosition,
	so a controller's cursor rests too. One wait at a time; leaving the thing cancels it
]]
local REST_OPEN = 0.3
local REST_SAMPLE = 0.1
local REST_TRAVEL = 7

local restWatcher = CreateFrame("Frame")
restWatcher:Hide()
local restTarget, RestOpen, RestIsOver, restOnPress
local restStill, restSample, restX, restY, restPressed = 0, 0, 0, 0, false

local function CursorPoints()
	local x, y = GetCursorPosition()
	local scale = UIParent:GetEffectiveScale()
	return x / scale, y / scale
end

local function StopRest()
	restWatcher:Hide()
	restTarget, RestOpen, RestIsOver = nil, nil, nil
end

restWatcher:SetScript("OnUpdate", function(_, elapsed)
	if not (restTarget and restTarget:IsVisible() and RestIsOver(restTarget)) then
		StopRest()
		return
	end
	local pressed = IsMouseButtonDown("LeftButton")
	if restOnPress and pressed and not restPressed then
		local Open = RestOpen
		StopRest()
		Open()
		return
	end
	restPressed = pressed
	restStill, restSample = restStill + elapsed, restSample + elapsed
	if restSample >= REST_SAMPLE then
		local x, y = CursorPoints()
		if math.abs(x - restX) + math.abs(y - restY) >= REST_TRAVEL then
			restStill = 0
		end
		restX, restY, restSample = x, y, 0
	end
	if restStill >= REST_OPEN then
		local Open = RestOpen
		StopRest()
		Open()
	end
end)

--[[
	Waits for the cursor to rest on target, then runs open. isOver reads whether the cursor is still on it
	(routes.IsCursorOver by default); onPress false leaves a Left-Click to the thing's own OnClick, as the Quest
	Arrow's, whose Left-drag moves it
]]
function routes.OpenOnRest(target, open, isOver, onPress)
	restTarget, RestOpen, RestIsOver = target, open, isOver or routes.IsCursorOver
	restOnPress = onPress ~= false
	restStill, restSample, restPressed = 0, 0, IsMouseButtonDown("LeftButton")
	restX, restY = CursorPoints()
	restWatcher:Show()
end

function routes.CancelRest(target)
	if target == nil or target == restTarget then
		StopRest()
	end
end

--------------------------------------------------------------------------------
-- Combat
--------------------------------------------------------------------------------

-- The owner of the handler below (Core.lua's EVENTS)
ns.routesMenus = {}

-- As combat starts every menu closes and the Quest Arrow goes inactive, once; a rest or a click opens it again mid-fight
function ns.routesMenus:OnPlayerRegenDisabled()
	StopRest()
	for _, panel in ipairs(allPanels) do
		panel:Hide()
	end
	if routes.BlurArrow then
		routes.BlurArrow()
	end
end
