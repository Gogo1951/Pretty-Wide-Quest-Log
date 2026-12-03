local _, ns = ...

--------------------------------------------------------------------------------
-- Taking over the quest log
--------------------------------------------------------------------------------

--[[
	ToggleQuestLog() and QuestMapFrame_OpenToQuestDetails() open Blizzard's map first; out of combat this window
	takes over in the same frame. Opening the map closes this window (Forever-Quest-Log.lua), so ToggleQuestLog()
	with it open closes both. In combat the map stays, as hiding it then goes through the panel manager
]]

local function CanTakeOverFromMap()
	return WorldMapFrame and WorldMapFrame:IsShown() and not InCombatLockdown()
end

-- Only Blizzard's map is taken over from here, never one of its windows (Forever-Quest-Log.lua)
function ns.IsTakenOverPanel()
	return false
end

function ns.TakeOverQuestLog()
	ns.RouteQuestLogKey()

	hooksecurefunc("ToggleQuestLog", function()
		if CanTakeOverFromMap() then
			ns.TrackerTaintStep("ToggleQuestLog takeover: HideUIPanel", HideUIPanel, WorldMapFrame)
			if not ns.WasClosedForPanel(WorldMapFrame) then
				ns.ToggleQuestLogWindow()
			end
		end
	end)

	hooksecurefunc("QuestMapFrame_OpenToQuestDetails", function(questID)
		if questID and ns.GetLogIndexForQuestID(questID) and CanTakeOverFromMap() then
			ns.TrackerTaintStep("OpenToQuestDetails takeover: HideUIPanel", HideUIPanel, WorldMapFrame)
			ns.TrackerTaintStep("OpenToQuestDetails takeover: ShowQuest", ns.ShowQuest, questID)
		end
	end)

	ns.questLogTakenOver = true
end
