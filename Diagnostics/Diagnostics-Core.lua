local _, ns = ...

--------------------------------------------------------------------------------
-- Diagnostic Tools
--------------------------------------------------------------------------------

--[[
    Environment probing and state capture for bug reports, not unit tests. WoW's
    sandboxed Lua has no assertion runner, so everything here is read-only and
    side-effect free. The one exception is the explicit Taint Log button, which
    sets the taintLog CVar. Reports build only on a button press, never on load
    or panel open.
]]

--------------------------------------------------------------------------------
-- Runtime State
--------------------------------------------------------------------------------

--[[
    Runtime-only state. NOT a SavedVariable. File-scope init is correct here --
    the "initialize on PLAYER_LOGIN" rule applies only to SavedVariables, which
    don't exist until the client loads them. This is a plain namespace table, so
    it starts false at every login and is never persisted.

    outputs holds each report tab's one output box (settings, code, data,
    localization),
    status each report's last run state, and running the tab whose run is in
    flight, or nil.
]]
ns.diagnostics = ns.diagnostics
	or {
		enabled = false,
		logging = false,
		log = nil,
		outputs = {},
		status = {},
		running = nil,
	}

--------------------------------------------------------------------------------
-- Strings
--------------------------------------------------------------------------------

--[[
    Diagnostics strings are intentionally NOT localized. They are
    developer-facing troubleshooting text; translating them is wasted effort for
    zero player value. Every diagnostics string lives here as plain English, in
    the diagnostics files only -- never in Locales/. The one exception is the
    add-on's own display name (ns.ADDON_TITLE), which is the add-on's identity,
    not a diagnostics string.
]]
local TITLE = ns.ADDON_TITLE

