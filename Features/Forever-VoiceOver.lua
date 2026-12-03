local _, ns = ...

-- WoW Forever and Mists: VoiceOver's play buttons on the quest list's rows.

local LAYOUT = ns.LAYOUT

local TITLE_INSET = 20 + LAYOUT.SPACE.LINE -- VoiceOver's 20px button, and a step of the spacing scale clear of it

-- One button per quest, our own: Blizzard's list takes VoiceOver's back to its rows whenever it redraws
local buttons = {}

local function TakeLeftoverButton()
	for questID, button in pairs(buttons) do
		if not ns.GetLogIndexForQuestID(questID) then
			buttons[questID] = nil
			button:Hide()
			button.row = nil
			return button
		end
	end
end

-- Only when every VoiceOver part this file calls is there, so an update renaming one only drops the buttons
local function GetOverlay()
	local voiceOver = ns.GetVoiceOver()
	local overlay = voiceOver and voiceOver.QuestOverlayUI
	local soundEvents = type(voiceOver) == "table" and type(voiceOver.Enums) == "table" and voiceOver.Enums.SoundEvent
	local dataModules = type(voiceOver) == "table" and voiceOver.DataModules
	if
		type(overlay) == "table"
		and type(overlay.MakePlayButton) == "function"
		and type(overlay.BindPlayButton) == "function"
		and type(overlay.SetPlayButtonState) == "function"
		and type(soundEvents) == "table"
		and soundEvents.QuestAccept ~= nil
		and type(dataModules) == "table"
		and type(dataModules.PrepareSound) == "function"
	then
		return overlay, voiceOver
	end
end

-- Only if the button is still on it: another recycled row may have taken it for the same quest already
function ns.HideVoiceOverButton(row)
	local button = row.voiceOverButton
	if button and button.row == row then
		button:Hide()
		button.row = nil
	end
	row.voiceOverButton = nil
end

-- Returns how far the title moves right to clear the button, 0 without one
function ns.ShowVoiceOverButton(row, questID)
	local overlay, voiceOver = GetOverlay()
	if not overlay then
		return 0
	end

	local button = buttons[questID]
	if not button then
		button = TakeLeftoverButton() or overlay:MakePlayButton(row)
		buttons[questID] = button
	end
	button:SetParent(row)
	button:SetFrameLevel(row:GetFrameLevel() + 2)
	button:ClearAllPoints()
	button:SetPoint("LEFT", row, "LEFT", LAYOUT.QUEST_TEXT_X, 0)

	-- Bound again only while its title hasn't loaded
	local title = ns.GetQuestTitleByID(questID)
	if button.boundQuestID ~= questID or not button.boundTitle then
		overlay:BindPlayButton(button, questID, title or "")
		local sound = { event = voiceOver.Enums.SoundEvent.QuestAccept, questID = questID }
		button:SetEnabled(voiceOver.DataModules:PrepareSound(sound) and true or false)
		button.boundQuestID, button.boundTitle = questID, title
	end
	overlay:SetPlayButtonState(button)

	button.row = row
	row.voiceOverButton = button
	button:Show()
	return TITLE_INSET
end
