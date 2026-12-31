local L = LibStub("AceLocale-3.0"):NewLocale("Pretty-Wide-Quest-Log", "enUS", true)
if not L then
	return
end

--------------------------------------------------------------------------------
-- Add-on
--------------------------------------------------------------------------------

L["ADDON_TITLE"] = "Pretty Wide Quest Log"
L["ADDON_SHORT_NAME"] = "PWQL"
-- TRANSLATORS: joins the items of a list, such as quest links or party members' names
L["LIST_SEPARATOR"] = ", "
L["CHAT_LOADED"] =
	"Version %s. Settings (including the option to disable this message) are under Options > AddOns > Pretty Wide Quest Log. Enjoying this add-on? Tell a friend, Favorite it on CurseForge, or Star it on GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "As a safety precaution, the Options Interface cannot be opened during combat."
L["CHAT_KEY_BINDINGS_IN_COMBAT"] = "As a safety precaution, the game's Key Bindings cannot be opened during combat."
-- TRANSLATORS: the first %s is the game menu's Options label, the second its Key Bindings label, both from the client
L["KEY_BINDINGS_LOCATION"] = "Open the game menu, then %s, then %s, and find the Pretty Wide Quest Log section."
L["CHAT_QUESTIE_MISSING_FEATURES"] =
	"Without Questie there's no quest route or Quest Arrow, the quest map shows less, and quest chains and the Turn-In total stay hidden. Turn on Questie in the AddOns list to see them."
L["CHAT_PREDECESSOR_LOADED"] =
	"Wide Quest Log Plus is also turned on, and the two will fight over the quest log. Turn off Wide Quest Log Plus in the AddOns list, then reload."

--------------------------------------------------------------------------------
-- Options: General Panel
--------------------------------------------------------------------------------

L["OPTIONS_RESET"] = "Reset"
L["OPTIONS_DESCRIPTION"] =
	"Wide quest log and quest helper for leveling: a quest route through the quests you pick, a waypoint arrow, quest levels, tags, rewards, quest chains, a quest map, and party quest sharing. Works with Questie, Spoken, VoiceOver, and ElvUI."
L["ENABLE_WELCOME_MESSAGE"] = "Enable Welcome Message"
L["ENABLE_WELCOME_MESSAGE_DESCRIPTION"] = "Shows the Pretty Wide Quest Log welcome message when you log in."
L["OPTIONS_FEATURES_HEADER"] = "Features"
L["WIDE_QUEST_LOG"] = "Wide Quest Log"
L["FEATURE_WIDE_QUEST_LOG_DESCRIPTION"] =
	"Swaps Blizzard's quest log for the wide one, with the map beside it. Takes effect after a reload."
L["SHOW_EXPAND_ALL"] = "Show Expand and Collapse All Button"
L["SHOW_EXPAND_ALL_DESCRIPTION"] =
	"Adds a button beside the quest log's search box that opens or closes every zone at once."
-- TRANSLATORS: the button SHOW_EXPAND_ALL adds to the quest log; opens every zone in the quest list, or closes them all
L["QUEST_LOG_EXPAND_ALL"] = "Expand All"
L["QUEST_LOG_COLLAPSE_ALL"] = "Collapse All"
-- TRANSLATORS: a switch on the main page
L["QUEST_ROUTE"] = "Quest Route"
L["QUEST_ARROW"] = "Quest Arrow"
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["AUTOMATION"] = "Automation"
L["FEATURE_AUTOMATION_DESCRIPTION"] =
	"Accepts quests, turns them in, and picks rewards for you, as set on the Automation page. Off means every click is yours."
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["GROUP_QUESTING"] = "Group Questing"
L["FEATURE_GROUP_QUESTING_DESCRIPTION"] =
	"Sharing, announcing, and questing together, as set on the Group Questing page."
-- TRANSLATORS: the page's name in the list of pages; TAB_QUESTS_TITLE is the title at its top
L["TAB_QUESTS"] = "Quests"
L["TAB_QUESTS_TITLE"] = "Quests to Pick Up"
L["QUEST_LEVELS_HEADER"] = "Quest Levels"
-- TRANSLATORS: the first %d is your level, then the lowest and the highest quest level that show
L["QUEST_LEVELS_RANGE"] = "At level %d, that's quests from level %d to %d."
L["YOUR_ROUTE_HEADER"] = "Your Route"
L["TAB_MAPS"] = "Maps"
L["ZONE_MAP_HEADER"] = "Zone Map"
L["OTHER_MAPS_HEADER"] = "Other Maps"
L["TAB_AUTOMATION_DESCRIPTION"] = "What the add-on clicks for you."
L["ENABLE_AUTOMATION"] = "Enable Automation"
L["ENABLE_AUTOMATION_DESCRIPTION"] = "Off means every click is yours. Your choices under it are kept."
L["AUTOMATION_HOLD_SHIFT"] = "Hold Shift while talking to a quest giver to do it yourself."
L["TAB_GROUP_QUESTING_DESCRIPTION"] = "Questing with friends."
L["ENABLE_GROUP_QUESTING"] = "Enable Group Questing"
L["ENABLE_GROUP_QUESTING_DESCRIPTION"] = "Turns everything on this page on or off."
L["QUEST_TOOLTIPS"] = "Quest Tooltips"
L["FEATURE_QUEST_TOOLTIPS_DESCRIPTION"] =
	"Lays out the quest lines Questie adds to mob, object, item, and map icon tooltips the way the Quest Arrow lists a waypoint, with your party's progress under each objective. Turn it off to see Questie's own lines."
