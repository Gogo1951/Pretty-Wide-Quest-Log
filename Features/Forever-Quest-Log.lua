local _, ns = ...
local L = ns.L

-- Every client: the two-pane quest log as a window of its own (ns.LAYOUT).

--[[
	Built at once rather than on the Quest Log switch, which only decides whether the window takes over the
	quest log key and Blizzard's quest log openings (ToggleQuestLog, the tracker, ShowUIPanel)
]]
ns.questLogIsOwnWindow, ns.hasWideQuestLog = true, true

local LAYOUT = ns.LAYOUT
local SPACE = LAYOUT.SPACE
local BASE_WIDTH, BASE_HEIGHT, PANE_TOP, ROW_HEIGHT =
	LAYOUT.BASE_WIDTH, LAYOUT.BASE_HEIGHT, LAYOUT.PANE_TOP, LAYOUT.QUEST_ROW_HEIGHT
local DEFAULT_POINT = { "TOPLEFT", "UIParent", "TOPLEFT", 0, -104 }

--[[
	Shared with the list and details files: the quest shown in the details, and a quest opened from
	elsewhere that the list should bring into view
]]
local state = {}
ns.questLog = state

local currentHeight

--------------------------------------------------------------------------------
-- Window
--------------------------------------------------------------------------------

local BOOK_ICON = "Interface\\QuestFrame\\UI-QuestLog-BookIcon"
local PORTRAIT_TITLE_Y = -5 -- Where Blizzard's portrait frames set their title text, on the title bar

--[[
	Blizzard's portrait window, the frame Good to Go's Restock List uses: its dark frame with the book icon in
	the portrait ring, its title bar and its close button. ButtonFrameTemplate builds on the same frame and
	adds a single inset and a button bar, which this window lays out its own way, so it isn't used. A client
	without the template (the Diagnostics API checks list it) gets a dark dialog frame with the book icon in
	its corner instead
]]
local hasPortraitFrame = ns.HasTemplate("PortraitFrameTemplate") ~= false
local frame = CreateFrame(
	"Frame",
	"PrettyWideQuestLogFrame",
	UIParent,
	hasPortraitFrame and "PortraitFrameTemplate" or "BackdropTemplate"
)
ns.questLogFrame = frame
frame:Hide()
frame:SetSize(BASE_WIDTH, BASE_HEIGHT)
frame:SetPoint(unpack(DEFAULT_POINT))
frame:SetFrameStrata("MEDIUM")
frame:SetToplevel(true)
frame:EnableMouse(true)
frame:SetMovable(true)
frame:SetClampedToScreen(true)
frame:RegisterForDrag("LeftButton")
tinsert(UISpecialFrames, frame:GetName())

if hasPortraitFrame then
	-- The template's call where the client has it, else its portrait texture by the older key
	if frame.SetPortraitToAsset then
		frame:SetPortraitToAsset(BOOK_ICON)
	else
		local portrait = (frame.PortraitContainer and frame.PortraitContainer.portrait) or frame.portrait
		if portrait and SetPortraitToTexture then
			SetPortraitToTexture(portrait, BOOK_ICON)
		elseif portrait then
			portrait:SetTexture(BOOK_ICON)
		end
	end
else
	frame:SetBackdrop({
		bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background-Dark",
		edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
		tile = true,
		tileSize = 32,
		edgeSize = 32,
		insets = { left = 11, right = 12, top = 12, bottom = 11 },
	})
	local bookIcon = frame:CreateTexture(nil, "ARTWORK")
	bookIcon:SetTexture(BOOK_ICON)
	bookIcon:SetSize(PANE_TOP - 2 * SPACE.NEAR, PANE_TOP - 2 * SPACE.NEAR)
	bookIcon:SetPoint("TOPLEFT", SPACE.NEAR, -SPACE.NEAR)
end

--[[
	The title, centered on the title bar, on the template's own title text where it has one. The window's
	own lines are in the window's copies of the fonts (Fonts.lua)
]]
local windowTitle = (frame.TitleContainer and frame.TitleContainer.TitleText)
	or frame.TitleText
	or frame:CreateFontString(nil, "OVERLAY")
windowTitle:SetFontObject(ns.AreaFont("window", "GameFontHighlight"))
windowTitle:ClearAllPoints()
windowTitle:SetPoint("TOP", frame, "TOP", 0, hasPortraitFrame and PORTRAIT_TITLE_Y or -SPACE.GROUP)
windowTitle:SetText(ns.BuildWindowTitle())

