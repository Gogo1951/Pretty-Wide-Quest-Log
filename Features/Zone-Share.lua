local _, ns = ...
local L = ns.L

local LAYOUT = ns.LAYOUT

-- Every client: the Share Quests button on a zone name in the quest list, acting through each client's Zone-Actions file.

--------------------------------------------------------------------------------
-- Share Quests
--------------------------------------------------------------------------------

--[[
	One of the window's buttons (Window.lua), moved onto whichever zone name the mouse is over and hidden as the
	mouse leaves both, unless its menu is open. Its parent is that row, so it hides along with the row too
]]
local button = ns.CreateWindowButton(UIParent, L["SHARE_QUESTS"], nil, LAYOUT.ZONE_SHARE_BUTTON_HEIGHT)
-- In the quest list's copies of the fonts (Fonts.lua), as it sits on the list's zone names
button:SetNormalFontObject(ns.AreaFont("list", "GameFontNormalSmall"))
button:SetDisabledFontObject(ns.AreaFont("list", "GameFontDisableSmall"))
button:SetMotionScriptsWhileDisabled(true) -- Its menu says why it's gray
button:Hide()
ns.zoneShareButton = button

local menuOpen = false

local function Hovered(frame)
	return frame:IsVisible() and frame:IsMouseOver()
end

local function CanShare()
	return IsInGroup() and not ns.sharingQuests
end

button:SetScript("OnUpdate", function(self)
	local enabled = CanShare()
	if self:IsEnabled() ~= enabled then
		self:SetEnabled(enabled)
	end
end)

local function CloseMenu()
	if menuOpen then
		ns.routes.CloseMapMenu()
	end
end

--[[
	Shares only the zone's quests the game lets you share that someone in the group doesn't have yet
	(ns.PartyNeedsQuest), one every ns.GetShareInterval() seconds. When everyone has them all, it says so
]]
button:SetScript("OnClick", function(self)
	ns.routes.CancelRest(self)
	CloseMenu()
	PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON)
	local zoneTitle = self.zoneTitle
	local shareable = ns.ShareableZoneQuests(zoneTitle)
	local questIDs = #shareable > 0 and ns.QuestsPartyNeeds(shareable) or shareable
	if #questIDs == 0 and #shareable > 0 then
		ns:PrintMessage(L["CHAT_SHARING_ZONE_PARTY_HAS"]:format(zoneTitle))
		return
	end
	ns:PrintMessage(ns.BuildSharePrint(#questIDs, zoneTitle))
	if #questIDs == 0 then
		return
	end
	ns.ShareQuests(questIDs)
	self:SetEnabled(false)
end)

local function MenuText()
	if IsInGroup() then
		return L["SHARE_ZONE_QUESTS_TOOLTIP"]:format(ns.GetShareInterval())
	end
	return ERR_NOT_IN_GROUP
end

local function HideUnlessHovered()
	if not (menuOpen or Hovered(button) or (button.row and Hovered(button.row))) then
		button:Hide()
	end
end

button:SetScript("OnEnter", function(self)
	ns.routes.OpenNoteMenu(self, self.zoneTitle, L["SHARE_QUESTS"], MenuText, function()
		menuOpen = false
		HideUnlessHovered()
	end, function()
		menuOpen = true
	end)
end)

button:SetScript("OnLeave", HideUnlessHovered)

-- On a zone name's row as the mouse comes over it, at the row's right edge
function ns.ShowZoneShareButton(row, zoneTitle)
	if button.row ~= row or button.zoneTitle ~= zoneTitle then
		CloseMenu()
	end
	button.row, button.zoneTitle = row, zoneTitle
	button:SetParent(row)
	button:SetFrameLevel(row:GetFrameLevel() + 3)
	button:ClearAllPoints()
	button:SetPoint("RIGHT", row, "RIGHT", -2, 0)
	button:SetWidth(button:GetTextWidth() + LAYOUT.ZONE_SHARE_BUTTON_PADDING)
	button:SetEnabled(CanShare())
	button:Show()
end

-- As the mouse leaves the row, unless it went onto the button or the button's menu is open
function ns.HideZoneShareButton(row)
	if button.row == row and not menuOpen and not Hovered(button) then
		button:Hide()
	end
end

--[[
	After a row is redrawn: the button stays only while the row under the mouse is a zone, or while its menu is
	open and the row is still that zone's
]]
function ns.UpdateZoneShareButton(row, zoneTitle)
	if zoneTitle and Hovered(row) then
		ns.ShowZoneShareButton(row, zoneTitle)
	elseif button.row == row and not (menuOpen and button.zoneTitle == zoneTitle) then
		button:Hide()
	end
end