-- TRANSLATORS: Maps is the page named TAB_MAPS
L["FEATURE_QUEST_ROUTE_DESCRIPTION"] =
	"One marker for each objective, joined into a route in the order to do them. Where it shows is set on the Maps page."
L["FEATURE_QUEST_ARROW_DESCRIPTION"] =
	"Shows an arrow on screen, the Quest Arrow, pointing to the next waypoint on the route, with the quests and objectives to do there. By default it hides in raid groups and instances. Hides Blizzard's quest tracker while it's on."
L["RELOAD_PROMPT"] = "Pretty Wide Quest Log switches quest logs after a reload. Reload now?"
L["OPTIONS_KEY_BINDINGS_HEADER"] = "Key Bindings"
L["OPTIONS_KEY_SET"] = "Set Key"
L["OPTIONS_KEY_SET_DESCRIPTION"] = "Opens the game's Key Bindings, where Pretty Wide Quest Log has its own section."

--------------------------------------------------------------------------------
-- Options: Automation Panel
--------------------------------------------------------------------------------

L["PICK_BEST_REWARD"] = "Pick the Best Reward"
L["PICK_BEST_REWARD_DESCRIPTION"] =
	"Picks Pawn's upgrade if you run Pawn, or else the reward that sells for the most. Click another to take it instead."
L["AUTO_ACCEPT"] = "Accept Quests"
-- TRANSLATORS: Quests is the page named TAB_QUESTS
L["AUTO_ACCEPT_DESCRIPTION"] =
	"Accepts quests of the levels and types you chose on the Quests page. The rest wait for you."
L["AUTO_TURN_IN"] = "Turn in Quests"
L["AUTO_TURN_IN_DESCRIPTION"] =
	"Hands in your finished quests. One with a choice of rewards, or one that costs gold or crafting materials, waits for you."

--------------------------------------------------------------------------------
-- Options: Group Questing Panel
--------------------------------------------------------------------------------

L["SHARE_ON_PICK_UP"] = "Share Quests You Pick Up"
L["SHARE_ON_PICK_UP_DESCRIPTION"] = "While in a party, shares a quest you pick up with the members who don't have it."
-- TRANSLATORS: the first %s is the quest's name, the second the party members' names, joined by LIST_SEPARATOR
L["SHARE_ON_PICK_UP_PRINT"] = "Shared %s with %s."
L["ZONE_SHARE_OFFERS"] = "Tell Me What New Party Members Need"
L["ZONE_SHARE_OFFERS_DESCRIPTION"] = "When someone joins, tells you how many of your quests here they could use."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Play this sound now, whether or not the sound is turned on."
L["SAMPLE_EXAMPLE"] = "Example"
L["SAMPLE_QUEST_LOADING"] = "Loading Quest ID: %d"
L["DUNGEON_ANNOUNCE"] = "Announce Dungeon Quests"
L["DUNGEON_ANNOUNCE_DESCRIPTION"] = "Tells your party which quests you have in a dungeon when you walk in."
L["DUNGEON_SHARE"] = "Share Dungeon Quests"
L["DUNGEON_SHARE_DESCRIPTION"] = "Shares a dungeon's quests with your party when you walk in."
-- TRANSLATORS: the heading line above the quest lines; %s is the dungeon
L["DUNGEON_MISSED_QUESTS"] = "Missed Quests for %s"
-- TRANSLATORS: one line per quest: the quest's link, who gives it, then the zone they stand in
L["DUNGEON_MISSED_QUEST"] = "%s available from %s, in %s."
-- TRANSLATORS: as DUNGEON_MISSED_QUEST, when the zone isn't known
L["DUNGEON_MISSED_QUEST_NO_ZONE"] = "%s available from %s."
-- TRANSLATORS: %s is the quest's line, DUNGEON_MISSED_QUEST or just the quest's link; used when the quest can be shared
L["DUNGEON_MISSED_SHARABLE"] = "%s (Shareable)"
-- TRANSLATORS: a switch on the Group Questing page, and in the Quest Arrow menu's Plan sub-menu
L["PARTY_QUESTS"] = "Party Members' Quests"
L["PARTY_QUESTS_DESCRIPTION"] = "Puts quests your party has and you don't on your route."
L["GROUP_UP"] = "Group Up"
L["GROUP_UP_DESCRIPTION"] = "When someone in your zone is off your mini-map, the Quest Arrow leads you to each other."

--------------------------------------------------------------------------------
-- Options: Maps Panel
--------------------------------------------------------------------------------

L["TAB_WAYPOINT_MARKERS_DESCRIPTION"] =
	"One marker on the zone map for each objective and turn-in, in place of a cluster of quest icons."
L["ROUTES_NEED_QUESTIE"] = "Questie is off, so there's no route to show. Turn on Questie in the AddOns list."
-- TRANSLATORS: %s is QUEST_ROUTE
L["MAPS_ROUTE_OFF"] = "%s is off, so these settings aren't being used. Its switch is on the Pretty Wide Quest Log page."
L["SHOW_MINIMAP_MARKERS"] = "Show Waypoint Markers on the Mini-map"
L["SHOW_MINIMAP_MARKERS_DESCRIPTION"] =
	"Puts a small marker on the mini-map for each waypoint on the route, beside Questie's icons. Hover one to see its quests."
L["FULL_SIZE_MAP"] = "Open the Zone Map Full Size"
L["FULL_SIZE_MAP_DESCRIPTION"] = "Opens the zone map maximized, so the route has room."
L["HIDE_PLANNED_MARKERS"] = "Hide Waypoints You Can't Do Yet"
L["HIDE_PLANNED_MARKERS_DESCRIPTION"] =
	"Hides the markers for quests you can't pick up yet, and for their objectives and turn-ins."
