local _, ns = ...

local GetClientHeader = ns.GetDiagnosticClientHeader
local ShownText = ns.DiagnosticShownText

--------------------------------------------------------------------------------
-- Message Length
--------------------------------------------------------------------------------

-- The whispers a failed quest share sends (Share-Reminders.lua), by locale key
local SHARE_WHISPER_KEYS = {
	"WHISPER_SHARE_FAILED",
	"WHISPER_SHARE_FAILED_AGAIN",
}

-- The longest channel prefix Zone Info writes before its Ask for Shares line (Zone-Info.lua's LFG_CHANNEL)
local ASK_CHANNEL_PREFIX = "/4 "

--[[
	The quest with the longest title in the log, in bytes: its ID and title, and how many zones went
	uncounted. Read through ns.DiagnosticLogQuests, which never opens a zone or selects a quest, so a
	zone collapsed in Blizzard's log (Classic Era, TBC and Mists) lists none of its quests
]]
local function LongestQuestTitle()
	local longest, longestID = "", nil
	local quests, collapsed = ns.DiagnosticLogQuests()
	for _, quest in ipairs(quests) do
		if quest.title and quest.questID and #quest.title > #longest then
			longest, longestID = quest.title, quest.questID
		end
	end
	return longestID, longest, collapsed
end

--[[
	Each whisper built for that quest, as sent (with Questie's link where it fits), and its byte length
	against the chat limit; SHORTENED where even the bracketed title had to be cut. Then each message of
	the dungeon announcement, OVER past the limit. Builds strings only
]]
function ns:BuildMessageLengthReport()
	local lines = { GetClientHeader(), "" }
	local questID, title, collapsed = LongestQuestTitle()
	local uncounted = collapsed > 0 and string.format(" (not counting %d collapsed zones)", collapsed) or ""
	if not questID then
		lines[#lines + 1] = "No quests in the log"
			.. uncounted
			.. ": pick up a quest, or open its zone in the quest log, to measure with."
		return table.concat(lines, "\n")
	end
	lines[#lines + 1] = string.format("Longest quest title: %s (%d bytes)%s", title, #title, uncounted)
	lines[#lines + 1] = string.format("Chat limit: %d bytes", ns.CHAT_MESSAGE_MAX_LENGTH)
	lines[#lines + 1] = ""
	for _, key in ipairs(SHARE_WHISPER_KEYS) do
		local sent = ns.BuildShareWhisper(key, questID, title)
		local bracketed = ns:BuildWhisperMessage(key, "[" .. title .. "]")
		local linked = sent:find("|H", 1, true) ~= nil
		local status = (not linked and #bracketed > ns.CHAT_MESSAGE_MAX_LENGTH) and "SHORTENED" or "OK"
		lines[#lines + 1] = string.format(
			"[%s] %s: %d bytes, %s",
			status,
			key,
			#sent,
			linked and "with Questie's quest link" or "with the title in brackets"
		)
		lines[#lines + 1] = "    " .. ShownText(sent)
	end

	-- Every quest still to do in the log, announced as one dungeon's: the most the announcement can carry
	local messages = ns.BuildDungeonAnnouncement((ns.DiagnosticLogQuests()))
	lines[#lines + 1] = ""
	lines[#lines + 1] =
		string.format("Dungeon announcement naming every quest to do in the log: %d messages", #messages)
	for _, message in ipairs(messages) do
		lines[#lines + 1] = string.format(
			"[%s] DUNGEON_QUESTS_ANNOUNCE: %d bytes",
			#message > ns.CHAT_MESSAGE_MAX_LENGTH and "OVER" or "OK",
			#message
		)
		lines[#lines + 1] = "    " .. ShownText(message)
	end

	--[[
		Zone Info's Ask for Shares line naming every quest in the log as shareable and nobody in the party on it,
		with room for the longest channel prefix Zone-Info.lua writes before it ("/4 "). The builder names only
		the quests that fit, so the count shows how many a full line holds
	]]
	local askQuests = {}
	for _, quest in ipairs((ns.DiagnosticLogQuests())) do
		if quest.questID and quest.title then
			askQuests[#askQuests + 1] = { questID = quest.questID, name = quest.title, shareable = true }
		end
	end
	local room = ns.CHAT_MESSAGE_MAX_LENGTH - #ASK_CHANNEL_PREFIX
	local ask = ns.BuildAskForSharesMessage(askQuests, room, function()
		return 0
	end)
	lines[#lines + 1] = ""
	if not ask then
		lines[#lines + 1] = "Ask for Shares: no line, as no quest fits"
	else
		-- Every way the builder names a quest carries its title
		local named = 0
		for _, quest in ipairs(askQuests) do
			if ask:find(quest.name, 1, true) then
				named = named + 1
			end
		end
		lines[#lines + 1] = string.format(
			"[%s] ZONE_INFO_ASK_MESSAGE: %d bytes of %d after the channel prefix, %d of %d quests named",
			#ask > room and "OVER" or "OK",
			#ask,
			room,
			named,
			#askQuests
		)
		lines[#lines + 1] = "    " .. ShownText(ask)
	end
	return table.concat(lines, "\n")
end
