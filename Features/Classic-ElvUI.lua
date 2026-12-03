local _, ns = ...

--[[
	Classic Era and TBC under ElvUI, which skins the window after this file loads, so on its first show: the
	add-on's own pieces styled ElvUI's way, and the see-through backdrop made opaque so Questie's tracker
	behind it doesn't show through the quest text
]]

ns.AddWideQuestLogPart(function()
	local MAP_GAP = ns.LAYOUT.SPACE.LINE -- Between the window's backdrop and the map's, and the map's and Zone Info's
	local MAP_INSET = ns.LAYOUT.SPACE.TIGHT -- Edge of the map's backdrop to the map inside it

	local function GetSkins()
		local E = ElvUI and ElvUI[1]
		return E and E.GetModule and E:GetModule("Skins", true)
	end

	-- Opaque in the skin's own color. ElvUI keeps customBackdropAlpha through its color updates
	local function MakeOpaque(frame)
		frame.customBackdropAlpha = 1
		local r, g, b = frame:GetBackdropColor()
		frame:SetBackdropColor(r, g, b, 1)
	end

	local skinned
	QuestLogFrame:HookScript("OnShow", function()
		local backdrop = QuestLogFrame.backdrop
		local skins = (not skinned) and backdrop and GetSkins()
		if not skins then
			return
		end
		skinned = true

		ns.HideQuestLogParchment()
		MakeOpaque(backdrop)
		for _, button in ipairs(ns.listButtons) do
			skins:HandleButton(button, true)
		end
		skins:HandleButton(ns.zoneShareButton, true)

		local questMap = ns.questMap
		questMap.holder:SetBackdrop(nil)
		questMap.holder:SetTemplate("Transparent")
		MakeOpaque(questMap.holder)
		local zoneInfoBox = questMap.zoneInfoBox -- Zone-Info.lua
		if zoneInfoBox then
			zoneInfoBox:SetBackdrop(nil)
			zoneInfoBox:SetTemplate("Transparent")
			MakeOpaque(zoneInfoBox)
			skins:HandleButton(questMap.zoneInfoAskButton, true)
		end
		skins:HandleButton(questMap.toggleButton, true)
		skins:HandleCloseButton(questMap.closeButton)
		skins:HandleDropDownBox(questMap.zoneDropdown, questMap.zoneDropdown:GetWidth())
		questMap.SetStyle({
			edge = backdrop,
			x = MAP_GAP,
			top = 0,
			bottom = 0,
			inset = MAP_INSET,
			zoneInfoGap = MAP_GAP,
		})
	end)
end)