-- TRANSLATORS: a setting on the Maps page, and the Quest Arrow menu's row whose sub-menu picks the same thing
L["WAYPOINTS_SHOWN"] = "Show on Zone Map"
L["WAYPOINTS_SHOWN_DESCRIPTION"] = "How much of the route the zone map draws."
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu; %d is how many waypoints, 5, 10 or 20
L["WAYPOINTS_SHOWN_NEXT"] = "Next %d Objectives"
L["WAYPOINTS_SHOWN_ALL"] = "Whole Route"
L["SHOW_WIDE_MAP_MARKERS"] = "Show Waypoint Markers on Continent and World Maps"
L["SHOW_WIDE_MAP_MARKERS_DESCRIPTION"] =
	"Puts a marker on the continent and world maps for each objective and turn-in, in place of Questie's icons. Turn it off to see Questie's icons there instead."

--------------------------------------------------------------------------------
-- Options: Quests Panel
--------------------------------------------------------------------------------

-- TRANSLATORS: the %s are QUEST_ROUTE and QUEST_ARROW
L["QUESTS_ROUTE_OFF"] =
	"%s and %s are off, so these settings aren't being used. Their switches are on the Pretty Wide Quest Log page."
-- TRANSLATORS: as QUESTS_ROUTE_OFF, while Accept Quests (AUTO_ACCEPT) is on
L["QUESTS_ROUTE_OFF_ACCEPT"] =
	"%s and %s are off, so only Accept Quests uses the levels and types here. Their switches are on the Pretty Wide Quest Log page."
-- TRANSLATORS: a popup with an Okay button each time Plan Ahead (PLAN_AHEAD_ZONE) is chosen
L["PREDICTIVE_ROUTES_POPUP"] =
	"Heads up! Plan Ahead maps out the whole zone, so your map might look a little crazy. But there's a method to the madness! Follow the Quest Arrow to spend less time running and more time earning XP. (="
-- TRANSLATORS: a switch on the Quests page, and in the Quest Arrow menu's Plan sub-menu
L["SHOW_FLIGHT_PATHS"] = "Undiscovered Flight Paths"
L["SHOW_FLIGHT_PATHS_DESCRIPTION"] = "Adds to the route each flight master you haven't talked to yet."
L["LOCAL_ESCORT_QUESTS"] = "Escort Quests"
L["LOCAL_ESCORT_QUESTS_DESCRIPTION"] = "Protecting an NPC along the way, which takes time and often a group."
L["LOCAL_OTHER_ZONE_QUESTS"] = "Objectives in Another Zone"
L["LOCAL_OTHER_ZONE_QUESTS_DESCRIPTION"] = "Quests with an objective or turn-in outside the zone you're in."
L["LOCAL_QUEST_LEVEL"] = "Lowest Quest Level"
L["LOCAL_QUEST_LEVEL_DESCRIPTION"] =
	"Quests more than this many levels below you are left off. No Limit takes gray quests too, as many as Questie shows."
L["LOCAL_HIGHEST_QUEST_LEVEL"] = "Highest Quest Level"
L["LOCAL_HIGHEST_QUEST_LEVEL_DESCRIPTION"] =
	"Quests more than this many levels above you show in gray on the map, with the level they go on the route at, so the route doesn't send you to one that's still too hard."
-- TRANSLATORS: %d is a number of levels, 3, 6 or 9, above or below the player's own
L["LOCAL_LEVELS_ABOVE"] = "%d Levels Above You"
-- TRANSLATORS: Highest Quest Level's choice that leaves off every quest above the player's own level
L["LOCAL_LEVELS_YOUR_LEVEL"] = "Your Level"
L["LOCAL_LEVELS_BELOW"] = "%d Levels Below You"
-- TRANSLATORS: Lowest Quest Level's choice that leaves no quest off for being too low, gray ones included
L["LOCAL_LEVELS_NO_LIMIT"] = "No Limit"
L["WHAT_TO_ROUTE_DESCRIPTION"] =
	"Quests in your log are always on the route; these choose what it guides you to pick up."
