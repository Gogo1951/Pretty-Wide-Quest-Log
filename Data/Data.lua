local ADDON_NAME, ns = ...
ns.L = LibStub("AceLocale-3.0"):GetLocale(ADDON_NAME)

--------------------------------------------------------------------------------
-- Identity
--------------------------------------------------------------------------------

ns.ADDON_TITLE = ns.L["ADDON_TITLE"]
-- Not Wide Quest Log Plus's table, so its settings don't carry over
ns.SAVED_VARIABLES_NAME = "PrettyWideQuestLogDB"

-- Both hook the quest log, so they must not run together
ns.PREDECESSOR_ADDON_NAME = "WideQuestLogPlus"

-- Without Questie, a chat line says so this long after login, past the welcome lines
ns.QUESTIE_ADDON_NAME = "Questie"
ns.QUESTIE_NOTICE_DELAY = 20

-- VoiceOver and Spoken Quests, its fork, which keeps the VoiceOver global (ns.GetVoiceOver)
ns.VOICEOVER_ADDON_NAMES = { "AI_VoiceOver", "Spoken_Quests" }

--------------------------------------------------------------------------------
-- Links
--------------------------------------------------------------------------------

ns.LINKS = {
	DISCORD = "https://discord.gg/eh8hKq992Q",
	GITHUB = "https://github.com/Gogo1951/Pretty-Wide-Quest-Log",
	CURSEFORGE = "https://www.curseforge.com/wow/addons/pretty-wide-quest-log",
	WAGO = "https://addons.wago.io/addons/pretty-wide-quest-log",
}

-- White, so it takes the quest ID's color
ns.WOWHEAD_LINK_ICON = "Interface/AddOns/" .. ADDON_NAME .. "/Includes/Images/PWQL_Link"

ns.ZONE_SHARE_ALERT_SOUND = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Sounds\\Quests-to-Share.ogg"

--------------------------------------------------------------------------------
-- Colors
--------------------------------------------------------------------------------

ns.PALETTE = {
	TITLE = "FFD100", -- Gold: Titles, Headers, Section Names, Field Titles
	INFO = "00BBFF", -- Blue: Interactions, Toggles, Links, Keybinds, Slash Commands
	BODY = "FFFFFF", -- White: Descriptions, Options Body Text
	HELP = "CCCCCC", -- Silver: Pro Tips, Helper Text
	TEXT = "FFFFFF", -- White: Messages, Values, Spell Names
	ON = "33CC33", -- Green: On
	OFF = "CC3333", -- Red: Off
	SEPARATOR = "AAAAAA", -- Gray: Separators, Dividers
	MUTED = "808080", -- Dark Gray: Meta-data, Version Numbers
	VALUE = "FFFF99", -- Light Yellow: What a Setting Is Set To, in a Menu
	ARROW_ON_COURSE = "00FF00", -- Green: The Quest Arrow Pointing Ahead
	ARROW_TURN = "FFFF00", -- Yellow: The Quest Arrow Pointing to the Side
	ARROW_WRONG_WAY = "FF3333", -- Red: The Quest Arrow Pointing Behind
	ROUTE_LINE = "333333", -- Dark Gray: The Route's Line, Plain on the Yellow Maps
	ROUTE_DUNGEON_RING = "00BBFF", -- Blue: A Marker's Ring for a Dungeon Objective, the Info Color
	ROUTE_IGNORED_RING = "CCCCCC", -- Light Gray: A Marker's Ring for an Ignored Objective
	ROUTE_PARTY_RING = "FFFFFF", -- White: A Marker's Ring for a Party Member's Objective, and Join Up with Group's
	ROUTE_MEET = "FFD100", -- Gold: Join Up with Group's Disc, Under the Quest Log's Blue Party Icon
	ROUTE_PREDICTED = "808080", -- Gray: A Marker's Disc for an Objective of a Quest Not Picked Up Yet
	ROUTE_FLIGHT = "33CC33", -- Green: A Flight Path's Marker, a Flight Master Not Yet Talked To
	ROUTE_MORE = "FFFFFF", -- White: The "…" Marker's Fill Where the Zone Map Stops Drawing the Route, Its Ring and Dots the Line's
	QUEST_TIMER_LOW = "FF3333", -- Red: A Timed Quest's Last Minute on the Quest Arrow
	PARCHMENT_GAIN = "1D6B1D", -- Deep Green: A Skin's Experience Share, Read on the Parchment
	PARCHMENT_TIMER = "1A4FA0", -- Deep Blue: A Timed Quest's Time Remaining, Read on the Parchment
}

ns.CLASS_COLORS = {
	DEATHKNIGHT = "C41E3A",
	DRUID = "FF7C0A",
	HUNTER = "AAD372",
	MAGE = "3FC7EB",
	MONK = "00FF98",
	PALADIN = "F48CBA",
	PRIEST = "FFFFFF",
	ROGUE = "FFF468",
	SHAMAN = "0070DD",
	WARLOCK = "8788EE",
	WARRIOR = "C69B6D",
}

--------------------------------------------------------------------------------
-- Options Registry
--------------------------------------------------------------------------------

