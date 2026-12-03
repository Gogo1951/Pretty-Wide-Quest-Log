local _, ns = ...

--[[
	Classic Era and TBC: the map's layers and the quest it follows. No Blizzard quest areas or markers here,
	so the quest comes from Questie's icons alone (Questie-Map.lua)
]]

ns.AddWideQuestLogPart(function()
	local questMap = ns.questMap
	local canvas = questMap.canvas

	--------------------------------------------------------------------------------
	-- Map layers
	--------------------------------------------------------------------------------

	-- The canvas calls SetPassThroughButtons on each exploration pin, blocked in combat from add-on code: redraws wait
	local exploration = CreateFromMixins(MapExplorationDataProviderMixin)
	local refreshExploration = exploration.RefreshAllData
	local explorationHeld = false
	function exploration:RefreshAllData(...)
		if InCombatLockdown() then
			explorationHeld = true
			return
		end
		return refreshExploration(self, ...)
	end
	canvas:AddDataProvider(exploration)

	function questMap:OnPlayerRegenEnabled()
		if explorationHeld then
			explorationHeld = false
			exploration:RefreshAllData()
		end
	end

	-- Bottom to top, in the world map's order
	local levels = canvas:GetPinFrameLevelsManager()
	levels:AddFrameLevel("PIN_FRAME_LEVEL_MAP_EXPLORATION")
	levels:AddFrameLevel("PIN_FRAME_LEVEL_QUEST_BLOB") -- Questie's objective areas (Questie-Map-Area-Layer.lua)
	levels:AddFrameLevel("PIN_FRAME_LEVEL_ACTIVE_QUEST")
	ns.AddPlayerPinLevel(canvas) -- The player (Player-Map-Pin.lua)

	--------------------------------------------------------------------------------
	-- Following the selected quest
	--------------------------------------------------------------------------------

	function questMap.FollowQuest()
		local title, _, _, isHeader, _, _, _, questID = GetQuestLogTitle(GetQuestLogSelection())
		questID = (title and not isHeader) and questID or nil
		questMap.FollowQuestieQuest(questID, function()
			return questMap.QuestGiverMapID(questID) or MapUtil.GetDisplayableMapForPlayer()
		end)
	end

	hooksecurefunc("QuestLog_UpdateQuestDetails", questMap.RequestRefresh)
end)