L["PLAN_AHEAD_HEADER"] = "Plan Ahead"
L["PLAN_AHEAD_DESCRIPTION"] = "How far ahead the route looks for quests to pick up."
-- TRANSLATORS: Plan Ahead's three choices, also the choices under ROUTES_MENU_ROUTE_HEADER on the Quest Arrow's menu
L["PLAN_AHEAD_YOURS"] = "Only My Quests"
L["PLAN_AHEAD_NEARBY"] = "Nearby Pick-Ups Too"
-- TRANSLATORS: the choice that plans the whole zone ahead
L["PLAN_AHEAD_ZONE"] = "All Quests in Zone"
L["QUEST_TYPES_HEADER"] = "Quest Types"
-- TRANSLATORS: added to the end of each Quest Types switch's tooltip, but Objectives in Another Zone's
L["QUEST_TYPES_UNCHECKED"] = "Unchecked, they leave the map too."
-- TRANSLATORS: added to the end of that one switch's tooltip
L["OTHER_ZONE_UNCHECKED"] = "Unchecked, they still show on the map in gray, with the reason."
-- TRANSLATORS: Era and Forever call quests with tag 1 Elite; TBC and later call them Group (PICK_UP_GROUP)
L["PICK_UP_ELITE"] = "Elite Quests"
-- TRANSLATORS: the tooltip of PICK_UP_ELITE and PICK_UP_GROUP; One is a quest
L["PICK_UP_ELITE_DESCRIPTION"] = "One at your level is fine alone. One 4 levels up may need a friend or two."
L["PICK_UP_GROUP"] = "Group Quests"
L["PICK_UP_PVP"] = "PvP Quests"
L["PICK_UP_PVP_DESCRIPTION"] = "Fighting other players, or a battleground."
L["PICK_UP_DUNGEON"] = "Dungeon Quests"
-- TRANSLATORS: PICK_UP_DUNGEON on games with heroic dungeons (TBC and later)
L["PICK_UP_DUNGEON_HEROIC"] = "Dungeon and Heroic Quests"
L["PICK_UP_RAID"] = "Raid Quests"
L["PICK_UP_INSTANCE_DESCRIPTION"] = "Shows where to pick them up. The objectives are inside."

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Help Pretty Wide Quest Log Level Up"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"This add-on was built by players who love this game and want to make it as fun as possible for everyone. We'll never ask for donations. The real satisfaction comes from knowing our work makes the game a little better for you. If it does, we'd love to hear about it!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Here are a few ways you can help us reach more players."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Share Feedback: Found a bug or have an idea? Let us know on Discord. Your feedback helps us improve the add-on, and pull requests are always welcome."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Tell a Friend: Know someone who might enjoy this add-on? Tell them about it. Word of mouth helps more players discover great add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Favorite on CurseForge: Open the CurseForge link below, sign in, and click the star beneath the Download button. Favorites help more players discover the add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Star on GitHub: Open the GitHub link below, sign in, and click Star in the top right. Stars help the project qualify for more free developer tools."
L["OPTIONS_LEVEL_UP_THANKS"] = "Thanks for choosing Pretty Wide Quest Log!"
L["OPTIONS_FEEDBACK"] = "Feedback & Support"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Feedback & Support Links"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "To copy a link, click its box, then press Ctrl+A and Ctrl+C."
L["OPTIONS_VERSION"] = "Version %s"

--------------------------------------------------------------------------------
-- Quest Log Window
--------------------------------------------------------------------------------

-- TRANSLATORS: each QUEST_SUFFIX_* is one letter shown after a quest's level, as in [40D]
L["QUEST_SUFFIX_DUNGEON"] = "D"
L["QUEST_SUFFIX_RAID"] = "R"
L["QUEST_SUFFIX_PVP"] = "P"
L["QUEST_SUFFIX_GROUP"] = "G"
L["QUEST_SUFFIX_ELITE"] = "E"
L["QUEST_ID"] = "Quest ID %d"
-- TRANSLATORS: a quest reward choice's tooltip line, under the item; it has the coin that marks the choice worth the most at a vendor
L["REWARD_SELLS_MOST"] = "Sells for the most of these rewards."
L["REWARD_HONOR"] = "Honor:"
-- TRANSLATORS: over the items a later quest in a chain may reward; it isn't known whether they're all given or one is chosen
L["REWARD_POSSIBLE"] = "Possible Rewards:"
-- TRANSLATORS: the first %d is this quest's step in its chain and the second is how many steps the chain has
L["QUEST_CHAIN_PROGRESS"] = "Quest Chain (%d of %d)"
-- TRANSLATORS: a quest in the chain's dropdown: %s is its name, the first %d its step and the second how many steps the chain has
L["QUEST_CHAIN_PART"] = "%s (%d of %d)"
-- TRANSLATORS: in the menu of a quest in the chain: a quest already handed in
L["QUEST_CHAIN_TURNED_IN"] = "Turned In"
-- TRANSLATORS: %s is the time left as the game writes it, such as "3 Hr 12 Min"
L["DAILY_RESET"] = "Daily quests reset in %s."
-- TRANSLATORS: a row in the menu that opens on hovering a Quest ID; shows the quest's Wowhead address to copy
L["WOWHEAD_LINK_ACTION"] = "Get Wowhead Link"
L["WOWHEAD_LINK_COPY"] = "Press Ctrl+C (Cmd+C on a Mac) to copy the Wowhead link."
-- TRANSLATORS: in the quest list's place while the search box over it matches no quest
L["QUEST_LOG_SEARCH_NONE"] = "No quests match."
L["HIDE_MAP"] = "Hide Map"
-- TRANSLATORS: a menu row on a quest giver on the quest log's map, and on a world map marker, with one quest to pick up; hides the quest from the maps and the route
L["HIDE_QUEST"] = "Hide Quest"
-- TRANSLATORS: as HIDE_QUEST, a row for each quest when there are several to pick up; %s is a quest's name
L["HIDE_QUEST_NAMED"] = "Hide %s"
-- TRANSLATORS: a row in the quest log map's zone menu and the world map button's menu; brings back the zone's quests hidden with HIDE_QUEST
L["RESTORE_HIDDEN_QUESTS"] = "Restore Hidden Quests"
L["ZONE_INFO_QUESTS"] = "Quests to Pick Up"
-- TRANSLATORS: Zone Info's Quests to Pick Up heading; %s is the zone the box shows, from the client
L["ZONE_INFO_QUESTS_OUTSIDE"] = "Quests to Pick up Outside of %s"
L["ZONE_INFO_ITEMS"] = "Things to Bring"
-- TRANSLATORS: Zone Info's Things to Bring heading; %s is the zone the box shows, from the client
L["ZONE_INFO_ITEMS_TO"] = "Things to Bring to %s"
L["ZONE_INFO_BACK"] = "Back to Quest"
-- TRANSLATORS: the header of the menu that opens from the zone's name over the quest log's map
L["ZONE_INFO_MENU_TITLE"] = "Map"
L["ZONE_INFO_ASK"] = "Ask for Shares"
L["ZONE_INFO_ASK_DESCRIPTION"] =
	"Writes the quests here that players can share into your chat box, on channel 4 (Looking for Group) when you're in it. Nothing is sent until you press Enter."
