local _, ns = ...

--[[
	Every client: what skins (ElvUI) change on the quest giver window, put right while the cleanup is on. Listed
	after Quest-Giver.lua, so its pass over a display runs after the page is spaced.
]]

--[[
	Skins draw the window see-through around the parchment; made opaque in the skin's own color. ElvUI puts the
	backdrop on the window on WoW Forever and Mists, on its own frame on Classic Era and TBC.
]]
local skinAlpha -- The skin's own backdrop alpha, from before this add-on changed it

local function UpdateWindowBackdrop()
	local frame = QuestFrame and (QuestFrame.backdrop or (QuestFrame.template and QuestFrame))
	if not (frame and frame.GetBackdropColor and frame.SetBackdropColor) then
		return
	end
	local r, g, b, a = frame:GetBackdropColor()
	if not r then
		return
	end
	if skinAlpha == nil then
		skinAlpha = a or 1
	end
	if ns.IsQuestGiverCleanupOn() then
		frame.customBackdropAlpha = 1 -- ElvUI keeps it through its color updates
		frame:SetBackdropColor(r, g, b, 1)
	elseif frame.customBackdropAlpha == 1 then
		frame.customBackdropAlpha = nil
		frame:SetBackdropColor(r, g, b, skinAlpha)
	end
end

if QuestFrame then
	-- Skins style the window after this file loads, so it's checked each time the window opens
	QuestFrame:HookScript("OnShow", UpdateWindowBackdrop)
end
ns.UpdateQuestGiverBackdrop = UpdateWindowBackdrop -- For the cleanup switch (Quest-Giver.lua)

--[[
	Skins that hide the name plate leave reward names white on bare parchment; they take the description's color.
	Buttons are shared with Blizzard's details, so every display restyles them, and again a frame later after skins.
]]
local namesBefore = {} -- Each name's color and shadow from before this add-on changed them

local function StyleRewardNames(on)
	local rewards = QuestInfoRewardsFrame
	local r, g, b = QuestInfoDescriptionText:GetTextColor()
	for _, button in ipairs(rewards and rewards.RewardButtons or {}) do
		local name = button.Name
		local plateHidden = button.NameFrame and ((not button.NameFrame:IsShown()) or button.NameFrame:GetAlpha() == 0)
		if name and on and plateHidden then
			if not namesBefore[name] then
				namesBefore[name] = { color = { name:GetTextColor() }, shadow = { name:GetShadowColor() } }
			end
			name:SetTextColor(r, g, b)
			name:SetShadowColor(0, 0, 0, 0)
		elseif name and namesBefore[name] then
			name:SetTextColor(unpack(namesBefore[name].color))
			name:SetShadowColor(unpack(namesBefore[name].shadow))
			namesBefore[name] = nil
		end
	end
end

if QuestInfo_Display then
	local namesStyled -- Whether the last display's reward names are styled, for the pass a frame later
	local function StyleRewardNamesLater()
		StyleRewardNames(namesStyled)
	end
	hooksecurefunc("QuestInfo_Display", function()
		namesStyled = ns.IsQuestGiverCleanupOn()
		StyleRewardNames(namesStyled)
		C_Timer.After(0, StyleRewardNamesLater)
	end)
end