ns.DiagnosticsStrings = {
	TAB = "Diagnostic Tools",
	WARNING = "These tools help diagnose problems and are meant for developers. They won't change how the add-on works, but their output includes technical details about your client and installed add-ons. Leave this off unless you're troubleshooting with someone.",
	ENABLE = "Enable Diagnostic Tools",
	ENABLE_DESCRIPTION = "Shows the tools below for this session only. Turning it off stops the event log and clears every report.",

	TAB_RUN_TESTS = "Run Tests",
	TAB_SETTINGS = "Settings",
	TAB_CODE = "Code",
	TAB_DATA = "Data",
	TAB_LOCALIZATION = "Localization",
	SECTION_SETTINGS = "Settings & Configuration",
	SECTION_CODE = "Code",
	SECTION_DATA = "Data",
	SECTION_LOCALIZATION = "Localization",

	RUN_TESTS_INTRO = "Live tools for catching a problem as it happens. Turn on what you need, reproduce the problem, then copy what they caught.",
	EVENT_LOG_TITLE = "Event Log",
	EVENT_LOG_INTRO = "Records the events "
		.. TITLE
		.. " listens to, in the order they fired, showing whether an event never fired, or fired and nothing happened.",
	EVENT_LOG_IDLE = "Not capturing.",
	EVENT_LOG_CAPTURING = "Capturing. Reproduce the problem, then press Stop.",
	EVENT_LOG_STOPPED = "Stopped: %s events captured.",
	EVENT_LOG_START = "Start",
	EVENT_LOG_START_DESCRIPTION = "Starts capturing " .. TITLE .. "'s events, replacing anything captured before.",
	EVENT_LOG_STOP = "Stop",
	EVENT_LOG_STOP_DESCRIPTION = "Stops capturing and keeps what was captured, ready to show.",
	EVENT_LOG_SHOW = "Show",
	EVENT_LOG_SHOW_DESCRIPTION = "Prints the captured events in the box below, ready to copy.",
	EVENT_LOG_PRIVACY = "The log includes the text of chat messages it catches, whispers too. Read it through before you paste it anywhere.",
	TRACKER_TAINT_TITLE = "Tracker Taint Watch",
	TRACKER_TAINT_INTRO = 'Getting "tainted by '
		.. TITLE
		.. '" errors from the objective tracker or Edit Mode? Press Start, then use the quest log as usual: track and untrack quests, open and close zones, click quests, and click quests in the objective tracker. It checks the tracker after each of '
		.. TITLE
		.. "'s actions, says in chat the first time one leaves it tainted, and logs every step.",
	TRACKER_TAINT_IDLE = "Not watching.",
	TRACKER_TAINT_WATCHING = "Watching, nothing tainted by " .. TITLE .. " yet.",
	TRACKER_TAINT_STOPPED = "Stopped. Nothing was tainted by " .. TITLE .. ".",
	TRACKER_TAINT_FOUND = "Found: %s, %s.",
	TRACKER_TAINT_CHAT = "Objective tracker tainted: %s, %s. Diagnostic Tools has the full log.",
	TRACKER_TAINT_START = "Start",
	TRACKER_TAINT_START_DESCRIPTION = "Starts watching the objective tracker, replacing anything caught before.",
	TRACKER_TAINT_STOP = "Stop",
	TRACKER_TAINT_STOP_DESCRIPTION = "Stops watching and keeps what was caught, ready to show.",
	TRACKER_TAINT_SHOW = "Show",
	TRACKER_TAINT_SHOW_DESCRIPTION = "Prints every step and what it tainted in the box below, ready to copy.",
	TAINT_TITLE = "Taint Log",
	TAINT_INTRO = 'Seeing "action blocked" or "interface action failed" errors? Turn this on and the game records the cause to a file. Send the file along with your bug report.',
	TAINT_STATE = "Taint logging is currently set to level %d (0 = off, 2 = verbose).",
	TAINT_ON = "Turn On",
	TAINT_ON_DESCRIPTION = "Sets taint logging to verbose, so the game writes taint to Logs\\taint.log. It stays on until you turn it off; reload your UI to capture taint from login onward.",
	TAINT_OFF = "Turn Off",
	TAINT_OFF_DESCRIPTION = "Turns taint logging off.",
	TAINT_HINT = "Find the file in your World of Warcraft folder under Logs\\taint.log.",
	GAME_TOOLS_TITLE = "In-Game Tools",
	GAME_TOOLS_INTRO = "WoW has some powerful tools built in! Type these into chat.",
	ETRACE_NAME = "Event Trace",
	ETRACE_DESCRIPTION = "Opens a live window listing every event the game fires, as it fires.",
	ETRACE_COMMAND = "/etrace",
	SCRIPT_ERRORS_NAME = "Console Errors",
	SCRIPT_ERRORS_DESCRIPTION = "Has the game pop up Lua errors as they happen. Type it again with 0 to turn it off.",
	SCRIPT_ERRORS_COMMAND = "/console scriptErrors 1",
	TOOLS_TITLE = "External Tools",
	TOOLS_INTRO = "Funkeh made a pair of add-ons that add-on developers rely on. Bug Grabber catches every Lua error with its full stack, and Bug Sack lets you read them and copy them into a bug report. Install both.",
	BUG_GRABBER_NAME = "Bug Grabber",
	BUG_GRABBER_DESCRIPTION = "Catches every Lua error the game throws.",
	BUG_GRABBER_URL = "https://www.curseforge.com/wow/addons/bug-grabber",
	BUG_SACK_NAME = "Bug Sack",
	BUG_SACK_DESCRIPTION = "Lets you browse caught errors and copy them out.",
	BUG_SACK_URL = "https://www.curseforge.com/wow/addons/bugsack",
	LINK_HINT = "Click in a box, press Ctrl+A, then Ctrl+C to copy it.",

	STOP = "Stop",
	STOP_DESCRIPTION = "Stops the run. Reports that finished stay in the box.",
	COPY_HINT = "Click in the box, press Ctrl+A to select it all, then Ctrl+C to copy.",
	OUTPUT_TITLE = "Output",

	SETTINGS_INTRO = "How " .. TITLE .. " is set up on this character, and what else is installed around it.",
	SETTINGS_RUN_ALL = "Run All Settings Reports",
	CODE_INTRO = "Whether every game event, game function and library "
		.. TITLE
		.. " relies on is present on this client.",
	CODE_RUN_ALL = "Run All Code Reports",
	DATA_INTRO = "Checks every item and quest the add-on ships against this client. Paste a result into a spreadsheet and sort by STATUS to find what needs pruning.",
	DATA_RUN_ALL = "Validate All Data Files",
	LOCALIZATION_INTRO = "Playing in a language other than English and a name or prompt reads wrong? These show what your client calls everything "
		.. TITLE
		.. " names.",
	LOCALIZATION_RUN_ALL = "Run All Localization Reports",
	RUN_ALL_DESCRIPTION = "Runs %s, one after another.",

	EVENTS_TITLE = "Event Registration",
	EVENTS_DESCRIPTION = "Checks that every event " .. TITLE .. " listens to exists on this client.",
	EVENTS_ALL_PASS = "all register",
	EVENTS_SOME_FAIL = "%d failed to register",
	API_TITLE = "API Endpoints",
	API_DESCRIPTION = "Checks that every game function " .. TITLE .. " calls exists on this client.",
	QUEST_LOG_CONTEXT_TITLE = "Quest Log Context",
	QUEST_LOG_CONTEXT_DESCRIPTION = "Shows which quest log loaded, your settings, the selected quest, the reward choice picked and marked with a coin, what Accept and Turn In Quests Automatically would do at the quest giver you're talking to, and every add-on or open window that can change what the quest log shows.",
	TRACKING_CONTEXT_TITLE = "Tracking Context",
	TRACKING_CONTEXT_DESCRIPTION = "Shows the tracking marks setting, how full the watch list is, and whether Questie's tracker is in charge of tracking.",
	SHARING_CONTEXT_TITLE = "Sharing Context",
	SHARING_CONTEXT_DESCRIPTION = "Shows what Share Quests can share right now, whether a quest you pick up would be shared, every switch and setting that decides whether a failed share sends a whisper, and, inside a dungeon, which quests count for it, the announcement as it would go out and the quests for it you haven't picked up.",
	MAP_CONTEXT_TITLE = "Quest Map Context",
	MAP_CONTEXT_DESCRIPTION = "Shows whether the map beside the quest log is open, the zone it shows, whether its unexplored areas can be filled in, whether Questie has icons for the selected quest, and what Zone Info needs to list a zone's quests and items.",
	TOOLTIPS_CONTEXT_TITLE = "Quest Tooltips Context",
	TOOLTIPS_CONTEXT_DESCRIPTION = "Shows the Quest Tooltips switch, whether Questie's tooltips were taken over, the Questie settings they follow, and what they need to list your party's progress.",
	ROUTES_CONTEXT_TITLE = "Routes Context",
	ROUTES_CONTEXT_DESCRIPTION = "Shows the Routes switches, what a route needs from Questie and from where you stand, the timed quests and their warnings, the route as last planned, and where the Quest Arrow and the zone map's route stand.",
	VALIDATE_TITLE = "Validate Data: %s",
	VALIDATE_DESCRIPTION = "Checks every id in this data file against this client and exports the results as tab-separated text.",
	VALIDATE_PROGRESS = "%s / %s IDs",
	DISPLAY_TITLE = "Display Context",
	DISPLAY_DESCRIPTION = "Shows your screen size, UI scale and the quest log's saved size and position.",
	ADDONS_TITLE = "Other Add-ons",
	ADDONS_DESCRIPTION = "Lists every installed add-on with its version, and whether it is loadable or disabled.",
	SAVED_TITLE = "Saved Variables",
	SAVED_DESCRIPTION = "Prints "
		.. TITLE
		.. "'s saved settings, the quest log window's saved size and position, the Quest Arrow's saved spot, and each character's route ignores and flight paths as readable text.",
	LIBS_TITLE = "Library Versions",
	LIBS_DESCRIPTION = "Lists the version of every library " .. TITLE .. " loaded.",
	LOCALE_TITLE = "Locale Context",
	LOCALE_DESCRIPTION = "Shows your client's language, its text and audio language settings, and how many of "
		.. TITLE
		.. "'s own strings loaded.",
	NAMES_TITLE = "Game Names",
	NAMES_DESCRIPTION = "Shows the name your client gives every game string " .. TITLE .. " shows or matches.",
	NAMES_ALL_FOUND = "all found",
	NAMES_SOME_NIL = "%d NIL",
	MESSAGES_TITLE = "Message Length",
	MESSAGES_DESCRIPTION = "Builds each whisper "
		.. TITLE
		.. " can send, with the longest quest title in your log, the dungeon announcement for every quest in your log, and Zone Info's Ask for Shares line naming them, and shows each one's length against the chat limit. Nothing is sent.",

	STATUS_WAITING = "Waiting",
	STATUS_RUNNING = "Running",
	STATUS_DONE = "Done",
	STATUS_STOPPED = "Stopped",
	PROGRESS_RUNNING = "Running %d of %d: %s",
	PROGRESS_DONE = "Finished %d reports.",
	PROGRESS_DONE_ONE = "Finished 1 report.",
	PROGRESS_STOPPED = "Stopped.",
	REPORT_RUN = "Run",
	REPORT_VALIDATE = "Validate",
	REPORT_ERROR = "ERROR: %s",
	REPORT_ERROR_NOTE = "threw an error, see below",
	REPORT_STOPPED = "(stopped before finishing)",
}