-- TRANSLATORS: %s is quest links, or names in brackets, joined by LIST_SEPARATOR; it's written into the chat box, never sent
L["ZONE_INFO_ASK_MESSAGE"] = "Could anyone share %s?"
-- TRANSLATORS: %s is a quest giver's name
L["ZONE_INFO_GIVER"] = "Given by %s"
-- TRANSLATORS: where a quest giver stands: map coordinates ("55,52"), then the zone
L["ZONE_INFO_GIVER_PLACE"] = "%s in %s"
L["ZONE_INFO_SHAREABLE"] = "Shareable"
L["ZONE_INFO_NOT_SHAREABLE"] = "Not Shareable"
-- TRANSLATORS: a heading in an item's menu on Things to Bring; the quests that need the item are listed under it
L["ZONE_INFO_NEEDED_FOR"] = "Needed For"
L["ZONE_INFO_LINK_ITEM"] = "Link in Chat"
L["ZONE_INFO_IN_BAGS"] = "In Your Bags"
L["ZONE_INFO_IN_BANK"] = "In Your Bank"
L["ZONE_INFO_MENU_QUEST"] = "This Quest"
L["ZONE_INFO_MENU_HERE"] = "Where You Are"
L["ZONE_INFO_MENU_LOG"] = "Your Quests"
L["ZONE_INFO_MENU_AVAILABLE"] = "Most Quests for You"
L["ZONE_INFO_NO_QUESTS"] = "No quests to pick up in other zones."
L["ZONE_INFO_NO_ITEMS"] = "Nothing to buy or bring."
L["ZONE_INFO_WORKING"] = "Reading quests..."
-- TRANSLATORS: %d is the item's ID, shown until the client has loaded the item's name
L["ZONE_INFO_ITEM_LOADING"] = "Loading Item ID: %d"
L["ZONE_INFO_NEEDS_QUESTIE"] = "Turn on Questie to see what's here."
-- TRANSLATORS: %s is an amount of experience with its thousands separators, such as "12,345"
L["TURN_IN_XP"] = "%s XP"
-- TRANSLATORS: the Turn-In line's XP with its share of the player's current level; %s is the XP as in TURN_IN_XP, %d the whole percent, and %% a literal percent sign
L["TURN_IN_XP_LEVEL_SHARE"] = "%s XP (%d%% of a Level)"
L["TURN_IN_SEPARATOR"] = " / "
-- TRANSLATORS: %s is TURN_IN_XP and the money, joined by TURN_IN_SEPARATOR, such as "12,345 XP / 5g 12s"
L["TURN_IN_SUMMARY"] = "Turn-In: %s"
L["TURN_IN_TOOLTIP"] = "Ready to Turn In"
-- TRANSLATORS: a row in the menu that opens on hovering the quest log's resize grip, beside ROUTES_CLICK_DRAG
L["RESIZE_ACTION"] = "Resize Quest Log"
-- TRANSLATORS: on a zone name in the quest log; the first %d is how many of the zone's quests are ready to turn in, the second all its quests
L["ZONE_READY_COUNT"] = "%d / %d"

--------------------------------------------------------------------------------
-- Zone Sharing
--------------------------------------------------------------------------------

L["SHARE_QUESTS"] = "Share Quests"
L["SHARE_ZONE_QUESTS_TOOLTIP"] =
	"Offers your party the quests in this zone the game lets you share and someone doesn't have yet, one every %d seconds."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_ONE"] = "Sharing 1 quest from %s."
-- TRANSLATORS: %d is how many quests, %s is the zone, and the last %d is the seconds between shares
L["CHAT_SHARING_ZONE"] = "Sharing %d quests from %s, one every %d seconds."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_NONE"] = "None of your quests from %s can be shared."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_PARTY_HAS"] = "Your party already has all your quests from %s."
-- TRANSLATORS: %s is the zone; printed when new party members are missing 1 of your quests there
L["CHAT_ZONE_SHARE_NOTICE_ONE"] = "You have 1 shareable quest in %s your party may need."
-- TRANSLATORS: %d is how many quests, %s is the zone; printed when new party members are missing them
L["CHAT_ZONE_SHARE_NOTICE"] = "You have %d shareable quests in %s your party may need."

--------------------------------------------------------------------------------
-- Waypoint Markers, Quest Route and the Quest Arrow
--------------------------------------------------------------------------------

