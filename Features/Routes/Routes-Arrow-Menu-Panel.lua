local ADDON_NAME, ns = ...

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
local OPTION_INDENT = SPACE.LINE -- A switch, a choice or a task sits this far further in than a label (entry.indent)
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

--[[
	A plate with rows on it: the menu, and the flyout its Route, Show or Ignored label opens beside it
	(submenu), drawn over the menu. Escape closes both
]]
local function NewPanel(name, level, strata)
	local panel = CreateFrame("Frame", name, UIParent)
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

local menu = NewPanel("PrettyWideQuestLogRouteMenu")
local submenu = NewPanel("PrettyWideQuestLogRouteSubmenu", menu:GetFrameLevel() + 20)
menu:HookScript("OnHide", function()
	submenu:Hide()
end)

--[[
	What the menus read back: the two plates, filling one with rows, and the flyout's opening and closing; and
	making a plate of its own, as the world map's menu does (Routes-Map-Menu.lua), or just the plate, as the
	map's Rerouting bar has (Routes-Map-Reroute.lua)
]]
local panels = { menu = menu, submenu = submenu, submenus = {}, NewPanel = NewPanel, AddPlate = AddPlate }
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
	if type(colorKey) == "table" then -- A color of its own, { red, green, blue }, as a tooltip line's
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
		-- A choice's check, on the left of its name; a choice not picked keeps the room, empty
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
				OpenSubmenu(self)
			elseif self.action then
				self.action()
				ns.RefreshSettings()
				-- The arrow's menu shows what the click changed; a plate of its own may close instead
				if panel.OnAction then
					panel.OnAction()
				else
					routes.RefreshArrowMenu()
				end
			end
		end)
		--[[
			On the menu, a flyout's label opens it and any other row closes it, as a dropdown's submenu does;
			the flyout's own rows leave it open
		]]
		row:SetScript("OnEnter", function(self)
			if self.hover then
				Dress(self, true)
			end
			-- An item's row shows the game's tooltip for it (Zone-Info.lua)
			if self.itemID then
				GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
				GameTooltip:SetItemByID(self.itemID)
				GameTooltip:Show()
			elseif self.tooltip then
				-- A gray row says why it can't be used now: its name in gold, the reason under it
				GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
				GameTooltip:SetText(self.tooltip.title, ns.GetColorRGB("TITLE"))
				GameTooltip:AddLine(self.tooltip.body, 1, 1, 1, true)
				GameTooltip:Show()
			end
			if self.submenu then
				OpenSubmenu(self)
			elseif panel == menu then
				CloseSubmenu()
			end
		end)
		row:SetScript("OnLeave", function(self)
			if self.hover then
				Dress(self, false)
			end
			if GameTooltip:IsOwned(self) then
				GameTooltip:Hide()
			end
		end)
		row:SetScript("OnHide", function(self)
			if GameTooltip:IsOwned(self) then
				GameTooltip:Hide()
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
	Sizes the menu to its rows, PANEL_INSET above the first and below the last: each as tall as a line and
	ROW_PAD above and below, 28 tall in all, a group's label SPACE.GROUP above instead to set its group apart
	(ROW_PAD where a spacer already does or it opens the plate), the spacers SPACE.GROUP and the
	separators SPACE.NEAR. A label that opens a flyout is a row like any other, so every row to click is the
	same height. Every row is the same size of type; a label is told apart by its gold alone. No panel is wider
	than MAX_WIDTH: a row's name that would make it so wraps, its right side level with the first line. On a
	plate with a flyout's label, every row's right side ends at the arrow column (ARROW_TEXTURE)
]]
local function Layout(panel, entries)
	local width, y = MIN_WIDTH, PANEL_INSET
	local rows = panel.rows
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
		-- A gray row (entry.disabled) does nothing, but keeps the mouse for its tooltip saying why
		if entry.disabled then
			clickable = false
		end
		row.disabled = entry.disabled
		row.tooltip = entry.tooltip
		row.highlight:SetShown(clickable)
		row:EnableMouse(clickable or entry.drag or entry.itemID ~= nil or entry.tooltip ~= nil)
		if entry.drag then
			row:RegisterForDrag("LeftButton")
		else
			row:RegisterForDrag()
		end
		row.drag = entry.drag
		row.itemID = entry.itemID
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
			-- A label that opens a flyout (Route, Show, Ignored) is a row to use, as tall as the rows it opens
			if kind == "section" and not entry.submenu then
				local before = entries[index - 1]
				above = (before == nil or before.kind == "spacer") and ROW_PAD or SPACE.GROUP
			end
			row.above = above
			height = (size or 12) + above + ROW_PAD
			-- Measured on one line first, to see whether it fits
			row.left:SetWordWrap(false)
			row.left:SetWidth(0)
			-- As wide as its widest look: the hover's right side measured too, so Put Back never crowds the name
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
			-- Set in: a switch, choice or task by OPTION_INDENT a level, and a choice past its check's room
			local indent = (entry.indent or 0) * OPTION_INDENT
			local checkRoom = kind == "choice" and arrowSize + SPACE.LINE or 0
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
				row.left:SetText(row.left:GetText()) -- Laid out again at that width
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
		row:ClearAllPoints()
		row:SetPoint("TOPLEFT", panel, "TOPLEFT", ROW_INSET, -y)
		row:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -ROW_INSET, -y)
		y = y + height
	end
	for index = #entries + 1, #rows do
		rows[index]:Hide()
	end
	panel:SetSize(math.ceil(width), y + PANEL_INSET)
