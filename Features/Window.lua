local ADDON_NAME, ns = ...
local L = ns.L
local LAYOUT = ns.LAYOUT
local GetColor = ns.GetColor

local ART_PATH_PREFIX = "Interface/AddOns/" .. ADDON_NAME .. "/Includes/Images/PWQL_"
local TOP_SPLIT = 0.5
local STRIP_SOURCE = 8 -- Pixels of the middle piece the widening strip is cut from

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
	Returns Layout(height) and Hide(). The widening strip is cut from the middle piece's last pixels, so both its
	seams continue the art; only the plain lower half of each upper piece stretches as the window grows
]]
function ns.CreateWindowArt(frame, sublevel)
	local pieces = {}
	for _, column in ipairs({
		{ "Left", 3, 0, 256 },
		{ "Mid", 259, 0, 256 },
		{ "Mid", 515, 1 - STRIP_SOURCE / 256, LAYOUT.EXTRA_WIDTH },
		{ "Right", 515 + LAYOUT.EXTRA_WIDTH, 0, 256 },
	}) do
		local name, x, left, width = unpack(column)
		for _, row in ipairs({ "Top", "Bot" }) do
			local count = (row == "Top") and 2 or 1
			for piece = 1, count do
				local region = frame:CreateTexture(nil, "ARTWORK", nil, sublevel)
				region:SetTexture(ART_PATH_PREFIX .. row .. name)
				region:SetWidth(width)
				if count == 1 then
					region:SetTexCoord(left, 1, 0, 1)
				elseif piece == 1 then
					region:SetTexCoord(left, 1, 0, TOP_SPLIT)
				else
					region:SetTexCoord(left, 1, TOP_SPLIT, 1)
				end
				pieces[#pieces + 1] = { region = region, x = x, row = row, piece = piece }
			end
		end
	end

	local function Hide()
		for _, art in ipairs(pieces) do
			art.region:Hide()
		end
	end

	local function Layout(height)
		local extra = height - LAYOUT.BASE_HEIGHT
		for _, art in ipairs(pieces) do
			art.region:ClearAllPoints()
			if art.row == "Top" then
				if art.piece == 1 then
					art.region:SetHeight(256 * TOP_SPLIT)
					art.region:SetPoint("TOPLEFT", frame, "TOPLEFT", art.x, 0)
				else
					art.region:SetHeight(256 * (1 - TOP_SPLIT) + extra)
					art.region:SetPoint("TOPLEFT", frame, "TOPLEFT", art.x, -256 * TOP_SPLIT)
				end
			else
				art.region:SetHeight(256)
				art.region:SetPoint("TOPLEFT", frame, "TOPLEFT", art.x, -(height - 257))
			end
		end
	end

	return Layout, Hide
end

-- Whole list rows, from the default height to the screen's bottom; the screen's measures are divided by the window's scale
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

-- Called as a drag of the grip below ends, for whatever waits on the window's final size (Mists-Quest-Portrait.lua)
function ns.OnWindowResizeStopped() end

-- applyHeight(height) resizes, getHeight() reads; the dragged height is saved as the drag ends; frame.isResizing meanwhile
function ns.CreateResizeGrip(frame, applyHeight, getHeight)
	local grip = CreateFrame("Button", nil, frame)
	grip:SetSize(16, 16)
	grip:SetFrameLevel(frame:GetFrameLevel() + 10)
	grip:SetPoint(
		"BOTTOMRIGHT",
		-(LAYOUT.ART_INSET_RIGHT + LAYOUT.GRIP_INSET),
		LAYOUT.ART_INSET_BOTTOM + LAYOUT.GRIP_INSET
	)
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
		ns.OnWindowResizeStopped()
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
-- List Buttons
--------------------------------------------------------------------------------

local function CreateListButton(parent, labels)
	local button = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
	button:SetSize(LAYOUT.BUTTON_WIDTH, LAYOUT.BUTTON_HEIGHT)
	button:SetText(labels[1])
	button.labels = labels
	return button
end

-- One width for both, fitting the longest label, so neither resizes as its label switches; measured on first show, once the font is loaded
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
		local width = LAYOUT.BUTTON_WIDTH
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
