local _, ns = ...

-- Classic Era, TBC and Mists: tracking from the window (Forever-Quest-Log.lua, Forever-Quest-List.lua), by quest ID.

--------------------------------------------------------------------------------
-- Tracking, and Questie
--------------------------------------------------------------------------------

--[[
	These clients' watch lists go by quest log index. Questie's tracker, once it has taken over, hooks
	AddQuestWatch and RemoveQuestWatch and replaces IsQuestWatched, so these track and untrack in whichever
	tracker is in charge. Questie's takes every quest with no limit; Blizzard's takes MAX_WATCHABLE_QUESTS
]]

--[[
	Classic Era and TBC's tracker is QuestWatchFrame, Mists' is WatchFrame. QuestWatchFrame takes only quests
	with objectives, and Blizzard's own shift-click tracks a quest there through its timed watch list
	(QUEST_WATCH_LIST), so these track and untrack the same way
]]
local QUEST_WATCH_FRAME = QuestWatch_Update ~= nil

-- Every quest can be tracked: no quest is one Questie's tracker can't show
function ns.CanTrack()
	return true
end

--[[
	questLogIndex, where the caller already has it, saves walking the whole log for it; WoW Forever's
	tracking goes by quest ID and ignores it (Forever-Tracking.lua)
]]
function ns.IsTracked(questID, questLogIndex)
	local index = questLogIndex or ns.GetLogIndexForQuestID(questID)
	return index and IsQuestWatched(index) and true or false
end

-- Whether the tracker in charge takes the quest at all: Questie's takes every one, QuestWatchFrame one with objectives
local function TakesQuest(index)
	return not QUEST_WATCH_FRAME or ns.IsQuestieTracking() or GetNumQuestLeaderBoards(index) > 0
end

function ns.HasRoomToTrack(questID, questLogIndex)
	local index = questLogIndex or ns.GetLogIndexForQuestID(questID)
	if ns.IsTracked(questID, index) then
		return true
	end
	if index and not TakesQuest(index) then
		return false
	end
	return ns.IsQuestieTracking() or GetNumQuestWatches() < MAX_WATCHABLE_QUESTS
end

function ns.CanRemoveQuestWatch()
	return true
end

local function Untrack(questID)
	local index = ns.GetLogIndexForQuestID(questID)
	if not index then
		return
	end
	-- Blizzard's watch timers forget it too, as on its own shift-click
	if QUEST_WATCH_FRAME and type(QUEST_WATCH_LIST) == "table" then
		for position = #QUEST_WATCH_LIST, 1, -1 do
			if QUEST_WATCH_LIST[position].id == questID then
				tremove(QUEST_WATCH_LIST, position)
			end
		end
	end
	RemoveQuestWatch(index)
end

--[[
	Returns false, tracking nothing, when Blizzard's watch list is full. A quest QuestWatchFrame can't take
	says so, as Blizzard's own shift-click does, and is passed over
]]
local function Track(questID, quiet)
	local index = ns.GetLogIndexForQuestID(questID)
	if not index then
		return true
	end
	if not TakesQuest(index) then
		if not quiet then
			ns:Notice(QUEST_WATCH_NO_OBJECTIVES)
		end
		return true
	end
	if not ns.HasRoomToTrack(questID, index) then
		ns:Notice(format(QUEST_WATCH_TOO_MANY, MAX_WATCHABLE_QUESTS))
		return false
	end
	if QUEST_WATCH_FRAME and AutoQuestWatch_Insert then
		AutoQuestWatch_Insert(index, QUEST_WATCH_NO_EXPIRE)
	else
		AddQuestWatch(index)
	end
	return true
end

-- The watch frame listens for no event a watch change fires, so it's redrawn here, as Blizzard's own Track button does
local function Redraw()
	if WatchFrame_Update then
		WatchFrame_Update()
	elseif QuestWatch_Update then
		QuestWatch_Update()
	end
	ns.RequestUpdate()
end

--[[
	Changing the watch list from add-on code in combat taints the objective tracker, so it's refused in combat,
	saying so in chat
]]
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

--[[
	Tracks or untracks every quest given, in order, so Track All fills a nearly full watch list from the top of
	the list down, passing over quests the tracker can't take
]]
function ns.SetAllTracked(questIDs, track)
	if RefusedInCombat() then
		return
	end
	for _, questID in ipairs(questIDs) do
		if ns.IsTracked(questID) ~= track then
			if not track then
				Untrack(questID)
			elseif not Track(questID, true) then
				break
			end
		end
	end
	Redraw()
end
