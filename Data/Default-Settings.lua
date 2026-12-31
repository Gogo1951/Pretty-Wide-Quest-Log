local _, ns = ...

--[[
	The window's height, point and scale, the map's scale, whether the map is hidden (mapHidden), and where
	the Quest Arrow was dragged (routesArrowPoint) live in global, so Reset Profile never moves, resizes,
	rescales or hides them. Height, point, mapHidden and routesArrowPoint have no default
]]
ns.DATABASE_DEFAULTS = {
	profile = {
		showWelcome = true,
		enableQualityOfLife = true,
		questTooltips = true, -- Questie's quest lines in the Quest Arrow's layout (Questie-Tooltips.lua)
		giverCleanup = true,
		giverLevels = true,
		enableAutomation = true, -- In front of the three below (Quest-Giver-Auto.lua, Quest-Reward-Pick.lua)
		autoAccept = false, -- Accepts what the route's quest type and level rules would pick up (Quest-Giver-Auto.lua)
		autoTurnIn = false, -- Hands in finished quests; one with a choice of rewards waits (Quest-Giver-Auto.lua)
		pickBestReward = true, -- Quest-Reward-Pick.lua
		markBestReward = true, -- The gold coin (Quest-Reward-Coin.lua)
		shareInterval = 3,
		shareWhispers = true,
		shareOnPickUp = true, -- Share-On-Pick-Up.lua
		zoneShareOffer = true,
		zoneShareOfferSound = true,
		dungeonAnnounce = true,
		dungeonShare = true,
		dungeonMissed = true, -- Dungeon-Missed-Quests.lua
		enableWideQuestLog = true,
		showExpandAll = false, -- Expand All / Collapse All beside the search box; off, as it crowds that line (Forever-Quest-List.lua)
		zoneGap = true,
		showQuestLevels = true,
		markUntracked = true,
		zoneSort = "LEVEL_HIGHEST_FIRST",
		currentZoneFirst = true,
		questSort = "LEVEL_HIGHEST_FIRST",
		completedFirst = true,
		closeInCombat = false,
		sleekBorders = false, -- Black borders on the quest log window (Quest-Log-Skins.lua); no control
		showObjectiveAreas = true,
		showZoneInfo = true, -- Zone Info under the map (Zone-Info.lua)
		--[[
			Each text area's font (Fonts.lua). face: "" is the game's font, a GAME_FONTS key one of the game's
			others, anything else a SharedMedia font by name. size: points from the game's size. outline:
			DEFAULT keeps the game's. shadow false takes the game's shadow away. slug: Blizzard's sharper renderer
		]]
		fonts = {
			list = { face = "", size = 0, outline = "DEFAULT", shadow = true, slug = true },
			details = { face = "", size = 0, outline = "DEFAULT", shadow = true, slug = true },
			dialogue = { face = "", size = 0, outline = "DEFAULT", shadow = true, slug = true },
			window = { face = "", size = 0, outline = "DEFAULT", shadow = true, slug = true },
		},
		routes = {
			showArrow = true, -- The Quest Arrow feature
			showMap = true, -- The Quest Route feature: the route's markers on the world map, and anything else Routes draws there
			hidePlannedMarkers = true, -- On the world map, no marker for a quest not taken yet ("After You…"); the line still bends there
			hideQuestieIcons = true, -- On the world map, Questie's icons and Blizzard's quest markers and objective areas for what's on the route, and Questie's party objective icons
			-- Markers
			fullSizeMap = true, -- The map opens maximized while the markers are on it
			markerScale = 1, -- The stop markers' size on the zone map, times their 32 pixels
			showZoneMapMarkers = true, -- The markers on a zone's map; Show on Zone Map's None turns it off
			waypointsShown = 10, -- Waypoints drawn ahead on the zone map, close ones counting as one, then a "…" marker; 0 draws the whole route
			-- Where else the markers show, each with its own size, no control (Routes-Map.lua, Routes-Minimap.lua)
			showWideMapMarkers = true, -- Markers on a continent's or the world's map too
			wideMarkerScale = 1, -- Their size there, times the zone map's Medium shrunk to fit (WIDE_MAP_SCALE)
			showMinimapMarkers = false, -- The route's waypoints on the minimap; off, as Questie's icons there show each spawn
			minimapMarkerScale = 1, -- Their size there, times their 24 pixels
			-- The line; no control
			showLine = true, -- The marching dots between the stops, drawn only with the markers (showMap)
			lineSpeed = 1.5, -- Dots a second the line marches; 0 holds it still
			lineOpacity = 0.8,
			-- Quest Arrow
			arrowScale = 1,
			lockArrow = false,
			showDistance = true, -- The yards under it; "Current Objective Area" and "You're There" show either way
			showQuests = true, -- The quests and objectives under it
			questsListed = 4, -- Quests listed at most; the rest are counted
			showItemButtons = true, -- A Use Item button beside each listed quest with an item to use
			showTargetButtons = false, -- A button targeting the mob each listed quest still needs; not ready, so off
			showNextObjective = false, -- In an objective area, the waypoint after it, dimmed under the list
			showFlightPaths = true, -- Flight masters in the zone whose flight path the character doesn't have, as waypoints
			--[[
				The Quests panel: which quests the route guides the player to pick up. Quests in the log are always on
				the route, whatever these say (Routes-Pick-Ups.lua)
			]]
			-- Plan Ahead: "yours" (Only My Quests), "nearby" (Nearby Pick-Ups Too) or "zone" (All Quests in Zone, planned with follow-ups)
			planAhead = "nearby",
			localQuestRange = 400, -- Yards a quest giver can be from the player, for Nearby Pick-Ups Too; no control
			highestQuestLevel = 3, -- Levels above the player a quest to pick up can be: 0 (Your Level), 3, 6 or 9
			lowestQuestLevel = 6, -- Levels below the player a quest to pick up can be: 3, 6, 9 or 0 for No Limit
			-- Quest Types; an unchecked one is a gray marker on the map, off the route
			pickUpElite = true, -- Elite quests on Era and Forever, Group quests from TBC on (the tag both games give ID 1)
			pickUpPvP = false,
			pickUpDungeon = false, -- The pick-up only: the objectives are inside
			pickUpRaid = false, -- The pick-up only
			pickUpEscort = false,
			pickUpOtherZone = false, -- An objective or the turn-in only in another zone
			routeFocus = "fastest", -- "fastest" (Fastest Clear) or "xp" (Most XP per Hour); no control
			hideInRaids = true,
			hideInInstances = true,
			partyQuests = true, -- Party members' quests the player doesn't have, as their Questie shares them
			groupUp = true, -- A party member off the minimap: the arrow leads to a meeting spot on the way
		},
	},
	global = {
		scale = 1,
		mapScale = 1,
		routesFlownSeconds = {}, -- Seconds each flight took, by the flight master flown from, then the one landed at, by NPC ID: every character's flights (Routes-Flights.lua)
	},
	char = {
		routesIgnored = {}, -- The Quest Arrow's ignores of the character's own objectives, by task key, until the zone is reset
		routesAdded = {}, -- Map-only pick-ups (a dungeon quest's, an escort's) put on the route with a right-click, by task key, until the zone is reset
		routesFlightMasters = {}, -- Flight masters whose flight path the character has, by NPC ID, as flight maps showed (Routes-Flights.lua)
		routesTrip = {}, -- The zone the character last had a route in outside a city, and the capitals it went to: { zone, capitals }, for the way back from one (Routes-Capitals.lua)
		zoneShareOffered = {}, -- Party members offered the zone's quests in this group, by GUID, kept through a reload (Zone-Share-Offer.lua)
		routesFlightMapSeen = {}, -- Continents whose flight map was read (all for a new character): until then no flight path goes on the route there
		zoneInfoWanted = {}, -- Quests Zone Info's + put on the route, by quest ID, until taken or done (Zone-Info-Data.lua)
		hiddenQuests = {}, -- Quests to pick up hidden from a giver's menu on the docked map, quest ID to zone, until Restore Hidden Quests (Routes-Ignore.lua)
	},
}
