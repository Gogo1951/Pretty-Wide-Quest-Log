local ADDON_NAME, ns = ...
local L = ns.L

--------------------------------------------------------------------------------
-- Version
--------------------------------------------------------------------------------

local function GetVersion()
	local version = C_AddOns.GetAddOnMetadata(ADDON_NAME, "Version")
	if not version or version:find("@") then
		return "Dev"
	end
	return version
end

ns.Version = GetVersion()

--------------------------------------------------------------------------------
-- Events
--------------------------------------------------------------------------------

--[[
	Every event the add-on can handle, in registration order, with its handler, named for the event, and
	where several features handle the same event, each after the first names the key of the ns table that
	holds its handler (its owner; without one, the handler is on ns). An event listed more than once runs
	every handler, in this order.
	Feature files define the handlers; an event is registered only once a loaded file defines one of its
	handlers, so a client never registers an event only another client's files use, and an event the client
	doesn't have is skipped. ns.EVENT_NAMES lists every one the client took, those a feature switched off
	leaves unregistered (ns.ApplyFeatureEvents) too.
]]
local EVENTS = {
	{ "ADDON_LOADED", "OnAddonLoaded" },
	{ "PLAYER_LOGIN", "OnPlayerLogin" },
	{ "QUEST_LOG_UPDATE", "OnQuestLogUpdate" },
	{ "QUEST_WATCH_LIST_CHANGED", "OnQuestWatchListChanged" },
	{ "QUEST_ACCEPTED", "OnQuestAccepted" },
	{ "QUEST_REMOVED", "OnQuestRemoved" },
	{ "QUEST_TURNED_IN", "OnQuestTurnedIn" },
	{ "QUEST_DATA_LOAD_RESULT", "OnQuestDataLoadResult" },
	{ "UNIT_QUEST_LOG_CHANGED", "OnUnitQuestLogChanged" },
	{ "GROUP_ROSTER_UPDATE", "OnGroupRosterUpdate" },
	{ "PLAYER_LEVEL_UP", "OnPlayerLevelUp" },
	{ "ZONE_CHANGED_NEW_AREA", "OnZoneChangedNewArea" },
	{ "PLAYER_REGEN_DISABLED", "OnPlayerRegenDisabled" },
	{ "PLAYER_REGEN_ENABLED", "OnPlayerRegenEnabled" },
	{ "UPDATE_BINDINGS", "OnUpdateBindings" },
	{ "UPDATE_BINDINGS", "OnUpdateBindings", "keyBindings" },
	{ "CHAT_MSG_SYSTEM", "OnChatMsgSystem" },
	{ "PLAYER_ENTERING_WORLD", "OnPlayerEnteringWorld" },
	{ "GROUP_JOINED", "OnGroupJoined" },
	{ "GROUP_LEFT", "OnGroupLeft" },
	{ "GROUP_ROSTER_UPDATE", "OnGroupRosterUpdate", "dungeonQuests" },
	{ "PLAYER_ENTERING_WORLD", "OnPlayerEnteringWorld", "zoneShareOffer" },
	{ "GROUP_JOINED", "OnGroupJoined", "zoneShareOffer" },
	{ "GROUP_ROSTER_UPDATE", "OnGroupRosterUpdate", "zoneShareOffer" },
	{ "GROUP_LEFT", "OnGroupLeft", "zoneShareOffer" },
	{ "GROUP_JOINED", "OnGroupJoined", "shareReminders" },
	{ "GROUP_LEFT", "OnGroupLeft", "shareReminders" },
	{ "PLAYER_LOGIN", "OnPlayerLogin", "routes" },
	{ "PLAYER_ENTERING_WORLD", "OnPlayerEnteringWorld", "routes" },
	{ "ZONE_CHANGED_NEW_AREA", "OnZoneChangedNewArea", "routes" },
	{ "QUEST_LOG_UPDATE", "OnQuestLogUpdate", "routes" },
	{ "QUEST_ACCEPTED", "OnQuestAccepted", "routes" },
	{ "QUEST_REMOVED", "OnQuestRemoved", "routes" },
	{ "QUEST_TURNED_IN", "OnQuestTurnedIn", "routes" },
	{ "PLAYER_DEAD", "OnPlayerDead", "routes" },
	{ "PLAYER_ALIVE", "OnPlayerAlive", "routes" },
	{ "PLAYER_UNGHOST", "OnPlayerUnghost", "routes" },
	{ "ADDON_LOADED", "OnAddonLoaded", "routesMap" },
	{ "GROUP_ROSTER_UPDATE", "OnGroupRosterUpdate", "routes" },
	{ "GROUP_LEFT", "OnGroupLeft", "routes" },
	{ "TAXIMAP_OPENED", "OnTaximapOpened", "routes" },
	{ "UI_INFO_MESSAGE", "OnUiInfoMessage", "routes" },
	{ "GROUP_ROSTER_UPDATE", "OnGroupRosterUpdate", "routesArrow" },
	{ "PLAYER_ENTERING_WORLD", "OnPlayerEnteringWorld", "routesArrow" },
	{ "ZONE_CHANGED_NEW_AREA", "OnZoneChangedNewArea", "routesArrow" },
	{ "PLAYER_ENTERING_WORLD", "OnPlayerEnteringWorld", "routesGroupUp" },
	{ "PLAYER_REGEN_DISABLED", "OnPlayerRegenDisabled", "routesMenus" },
	{ "PLAYER_REGEN_ENABLED", "OnPlayerRegenEnabled", "questMap" },
	{ "PLAYER_REGEN_ENABLED", "OnPlayerRegenEnabled", "questLogWindow" },
	{ "PLAYER_REGEN_ENABLED", "OnPlayerRegenEnabled", "routesItems" },
	{ "PLAYER_REGEN_ENABLED", "OnPlayerRegenEnabled", "routesMinimap" },
	{ "PLAYER_REGEN_ENABLED", "OnPlayerRegenEnabled", "routesTracker" },
	{ "PLAYER_REGEN_ENABLED", "OnPlayerRegenEnabled", "shareCombatWait" },
	{ "BAG_UPDATE_DELAYED", "OnBagUpdateDelayed", "routesItems" },
	{ "BAG_UPDATE_COOLDOWN", "OnBagUpdateCooldown", "routesItems" },
	{ "PLAYER_TARGET_CHANGED", "OnPlayerTargetChanged", "routesItems" },
	{ "BAG_UPDATE_DELAYED", "OnBagUpdateDelayed", "zoneInfo" },
	{ "QUEST_ACCEPTED", "OnQuestAccepted", "zoneInfo" },
	{ "QUEST_ACCEPTED", "OnQuestAccepted", "shareOnPickUp" },
	{ "QUEST_REMOVED", "OnQuestRemoved", "zoneInfo" },
	{ "QUEST_TURNED_IN", "OnQuestTurnedIn", "zoneInfo" },
	{ "PLAYER_LEVEL_UP", "OnPlayerLevelUp", "zoneInfo" },
	{ "PLAYER_XP_UPDATE", "OnPlayerXpUpdate", "turnInLine" },
	{ "PLAYER_LEVEL_UP", "OnPlayerLevelUp", "turnInLine" },
	{ "SKILL_LINES_CHANGED", "OnSkillLinesChanged", "zoneInfo" },
	{ "GET_ITEM_INFO_RECEIVED", "OnGetItemInfoReceived", "zoneInfo" },
	{ "GET_ITEM_INFO_RECEIVED", "OnGetItemInfoReceived", "rewardPick" },
	{ "GET_ITEM_INFO_RECEIVED", "OnGetItemInfoReceived", "rewardCoin" },
	{ "PLAYER_ENTERING_WORLD", "OnPlayerEnteringWorld", "timerWarnings" },
	{ "PLAYER_ENTERING_WORLD", "OnPlayerEnteringWorld", "dungeonMissed" },
	{ "QUEST_LOG_UPDATE", "OnQuestLogUpdate", "timerWarnings" },
	{ "BAG_UPDATE_DELAYED", "OnBagUpdateDelayed", "timerWarnings" },
	{ "GROUP_ROSTER_UPDATE", "OnGroupRosterUpdate", "zoneInfo" },
	{ "UNIT_QUEST_LOG_CHANGED", "OnUnitQuestLogChanged", "zoneInfo" },
	{ "QUEST_DETAIL", "OnQuestDetail", "questGiverAuto" },
	{ "QUEST_PROGRESS", "OnQuestProgress", "questGiverAuto" },
	{ "QUEST_COMPLETE", "OnQuestComplete", "questGiverAuto" },
	{ "GOSSIP_SHOW", "OnGossipShow", "questGiverAuto" },
	{ "QUEST_GREETING", "OnQuestGreeting", "questGiverAuto" },
	{ "GOSSIP_CLOSED", "OnGossipClosed", "questGiverAuto" },
	{ "QUEST_FINISHED", "OnQuestFinished", "questGiverAuto" },
}

