local _, ns = ...

-- Mists: tracking from the window (Forever-Quest-Log.lua, Forever-Quest-List.lua), by quest ID.

--------------------------------------------------------------------------------
-- Tracking, and Questie
--------------------------------------------------------------------------------

--[[
	Mists watches by log index. Questie's tracker, once in charge, hooks AddQuestWatch and RemoveQuestWatch and
	replaces IsQuestWatched, so these act on whichever tracker leads; only Blizzard's has a limit
]]

function ns.CanTrack()
	return true
end

-- questLogIndex saves walking the whole log; WoW Forever's tracking ignores it (Forever-Tracking.lua)
function ns.IsTracked(questID, questLogIndex)
	local index = questLogIndex or ns.GetLogIndexForQuestID(questID)
	return index and IsQuestWatched(index) and true or false
end

function ns.HasRoomToTrack(questID, questLogIndex)
	return ns.IsTracked(questID, questLogIndex) or ns.IsQuestieTracking() or GetNumQuestWatches() < MAX_WATCHABLE_QUESTS
end

function ns.CanRemoveQuestWatch()
	return true
end

local function Untrack(questID)
	local index = ns.GetLogIndexForQuestID(questID)
	if index then
		RemoveQuestWatch(index)
	end
end

-- Returns false, tracking nothing, when Blizzard's watch list is full
local function Track(questID)
	if not ns.HasRoomToTrack(questID) then
		ns:Notice(format(QUEST_WATCH_TOO_MANY, MAX_WATCHABLE_QUESTS))
		return false
	end
	local index = ns.GetLogIndexForQuestID(questID)
	if index then
		AddQuestWatch(index)
	end
	return true
end

-- WatchFrame listens for no event a watch change fires, so it's redrawn here, as Blizzard's own Track button does
local function Redraw()
	WatchFrame_Update()
	ns.RequestUpdate()
end

-- A watch change from add-on code in combat taints the objective tracker
local function RefusedInCombat()
	if InCombatLockdown() then
		ns:PrintMessage(ERR_NOT_IN_COMBAT)
		return true
	end
	return false
end

function ns.ToggleTracking(questID)
	if RefusedInCombat() then
		return
	end
	if ns.IsTracked(questID) then
		Untrack(questID)
	else
		Track(questID)
	end
	Redraw()
end

-- In order, so Track All fills a nearly full watch list from the top of the list down
function ns.SetAllTracked(questIDs, track)
	if RefusedInCombat() then
		return
	end
	for _, questID in ipairs(questIDs) do
		if ns.IsTracked(questID) ~= track then
			if not track then
				Untrack(questID)
			elseif not Track(questID) then
				break
			end
		end
	end
	Redraw()
end
