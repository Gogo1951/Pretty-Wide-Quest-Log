local _, ns = ...

--[[
	Every client: the quest log window's look (ns.QuestLogLook), set each time it opens and as Sleek Black
	Borders is switched. Under ElvUI with its quest skin on, ElvUI's own handlers skin the window the first
	time it opens. Otherwise Sleek Black Borders (sleekBorders) swaps the portrait frame's art for a flat dark
	fill inside thin black borders, and gives the buttons, the search box and the panes 1-point black
	borders; switched off, the portrait frame comes back. Under every look the map's panel keeps the Quest
	Arrow menu's plate and the game's own close button, as Good to Go's Buff Duty window does (Quest-Map.lua):
	a window with the plate's slanted corners never takes ElvUI's close button
]]

local SPACE = ns.LAYOUT.SPACE
local frame = ns.questLogFrame

--------------------------------------------------------------------------------
-- ElvUI
--------------------------------------------------------------------------------

-- ElvUI's Skins module while its Blizzard skins and their quest skin are both on, else nil
local function ElvUISkins()
	local E = type(ElvUI) == "table" and ElvUI[1]
	if not E then
		return
	end
	local private = type(E.private) == "table" and E.private.skins
	local blizzard = type(private) == "table" and private.blizzard
	if not (type(blizzard) == "table" and blizzard.enable and blizzard.quest) then
		return
	end
	return E.GetModule and E:GetModule("Skins", true) or nil
end

-- Which look the window has: "ElvUI", "Sleek Black" or "Blizzard" (the options and Diagnostics read it)
function ns.QuestLogLook()
	if ElvUISkins() then
		return "ElvUI"
	end
	return (ns.db and ns.db.profile.sleekBorders) and "Sleek Black" or "Blizzard"
end

-- Opaque in the skin's own color. ElvUI keeps customBackdropAlpha through its color updates
local function MakeOpaque(backdrop)
	if not (backdrop.GetBackdropColor and backdrop.SetBackdropColor) then
		return
	end
	local r, g, b = backdrop:GetBackdropColor()
	if not r then
		return
	end
	backdrop.customBackdropAlpha = 1
	backdrop:SetBackdropColor(r, g, b, 1)
end

--[[
	The panes' slim bars are Blizzard's MinimalScrollBar, which ElvUI styles with HandleTrimScrollBar where
	it has it; HandleScrollBar, for the older bars, otherwise
]]
local function HandleScrollBar(skins, bar)
	if not bar then
		return
	end
	if skins.HandleTrimScrollBar then
		skins:HandleTrimScrollBar(bar)
	elseif skins.HandleScrollBar then
		skins:HandleScrollBar(bar)
	end
end

-- Skipped where ElvUI's frame handler already styled it
local function HandleCloseButton(skins, button)
	if button and skins.HandleCloseButton and not button.isSkinned then
		skins:HandleCloseButton(button)
	end
end

--[[
	Once, the first time the window opens: ElvUI's portrait frame handler (its plain frame handler where it
	has none), its Transparent backdrop made opaque, as see-through it lets whatever sits behind the window,
	Questie's tracker say, show through the quest text, then ElvUI's button, edit box, scroll bar and close
	button handlers on the window's own pieces. The portrait ring goes with the frame's art; the book icon
	in it is faded out as ElvUI fades its own frames' portraits
]]
local function SkinWithElvUI(skins)
	if ns.questLogElvUISkinned then
		return
	end
	ns.questLogElvUISkinned = true

	if skins.HandlePortraitFrame then
		skins:HandlePortraitFrame(frame)
	elseif skins.HandleFrame then
		skins:HandleFrame(frame, true)
	end
	MakeOpaque(frame.backdrop or frame)
	local portrait = frame.PortraitContainer or frame.portrait or frame.Portrait
	if portrait then
		portrait:SetAlpha(0)
	end

	if skins.HandleButton then
		for _, button in ipairs(ns.windowButtons) do
			skins:HandleButton(button, true)
		end
		if ns.zoneShareButton then
			skins:HandleButton(ns.zoneShareButton, true)
		end
	end
	if frame.searchBox and skins.HandleEditBox then
		skins:HandleEditBox(frame.searchBox)
	end
	HandleScrollBar(skins, frame.listPane.scrollBar)
	HandleScrollBar(skins, frame.detailsPane.scrollBar)
	HandleCloseButton(skins, frame.CloseButton)
end

--------------------------------------------------------------------------------
-- Sleek Black Borders
--------------------------------------------------------------------------------

local BLACK = { 0, 0, 0, 1 }
local DARK_GRAY = { 0.25, 0.25, 0.25, 1 }
local WINDOW_FILL = { 0.06, 0.06, 0.06, 1 }
local BUTTON_FILL = { 0, 0, 0, 0.8 } -- As the window's own buttons (ns.CreateWindowButton)
local SEARCH_BOX_LEFT = SPACE.TIGHT -- The box reaches this far left of the search box, clear of its magnifier

--[[
	Each piece's sleek parts, built the first time the look is switched on: art, Blizzard's art it hides
	(shown, the art it hid, comes back with the look off), and added, its own fill and border lines
]]
local pieces = {}
local sleekOn = false

