local _, ns = ...

--[[
	Every client: a whisper when a quest share fails for a reason the member can fix, and a short one for each
	later failure until the next group join or leave. Party only, never in combat
]]

--------------------------------------------------------------------------------
-- Share Results
--------------------------------------------------------------------------------

-- The game's share results the other player can fix; a client without one skips it
local FIXABLE_RESULTS = {
	"ERR_QUEST_PUSH_BUSY_S",
	"ERR_QUEST_PUSH_TOO_FAR_S",
	"ERR_QUEST_PUSH_LOG_FULL_S",
}

-- A chat line's format string as a pattern catching the player's name where the format has its %s
local function NamePattern(formatString)
	local pattern = formatString:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1")
	pattern = pattern:gsub("%%%%%d%%%$s", "(.+)"):gsub("%%%%s", "(.+)")
	return "^" .. pattern .. "$"
end

-- The pattern each result this client has matches its chat line with
local resultPatterns = {}
for _, result in ipairs(FIXABLE_RESULTS) do
	local formatString = _G[result]
	if type(formatString) == "string" then
		resultPatterns[#resultPatterns + 1] = NamePattern(formatString)
	end
end

--------------------------------------------------------------------------------
-- The Quest Shared
--------------------------------------------------------------------------------

--[[
	Results name the player but not the quest, so each share is noted at QuestLogPushQuest, which every way
	of sharing calls (WoW Forever's menus pass an index without selecting). A result matches the last share
	only within ns.GetShareInterval() of it
]]
local lastShare = {}
local whispered = {}

-- The players sent the full whisper since you last joined or left a group; the rest get the short one
local told = {}

local function ForgetTold()
	told = {}
end

-- The owner of this file's handlers for events the dungeon quests handle too (Core.lua)
ns.shareReminders = {}

function ns.shareReminders:OnGroupJoined()
	ForgetTold()
end

function ns.shareReminders:OnGroupLeft()
	ForgetTold()
end

hooksecurefunc("QuestLogPushQuest", function(questLogIndex)
	local questID, title = ns.SharedQuest(questLogIndex)
	if questID and title then
		lastShare.questID, lastShare.title, lastShare.time = questID, title, GetTime()
		whispered = {}
	end
end)

--------------------------------------------------------------------------------
-- Whispers
--------------------------------------------------------------------------------

local function InPartyOnly()
	if not IsInGroup() or IsInRaid() then
		return false
	end
	local _, instanceType = IsInInstance()
	return instanceType ~= "pvp" and instanceType ~= "arena"
end

-- A result may give the first name alone, which reaches no one on WoW Forever, so ns.WhisperTarget needs the unit
local function PartyUnitNamed(name)
	local short = Ambiguate(name, "short")
	for index = 1, GetNumSubgroupMembers() do
		local unit = "party" .. index
		local full, first = GetUnitName(unit, true), UnitName(unit)
		if
			ns.IsReadable(full, first)
			and (full == name or first == name or (full and Ambiguate(full, "short") == short))
		then
			return unit
		end
	end
end

function ns:OnChatMsgSystem(message)
	-- On WoW Forever a chat line can arrive secret, during chat lockdown or not
	if not ns.IsReadable(message) or C_ChatInfo.InChatMessagingLockdown() or InCombatLockdown() then
		return
	end
	local profile = ns.db.profile
	if not (profile.enableQualityOfLife and profile.shareWhispers and lastShare.time and message) then
		return
	end
	if GetTime() - lastShare.time > ns.GetShareInterval() or not InPartyOnly() then
		return
	end
	for _, pattern in ipairs(resultPatterns) do
		local name = message:match(pattern)
		if name and not whispered[name] then
			local unit = PartyUnitNamed(name)
			local target = unit and ns.WhisperTarget(unit)
			if not target then
				return
			end
			whispered[name] = true
			local whisperKey = told[name] and "WHISPER_SHARE_FAILED_AGAIN" or "WHISPER_SHARE_FAILED"
			told[name] = true
			local reference = ns.ShareWhisperQuestReference(whisperKey, lastShare.questID, lastShare.title)
			ns:Announce("WHISPER", target, whisperKey, reference)
			return
		end
	end
end