L["ROUTES_ARRIVED"] = "You're There"
-- TRANSLATORS: where the Quest Arrow would be while its waypoint is on another continent
L["ROUTES_OTHER_MAP"] = "Waypoint on Another Continent"
L["ROUTES_OBJECTIVE_AREA"] = "Current Objective Area"
L["ROUTES_DUNGEON_OBJECTIVES"] = "Dungeon Objectives"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when an objective there can be done nowhere else on the route
L["ROUTES_AREA_FINISH"] = "Finish Here Before Moving On"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when the route passes more of these mobs or objects later
L["ROUTES_AREA_MORE"] = "More of These Along the Route"
-- TRANSLATORS: heads the one line under the Quest Arrow's list naming where the route goes after this area
L["ROUTES_NEXT_OBJECTIVE"] = "Next Objective"
-- TRANSLATORS: heads the dimmed objectives the player is passing through, planned for later on the route
L["ROUTES_WHILE_HERE"] = "While You're Here"
-- TRANSLATORS: heads the quests on a ticking clock under the Quest Arrow, a quest timer or an item that runs out
L["ROUTES_TIMED_QUESTS"] = "Timed Quests"
-- TRANSLATORS: printed to chat after "PWQL //" when a timed quest has 5 minutes left; %s is the quest's link
L["TIMER_WARNING_FIVE"] = "%s has 5 minutes left."
-- TRANSLATORS: as TIMER_WARNING_FIVE, at 1 minute left
L["TIMER_WARNING_ONE"] = "%s has 1 minute left."
-- TRANSLATORS: %d is a distance in yards
L["ROUTES_YARDS"] = "%d Yards"
-- TRANSLATORS: ROUTES_YARDS for a distance of exactly 1
L["ROUTES_YARD"] = "%d Yard"
-- TRANSLATORS: %d is how many more quests the Quest Arrow has at this waypoint than it lists
L["ROUTES_MORE_TASKS"] = "+%d More Here"
L["ROUTES_TURN_IN"] = "Turn in Quest"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_TURN_IN_QUEST"] = "Turn in %s"
-- TRANSLATORS: as ROUTES_TURN_IN_QUEST, for a turn-in planned ahead on the route, one that can't be handed in yet
L["ROUTES_FUTURE_TURN_IN_QUEST"] = "Turn in %s Once Done"
L["ROUTES_PICK_UP"] = "Pick up Quest"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_PICK_UP_QUEST"] = "Pick up %s"
L["ROUTES_FLIGHT_PATH"] = "Get Flight Path"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_FLIGHT_PATH_FROM"] = "Get the Flight Path from %s"
-- TRANSLATORS: first %s is the flight master's name, such as "Omusa Thunderhorn"; second is where the flight lands, as the flight map names it, such as "Camp Taurajo"
L["ROUTES_FLY_FROM"] = "Talk to %s to Fly to %s"
-- TRANSLATORS: %s is where a city's gate leads, the zone around it, the city itself or a zone past it, such as "Durotar", "Orgrimmar" or "The Barrens"
L["ROUTES_EXIT_TO"] = "Head to %s"
-- TRANSLATORS: the waypoint at the way into a cave, mine, crypt or tunnel, and the one coming out of it again
L["ROUTES_CAVE_IN"] = "Head to the Cave Entrance"
L["ROUTES_CAVE_OUT"] = "Head Out of the Cave"
-- TRANSLATORS: either of those waypoints, named in a menu and in "Ignoring %s until you reset the zone."
L["ROUTES_MENU_CAVE"] = "Cave Entrance"
-- TRANSLATORS: under a quest to pick up on the world map, why the route doesn't go there
L["ROUTES_OFF_ROUTE_ELSEWHERE"] = "Leads to Another Zone, Not on the Route"
L["ROUTES_OFF_ROUTE_LOG_FULL"] = "Quest Log Full, Not on the Route"
L["ROUTES_OFF_ROUTE_FAR"] = "Too Far Away, Not on the Route"
-- TRANSLATORS: %d is the player level at which the quest goes on the route
L["ROUTES_OFF_ROUTE_LEVEL"] = "On the Route at Level %d"
L["ROUTES_OFF_ROUTE_XP"] = "Low XP for the Walk, Not on the Route"
-- TRANSLATORS: under a quest to pick up on the map of a zone you are not in; a right-click puts it on the route for when you get there
L["ROUTES_OFF_ROUTE_ZONE"] = "Another Zone, Not on the Route Yet"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"; over a quest's objectives planned before it's picked up
L["ROUTES_AFTER_PICK_UP"] = "After You Pick up %s"
-- TRANSLATORS: %s is the quest's title with its level; under a quest to pick up once another is turned in
L["ROUTES_AFTER_TURN_IN"] = "After You Turn in %s"
-- TRANSLATORS: as ROUTES_AFTER_PICK_UP, for a party member's quest planned ahead, one you don't have
L["ROUTES_AFTER_PARTY_PICK_UP"] = "After Your Party Picks up %s"
-- TRANSLATORS: as ROUTES_AFTER_TURN_IN, for a party member's quest
L["ROUTES_AFTER_PARTY_TURN_IN"] = "After Your Party Turns in %s"
L["ROUTES_CORPSE"] = "Run Back to Your Corpse"
-- TRANSLATORS: heads the list of NPCs, mobs and objects found at a route waypoint
L["ROUTES_LOOK_FOR"] = "Look For"
-- TRANSLATORS: the title of a map marker's menu when every quest at the waypoint is a pick-up, or every one a turn-in; Future is one that can't be done yet
L["ROUTES_GROUP_PICK_UP"] = "Quest Pick-Up"
L["ROUTES_GROUP_FUTURE_PICK_UP"] = "Future Quest Pick-Up"
L["ROUTES_GROUP_TURN_IN"] = "Quest Turn-In"
L["ROUTES_GROUP_FUTURE_TURN_IN"] = "Future Quest Turn-In"
-- TRANSLATORS: %s is who to find at the waypoint, such as "Captain Grayson"
L["ROUTES_LOOK_FOR_NAMED"] = "Look for %s"
-- TRANSLATORS: the title of the "…" marker's menu where the zone map stops drawing the route; in ROUTES_MORE_WAYPOINTS, %d is how many waypoints it hides
L["ROUTES_MORE_WAYPOINT"] = "1 More Waypoint"
L["ROUTES_MORE_WAYPOINTS"] = "%d More Waypoints"
-- TRANSLATORS: Show on Zone Map is WAYPOINTS_SHOWN, and Maps is the page named TAB_MAPS
L["ROUTES_MORE_WAYPOINTS_DESCRIPTION"] =
	"The rest of the route, shown while you hover. Show on Zone Map, on the Maps page in the Options Interface, sets how many the map draws."
