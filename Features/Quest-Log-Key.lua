local _, ns = ...

-- WoW Forever and Mists: the quest log key, bound over to the window (Forever-Quest-Log.lua).

--[[
	Bound over, on the window, to the add-on's own button, so the key never opens Blizzard's log, in combat or
	out; routed only with enableWideQuestLog on at load (each client's ns.TakeOverQuestLog). Bindings can't
	change in combat, so a change then waits for it to end
]]
local QUEST_LOG_BINDING = "TOGGLEQUESTLOG"

local frame = ns.questLogFrame

local toggleButton = CreateFrame("Button", "PrettyWideQuestLogToggleButton", UIParent)
toggleButton:Hide()
toggleButton:SetScript("OnClick", function()
	ns.ToggleQuestLogWindow()
end)

local routePending
function ns.RouteQuestLogKey()
	if InCombatLockdown() then
		routePending = true
		return
	end
	routePending = nil
	ClearOverrideBindings(frame)
	for _, key in ipairs({ GetBindingKey(QUEST_LOG_BINDING) }) do
		SetOverrideBindingClick(frame, false, key, toggleButton:GetName())
	end
end

function ns:OnUpdateBindings()
	if ns.questLogTakenOver then
		ns.RouteQuestLogKey()
	end
end

function ns:OnPlayerRegenEnabled()
	if ns.questLogTakenOver and routePending then
		ns.RouteQuestLogKey()
	end
end
