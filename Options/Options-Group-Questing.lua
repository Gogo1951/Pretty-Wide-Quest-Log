local _, ns = ...
local L = ns.L
local Kit = ns.OptionsKit

-- While the switch at the top of the panel is off, everything under it is hidden
local function Hidden()
	return not ns.db.profile.enableQualityOfLife
end

-- Dungeon quests are watched for only while one of their settings is on, so a change starts or ends that
local function Toggle(key, nameKey, order)
	return ns.OptionsToggle(key, nameKey, order, Hidden, ns.ApplyGroupQuestingSettings)
end

-- Group Up works only with the party's quests on the route (Routes-Group-Up.lua), so it's hidden without them
local function NoGroupUp()
	return Hidden() or not ns.routes.Settings().partyQuests
end

--------------------------------------------------------------------------------
-- Examples
--------------------------------------------------------------------------------

local EXAMPLE_NAME = "Katz" -- The party member the pick-up share's Example names
local EXAMPLE_COUNT = 3 -- How many quests the share prints' Examples count

-- An Example under the switch at key, there only while that switch is on
local function Example(order, key, getLine)
	return ns.OptionsExample(order, function()
		return Hidden() or not ns.db.profile[key]
	end, getLine)
end

local function PickUpShareExample()
	local quest = ns.SampleQuests()[1]
	return Kit.PrintedLine(ns.BuildPrintLine(ns.BuildPickUpSharePrint(quest.questID, quest.title, { EXAMPLE_NAME })))
end

-- A print naming an area, or nothing where the client doesn't know the area
local function AreaExample(build, areaID)
	local areaName = areaID and C_Map.GetAreaInfo(areaID)
	return areaName and Kit.PrintedLine(ns.BuildPrintLine(build(EXAMPLE_COUNT, areaName))) or ""
end

local function DungeonShareExample()
	return AreaExample(ns.BuildSharePrint, ns.SAMPLE_DUNGEON_AREA_ID)
end

local function ZoneShareExample()
	return AreaExample(ns.BuildZoneShareNotice, ns.SAMPLE_ZONE_AREA_ID)
end

-- The dungeon announcement for one quest, as the group reads it
local function DungeonAnnounceExample()
	return Kit.SentLine("PARTY", ns.BuildDungeonAnnouncement({ ns.SampleQuests()[1] })[1] or "")
end

--------------------------------------------------------------------------------
-- Group Questing Panel
--------------------------------------------------------------------------------

function ns.BuildGroupQuestingOptions()
	local enable = Kit.FeatureSwitch("enableQualityOfLife", 3)
	enable.desc = L["ENABLE_GROUP_QUESTING_DESCRIPTION"]

	local args = {
		descIntro = Kit.Desc(L["TAB_GROUP_QUESTING_DESCRIPTION"], 1),
		spaceIntro = Kit.Spacer(2),
		enableGroupQuesting = enable,
		spaceEnable = Kit.Spacer(4, Hidden),
		shareOnPickUp = Toggle("shareOnPickUp", "SHARE_ON_PICK_UP", 11),
		shareOnPickUpExample = Example(11.1, "shareOnPickUp", PickUpShareExample),
		spaceShareOnPickUp = Kit.Spacer(11.5, Hidden),
		dungeonShare = Toggle("dungeonShare", "DUNGEON_SHARE", 12),
		dungeonShareExample = Example(12.1, "dungeonShare", DungeonShareExample),
		spaceDungeonShare = Kit.Spacer(12.5, Hidden),
		zoneShareOffer = Toggle("zoneShareOffer", "ZONE_SHARE_OFFERS", 13),
		zoneShareOfferExample = Example(13.1, "zoneShareOffer", ZoneShareExample),
		spaceZoneShareOffer = Kit.Spacer(13.5, Hidden),
		dungeonAnnounce = Toggle("dungeonAnnounce", "DUNGEON_ANNOUNCE", 15),
		dungeonAnnounceExample = Example(15.1, "dungeonAnnounce", DungeonAnnounceExample),
	}
	if ns.routes then
		args.spaceDungeonAnnounce = Kit.Spacer(15.5, Hidden)
		args.partyQuests = ns.OptionsRoutesToggle("partyQuests", "PARTY_QUESTS", 16, nil, Hidden)
		args.spacePartyQuests = Kit.Spacer(16.5, NoGroupUp)
		args.groupUp = ns.OptionsRoutesToggle("groupUp", "GROUP_UP", 17, nil, NoGroupUp)
	end
	return { type = "group", name = L["GROUP_QUESTING"], args = args }
end