-- The template's close button, closing only this window; a client without it gets one under the same key (Quest-Log-Skins.lua)
local closeButton = frame.CloseButton
if not closeButton then
	closeButton = CreateFrame("Button", nil, frame, "UIPanelCloseButtonNoScripts")
	closeButton:SetPoint("TOPRIGHT", -SPACE.LINE, -SPACE.LINE)
	frame.CloseButton = closeButton
end
closeButton:SetScript("OnClick", function()
	frame:Hide()
end)

--[[
	The two dark inset panes under the toolbar line: the quest list's on the left and the quest details' on
	the right (Forever-Quest-List.lua and Forever-Quest-Details.lua put what they show on them). Their
	height follows the window's
]]
local PANE_TEMPLATE = (ns.HasTemplate("InsetFrameTemplate3") ~= false) and "InsetFrameTemplate3" or "InsetFrameTemplate"
local function CreatePane(left, width)
	local pane = CreateFrame("Frame", nil, frame, PANE_TEMPLATE)
	pane:SetPoint("TOPLEFT", left, -PANE_TOP)
	pane:SetPoint("BOTTOMLEFT", left, LAYOUT.PANE_BOTTOM)
	pane:SetWidth(width)
	return pane
end
frame.listPane = CreatePane(LAYOUT.LIST_LEFT, LAYOUT.LIST_WIDTH)
frame.detailsPane = CreatePane(LAYOUT.DETAIL_LEFT, LAYOUT.DETAIL_WIDTH)

-- On the toolbar line, at its right end
local questCountText = frame:CreateFontString(nil, "OVERLAY")
questCountText:SetFontObject(ns.AreaFont("window", "GameFontNormalSmall"))
questCountText:SetPoint("RIGHT", frame, "TOPRIGHT", -SPACE.GROUP, LAYOUT.TOOLBAR_Y)

-- Moved by dragging its title bar
frame:SetScript("OnDragStart", function(self)
	local _, y = GetCursorPosition()
	if (self:GetTop() - y / self:GetEffectiveScale()) <= PANE_TOP then
		self:StartMoving()
	end
end)
--[[
	Saved by its top left corner, whatever point the drag left it held by, so a change of height grows the
	window downward from where the player put its title bar
]]
local function HoldByTopLeft()
	local left, top = frame:GetLeft(), frame:GetTop()
	if not (left and top) then
		return
	end
	frame:ClearAllPoints()
	frame:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", left, top)
	ns.db.global.point = { "TOPLEFT", "UIParent", "BOTTOMLEFT", left, top }
end

frame:SetScript("OnDragStop", function(self)
	self:StopMovingOrSizing()
	HoldByTopLeft()
end)

--------------------------------------------------------------------------------
-- Buttons along the bottom
--------------------------------------------------------------------------------

-- The window's own button look, as the toolbar line's (ns.CreateWindowButton)
local function CreateBottomButton(text, width, onClick)
	local button = ns.CreateWindowButton(frame, text, width)
	button:SetScript("OnClick", onClick)
	return button
end

local function ForSelectedQuest(action)
	return function()
		if state.selectedQuestID then
			action(state.selectedQuestID)
		end
	end
end

-- Says on hover why a Share Quest button is grayed out when the player isn't in a party
local function ExplainShareButton(button)
	button:SetMotionScriptsWhileDisabled(true)
	button:HookScript("OnEnter", function(self)
		if not self:IsEnabled() and not IsInGroup() then
			GameTooltip:SetOwner(self, "ANCHOR_TOP")
			GameTooltip_SetTitle(GameTooltip, ERR_NOT_IN_GROUP)
			GameTooltip:Show()
		end
	end)
	button:HookScript("OnLeave", GameTooltip_Hide)
end

--[[
	The quest's own actions at the right end of the line under the panes, left to right Track, Share Quest
	and Abandon Quest, built from the right; the Turn-In total has the left end (Turn-In-Line.lua). The
	close button and Escape close the window
]]
local abandonButton = CreateBottomButton(ABANDON_QUEST, nil, ForSelectedQuest(ns.AskToAbandonQuest))
abandonButton:SetPoint("RIGHT", frame, "BOTTOMRIGHT", -LAYOUT.BOTTOM_LINE_INSET, LAYOUT.BUTTON_Y)

