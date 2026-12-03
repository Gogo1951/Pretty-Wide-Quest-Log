local _, ns = ...
local L = ns.L
local Kit = ns.OptionsKit

local function Hidden()
	return not ns.db.profile.enableQualityOfLife
end

-- Share Quests is part of the wide quest log
local function ZoneShareNeedsLog()
	if not Hidden() and not ns.db.profile.enableWideQuestLog then
		return L["ZONE_SHARE_NEEDS_WIDE_LOG"]
	end
end

local function Toggle(key, nameKey, order)
	return {
		type = "toggle",
		name = L[nameKey],
		desc = L[nameKey .. "_DESCRIPTION"],
		width = "full",
		order = order,
		hidden = Hidden,
		get = function()
			return ns.db.profile[key]
		end,
		set = function(_, value)
			ns.db.profile[key] = value
			ns.ApplyQualityOfLifeSettings()
			ns.RefreshSettings()
		end,
	}
end

--------------------------------------------------------------------------------
-- Example Lines
--------------------------------------------------------------------------------

local function ShareWhisperExample()
	local quest = ns.SampleQuests()[1]
	return Kit.SentLine("WHISPER", ns.BuildShareWhisper("WHISPER_SHARE_FAILED", quest.questID, quest.title))
end

local function ZoneShareOfferExample()
	local zone = C_Map.GetAreaInfo(ns.SAMPLE_ZONE_AREA_ID) or tostring(ns.SAMPLE_ZONE_AREA_ID)
	return ns.PrintedExample(ns.BuildZoneShareNotice(#ns.SAMPLE_QUEST_IDS, zone))
end

local function ZoneShareOfferOff()
	return Hidden() or not ns.db.profile.zoneShareOffer
end

-- A sub-option row (Build Reference → Sub-Option Rows), its speaker lined up with every other speaker
local function ZoneShareSoundRow(order)
	return Kit.SubToggleRow(
		order,
		ZoneShareOfferOff,
		{
			type = "toggle",
			name = L["ZONE_SHARE_OFFERS_SOUND"],
			desc = L["ZONE_SHARE_OFFERS_SOUND_DESCRIPTION"],
			get = Kit.Get("profile", "zoneShareOfferSound"),
			set = Kit.Set("profile", "zoneShareOfferSound"),
		},
		Kit.SoundPreview(function()
			ns.PlayZoneShareAlert()
		end)
	)
end

local function DungeonAnnounceExample()
	return Kit.SentLine("PARTY", ns.BuildDungeonAnnouncement(ns.SampleQuests())[1] or "")
end

local function AreaSharePrintExample(areaID)
	local area = C_Map.GetAreaInfo(areaID) or tostring(areaID)
	return ns.PrintedExample(ns.BuildSharePrint(#ns.SAMPLE_QUEST_IDS, area))
end

local function SharePrintExample()
	return AreaSharePrintExample(ns.SAMPLE_DUNGEON_AREA_ID)
end

-- Under the slider, so it reads as pacing Share Quests too
local function ZoneSharePrintExample()
	return AreaSharePrintExample(ns.SAMPLE_ZONE_AREA_ID)
end

local SAMPLE_MEMBER = "Katz" -- A party member's name, for the Examples that name one

-- As Share-On-Pick-Up.lua prints it
local function ShareOnPickUpExample()
	local quest = ns.SampleQuests()[1]
	local link = ns.routes.QuestLink(quest.questID, "[" .. quest.title .. "]")
	return ns.PrintedExample(L["SHARE_ON_PICK_UP_PRINT"]:format(link, SAMPLE_MEMBER))
end

local function DungeonMissedExample()
	local dungeon = C_Map.GetAreaInfo(ns.SAMPLE_DUNGEON_AREA_ID) or tostring(ns.SAMPLE_DUNGEON_AREA_ID)
	local quest = ns.SampleQuests()[1]
	return {
		ns.PrintedExample(L["DUNGEON_MISSED_QUESTS"]:format(dungeon)),
		ns.PrintedExample(ns.DungeonMissedQuestLine(quest.questID, quest.title)),
	}
end

--------------------------------------------------------------------------------
-- Quality of Life Panel
--------------------------------------------------------------------------------

function ns.BuildQualityOfLifeOptions()
	local args = {
		descIntro = Kit.Desc(L["TAB_QUALITY_OF_LIFE_DESCRIPTION"], 1),
		spaceIntro = Kit.Spacer(2),
		enableQualityOfLife = Kit.FeatureSwitch("enableQualityOfLife", 3),

		zoneShareNeedsLog = Kit.StatusLine(ZoneShareNeedsLog, 23.5),
		spaceQuestSharing2 = Kit.Spacer(24, Hidden),
		shareInterval = Kit.LabelRow(25, Hidden, L["SHARE_INTERVAL"], {
			type = "range",
			desc = L["SHARE_INTERVAL_DESCRIPTION"],
			min = ns.SHARE_INTERVAL_MIN,
			max = ns.SHARE_INTERVAL_MAX,
			step = 1,
			get = Kit.Get("profile", "shareInterval"),
			set = Kit.Set("profile", "shareInterval"),
		}),
		shareIntervalExample = ns.OptionsExample(26.5, Hidden, ZoneSharePrintExample),
		spaceShareWhispers = Kit.Spacer(27, Hidden),
		shareWhispers = Toggle("shareWhispers", "SHARE_WHISPERS", 28),
		shareWhisperExample = ns.OptionsExample(29, function()
			return Hidden() or not ns.db.profile.shareWhispers
		end, ShareWhisperExample),
		spaceShareOnPickUp = Kit.Spacer(29.05, Hidden),
		shareOnPickUp = Toggle("shareOnPickUp", "SHARE_ON_PICK_UP", 29.1),
		shareOnPickUpExample = ns.OptionsExample(29.15, function()
			return Hidden() or not ns.db.profile.shareOnPickUp
		end, ShareOnPickUpExample),
		spaceZoneShareOffer = Kit.Spacer(29.2, Hidden),
		zoneShareOffer = Toggle("zoneShareOffer", "ZONE_SHARE_OFFERS", 29.4),
		zoneShareOfferSoundRow = ZoneShareSoundRow(29.5),
		zoneShareOfferExample = ns.OptionsExample(29.6, ZoneShareOfferOff, ZoneShareOfferExample),

		dungeonAnnounce = Toggle("dungeonAnnounce", "DUNGEON_ANNOUNCE", 35),
		dungeonAnnounceExample = ns.OptionsExample(36, function()
			return Hidden() or not ns.db.profile.dungeonAnnounce
		end, DungeonAnnounceExample),
		spaceDungeonShare = Kit.Spacer(37, Hidden),
		dungeonShare = Toggle("dungeonShare", "DUNGEON_SHARE", 38),
		dungeonShareExample = ns.OptionsExample(39, function()
			return Hidden() or not ns.db.profile.dungeonShare
		end, SharePrintExample),
		spaceDungeonMissed = Kit.Spacer(39.5, Hidden),
		dungeonMissed = Toggle("dungeonMissed", "DUNGEON_MISSED", 40),
		dungeonMissedExample = ns.OptionsExample(41, function()
			return Hidden() or not ns.db.profile.dungeonMissed
		end, DungeonMissedExample),
	}
	Kit.Section(args, "QuestSharing", 20, L["QUEST_SHARING_HEADER"], nil, Hidden)
	args.descQuestSharing = Kit.Desc(L["QUEST_SHARING_INTRO"], 23, Hidden)
	Kit.Section(args, "DungeonQuests", 30, L["DUNGEON_QUESTS_HEADER"], L["DUNGEON_QUESTS_INTRO"], Hidden)
	return { type = "group", name = L["TAB_QUALITY_OF_LIFE"], args = args }
end
