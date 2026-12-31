local _, ns = ...
local L = ns.L

-- Every client: a quest ID line that opens the quest's Wowhead address, ready to copy.

--------------------------------------------------------------------------------
-- Wowhead Link
--------------------------------------------------------------------------------

-- The quest's Wowhead address, selected and kept as it is, ready to copy
StaticPopupDialogs.PRETTYWIDEQUESTLOG_WOWHEAD = {
	text = L["WOWHEAD_LINK_COPY"],
	button1 = CLOSE,
	hasEditBox = true,
	editBoxWidth = 288,
	OnShow = function(self, url)
		local editBox = self.GetEditBox and self:GetEditBox() or self.editBox
		editBox:SetText(url)
		editBox:HighlightText()
		editBox:SetFocus()
	end,
	EditBoxOnTextChanged = function(editBox, url)
		if editBox:GetText() ~= url then
			editBox:SetText(url)
			editBox:HighlightText()
		end
	end,
	EditBoxOnEnterPressed = function()
		StaticPopup_Hide("PRETTYWIDEQUESTLOG_WOWHEAD")
	end,
	EditBoxOnEscapePressed = function()
		StaticPopup_Hide("PRETTYWIDEQUESTLOG_WOWHEAD")
	end,
	timeout = 0,
	whileDead = true,
	hideOnEscape = true,
}

--[[
	Makes a quest ID line in the quest details or the quest giver window clickable: hovering it opens a
	small menu on the map menu's plate (Routes-Map-Menu.lua), and clicking it shows the quest's Wowhead
	address. getQuestID returns the quest it shows, read only while the line is showing. Returns the
	button, for a line that moves to another parent
]]
function ns.LinkQuestIDToWowhead(parent, text, getQuestID)
	if not ns.WOWHEAD_QUEST_URL then
		return
	end
	text.linksToWowhead = true -- StyleQuestID adds the chain link
	local function ShowLink()
		local questID = text:IsShown() and getQuestID()
		if questID then
			StaticPopup_Show("PRETTYWIDEQUESTLOG_WOWHEAD", nil, nil, ns.WOWHEAD_QUEST_URL .. questID)
		end
	end
	local button = CreateFrame("Button", nil, parent)
	button:SetAllPoints(text)
	button:SetScript("OnEnter", function(self)
		ns.routes.OpenMapMenu(self, "wowhead", function()
			local questID = text:IsShown() and getQuestID()
			if not questID then
				return
			end
			local rows = ns.routes.MapMenuRows()
			rows:AddLine(L["QUEST_ID"]:format(questID))
			rows:AddHints({ { L["ROUTES_CLICK_LEFT"], L["WOWHEAD_LINK_ACTION"], ShowLink } })
			rows:MakeHeader()
			return rows.entries
		end, nil, nil, true)
	end)
	button:SetScript("OnClick", function(self)
		ns.routes.CancelRest(self) -- A click before the menu opened keeps it shut
		ns.routes.CloseMapMenu()
		ShowLink()
	end)
	return button
end