end

-- Lays a panel out again where what its rows say has changed; their actions always, as a new plan makes new tasks
local function Fill(panel, entries, key)
	if key ~= panel.shownKey then
		panel.shownKey = key
		Layout(panel, entries)
	end
	for index, entry in ipairs(entries) do
		panel.rows[index].action = entry.action
	end
end

--[[
	The flyout beside its label (Route, Show or Ignored), overlapping the menu by FLYOUT_OVERLAP and its first
	row level with the label: to the right of the menu, or to the left where the screen hasn't the room. The
	label keeps its highlight while it's open
]]
local function PlaceSubmenu(row)
	submenu:ClearAllPoints()
	-- From the row's edge, which sits ROW_INSET inside the menu's
	local offset = ROW_INSET - FLYOUT_OVERLAP
	-- Down by the label's room above it past ROW_PAD, so the flyout's first row stays level with its text
	local top = FLYOUT_RISE - ((row.above or ROW_PAD) - ROW_PAD)
	local right = menu:GetRight() or 0
	local scale = menu:GetEffectiveScale() / UIParent:GetEffectiveScale()
	if (right - FLYOUT_OVERLAP + submenu:GetWidth()) * scale > UIParent:GetWidth() then
		submenu:SetPoint("TOPRIGHT", row, "TOPLEFT", -offset, top)
	else
		submenu:SetPoint("TOPLEFT", row, "TOPRIGHT", offset, top)
	end
end

function OpenSubmenu(row)
	local entries, key = panels.submenus[row.submenu]()
	if #entries == 0 then
		CloseSubmenu()
		return
	end
	if submenu.name ~= row.submenu then
		CloseSubmenu() -- Another label's: its highlight goes, and the rows are laid out afresh
	end
	if not submenu:IsShown() then
		submenu.shownKey = nil
	end
	submenu.name = row.submenu
	Fill(submenu, entries, key)
	PlaceSubmenu(row)
	submenu:Show()
	row:LockHighlight()
end

function CloseSubmenu()
	for _, row in pairs(menu.submenuRows or {}) do
		row:UnlockHighlight()
	end
	submenu.name = nil
	submenu:Hide()
end

panels.Fill, panels.OpenSubmenu, panels.CloseSubmenu = Fill, OpenSubmenu, CloseSubmenu