-- The profile switch an EVENTS owner needs on; an event nothing else handles is unregistered while it's off
local OWNER_SWITCHES = { questGiverAuto = "enableAutomation" }

local EVENT_HANDLERS = {}
for _, event in ipairs(EVENTS) do
	EVENT_HANDLERS[event[1]] = EVENT_HANDLERS[event[1]] or {}
	table.insert(EVENT_HANDLERS[event[1]], event)
end

-- An EVENTS row's owner and handler, or nothing while no loaded file defines it
local function FindHandler(event)
	local owner = ns
	if event[3] then
		owner = ns[event[3]]
	end
	local handler = owner and owner[event[2]]
	if handler then
		return owner, handler
	end
end

ns.EVENT_NAMES = {}

local eventFrame = CreateFrame("Frame")

eventFrame:SetScript("OnEvent", function(_, event, ...)
	if ns.diagnostics.logging then
		ns:LogEvent(event, ...)
	end

	-- Through securecall, so an error is reported and the event's later handlers still run
	for _, row in ipairs(EVENT_HANDLERS[event]) do
		local owner, handler = FindHandler(row)
		if handler then
			securecall(handler, owner, ...)
		end
	end
end)

--[[
	Each event once. One this client doesn't have errors as it's registered, so it's skipped, as Questie
	does for QUEST_WATCH_LIST_CHANGED. triedEvents holds whether the client took each
]]
local triedEvents = {}
local function RegisterEvent(event)
	if triedEvents[event] ~= nil then
		return
	end
	triedEvents[event] = pcall(eventFrame.RegisterEvent, eventFrame, event)
	if triedEvents[event] then
		ns.EVENT_NAMES[#ns.EVENT_NAMES + 1] = event
	end
end

RegisterEvent("ADDON_LOADED")

-- Every event with a handler defined by now; an event already registered is skipped
local function RegisterLoadedEvents()
	for _, event in ipairs(EVENTS) do
		if event[1] ~= "ADDON_LOADED" and FindHandler(event) then
			RegisterEvent(event[1])
		end
	end
end

-- Whether any of an event's rows wants it now: one whose owner needs no switch, or whose switch is on
local function IsEventWanted(event)
	for _, row in ipairs(EVENT_HANDLERS[event]) do
		local switch = OWNER_SWITCHES[row[3]]
		if not switch or ns.db.profile[switch] then
			return true
		end
	end
	return false
end

--[[
	Registers the events only a switched feature handles while its switch is on, and unregisters them while
	it's off, once the saved settings load and on every switch and profile change. An owner switched off drops
	what it holds (its OnSwitchedOff)
]]
function ns.ApplyFeatureEvents()
	for ownerKey, switch in pairs(OWNER_SWITCHES) do
		for _, row in ipairs(EVENTS) do
			local event = row[1]
			if row[3] == ownerKey and triedEvents[event] then
				if IsEventWanted(event) then
					eventFrame:RegisterEvent(event)
				else
					eventFrame:UnregisterEvent(event)
				end
			end
		end
		local owner = ns[ownerKey]
		if owner and owner.OnSwitchedOff and not ns.db.profile[switch] then
			owner.OnSwitchedOff()
		end
	end
end

-- For Quest Log Context (Diagnostics/Manifests.lua): whether an event is registered now
function ns.IsListeningFor(event)
	return (eventFrame:IsEventRegistered(event))
end

--------------------------------------------------------------------------------
-- The Wide Quest Log
--------------------------------------------------------------------------------

--[[
	The Wide Quest Log switch decides, as the saved settings load, whether the wide quest log runs this
	session; a change takes effect at the next /reload. On every client the quest log is a window of its
	own that stays closed with the switch off (Forever-Quest-Log.lua), so its pieces, and the parts the map
	files hand here, build at once as their files load; only the takeover of the quest log key waits
	(Quest-Log-Key.lua). A client whose TOC lists no quest log files has nothing to run, so the switch does
	nothing there
]]
function ns.AddWideQuestLogPart(build)
	ns.hasWideQuestLog = true
	build()
end

local function StartWideQuestLog()
	ns.wideQuestLogActive = (ns.hasWideQuestLog and ns.db.profile.enableWideQuestLog) and true or false
end

--------------------------------------------------------------------------------
-- Saved Variables
--------------------------------------------------------------------------------

function ns:ApplyProfile()
	ns.ApplyFeatureEvents()
	ns.SyncFonts()
	ns.ApplyQuestGiverCleanup()
	if ns.wideQuestLogActive then
		if ns.ApplyQuestLogLook then
			ns.ApplyQuestLogLook()
		end
		ns.RefreshQuestLog()
		if ns.hasQuestMap then
			ns.questMap.RequestRefresh()
		end
		if ns.zoneInfo and ns.zoneInfo.Apply then
			ns.zoneInfo.Apply()
			ns.zoneInfo.RequestRefresh() -- Its lists follow the Quests panel's levels and types
		end
	end
	if ns.routes then
		ns.routes.ApplySettings()
	end
	if ns.dungeonQuests then
		ns.dungeonQuests.Watch()
	end
	ns.RefreshSettings()
end

--[[
	Characters from another game version, dropped without a word. AceDB keys
	a character "Name - Realm" on realm clients and "First Last" on the
	realm-free ones (WoW Forever), so a saved key shaped the other way from
	the one being played came from a copied WTF folder: its char section,
	its profile choice and, unless someone still uses it, its own profile go.
]]
local REALM_KEY_SEPARATOR = " - "

---@param characterKey any
---@param realmClient boolean
---@return boolean
local function IsOtherClientKey(characterKey, realmClient)
	if type(characterKey) ~= "string" then
		return true
	end
	return (characterKey:find(REALM_KEY_SEPARATOR, 1, true) ~= nil) ~= realmClient
end

---@param sv table # the saved table, or one of its namespaces
---@param realmClient boolean
---@param profilesInUse table<string, boolean>
---@return nil
local function PruneSavedTable(sv, realmClient, profilesInUse)
	local pruned = {}
	for _, section in ipairs({ "char", "profileKeys" }) do
		local characters = sv[section]
		if type(characters) == "table" then
			for characterKey in pairs(characters) do
				if IsOtherClientKey(characterKey, realmClient) then
					characters[characterKey] = nil
					pruned[characterKey] = true
				end
			end
		end
	end
	if type(sv.profiles) == "table" then
		for characterKey in pairs(pruned) do
			if not profilesInUse[characterKey] then
				sv.profiles[characterKey] = nil
			end
		end
	end
end

---@return nil
local function PruneOtherClientCharacters()
	local currentKey = ns.db.keys and ns.db.keys.char
	local sv = ns.db.sv
	if type(currentKey) ~= "string" or type(sv) ~= "table" then
		return
	end
	local realmClient = currentKey:find(REALM_KEY_SEPARATOR, 1, true) ~= nil
	local profilesInUse = { [ns.db.keys.profile or ""] = true }
	for characterKey, profileName in pairs(sv.profileKeys or {}) do
		if not IsOtherClientKey(characterKey, realmClient) then
			profilesInUse[profileName] = true
		end
	end
	PruneSavedTable(sv, realmClient, profilesInUse)
	for _, namespace in pairs(sv.namespaces or {}) do
		if type(namespace) == "table" then
			PruneSavedTable(namespace, realmClient, profilesInUse)
		end
	end
end

-- MIGRATION (remove after 2027-01-30): saved values of settings the options panels and the Quest Arrow's menu no longer have
local CUT_PROFILE_KEYS = {
	"giverCleanup",
	"giverLevels",
	"markBestReward",
	"shareInterval",
	"shareWhispers",
	"zoneShareOfferSound",
	"dungeonMissed",
	"zoneGap",
	"showQuestLevels",
	"markUntracked",
	"zoneSort",
	"currentZoneFirst",
	"questSort",
	"completedFirst",
	"closeInCombat",
	"sleekBorders",
	"showObjectiveAreas",
	"showZoneInfo",
	"fonts",
}
local CUT_ROUTES_KEYS = {
	"hideQuestieIcons",
	"markerScale",
	"wideMarkerScale",
	"minimapMarkerScale",
	"showLine",
	"lineSpeed",
	"lineOpacity",
	"arrowScale",
	"lockArrow",
	"questsListed",
	"localQuestRange",
	"routeFocus",
	"hideInRaids",
	"hideInInstances",
	"showTargetButtons",
}
local CUT_GLOBAL_KEYS = { "scale", "mapScale" }

---@param saved any
---@param keys string[]
---@return nil
local function DropKeys(saved, keys)
	if type(saved) ~= "table" then
		return
	end
	for _, key in ipairs(keys) do
		saved[key] = nil
	end
end

--[[
	MIGRATION (remove after 2027-01-30): a setting with no control left goes back to its default in every
	profile, as nobody could change it back. It works on the saved table before anything reads a section:
	AceDB fills in a section's defaults on its first read, and a key dropped after that would stay nil
]]
---@return nil
local function DropCutSettings()
	local sv = ns.db.sv
	if type(sv) ~= "table" then
		return
	end
	for _, profile in pairs(type(sv.profiles) == "table" and sv.profiles or {}) do
		DropKeys(profile, CUT_PROFILE_KEYS)
		DropKeys(type(profile) == "table" and profile.routes, CUT_ROUTES_KEYS)
	end
	DropKeys(sv.global, CUT_GLOBAL_KEYS)
end

function ns:OnAddonLoaded(name)
	if name ~= ADDON_NAME then
		return
	end

	ns.db = LibStub("AceDB-3.0"):New(ns.SAVED_VARIABLES_NAME, ns.DATABASE_DEFAULTS, true)
	PruneOtherClientCharacters()
	DropCutSettings() -- MIGRATION (remove after 2027-01-30)
	-- The fonts made as the files loaded take the saved font settings before anything is laid out
	ns.SyncFonts()
	for _, message in ipairs({ "OnProfileChanged", "OnProfileReset", "OnProfileCopied" }) do
		ns.db.RegisterCallback(ns, message, "ApplyProfile")
	end

	--[[
		The options panels and the events come first, so a feature that errors as it sets up below takes
		only itself down; each setup step runs through securecall, which reports its error and carries on
	]]
	ns.RegisterOptionsPanels()
	RegisterLoadedEvents()
	ns.ApplyFeatureEvents()

	StartWideQuestLog()
	-- Zone Info under the map, built before the saved settings (Zone-Info.lua)
	if ns.zoneInfo and ns.zoneInfo.Apply then
		securecall(ns.zoneInfo.Apply)
	end
	securecall(ns.ApplyQuestGiverCleanup)
	if ns.OnDatabaseReady then
		securecall(ns.OnDatabaseReady, ns)
	end
end

--------------------------------------------------------------------------------
-- Welcome
--------------------------------------------------------------------------------

function ns:PrintWelcome()
	if not ns.db.profile.showWelcome then
		return
	end
	ns:PrintMessage(L["CHAT_LOADED"]:format(ns.Version))
end

-- Prints on every login while it holds, ignoring the welcome toggle: it's a conflict, not a greeting. It never turns either add-on off.
function ns:WarnIfPredecessorLoaded()
	if C_AddOns.IsAddOnLoaded(ns.PREDECESSOR_ADDON_NAME) then
		ns:PrintMessage(L["CHAT_PREDECESSOR_LOADED"])
	end
end

-- Prints regardless of the welcome toggle: it explains missing features, not a greeting.
function ns:NoteIfQuestieMissing()
	C_Timer.After(ns.QUESTIE_NOTICE_DELAY, function()
		if not C_AddOns.IsAddOnLoaded(ns.QUESTIE_ADDON_NAME) then
			ns:PrintMessage(L["CHAT_QUESTIE_MISSING_FEATURES"])
		end
	end)
end

function ns:OnPlayerLogin()
	ns:PrintWelcome()
	ns:WarnIfPredecessorLoaded()
	ns:NoteIfQuestieMissing()
end