local shareButton = CreateBottomButton(SHARE_QUEST, nil, ForSelectedQuest(ns.ShareQuest))
shareButton:SetPoint("RIGHT", abandonButton, "LEFT", -LAYOUT.BUTTON_GAP, 0)
ExplainShareButton(shareButton)

local trackButton = CreateBottomButton(TRACK_QUEST_ABBREV, 125, ForSelectedQuest(ns.ToggleTracking))
trackButton:SetPoint("RIGHT", shareButton, "LEFT", -LAYOUT.BUTTON_GAP, 0)

-- Say why the button is grayed out for quests Questie can't track
trackButton:SetMotionScriptsWhileDisabled(true)
trackButton:SetScript("OnEnter", function(self)
	if self.untrackable and state.selectedQuestID then
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddLine(L["QUESTIE_CANNOT_TRACK"], ns.GetColorRGB("TEXT"))
		GameTooltip:AddLine(ns.QuestieCannotShowText(state.selectedQuestID), nil, nil, nil, true)
		GameTooltip:Show()
	end
end)
trackButton:SetScript("OnLeave", GameTooltip_Hide)

--[[
	What can be done with a quest right now, for the buttons below and the list's right-click menu
	(Forever-Quest-List.lua): whether it's tracked and trackable, and whether Track, Share and Abandon are
	enabled. A quest the game has disabled for the session can't be shared, abandoned or newly tracked
]]
function ns.QuestActions(questID)
	local disabled = ns.IsQuestDisabledForSession(questID)
	local tracked, trackable = ns.IsTracked(questID), ns.CanTrack(questID)
	return {
		tracked = tracked,
		trackable = trackable,
		canTrack = not InCombatLockdown()
			and trackable
			and ((tracked and ns.CanRemoveQuestWatch()) or (not tracked and not disabled)),
		canShare = not disabled and ns.IsPushableQuest(questID) and IsInGroup(),
		canAbandon = not disabled and ns.CanAbandonQuest(questID),
	}
end

local function UpdateButtons()
	local questID = state.selectedQuestID
	if not questID then
		abandonButton:Disable()
		shareButton:Disable()
		trackButton:Disable()
		return
	end

	local actions = ns.QuestActions(questID)
	abandonButton:SetEnabled(actions.canAbandon)
	shareButton:SetEnabled(actions.canShare)
	trackButton:SetText(actions.tracked and UNTRACK_QUEST_ABBREV or TRACK_QUEST_ABBREV)
	trackButton:SetEnabled(actions.canTrack)
	trackButton.untrackable = not actions.trackable
end

--------------------------------------------------------------------------------
-- Refreshing
--------------------------------------------------------------------------------

-- The most quests the log holds: the client's own count where it has the call, else Blizzard's constant, else Classic Era's 20
local function MaximumQuests()
	if C_QuestLog.GetMaxNumQuestsCanAccept then
		return C_QuestLog.GetMaxNumQuestsCanAccept()
	end
	return tonumber(MAX_QUESTLOG_QUESTS) or 20
end

--[[
	Blizzard's "Quests: N/M" in the palette: its label in gold, and the count in light yellow, its own
	color codes (white for the maximum) swapped for it, the quest count red over the limit
]]
local COUNT_TEMPLATE = ns.GetColor("TITLE")
	.. (QUEST_LOG_COUNT_TEMPLATE:gsub("|c%x%x%x%x%x%x%x%x", ns.GetColor("VALUE")))

local function UpdateCount(questCount)
	local maximumQuests = MaximumQuests()
	local color = (questCount > maximumQuests) and RED_FONT_COLOR_CODE or ns.GetColor("VALUE")
	questCountText:SetFormattedText(COUNT_TEMPLATE, color, questCount, maximumQuests)
end

--[[
	How wide the count is at its widest, a full log ("Quests: 25/25"), so the toolbar line keeps clear of it
	whatever it says (Quest-Map.lua). Measured with the count's own font, once that's loaded
]]
function frame.WidestQuestCountWidth()
	local current, maximumQuests = questCountText:GetText(), MaximumQuests()
	questCountText:SetFormattedText(COUNT_TEMPLATE, ns.GetColor("VALUE"), maximumQuests, maximumQuests)
	local width = questCountText:GetStringWidth()
	questCountText:SetText(current or "")
	return width
