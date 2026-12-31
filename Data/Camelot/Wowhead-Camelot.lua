local _, ns = ...

-- The address of a quest's Wowhead page, before its quest ID
ns.WOWHEAD_QUEST_URL = "https://www.wowhead.com/forever/quest="

--[[
How We Got the Data

Last Validated
	2026-12-31, wago.tools, WoW Forever 1.60.1.71619

Notes
	- The page the quest log's Wowhead link opens, with the quest ID added on the end
	  (Features/Wowhead-Link.lua), in the part of the site for this client.
	- No game table holds a web address, so the game tables have nothing to check it against.
	- Wowhead's Forever part of the site has both the quests from Classic Era and WoW Forever's own, 1,678 in
	  QuestieDB, which Classic Era's part says don't exist. Read 2026-12-31: 168 and 95036 below.

SQL (CMaNGOS)
	None.

Wowhead
	https://www.wowhead.com/forever/quest=168
	https://www.wowhead.com/forever/quest=95036
	https://www.wowhead.com/classic/quest=95036

wago.tools
	None.

QuestieDB
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Forever/generated/foreverBaseQuest.lua
]]