L["ROUTES_CLICK_DRAG"] = "Drag"
L["ROUTES_CLICK_RIGHT"] = "Right-Click"
L["ROUTES_CLICK_LEFT"] = "Left-Click"
L["ROUTES_CLICK_MIDDLE"] = "Middle-Click"
-- TRANSLATORS: two ways to use a quest item: the first %s is ROUTES_CLICK_LEFT, the second the key the player bound, such as "F"
L["ROUTES_CLICK_OR_KEY"] = "%s or %s"
-- TRANSLATORS: beside ROUTES_CLICK_LEFT, or ROUTES_CLICK_OR_KEY with a key bound, on a Quest Arrow item button's tooltip
L["ROUTES_CLICK_USE_ITEM"] = "Use Item"
-- TRANSLATORS: the key binding's name in the game's Key Bindings list, under the add-on's name
L["BINDING_USE_QUEST_ITEM"] = "Use Quest Item"
L["ROUTES_DRAG_MOVE"] = "Move Quest Arrow"
L["ROUTES_RIGHT_CLICK_IGNORE_WAYPOINT"] = "Ignore This Waypoint"
-- TRANSLATORS: right-clicking a map marker for one objective, which leaves it off the route or puts it back
L["ROUTES_RIGHT_CLICK_IGNORE"] = "Ignore This Objective"
L["ROUTES_RIGHT_CLICK_UNIGNORE"] = "Put Back on the Route"
-- TRANSLATORS: alone or beside ROUTES_CLICK_RIGHT, on Zone Info and on a map marker for a quest to pick up; puts the quest on the route
L["ROUTES_ADD_TO_ROUTE"] = "Add to the Route"
-- TRANSLATORS: as ROUTES_ADD_TO_ROUTE, for a quest to pick up already put on the route; takes it back off. Also on the quest list's right-click menu, for a quest on the route
L["ROUTES_TAKE_OFF_ROUTE"] = "Take off the Route"
-- TRANSLATORS: beside ROUTES_CLICK_MIDDLE, on a world map marker's menu and the Quest Arrow's
L["ROUTES_MIDDLE_CLICK_RESET_ZONE"] = "Reset This Zone"
-- TRANSLATORS: a row in the "…" marker's menu; the whole route shows until the map closes
L["ROUTES_CLICK_SHOW_ROUTE"] = "Show the Whole Route"
-- TRANSLATORS: the rows of a zone's list on the continent and world maps, each with how many quests to pick up there have that level color (as WoW colors quests by level) on the right
L["ROUTES_ZONE_AVAILABLE_RED"] = "Available Red Quests"
L["ROUTES_ZONE_AVAILABLE_ORANGE"] = "Available Orange Quests"
L["ROUTES_ZONE_AVAILABLE_YELLOW"] = "Available Yellow Quests"
L["ROUTES_ZONE_AVAILABLE_GREEN"] = "Available Green Quests"
L["ROUTES_ZONE_AVAILABLE_GRAY"] = "Available Gray Quests"
-- TRANSLATORS: the zone menu's row counting the group, dungeon and raid quests to pick up, on the continent and world maps
L["ROUTES_ZONE_AVAILABLE_GROUP"] = "Available Group, Dungeon, and Raid Quests"
-- TRANSLATORS: the heading over the player's objectives in a zone, on the continent and world maps
L["ROUTES_ZONE_OBJECTIVES"] = "Current Objectives"
-- TRANSLATORS: under a zone's objectives, past the first few; %d is how many more it holds
L["ROUTES_ZONE_MORE"] = "+%d More"
-- TRANSLATORS: %s is one or more quest links or waypoint names, joined by LIST_SEPARATOR
L["ROUTES_SKIPPED"] = "Ignoring %s until you reset the zone."
-- TRANSLATORS: the heading line when several are ignored at once; each follows on its own line
L["ROUTES_SKIPPED_LIST"] = "Ignoring these until you reset the zone."
-- TRANSLATORS: on the world map while the route is planned again after clicks on its markers
L["ROUTES_REROUTING"] = "Rerouting..."
-- TRANSLATORS: the note under the switch in the menu of the world map's round button, which hides or shows the route and its objectives
L["ROUTES_MAP_TOGGLE_NOTE"] = "When hidden, Questie's own icons show instead."
-- TRANSLATORS: a switch in the menu of the world map's route button, on a zone's map; ROUTES_MENU_ON or ROUTES_MENU_OFF beside it
L["ROUTES_MAP_ZONE_MAPS"] = "Zone Maps"
-- TRANSLATORS: the same switch on a continent's or the world's map
L["ROUTES_MAP_WORLD_MAPS"] = "Continent and World Maps"
L["ROUTES_ZONE_RESET"] = "Zone reset. Objectives ignored here are back on the route."
L["ROUTES_GROUP_LEFT_CLEARED"] = "You left the group. Party objectives and members you ignored are back on the route."
-- TRANSLATORS: %s is a party member's name, or a list of them
L["ROUTES_MEMBER_LEFT_CLEARED"] = "%s left the group. The objectives you ignored for them are back on the route."
-- TRANSLATORS: rows on the Quest Arrow's menu that each open a sub-menu of its switches
L["ROUTES_MENU_SECTION_ROUTE"] = "Plan"
L["ROUTES_MENU_SECTION_SHOW"] = "Arrow"
-- TRANSLATORS: the label over the switches under the Plan Ahead choices, in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_SECTION_ALSO_ROUTE"] = "Also Include"
-- TRANSLATORS: the Quest Arrow menu's row that opens its ignore list, with how many are ignored once any are
L["ROUTES_MENU_IGNORED"] = "Ignore"
-- TRANSLATORS: the label over the Plan Ahead choices in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_ROUTE_HEADER"] = "Route"
-- TRANSLATORS: a switch in the Quest Arrow menu's Arrow sub-menu: the dimmed Next Objective line under the arrow
L["ROUTES_MENU_SHOWN_NEXT"] = "Next Objectives"
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu (no markers on the zone map), and the gray row in the Ignore sub-menu while nothing is ignored
L["ROUTES_MENU_NONE"] = "None"
-- TRANSLATORS: the Quest Arrow menu's row naming what a right-click on the arrow does
L["ROUTES_MENU_IGNORE_CURRENT"] = "Ignore Current Objectives"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_TURN_IN"] = "%s Turn-In"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_PICK_UP"] = "%s Pick-Up"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_MENU_FLIGHT_PATH"] = "%s Flight Path"
-- TRANSLATORS: %s is where the flight lands, such as "Camp Taurajo"
L["ROUTES_MENU_FLY"] = "Flight to %s"
-- TRANSLATORS: %s is where a city's gate leads, such as "Durotar"
L["ROUTES_MENU_EXIT"] = "Way to %s"
L["ROUTES_MENU_ON"] = "On"
L["ROUTES_MENU_OFF"] = "Off"
-- TRANSLATORS: beside Arrow on the Quest Arrow's menu, how many of its switches are on; %d is the count
L["ROUTES_MENU_COUNT_ON"] = "%d On"
-- TRANSLATORS: the same, for the switches that are off
L["ROUTES_MENU_COUNT_OFF"] = "%d Off"
L["ROUTES_MENU_OUT_OF_ZONE"] = "Out of Zone"
L["ROUTES_MENU_NO_QUESTIE"] = "No Questie"
L["ROUTES_MENU_OFFLINE"] = "Offline"
L["ROUTES_MENU_SHOWN_DISTANCE"] = "Distance to Next Objective"
L["ROUTES_MENU_SHOWN_QUESTS"] = "Quests & Objectives"
L["ROUTES_MENU_SHOWN_ITEM_BUTTONS"] = "Quest Item Buttons"
L["ROUTES_MENU_OPTIONS"] = "Show Options"
-- TRANSLATORS: printed after "PWQL //" when nothing is left on the route in a zone; %s is the zone
L["ROUTES_ZONE_DONE"] = "%s is done. Pick up more quests to keep the route going."
-- TRANSLATORS: under the Quest Arrow when only turn-ins are left, all in the town the Hearthstone goes to; %s is that town
L["ROUTES_HEARTH_TO"] = "Hearth to %s"
-- TRANSLATORS: %s is a party member's name; On or Off shows beside it
L["ROUTES_MENU_MEMBER_OBJECTIVES"] = "Objectives from %s"
-- TRANSLATORS: the first %s is an objective or ROUTES_MENU_TURN_IN, the second a quest link
L["ROUTES_IGNORED"] = "Ignoring %s for %s until you reset the zone."
-- TRANSLATORS: as ROUTES_IGNORED, for a party member's objective, a quest the player doesn't have
L["ROUTES_IGNORED_PARTY"] = "Ignoring %s for %s until the party members on it leave the group."
-- TRANSLATORS: %s is an objective or ROUTES_MENU_TURN_IN
L["ROUTES_UNIGNORED"] = "%s is back on the route."
-- TRANSLATORS: %s is a quest link
L["ROUTES_ADDED"] = "%s is on the route until you reset the zone."
-- TRANSLATORS: %s is a quest link
L["ROUTES_REMOVED"] = "%s is off the route."
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_IGNORED"] = "Leaving %s's objectives off the route."
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_INCLUDED"] = "%s's objectives are back on the route."
-- TRANSLATORS: on the Quest Arrow and the world map's marker, while it points to where to join up with your party
L["ROUTES_GROUP_UP"] = "Group Up"
-- TRANSLATORS: under ROUTES_GROUP_UP in the menu of its marker on the world map
L["ROUTES_GROUP_UP_DESC"] = "Where your party meets up. The Quest Arrow leads here until you're together."

