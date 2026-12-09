local _, ns = ...

-- Every client: VoiceOver's play buttons on the quest list's rows.

local LAYOUT = ns.LAYOUT

-- The button sits where the title would start, and the title moves over to clear it
local TITLE_INSET = 20 + LAYOUT.SPACE.LINE -- VoiceOver's 20px button, and a step of the spacing scale clear of it

--[[
	VoiceOver, or its fork Spoken Quests, puts its play buttons on Blizzard's quest list (the map's on WoW
	Forever, the quest log's on the other clients), which this window stands in for, so the list puts them on
	its own rows through VoiceOver's own button functions. Buttons of its own, one per quest in the log and
	reused once a quest leaves it, rather than VoiceOver's: Blizzard's list takes those back to its rows
	whenever it redraws
]]
local buttons = {}

--[[
	Classic Era and TBC: a VoiceOver without those functions still has the older ones Blizzard's quest log
	list there was dealt its buttons with, which work only on VoiceOver's own button for each quest
	(questPlayButtons). Its own update deals those back to Blizzard's rows, so the list repaints after it
]]
local OLDER_FUNCTIONS = { "CreatePlayButton", "UpdatePlayButton", "UpdateQuestTitle", "UpdatePlayButtonTexture" }
local OLDER_VOICEOVER = ns.FLAVOR == "Vanilla" or ns.FLAVOR == "TBC"

-- A button whose quest has left the log, taken off its old quest; nil when every button's quest is still there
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

-- VoiceOver's overlay, when every part of VoiceOver this file calls is there, so an update of it that renames one only drops the buttons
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

-- VoiceOver's overlay with the older button functions, on Classic Era and TBC, when every part this file calls is there
local function GetOlderOverlay()
	if not OLDER_VOICEOVER then
		return nil
	end
	local voiceOver = ns.GetVoiceOver()
	local overlay = voiceOver and voiceOver.QuestOverlayUI
	local soundEvents = type(voiceOver) == "table" and type(voiceOver.Enums) == "table" and voiceOver.Enums.SoundEvent
	local dataModules = type(voiceOver) == "table" and voiceOver.DataModules
	if
		not (
			type(overlay) == "table"
			and type(overlay.questPlayButtons) == "table"
			and type(soundEvents) == "table"
			and soundEvents.QuestAccept ~= nil
			and type(dataModules) == "table"
			and type(dataModules.PrepareSound) == "function"
		)
	then
		return nil
	end
	for _, name in ipairs(OLDER_FUNCTIONS) do
		if type(overlay[name]) ~= "function" then
			return nil
		end
	end
	return overlay, voiceOver
end

--[[
	VoiceOver's own button for the quest, set up by its older functions as Blizzard's list was, grayed out for
	a quest no sound pack has a reading of. Those move the title and the check, so both go back where the list
	keeps them, the title placed afresh by the row (Forever-Quest-List.lua)
]]
local function OlderButton(overlay, voiceOver, row, questID)
	if not overlay.questPlayButtons[questID] then
		overlay:CreatePlayButton(questID)
	end
	local button = overlay.questPlayButtons[questID]
	if not button then
		return nil
	end
	local sound = { event = voiceOver.Enums.SoundEvent.QuestAccept, questID = questID }
	if voiceOver.DataModules:PrepareSound(sound) then
		overlay:UpdatePlayButton(ns.GetQuestTitleByID(questID) or "", questID, row, row.Text, row.Check)
		button:Enable()
	else
		overlay:UpdateQuestTitle(row, button, row.Text, row.Check)
		button:Disable()
	end
	overlay:UpdatePlayButtonTexture(questID)
	row.Text:ClearAllPoints()
	row.Text:SetWidth(0)
	row.Check:ClearAllPoints()
	row.Check:SetPoint("LEFT", LAYOUT.CHECK_X, 0)
	return button
end

local overlayAtLoad = OLDER_VOICEOVER and type(VoiceOver) == "table" and rawget(VoiceOver, "QuestOverlayUI")
if
	type(overlayAtLoad) == "table"
	and type(overlayAtLoad.Update) == "function"
	and type(overlayAtLoad.MakePlayButton) ~= "function"
then
	hooksecurefunc(overlayAtLoad, "Update", function()
		ns.RequestUpdate()
	end)
end

--[[
	Rows are recycled, so a row lets go of its button before it's set up again. Only if the button is
	still on it: another row may have taken it for the same quest already
]]
function ns.HideVoiceOverButton(row)
	local button = row.voiceOverButton
	if button and button.row == row then
		button:Hide()
		button.row = nil
	end
	row.voiceOverButton = nil
end

-- Puts the quest's play button on its row; returns how far the title moves right to clear it, 0 without one
function ns.ShowVoiceOverButton(row, questID)
	local overlay, voiceOver = GetOverlay()
	local button
	if overlay then
		button = buttons[questID]
		if not button then
			button = TakeLeftoverButton() or overlay:MakePlayButton(row)
			buttons[questID] = button
		end
	else
		local olderOverlay, olderVoiceOver = GetOlderOverlay()
		button = olderOverlay and OlderButton(olderOverlay, olderVoiceOver, row, questID)
		if not button then
			return 0
		end
	end
	button:SetParent(row)
	button:SetFrameLevel(row:GetFrameLevel() + 2)
	button:ClearAllPoints()
	button:SetPoint("LEFT", row, "LEFT", LAYOUT.QUEST_TEXT_X, 0)

	--[[
		With the newer functions: bound once per quest, again only while its title hasn't loaded, and grayed
		out for a quest no sound pack has a reading of
	]]
	local title = ns.GetQuestTitleByID(questID)
	if overlay and (button.boundQuestID ~= questID or not button.boundTitle) then
		overlay:BindPlayButton(button, questID, title or "")
		local sound = { event = voiceOver.Enums.SoundEvent.QuestAccept, questID = questID }
		button:SetEnabled(voiceOver.DataModules:PrepareSound(sound) and true or false)
		button.boundQuestID, button.boundTitle = questID, title
	end
	if overlay then
		overlay:SetPlayButtonState(button)
	end

	button.row = row
	row.voiceOverButton = button
	button:Show()
	return TITLE_INSET
end
