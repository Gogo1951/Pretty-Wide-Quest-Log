local _, ns = ...

-- Routes: Blizzard's quest tracker, hidden while the Quest Arrow is on

local routes = ns.routes

-- The tracker's frame on WoW Forever, on Mists, then on Classic Era and TBC: the first the client has
local TRACKER_NAMES = { "ObjectiveTrackerFrame", "WatchFrame", "QuestWatchFrame" }

local hiding = false -- Whether the tracker is hidden from here
local hooked = false
local shownByGame = false -- Whether the game had it shown, or tried to since, so letting go shows it again
local waiting = false -- A change held back until combat ends

local function Tracker()
	for _, name in ipairs(TRACKER_NAMES) do
		if _G[name] then
			return _G[name], name
		end
	end
end

-- The Quest Arrow stands in for it, and has nothing to show without Questie. In raids and instances too, where the arrow itself hides
local function ShouldHide()
	return routes.Settings().showArrow and C_AddOns.IsAddOnLoaded(ns.QUESTIE_ADDON_NAME) and true or false
end

-- Questie's own tracker, while it's on, keeps Blizzard's hidden itself
local function QuestieHidesIt()
	local profile = Questie and Questie.db and Questie.db.profile
	return profile and profile.trackerEnabled and true or false
end

--[[
	Hidden, and see-through as well: the game shows the tracker again as quests change, and in combat it can't
	be hidden again until the fight ends, so until then it's shown but can't be seen
]]
local function Hide(tracker)
	hiding = true
	tracker:SetAlpha(0)
	if tracker:IsShown() then
		shownByGame = true
		ns.TrackerTaintStep("Quest Arrow on: tracker hidden", tracker.Hide, tracker)
	end
end

-- The older trackers' own update hides them again with no quest tracked; WoW Forever's is never run from here, as it taints the tracker
local function LetGo(tracker)
	hiding = false
	tracker:SetAlpha(1)
	if shownByGame and not QuestieHidesIt() then
		ns.TrackerTaintStep("Quest Arrow off: tracker shown", tracker.Show, tracker)
		if WatchFrame_Update then
			WatchFrame_Update()
		elseif QuestWatch_Update then
			QuestWatch_Update()
		end
	end
	shownByGame = false
end

local function Apply()
	local tracker = Tracker()
	if not tracker then
		return
	end
	local hide = ShouldHide()
	if hide == hiding and not (hide and tracker:IsShown()) then
		waiting = false
		return
	end
	if InCombatLockdown() then
		waiting = true
		return
	end
	waiting = false
	if not hide then
		LetGo(tracker)
		return
	end
	if not hooked then
		hooked = true
		tracker:HookScript("OnShow", function()
			if hiding then
				shownByGame = true
				Apply()
			end
		end)
	end
	Hide(tracker)
end

routes.AddListener(Apply)
routes.OnLogin(Apply)

-- For Diagnostic Tools: the tracker's name, whether it's hidden from here, and whether a change waits on combat
function routes.BlizzardTrackerState()
	local _, name = Tracker()
	return name, hiding, waiting
end

ns.routesTracker = {}

-- Core's EVENTS (owner "routesTracker")
function ns.routesTracker:OnPlayerRegenEnabled()
	if waiting then
		Apply()
	end
end
