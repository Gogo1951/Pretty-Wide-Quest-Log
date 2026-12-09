local _, ns = ...
local L = ns.L
local LAYOUT = ns.LAYOUT
local GetColor = ns.GetColor

--[[
	Whether the client has an XML template (the window's frame and panes, Forever-Quest-Log.lua): true or
	false, or nil on a client with no call to ask
]]
function ns.HasTemplate(template)
	if C_XMLUtil and C_XMLUtil.GetTemplateInfo then
		return C_XMLUtil.GetTemplateInfo(template) ~= nil
	end
end

-- The quest log window's title: the print line's colors (ns.BuildPrintLine), the other way round ("Quest Log // PWQL")
function ns.BuildWindowTitle()
	return GetColor("TEXT")
		.. QUEST_LOG
		.. "|r "
		.. GetColor("SEPARATOR")
		.. "//"
		.. "|r "
		.. GetColor("INFO")
		.. L["ADDON_SHORT_NAME"]
		.. "|r"
end

--[[
	Snaps a window height to whole list rows, between the default height and the bottom of the screen
	(the window grows downward from its top edge). Heights are in the window's own units, which its
	scale stretches, so the screen's measures are divided by it
]]
function ns.ClampHeight(frame, height, rowHeight)
	local base = LAYOUT.BASE_HEIGHT
	height = base + math.floor((height - base) / rowHeight + 0.5) * rowHeight

	local scale = frame:GetScale()
	local top = frame:GetTop() or (UIParent:GetHeight() / scale)
	local maximumHeight = math.max(base, top - LAYOUT.MINIMUM_BOTTOM_CLAMP / scale)
	if height > maximumHeight then
		height = base + math.floor((maximumHeight - base) / rowHeight) * rowHeight
	end
	return math.max(height, base)
end

--[[
	A grip in the window's bottom-right corner for dragging it taller. applyHeight(height) resizes the
	window and getHeight() returns its height now; the height it's dragged to is saved when the drag ends.
	frame.isResizing is set while it's being dragged
]]
function ns.CreateResizeGrip(frame, applyHeight, getHeight)
	local grip = CreateFrame("Button", nil, frame)
	grip:SetSize(16, 16)
	grip:SetFrameLevel(frame:GetFrameLevel() + 10)
	grip:SetPoint("BOTTOMRIGHT", -LAYOUT.GRIP_INSET, LAYOUT.GRIP_INSET)
	grip:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
	grip:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
	grip:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")

	-- Hovering it opens a small menu on the map menu's plate (Routes-Map-Menu.lua): its name, then the drag
	grip:SetScript("OnEnter", function(self)
		ns.routes.OpenMapMenu(self, "resize", function()
			local rows = ns.routes.MapMenuRows()
			rows:AddLine(QUEST_LOG)
			rows:AddHints({ { L["ROUTES_CLICK_DRAG"], L["RESIZE_ACTION"] } })
			rows:MakeHeader()
			return rows.entries
		end)
	end)

	local startY, startHeight
	local function StopSizing(self)
		if not startY then
			return
		end
		startY = nil
		frame.isResizing = nil
		self:SetScript("OnUpdate", nil)
		ns.db.global.height = getHeight()
	end

	grip:SetScript("OnMouseDown", function(self)
		ns.routes.CloseMapMenu()
		local _, y = GetCursorPosition()
		startY, startHeight = y / frame:GetEffectiveScale(), getHeight()
		frame.isResizing = true
		self:SetScript("OnUpdate", function(this)
			if not IsMouseButtonDown("LeftButton") then
				StopSizing(this) -- The mouse-up went somewhere else
				return
			end
			local _, cursorY = GetCursorPosition()
			applyHeight(startHeight + (startY - cursorY / frame:GetEffectiveScale()))
		end)
	end)
	grip:SetScript("OnMouseUp", StopSizing)
	grip:SetScript("OnHide", StopSizing)

	return grip
end

--------------------------------------------------------------------------------
-- Window Buttons
--------------------------------------------------------------------------------

local SOLID_TEXTURE = "Interface\\Buttons\\WHITE8X8"
local BUTTON_FILL_ALPHA = 0.8 -- Black, as Zone Info's box, a little see-through over the window's art
local BUTTON_BORDER_ALPHA = 0.5 -- The separator gray, softened so the gold label leads
local BUTTON_HOVER_ALPHA = 0.15 -- The label's gold, washed over the fill under the mouse

--[[
	Every button in the quest log window, the toolbar line's and the bottom line's: a dark fill inside a
	thin gray border, its label in gold (gray while disabled), the fill lit gold under the mouse. Blizzard's
	BackdropTemplate draws the fill and border; the caller sets the click. Each is listed in ns.windowButtons
	for the window's look (Quest-Log-Skins.lua)
]]
ns.windowButtons = {}
function ns.CreateWindowButton(parent, text, width, height)
	local border = LAYOUT.WINDOW_BUTTON_BORDER
	local button = CreateFrame("Button", nil, parent, "BackdropTemplate")
	ns.windowButtons[#ns.windowButtons + 1] = button
	button:SetSize(width or LAYOUT.BUTTON_WIDTH, height or LAYOUT.BUTTON_HEIGHT)
	button:SetBackdrop({
		bgFile = SOLID_TEXTURE,
		edgeFile = SOLID_TEXTURE,
		edgeSize = border,
		insets = { left = border, right = border, top = border, bottom = border },
	})
	button:SetBackdropColor(0, 0, 0, BUTTON_FILL_ALPHA)
	local r, g, b = ns.GetColorRGB("SEPARATOR")
	button:SetBackdropBorderColor(r, g, b, BUTTON_BORDER_ALPHA)

	local hover = button:CreateTexture(nil, "HIGHLIGHT")
	hover:SetPoint("TOPLEFT", border, -border)
	hover:SetPoint("BOTTOMRIGHT", -border, border)
	r, g, b = ns.GetColorRGB("TITLE")
	hover:SetColorTexture(r, g, b, BUTTON_HOVER_ALPHA)

	-- GameFontNormal's gold is the palette's TITLE gold (FFD100)
	button:SetNormalFontObject(ns.AreaFont("window", "GameFontNormal"))
	button:SetDisabledFontObject(ns.AreaFont("window", "GameFontDisable"))
	button:SetText(text)
	button:SetPushedTextOffset(1, -1) -- Blizzard's own buttons' press
	return button
end

--------------------------------------------------------------------------------
-- List Buttons
--------------------------------------------------------------------------------

local function CreateListButton(parent, labels)
	local button = ns.CreateWindowButton(parent, labels[1], nil, LAYOUT.TOOLBAR_CONTROL_HEIGHT)
	button.labels = labels
	return button
end

--[[
	Expand All / Collapse All and Track All / Untrack All, side by side on the toolbar line. The caller
	anchors the first and sets their clicks and labels. Both take one width, fitting the longest label
	in this locale, so neither changes size as its label switches. That's measured the first time they
	show, once the font is sure to be loaded
]]
function ns.CreateListButtons(parent)
	local expandButton = CreateListButton(parent, { L["EXPAND_ALL"], L["COLLAPSE_ALL"] })
	local trackButton = CreateListButton(parent, { L["TRACK_ALL"], L["UNTRACK_ALL"] })
	trackButton:SetPoint("LEFT", expandButton, "RIGHT", LAYOUT.LIST_BUTTONS_GAP, 0)

	local buttons = { expandButton, trackButton }
	local fitted
	local function FitWidth()
		if fitted then
			return
		end
		fitted = true
		local width = 0
		for _, button in ipairs(buttons) do
			local current = button:GetText()
			for _, label in ipairs(button.labels) do
				button:SetText(label)
				width = math.max(width, button:GetTextWidth() + LAYOUT.LABEL_PADDING)
			end
			button:SetText(current)
		end
		for _, button in ipairs(buttons) do
			button:SetWidth(width)
		end
	end
	expandButton:HookScript("OnShow", FitWidth)
	trackButton:HookScript("OnShow", FitWidth)

	return expandButton, trackButton
end
