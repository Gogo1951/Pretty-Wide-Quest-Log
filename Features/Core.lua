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
	Rows: event, handler name, and the ns key of the handler's owner table (none: ns). An event listed more
	than once runs every handler in this order; it registers only once a loaded file or quest log part defines one
]]
local EVENTS = {
	{ "ADDON_LOADED", "OnAddonLoaded" },
	{ "PLAYER_LOGIN", "OnPlayerLogin" },
	{ "QUEST_LOG_UPDATE", "OnQuestLogUpdate" },
	{ "QUEST_WATCH_LIST_CHANGED", "OnQuestWatchListChanged" },
	{ "QUEST_ACCEPTED", "OnQuestAccepted" },
	{ "QUEST_REMOVED", "OnQuestRemoved" },
	{ "QUEST_TURNED_IN", "OnQuestTurnedIn" },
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
	{ "PLAYER_REGEN_ENABLED", "OnPlayerRegenEnabled", "questMap" },
	{ "PLAYER_REGEN_ENABLED", "OnPlayerRegenEnabled", "questLogWindow" },
	{ "PLAYER_REGEN_ENABLED", "OnPlayerRegenEnabled", "routesItems" },
	{ "PLAYER_REGEN_ENABLED", "OnPlayerRegenEnabled", "routesMinimap" },
	{ "BAG_UPDATE_DELAYED", "OnBagUpdateDelayed", "routesItems" },
	{ "BAG_UPDATE_COOLDOWN", "OnBagUpdateCooldown", "routesItems" },
	{ "PLAYER_TARGET_CHANGED", "OnPlayerTargetChanged", "routesItems" },
	{ "BAG_UPDATE_DELAYED", "OnBagUpdateDelayed", "zoneInfo" },
	{ "QUEST_ACCEPTED", "OnQuestAccepted", "zoneInfo" },
	{ "QUEST_ACCEPTED", "OnQuestAccepted", "shareOnPickUp" },
	{ "QUEST_REMOVED", "OnQuestRemoved", "zoneInfo" },
	{ "QUEST_TURNED_IN", "OnQuestTurnedIn", "zoneInfo" },
	{ "PLAYER_LEVEL_UP", "OnPlayerLevelUp", "zoneInfo" },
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
}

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

local function RegisterEvent(event)
	if eventFrame:IsEventRegistered(event) then
		return
	end
	eventFrame:RegisterEvent(event)
	ns.EVENT_NAMES[#ns.EVENT_NAMES + 1] = event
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

--------------------------------------------------------------------------------
-- The Wide Quest Log
--------------------------------------------------------------------------------

--[[
	Classic's hooks on Blizzard's quest log can't be undone, so its parts run only with the switch on, read
	once at ADDON_LOADED. The own window (WoW Forever, Mists) builds at once; only its key takeover waits
]]
local wideQuestLogParts = {}

function ns.AddWideQuestLogPart(build)
	ns.hasWideQuestLog = true
	if ns.questLogIsOwnWindow then
		build()
	else
		wideQuestLogParts[#wideQuestLogParts + 1] = build
	end
end

local function StartWideQuestLog()
	ns.wideQuestLogActive = (ns.hasWideQuestLog and ns.db.profile.enableWideQuestLog) and true or false
	if ns.wideQuestLogActive then
		for _, build in ipairs(wideQuestLogParts) do
			securecall(build)
		end
	end
	wideQuestLogParts = nil
end

--------------------------------------------------------------------------------
-- Saved Variables
--------------------------------------------------------------------------------

--[[
	MIGRATION (remove after 2026-12-12): the quest giver window cleanup moved from the Quality of Life
	panel, where its switch also needed Quality of Life's, to the NPC Dialogue panel, where it stands alone.
	A profile that had Quality of Life off had the cleanup off too, so it keeps it off, checked once for
	each profile. On removal, giverCleanupMoved is set to nil on every profile in its place
]]
local function MoveQuestGiverCleanup(profile)
	if profile.giverCleanupMoved then
		return
	end
	if profile.enableQualityOfLife == false then
		profile.giverCleanup = false
	end
	profile.giverCleanupMoved = true
end

function ns:ApplyProfile()
	MoveQuestGiverCleanup(ns.db.profile) -- MIGRATION (remove after 2026-12-12)
	ns.SyncFonts()
	ns.ApplyQuestGiverCleanup()
	if ns.wideQuestLogActive then
		ns.RefreshQuestLog()
		if ns.hasQuestMap then
			ns.questMap.RequestRefresh()
		end
		if ns.zoneInfo and ns.zoneInfo.Apply then
			ns.zoneInfo.Apply()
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
	AceDB keys a character "Name - Realm" on realm clients and "First Last" on WoW Forever, so a key shaped the
	other way came from a copied WTF folder: its char section, profile choice and unused profile are dropped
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

function ns:OnAddonLoaded(name)
	if name ~= ADDON_NAME then
		return
	end

	ns.db = LibStub("AceDB-3.0"):New(ns.SAVED_VARIABLES_NAME, ns.DATABASE_DEFAULTS, true)
	PruneOtherClientCharacters()
	MoveQuestGiverCleanup(ns.db.profile) -- MIGRATION (remove after 2026-12-12)
	-- The fonts made as the files loaded take the saved font settings before anything is laid out
	ns.SyncFonts()
	for _, message in ipairs({ "OnProfileChanged", "OnProfileReset", "OnProfileCopied" }) do
		ns.db.RegisterCallback(ns, message, "ApplyProfile")
	end

	--[[
		Panels and events first, so a feature erroring in setup below takes only itself down. Classic quest log
		parts define handlers as they run, hence the second registration pass
	]]
	ns.RegisterOptionsPanels()
	RegisterLoadedEvents()

	StartWideQuestLog()
	RegisterLoadedEvents()
	-- Zone Info under the map, built before the saved settings on WoW Forever and Mists (Zone-Info.lua)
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

-- Every login, whatever the welcome toggle: a conflict, not a greeting. Never turns either add-on off.
function ns:WarnIfPredecessorLoaded()
	if C_AddOns.IsAddOnLoaded(ns.PREDECESSOR_ADDON_NAME) then
		ns:PrintMessage(L["CHAT_PREDECESSOR_LOADED"])
	end
end

-- Whatever the welcome toggle: it explains missing features, not a greeting.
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