--------------------------------------------------------------------------------
-- Messages to Other Players
--------------------------------------------------------------------------------

--[[
	TRANSLATORS: every line in this section is sent to other players in chat, 255 bytes at most, with no closing period;
	each %s is a quest link or a list of them,
	and each %d is how many quests
]]
L["WHISPER_SHARE_FAILED"] =
	"I tried to share %s with you, but it didn't go through. If you'd like the quest, just give me a shout when you're ready and I'll share it again"
L["WHISPER_SHARE_FAILED_AGAIN"] = "Same goes for %s"
L["DUNGEON_QUESTS_ANNOUNCE"] = "I have %d quests to do here. %s"
L["DUNGEON_QUESTS_ANNOUNCE_ONE"] = "I have 1 quest to do here. %s"
L["DUNGEON_QUESTS_ANNOUNCE_CONTINUED"] = "I have more quests to do here. %s"

--------------------------------------------------------------------------------
-- Questie Tracking
--------------------------------------------------------------------------------

-- TRANSLATORS: %s is a quest link, or the quest's name or ID when there's no link
L["QUESTIE_CANNOT_SHOW"] = "Questie's tracker can't show %s because the quest is missing from Questie's database."
L["QUESTIE_CANNOT_TRACK"] = "Questie can't track this quest yet."