end

local function UpdateAll(resetScroll)
	if not frame:IsShown() then
		return
	end

	UpdateCount(ns.UpdateQuestList())
	ns.DisplayQuestDetails(resetScroll)
	UpdateButtons()
end

function ns.ShowQuest(questID)
	state.selectedQuestID = questID
	state.scrollToQuestID = questID

	local headerIndex = ns.GetHeaderIndexForQuest(questID)
	local header = headerIndex and ns.GetQuestLogEntry(headerIndex)
	if header and header.isCollapsed then
		ns.SetQuestZoneCollapsed(headerIndex, false)
	end

	if frame:IsShown() then
		UpdateAll(true)
	else
		frame:Show()
	end
end

-- QUEST_LOG_UPDATE comes in bursts, so repaint at most once a frame
local updatePending
function ns.RequestUpdate()
	if updatePending or not frame:IsShown() then
		return
	end
	updatePending = true
	C_Timer.After(0, function()
		updatePending = nil
		UpdateAll()
	end)
end

function ns:OnQuestLogUpdate()
	ns.RequestUpdate()
end

function ns:OnQuestWatchListChanged()
	ns.RequestUpdate()
end

function ns:OnQuestAccepted()
	ns.RequestUpdate()
end

function ns:OnQuestRemoved()
	ns.RequestUpdate()
end

function ns:OnQuestTurnedIn()
	ns.RequestUpdate()
end

-- A party member's quests changing changes the party count on the quest list's rows
function ns:OnUnitQuestLogChanged(unit)
	if unit == "player" or (ns.IsReadable(unit) and unit and unit:find("^party")) then
		ns.RequestUpdate()
	end
end

function ns:OnGroupRosterUpdate()
	ns.RequestUpdate() -- The buttons, and the party counts on the rows
end

function ns:OnPlayerLevelUp()
	ns.RequestUpdate()
end

-- The current zone's mark moves; the zones keep their order until the window closes
function ns:OnZoneChangedNewArea()
	ns.RequestUpdate()
end

-- Close When Combat Starts. The window isn't protected, so it can close in combat; open, its tracking controls grey out
function ns:OnPlayerRegenDisabled()
	if ns.db.profile.closeInCombat and frame:IsShown() then
		frame:Hide()
	end
	ns.RequestUpdate()
end

-- The owner of this file's handler for an event other files handle too (Core.lua)
ns.questLogWindow = {}

-- The tracking controls come back once combat ends
function ns.questLogWindow:OnPlayerRegenEnabled()
	ns.RequestUpdate()
end

--------------------------------------------------------------------------------
-- Resizing
--------------------------------------------------------------------------------

local function ApplyHeight(height)
	height = ns.ClampHeight(frame, height or BASE_HEIGHT, ROW_HEIGHT)
	if height == currentHeight then
		return
	end
	currentHeight = height

	frame:SetHeight(height)
	-- The panes follow the window's height by their anchors; what's inside them is sized to fit
	local paneHeight = height - LAYOUT.PANE_INSET
	ns.SetQuestListHeight(paneHeight)
	ns.SetQuestDetailsHeight(paneHeight)
end

ns.CreateResizeGrip(frame, ApplyHeight, function()
	return currentHeight
end)

--------------------------------------------------------------------------------
-- Showing and hiding
--------------------------------------------------------------------------------

--[[
	Blizzard's windows that open on the left of the screen (a quest giver, gossip, a vendor, a trainer,
	the character pane and so on) open on top of this one. So the two make way for each other, as
	Blizzard's own windows do: this one closes when one of those opens, and closes any that are open when it opens
	(out of combat, when Blizzard allows it). Bags aren't such windows, so they're left alone, as is Blizzard's
	own quest log on Classic Era, TBC and Mists while this window takes over from it (Classic-Quest-Log-Key.lua).
	The panel this one last closed for is remembered until the next frame (ns.WasClosedForPanel)
]]
local LEFT_PANEL_AREAS = { "left", "doublewide" }
local closedForPanel
hooksecurefunc("ShowUIPanel", function(panel)
	if (not frame:IsShown()) or not panel or (panel == frame) or ns.IsTakenOverPanel(panel) then
		return
	end
	local layout = UIPanelWindows[panel:GetName() or ""]
	local area = (layout and layout.area) or panel:GetAttribute("UIPanelLayout-area")
	if tContains(LEFT_PANEL_AREAS, area) then
		frame:Hide()
		closedForPanel = panel
		C_Timer.After(0, function()
			closedForPanel = nil
		end)
	end
end)