--------------------------------------------------------------------------------
-- Enable Gate
--------------------------------------------------------------------------------

-- Off releases the log, stops any run, and clears every report already shown.
function ns:SetDiagnosticsEnabled(value)
	ns.diagnostics.enabled = value and true or false
	if not ns.diagnostics.enabled then
		ns:StopEventLog()
		ns.diagnostics.log = nil
		ns.diagnostics.suppressed = nil
		ns.diagnostics.eventLogReport = nil
		ns:StopTrackerTaintWatch()
		ns.diagnostics.trackerTaint = nil
		ns.diagnostics.trackerTaintReport = nil
		ns:StopDiagnosticRun()
		ns.diagnostics.outputs = {}
		ns.diagnostics.status = {}
		ns.diagnostics.progress = nil
	end
end

--------------------------------------------------------------------------------
-- Report Header
--------------------------------------------------------------------------------

local function GetClientHeader()
	local version, build, _, tocVersion = GetBuildInfo()
	local flavor = (ns.FLAVOR or "?") .. (ns.IS_DISCOVERY and " (Season of Discovery)" or "")
	return string.format(
		"%s %s // Client %s // Build %s // TOC %s // Locale %s // Flavor %s // Data %s",
		ns.ADDON_TITLE,
		ns.Version,
		version,
		build,
		tocVersion,
		GetLocale(),
		flavor,
		tostring(ns.DATA_FOLDER)
	)