ns.OPTIONS_REGISTRY = {
	General = ADDON_NAME,
	QuestLog = ADDON_NAME .. "_QuestLog",
	QuestList = ADDON_NAME .. "_QuestList",
	QuestDetails = ADDON_NAME .. "_QuestDetails",
	WindowMap = ADDON_NAME .. "_WindowMap",
	NPCDialogue = ADDON_NAME .. "_NPCDialogue",
	QualityOfLife = ADDON_NAME .. "_QualityOfLife",
	QuestRoute = ADDON_NAME .. "_QuestRoute",
	QuestArrow = ADDON_NAME .. "_QuestArrow",
	MapsObjectives = ADDON_NAME .. "_MapsObjectives",
	Minimap = ADDON_NAME .. "_Minimap",
	ZoneMap = ADDON_NAME .. "_ZoneMap",
	WideMap = ADDON_NAME .. "_WideMap",
	Profiles = ADDON_NAME .. "_Profiles",
	FeedbackSupport = ADDON_NAME .. "_FeedbackSupport",
	Diagnostics = ADDON_NAME .. "_Diagnostics",
}

--------------------------------------------------------------------------------
-- Layout
--------------------------------------------------------------------------------

local LAYOUT = {}
ns.LAYOUT = LAYOUT

-- x/y values are offsets from the window's top-left corner

--[[
	Every gap, margin and padding is a step on this scale, so spacing says how closely things belong:
	2 pieces of one thing, 4 lines of a paragraph, 8 a heading to its text, 16 groups, 32 sections.
	Positions that line up with Blizzard's art, and Blizzard's own sizes, stay as they are
]]
local SPACE = { TIGHT = 2, LINE = 4, NEAR = 8, GROUP = 16, SECTION = 32 }
LAYOUT.SPACE = SPACE

-- Two columns of reward buttons (147px each, 1px apart), which can't shrink
LAYOUT.REWARD_COLUMNS_WIDTH = 147 + 1 + 147
LAYOUT.TEXT_MARGIN = SPACE.GROUP

local ART_PARCHMENT_LEFT, ART_PARCHMENT_RIGHT = 348, 658
LAYOUT.EXTRA_WIDTH = (LAYOUT.REWARD_COLUMNS_WIDTH + 2 * LAYOUT.TEXT_MARGIN) - (ART_PARCHMENT_RIGHT - ART_PARCHMENT_LEFT)

LAYOUT.BASE_WIDTH = 724 + LAYOUT.EXTRA_WIDTH
LAYOUT.BASE_HEIGHT = 513
LAYOUT.PANE_TOP = 75 -- Top of the quest list and the quest details
LAYOUT.PANE_INSET = 151 -- Vertical space the panes never occupy
LAYOUT.ROW_HEIGHT = 16 -- A quest list row's own frame: one line of text

-- A quest row is the house row (Style Guide → MENUS → Rows); a zone header matches it
LAYOUT.ROW_PADDING = SPACE.TIGHT
LAYOUT.ZONE_SHARE_BUTTON_HEIGHT = 16
LAYOUT.QUEST_ROW_HEIGHT = 28
LAYOUT.HEADER_ROW_HEIGHT = LAYOUT.QUEST_ROW_HEIGHT

LAYOUT.LIST_LEFT = 19
LAYOUT.LIST_WIDTH = 300
LAYOUT.DETAIL_LEFT = LAYOUT.LIST_LEFT + LAYOUT.LIST_WIDTH + 41

LAYOUT.PARCHMENT_LEFT = ART_PARCHMENT_LEFT
LAYOUT.PARCHMENT_RIGHT = ART_PARCHMENT_RIGHT + LAYOUT.EXTRA_WIDTH
LAYOUT.PARCHMENT_TOP = 74

-- Level with Classic's first quest row; the own window's list starts a row lower, under its search box (Forever-Quest-List.lua)
LAYOUT.CONTENT_LEFT = LAYOUT.PARCHMENT_LEFT + LAYOUT.TEXT_MARGIN
LAYOUT.CONTENT_WIDTH = LAYOUT.REWARD_COLUMNS_WIDTH
LAYOUT.CONTENT_TOP = LAYOUT.PANE_TOP + LAYOUT.HEADER_ROW_HEIGHT + LAYOUT.ROW_PADDING

-- Blizzard leaves none on Classic Era and a little on WoW Forever; this makes both the same
LAYOUT.LINE_SPACING = SPACE.LINE

LAYOUT.TITLE_SPACE_BELOW = SPACE.NEAR
LAYOUT.DAILY_RESET_SPACE_BELOW = SPACE.NEAR -- Under TBC's daily reset line, which sits between the title and the objectives
LAYOUT.HEADING_SPACE_BELOW = SPACE.NEAR
LAYOUT.HEADING_SPACE_ABOVE = SPACE.SECTION

-- Blizzard sets the title and section headings in one font; these shrink (18 to 15 in English) so the title stands over them
LAYOUT.SECTION_HEADING_SHRINK = 3

-- WoW Forever's Rewards heading sits 3px higher in its block than Description, so its gap is 3px more to match
LAYOUT.REWARDS_HEADING_RISE = 3