-- Whether this window closed for the panel in this same frame, so its opener can tell a close from an open
function ns.WasClosedForPanel(panel)
	return panel ~= nil and closedForPanel == panel
end

local function CloseLeftPanels()
	if InCombatLockdown() then
		return
	end
	for _, area in ipairs(LEFT_PANEL_AREAS) do
		local panel = GetUIPanel(area)
		if panel and panel ~= frame then
			ns.TrackerTaintStep("Window opened: HideUIPanel", HideUIPanel, panel)
		end
	end
end

--[[
	The saved height is applied every time the window opens rather than when it loads, because the
	screen size and UI scale aren't settled then and the clamp to the screen would cut it short. The
	saved value is left alone, so a smaller screen only shrinks the window, not the setting
]]
local headersOpened
frame:SetScript("OnShow", function()
	ns.TrackerTaintStep("Window opened")
	CloseLeftPanels()
	PlaySound(SOUNDKIT.IG_QUEST_LOG_OPEN)
	frame:SetScale(ns.db.global.scale)
	ApplyHeight(ns.db.global.height)
	if not headersOpened then
		headersOpened = true
		ns.ExpandAllZones()
	end
	UpdateAll(true)
end)

frame:SetScript("OnHide", function()
	ns.TrackerTaintStep("Window closed")
	state.scrollToQuestID = nil
	ns.ResetZoneOrder() -- Sorted afresh next time the window opens
	PlaySound(SOUNDKIT.IG_QUEST_LOG_CLOSE)
	StaticPopup_Hide("ABANDON_QUEST")
	StaticPopup_Hide("ABANDON_QUEST_WITH_ITEMS")
end)

local function Toggle()
	frame:SetShown(not frame:IsShown())
end
ns.ToggleQuestLogWindow = Toggle -- The quest log key's button (Quest-Log-Key.lua)

function ns.ResetWindow()
	-- Height and point have no default, so clearing restores them; AceDB fills plain defaults only at load
	ns.db.global.height, ns.db.global.point = nil, nil
	ns.db.global.scale = ns.DATABASE_DEFAULTS.global.scale
	ns.db.global.mapScale = ns.DATABASE_DEFAULTS.global.mapScale
	frame:SetScale(ns.db.global.scale)
	if ns.hasQuestMap then
		ns.ApplyMapScale()
	end
	frame:ClearAllPoints()
	frame:SetPoint(unpack(DEFAULT_POINT))
	ApplyHeight(BASE_HEIGHT)
end

-- The docked map is the window's child, so it scales with it; the height is clamped to the screen again
function ns.ApplyWindowScale()
	frame:SetScale(ns.db.global.scale)
	if frame:IsShown() then
		currentHeight = nil
		ApplyHeight(ns.db.global.height)
	end
end

-- After a settings change: zones re-sort rather than keeping the order the window opened with
function ns.RefreshQuestLog()
	ns.ResetZoneOrder()
	ns.RequestUpdate()
end

--------------------------------------------------------------------------------
-- Saved Variables
--------------------------------------------------------------------------------

--[[
	The saved position, the quest log takeover (Forever-Quest-Log-Key.lua, Classic-Quest-Log-Key.lua), and a refresh whenever Questie's tracker updates
	(untracking from its own menu doesn't always touch Blizzard's watch list). Core calls this once saved
	variables have loaded
]]
function ns:OnDatabaseReady()
	frame:SetScale(ns.db.global.scale)
	ApplyHeight(BASE_HEIGHT)

	if ns.wideQuestLogActive then
		ns.TakeOverQuestLog()
	end

	local point = ns.db.global.point
	if point then
		frame:ClearAllPoints()
		frame:SetPoint(point[1], UIParent, point[3], point[4], point[5])
		if point[1] ~= "TOPLEFT" or point[3] ~= "BOTTOMLEFT" then -- MIGRATION (remove after 2026-12-13): spots released builds saved by other points
			HoldByTopLeft()
		end
	end

	local tracker = ns.ImportQuestieModule("QuestieTracker")
	if tracker and type(tracker.Update) == "function" then
		hooksecurefunc(tracker, "Update", function()
			ns.RequestUpdate()
		end)
	end
end
