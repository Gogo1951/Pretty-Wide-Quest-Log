local _, ns = ...

--[[
	A timed quest's clock is under the Quest Arrow and in the log, where nobody looks mid-fight, so a chat line
	at each mark. A quest borrowing another's clock gets none, so each clock is named once; a clock first seen
	past a mark, as after a reload, prints nothing for it
]]

local L = ns.L
local routes = ns.routes

local timerWarnings = {}
ns.timerWarnings = timerWarnings

local CHECK_INTERVAL = 1 -- Seconds between checks while a clock runs
local MARKS = { -- Seconds left at each warning, and its line
	{ seconds = 300, key = "TIMER_WARNING_FIVE" },
	{ seconds = 60, key = "TIMER_WARNING_ONE" },
}

local lastSeconds = {} -- Each running clock's time left at the last check, by quest ID
local ticker

-- The quest as the line names it: Questie's link where it can make one, else its title in brackets
local function QuestReference(questID)
	local title = ns.GetQuestTitleByID(questID)
	local link = routes.QuestLink(questID, nil)
	if link ~= "" and link ~= tostring(questID) then
		return link
	end
	return "[" .. (title or tostring(questID)) .. "]"
end

local function Check()
	local timed, borrowed = routes.TimedQuests()
	borrowed = borrowed or {}
	local running = false
	for questID, seconds in pairs(timed) do
		if not borrowed[questID] and seconds > 0 then
			running = true
			local before = lastSeconds[questID]
			if before then
				for _, mark in ipairs(MARKS) do
					if before > mark.seconds and seconds <= mark.seconds then
						ns:PrintMessage(L[mark.key]:format(QuestReference(questID)))
					end
				end
			end
			lastSeconds[questID] = seconds
		end
	end
	-- A clock that stopped forgets its time, so a new run of it warns again
	for questID in pairs(lastSeconds) do
		local seconds = timed[questID]
		if not seconds or seconds <= 0 or borrowed[questID] then
			lastSeconds[questID] = nil
		end
	end
	if not running and ticker then
		ticker:Cancel()
		ticker = nil
	end
	return running
end

local function Watch()
	if not ticker and Check() then
		ticker = C_Timer.NewTicker(CHECK_INTERVAL, Check)
	end
end

function timerWarnings:OnPlayerEnteringWorld()
	Watch()
end

function timerWarnings:OnQuestLogUpdate()
	Watch()
end

-- A quest item that runs out can start a clock with no quest log change
function timerWarnings:OnBagUpdateDelayed()
	Watch()
end
