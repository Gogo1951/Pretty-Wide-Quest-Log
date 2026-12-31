local _, ns = ...

-- [Cave ID] = { map = uiMapID, entrances = { { uiMapID, X, Y }, }, parts = { { Layout ID, North, West, Turn }, }, }, -- Cave Name
ns.CAVES = {}

-- [Layout ID] = "Left, Bottom, Right, Top; Left, Bottom, Right, Top"
ns.CAVE_ROOMS = {}

--[[
How We Got the Data

Last Validated
	2026-12-31, wago.tools, MoP Classic 5.5.4.71317

Notes
	- Every cave, mine, crypt, silithid hive and tunnel a player walks into from the open world, so the route leads
	  through its entrance rather than straight at a spot under the ground (Features/Routes/Routes-Caves.lua).
	- CAVES: entrances are the ways in, on their zone's own map, X and Y from 0 to 100. A tunnel between two zones has
	  one in each. Parts are the pieces the cave is built of: which layout in CAVE_ROOMS it has, the world position of
	  that layout's middle in yards (North and West, as UnitPosition gives them) and how far it's turned, in radians.
	  uiMapID is a map with all of the cave on it. The cave ID is only a number for the row, never the game's.
	- CAVE_ROOMS: the outline of each room of a layout, in yards from the layout's middle, before it's turned. A spot
	  within one is in the cave, as far as a map can tell: nothing here says how deep under the ground it is.
	- Empty: Leatrix Maps marks no caves on Mists of Pandaria Classic, read 2026-12-31 (5.1.71).
	  Its route goes straight to a spot in a cave.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	None.

QuestieDB
	None.
]]