-- Above and below the reward buttons; Blizzard leaves them nearly touching the lines around them
LAYOUT.REWARD_BUTTONS_SPACE = SPACE.NEAR

-- Between reward lines Blizzard leaves 5; gold and experience together get a blank line's worth between them
LAYOUT.REWARD_LINE_SPACE = SPACE.NEAR
LAYOUT.MONEY_EXPERIENCE_SPACE = SPACE.GROUP

-- The page's left edge stays Blizzard's, as the page is only two reward columns wide
LAYOUT.PAGE_TOP = SPACE.GROUP

-- Between the quests in a quest giver's list; Blizzard leaves 2
LAYOUT.QUEST_LINE_SPACE = SPACE.NEAR

-- Blizzard's money frames keep their last coin this far inside their right edge
LAYOUT.MONEY_RIGHT_PADDING = 13

LAYOUT.QUEST_ID_GAP = SPACE.SECTION
LAYOUT.QUEST_ID_FONT_SHRINK = 2

-- Drawn inline, the chain link sits level with the line's top; this drop centers it on the capitals
LAYOUT.LINK_ICON_DROP = SPACE.LINE

-- The untracked eye fills its square edge to edge, unlike Blizzard's check, so a gap keeps it off the title
LAYOUT.CHECK_X = SPACE.LINE
LAYOUT.CHECK_GAP = SPACE.LINE
LAYOUT.QUEST_TEXT_X = LAYOUT.CHECK_X + 16 + LAYOUT.CHECK_GAP
LAYOUT.HEADER_TEXT_X = LAYOUT.QUEST_TEXT_X

-- The untracked eye takes the zone minus buttons' highlight red, bright enough for its thin lines to read
ns.TRACKING_MARKS = {
	tracked = { texture = "Interface/Buttons/UI-CheckBox-Check", color = "40E0D0" },
	untracked = {
		texture = "Interface/AddOns/" .. ADDON_NAME .. "/Includes/Images/PWQL_Untracked",
		color = "A0100C",
	},
}

-- After the name of the zone the player is in
ns.CURRENT_ZONE_MARK = "|TInterface/RaidFrame/ReadyCheck-Ready:0|t"

-- Above every zone header but the first
LAYOUT.HEADER_GAP = SPACE.NEAR

-- Bottom buttons: the outer ones' offsets from the window's corners
LAYOUT.BUTTON_BOTTOM = 54
LAYOUT.BUTTON_LEFT = 17
LAYOUT.BUTTON_RIGHT = 43
LAYOUT.BUTTON_WIDTH = 123
LAYOUT.BUTTON_HEIGHT = 21

LAYOUT.ZONE_SHARE_BUTTON_PADDING = SPACE.GROUP

-- Expand All and Track All, from the quest log's own "All" spot; each at least a bottom button wide
LAYOUT.LIST_BUTTONS_X = 74
LAYOUT.LIST_BUTTONS_Y = -53
LAYOUT.LIST_BUTTONS_GAP = SPACE.NEAR
LAYOUT.LABEL_PADDING = SPACE.SECTION

LAYOUT.DETAIL_SCROLL_SLOT_X = 673 + LAYOUT.EXTRA_WIDTH

-- The opaque part of Includes/Images/PWQL_BotRight stops 176px into the piece and 211px down it
LAYOUT.ART_INSET_RIGHT = LAYOUT.BASE_WIDTH - (515 + LAYOUT.EXTRA_WIDTH + 176)
LAYOUT.ART_INSET_BOTTOM = 256 - 211 + 1
LAYOUT.GRIP_INSET = SPACE.LINE

-- A window dragged taller still leaves this much of the screen below it
LAYOUT.MINIMUM_BOTTOM_CLAMP = SPACE.GROUP

--------------------------------------------------------------------------------
-- Messages
--------------------------------------------------------------------------------

-- WoW Forever blocks raid-marker tokens in group chat, so group messages drop it there; whispers keep it
ns.TARGET_MARKER = "{rt3}"

-- SendChatMessage rejects anything longer, in bytes
ns.CHAT_MESSAGE_MAX_LENGTH = 255

-- Any sooner than the minimum and the game calls a party member busy
ns.SHARE_INTERVAL_MIN = 3
ns.SHARE_INTERVAL_MAX = 10

--[[
	Dungeon-Quests.lua: how often to check the party has gathered; the longest shares wait for everyone in
	range; after a login or reload inside, members seen this long after the first count as already served
]]
ns.DUNGEON_CHECK_INTERVAL = 2
ns.DUNGEON_SHARE_MAX_WAIT = 60
ns.DUNGEON_LOGIN_GRACE = 10

--[[
	Zone-Share-Offer.lua: the wait after a join for Questie to swap quest logs; how long past that to keep
	trying while zones or quests aren't known; after a login or reload in a group, the wait for Questie to start
]]
ns.ZONE_OFFER_DELAY = 20
ns.ZONE_OFFER_MAX_WAIT = 60
ns.ZONE_OFFER_QUESTIE_WAIT = 30