end

local function CountKeys(value)
	local count = 0
	if type(value) == "table" then
		for _ in pairs(value) do
			count = count + 1
		end
	end
	return count
end

ns.GetDiagnosticClientHeader = GetClientHeader
ns.CountDiagnosticKeys = CountKeys

-- The panel's own counts; diagnostics never leans on a feature file's helpers.
function ns:FormatCommaNumber(number)
	return (tostring(number):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
end

--------------------------------------------------------------------------------
-- Tooltip Text
--------------------------------------------------------------------------------

--[[
	An item's or spell's tooltip as plain lines, a right-hand column kept after " >> ", for Validate Data through TooltipLines below.
	kind is "item" or "spell". C_TooltipInfo hands the lines over as data where the client ships its
	GetItemByID and GetSpellByID getters; elsewhere they are read off a hidden tooltip that is never shown.
	Color escapes are stripped. A read can throw on an odd ID, so callers protect it
]]
local SCAN_TOOLTIP_NAME = "PrettyWideQuestLogScanTooltip"
local TOOLTIP_DATA_GETTERS = C_TooltipInfo
	and C_TooltipInfo.GetItemByID
	and C_TooltipInfo.GetSpellByID
	and { item = C_TooltipInfo.GetItemByID, spell = C_TooltipInfo.GetSpellByID }
local scanTooltip

local function PlainText(text)
	if type(text) ~= "string" then
		return nil
	end
	return (text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|cn[^:]*:", ""):gsub("|r", ""))
end

local function JoinTooltipLine(left, right)
	left = PlainText(left) or ""
	right = PlainText(right)
	if right and right ~= "" then
		return left .. " >> " .. right
	end
	return left
end

local function ReadTooltipData(kind, id)
	local lines = {}
	local data = TOOLTIP_DATA_GETTERS[kind](id)
	for _, line in ipairs(data and data.lines or {}) do
		lines[#lines + 1] = JoinTooltipLine(line.leftText, line.rightText)
	end
	return lines
end

local function ReadScanTooltip(kind, id)
	if not scanTooltip then
		scanTooltip = CreateFrame("GameTooltip", SCAN_TOOLTIP_NAME, nil, "GameTooltipTemplate")
	end
	scanTooltip:SetOwner(WorldFrame, "ANCHOR_NONE")
	scanTooltip:ClearLines()
	scanTooltip:SetHyperlink(kind .. ":" .. id)
	local lines = {}
	for index = 1, scanTooltip:NumLines() do
		local left = _G[SCAN_TOOLTIP_NAME .. "TextLeft" .. index]
		local right = _G[SCAN_TOOLTIP_NAME .. "TextRight" .. index]
		lines[#lines + 1] = JoinTooltipLine(left and left:GetText(), right and right:IsShown() and right:GetText())
	end
	scanTooltip:Hide()
	return lines
end

ns.GetTooltipLines = TOOLTIP_DATA_GETTERS and ReadTooltipData or ReadScanTooltip

--------------------------------------------------------------------------------
-- Tooltip Lines
--------------------------------------------------------------------------------

--[[
    An item's or spell's tooltip lines through ns.GetTooltipLines, protected,
    because one id the client chokes on must not end a run of a thousand. A
    throw comes back as its message, so the caller can report it.
]]
local function TooltipLines(kind, id)
	local ok, lines = pcall(ns.GetTooltipLines, kind, id)
	if ok then
		return lines, nil
	end
	return {}, tostring(lines)
end

ns.DiagnosticTooltipLines = TooltipLines