local function TextureRegions(target, keep)
	local art = {}
	for _, region in ipairs({ target:GetRegions() }) do
		if region:GetObjectType() == "Texture" and region ~= keep then
			art[#art + 1] = region
		end
	end
	return art
end

local function NewPiece(art)
	local piece = { art = art, shown = {}, added = {} }
	pieces[#pieces + 1] = piece
	return piece
end

local function AddTexture(piece, target, layer, sublevel, color)
	local texture = target:CreateTexture(nil, layer, nil, sublevel)
	texture:SetColorTexture(unpack(color))
	texture:Hide()
	piece.added[#piece.added + 1] = texture
	return texture
end

local function AddFill(piece, target, color, reachLeft)
	local fill = AddTexture(piece, target, "BACKGROUND", -8, color)
	fill:SetPoint("TOPLEFT", -(reachLeft or 0), 0)
	fill:SetPoint("BOTTOMRIGHT")
end

-- A 1-point line round the target, inset points inside its edges, its left side reachLeft points further out
local function AddRing(piece, target, inset, color, reachLeft)
	local left = inset - (reachLeft or 0)

	local top = AddTexture(piece, target, "BORDER", 1, color)
	top:SetPoint("TOPLEFT", left, -inset)
	top:SetPoint("TOPRIGHT", -inset, -inset)
	top:SetHeight(1)

	local bottom = AddTexture(piece, target, "BORDER", 1, color)
	bottom:SetPoint("BOTTOMLEFT", left, inset)
	bottom:SetPoint("BOTTOMRIGHT", -inset, inset)
	bottom:SetHeight(1)

	local leftSide = AddTexture(piece, target, "BORDER", 1, color)
	leftSide:SetPoint("TOPLEFT", left, -inset)
	leftSide:SetPoint("BOTTOMLEFT", left, inset)
	leftSide:SetWidth(1)

	local rightSide = AddTexture(piece, target, "BORDER", 1, color)
	rightSide:SetPoint("TOPRIGHT", -inset, -inset)
	rightSide:SetPoint("BOTTOMRIGHT", -inset, inset)
	rightSide:SetWidth(1)
end

--[[
	The window: every piece of the portrait frame's art (its textures, its NineSlice border with the
	portrait ring, the portrait), or the dialog backdrop and book icon on a client without the template,
	swapped for a flat dark fill inside a black edge, a dark gray line and a black edge, outside in
]]
local function BuildWindow()
	local art = TextureRegions(frame)
	art[#art + 1] = frame.NineSlice
	art[#art + 1] = frame.PortraitContainer
	local piece = NewPiece(art)
	AddFill(piece, frame, WINDOW_FILL)
	AddRing(piece, frame, 0, BLACK)
	AddRing(piece, frame, 1, DARK_GRAY)
	AddRing(piece, frame, 2, BLACK)
end

-- A pane: its inset border art hidden, its dark background kept, inside a black edge
local function BuildPane(pane)
	local art = TextureRegions(pane, pane.Bg)
	art[#art + 1] = pane.NineSlice
	AddRing(NewPiece(art), pane, 0, BLACK)
end

-- The search box: its rounded art hidden and its magnifier kept, on a dark fill inside a black edge
local function BuildSearchBox(searchBox)
	local piece = NewPiece({ searchBox.Left, searchBox.Middle, searchBox.Right })
	AddFill(piece, searchBox, BUTTON_FILL, SEARCH_BOX_LEFT)
	AddRing(piece, searchBox, 0, BLACK, SEARCH_BOX_LEFT)
end

-- Share Quests (Zone-Share.lua), Blizzard's red button: its art hidden and its highlight kept, as the window's buttons
local function BuildShareButton(button)
	local piece = NewPiece(TextureRegions(button, button:GetHighlightTexture()))
	AddFill(piece, button, BUTTON_FILL)
	AddRing(piece, button, 0, BLACK)
end

local function Build()
	BuildWindow()
	BuildPane(frame.listPane)
	BuildPane(frame.detailsPane)
	if frame.searchBox then
		BuildSearchBox(frame.searchBox)
	end
	if ns.zoneShareButton then
		BuildShareButton(ns.zoneShareButton)
	end
end

-- The window's own buttons already have a 1-point border (ns.CreateWindowButton): it turns black, or back
local buttonBorders = {}
local function SetButtonBorders(on)
	for _, button in ipairs(ns.windowButtons) do
		if on then
			buttonBorders[button] = buttonBorders[button] or { button:GetBackdropBorderColor() }
			button:SetBackdropBorderColor(unpack(BLACK))
		elseif buttonBorders[button] then
			button:SetBackdropBorderColor(unpack(buttonBorders[button]))
		end
	end
end

local built
local function SetSleek(on)
	if on == sleekOn then
		return
	end
	sleekOn = on
	if on and not built then
		built = true
		Build()
	end

	for _, piece in ipairs(pieces) do
		for _, art in pairs(piece.art) do
			if on then
				piece.shown[art] = art:IsShown()
				art:Hide()
			elseif piece.shown[art] then
				art:Show()
			end
		end
		for _, texture in ipairs(piece.added) do
			texture:SetShown(on)
		end
	end
	SetButtonBorders(on)
end

--------------------------------------------------------------------------------
-- Applying
--------------------------------------------------------------------------------

-- ElvUI's skin where it's on (it can't be taken off), else Sleek Black Borders on or off
function ns.ApplyQuestLogLook()
	local skins = ElvUISkins()
	if skins then
		SkinWithElvUI(skins)
		return
	end
	SetSleek(ns.db.profile.sleekBorders and true or false)
end

-- ElvUI's settings and Skins module are ready only after this add-on loads, and a profile change may switch the look, so it's checked at each opening
frame:HookScript("OnShow", ns.ApplyQuestLogLook)
