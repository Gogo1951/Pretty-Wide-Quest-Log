local _, ns = ...
local L = ns.L
local LAYOUT = ns.LAYOUT
local GetColor = ns.GetColor

--------------------------------------------------------------------------------
-- Ready to Turn In
--------------------------------------------------------------------------------

--[[
	A line at the left end of the bottom line, under the quest list, totaling the XP and gold waiting in
	quests ready to turn in (just the gold at the level cap, where quest XP stops). Both come
	from Questie's quest data (its QuestXP module), so the line is hidden while Questie isn't loaded.
	Hovering it lists each quest under its zone
]]
local questXP
local function QuestieXP()
	questXP = questXP or ns.ImportQuestieModule("QuestXP")
	if
		questXP
		and type(questXP.GetQuestLogRewardXP) == "function"
		and type(questXP.GetQuestRewardMoney) == "function"
	then
		return questXP
	end
end

local CoinText = ns.GetCoinTextureString

-- A tooltip row's rewards, "12,345 XP / 5g 12s", leaving out either side that's zero
local function RewardText(xp, money)
	local parts = {}
	if xp > 0 then
		parts[#parts + 1] = L["TURN_IN_XP"]:format(ns.FormatNumber(xp))
	end
	if money > 0 and CoinText then
		parts[#parts + 1] = CoinText(money)
	end
	return table.concat(parts, L["TURN_IN_SEPARATOR"])
end

local COPPER_PER_SILVER, COPPER_PER_GOLD = 100, 10000
local COIN_ICON = "|TInterface\\MoneyFrame\\UI-%sIcon:0:0:2:0|t"
local GOLD_ICON, SILVER_ICON, COPPER_ICON =
	COIN_ICON:format("Gold"), COIN_ICON:format("Silver"), COIN_ICON:format("Copper")

--[[
	Money in full with coin icons, from its largest coin down to copper, the smaller coins in two digits
	("37s 00c", "1g 05s 00c"); under a silver, just the copper ("5c")
]]
local function FullCoinText(money)
	local gold = math.floor(money / COPPER_PER_GOLD)
	local silver = math.floor((money % COPPER_PER_GOLD) / COPPER_PER_SILVER)
	local copper = money % COPPER_PER_SILVER
	if gold > 0 then
		return ("%s%s %02d%s %02d%s"):format(ns.FormatNumber(gold), GOLD_ICON, silver, SILVER_ICON, copper, COPPER_ICON)
	elseif silver > 0 then
		return ("%d%s %02d%s"):format(silver, SILVER_ICON, copper, COPPER_ICON)
	end
	return ("%d%s"):format(copper, COPPER_ICON)
end

--[[
	The line's own text: "Turn-In:" in gold, the experience and the money in light yellow, and the
	separator between them in gray. The experience carries its share of the current level, rounded down so
	it never reads 100% before it reaches the level: "450 XP (7% of a Level)"
]]
local function SummaryText(xp, money)
	local value = GetColor("VALUE")
	local parts = {}
	if xp > 0 then
		local levelXP = UnitXPMax("player")
		local text = L["TURN_IN_XP"]:format(ns.FormatNumber(xp))
		if levelXP and levelXP > 0 then
			text = L["TURN_IN_XP_LEVEL_SHARE"]:format(ns.FormatNumber(xp), math.floor(xp * 100 / levelXP))
		end
		parts[#parts + 1] = value .. text .. "|r"
	end
	if money > 0 then
		parts[#parts + 1] = value .. FullCoinText(money) .. "|r"
	end
	local rewards = table.concat(parts, GetColor("SEPARATOR") .. L["TURN_IN_SEPARATOR"] .. "|r")
	local title = GetColor("TITLE")
	return title .. L["TURN_IN_SUMMARY"]:format("|r" .. rewards .. title) .. "|r"
end

--[[
	The list is long and opens over the quest text, so it gets a tooltip of its own with a solid
	background, set after each Show since showing restores the see-through style
]]
local turnInTooltip = CreateFrame("GameTooltip", "PrettyWideQuestLogTurnInTooltip", UIParent, "GameTooltipTemplate")

local function MakeOpaque(tooltip)
	local nineSlice = tooltip.NineSlice
	if nineSlice and nineSlice.GetCenterColor then
		local r, g, b = nineSlice:GetCenterColor()
		nineSlice:SetCenterColor(r, g, b, 1)
	end
	local backdrop = tooltip.backdrop -- A skin's own backdrop, such as ElvUI's
	if backdrop and backdrop.GetBackdropColor then
		local r, g, b = backdrop:GetBackdropColor()
		backdrop:SetBackdropColor(r, g, b, 1)
	end
end

local function ShowTurnInTooltip(self)
	turnInTooltip:SetOwner(self, "ANCHOR_BOTTOM")
	turnInTooltip:AddLine(L["TURN_IN_TOOLTIP"])
	local red, green, blue = ns.GetColorRGB("TEXT")
	for _, zone in ipairs(self.zones) do
		turnInTooltip:AddLine(" ")
		turnInTooltip:AddLine(zone.name, NORMAL_FONT_COLOR.r, NORMAL_FONT_COLOR.g, NORMAL_FONT_COLOR.b)
		for _, quest in ipairs(zone.quests) do
			turnInTooltip:AddDoubleLine(
				quest.title,
				RewardText(quest.xp, quest.money),
				red,
				green,
				blue,
				red,
				green,
				blue
			)
		end
	end
	turnInTooltip:Show()
	MakeOpaque(turnInTooltip)
end

local function HideTurnInTooltip()
	turnInTooltip:Hide()
end

-- Returns the line, at the left end of the bottom line; fill it with ns.UpdateTurnInLine
function ns.CreateTurnInLine(parent)
	local line = CreateFrame("Frame", nil, parent)
	line.Text = line:CreateFontString(nil, "OVERLAY")
	line.Text:SetFontObject(ns.AreaFont("window", "GameFontNormalSmall"))
	line.Text:SetPoint("LEFT")
	line:SetPoint("LEFT", parent, "BOTTOMLEFT", LAYOUT.BOTTOM_LINE_INSET, LAYOUT.BUTTON_Y)
	line:SetScript("OnEnter", ShowTurnInTooltip)
	line:SetScript("OnLeave", HideTurnInTooltip)
	line:Hide()
	return line
end

--[[
	readyQuests: { questID, title, zone } for each quest ready to turn in, in list order. Zones keep the
	order their first quest comes in; quests outside any zone go under "Other"
]]
local lastLine, lastReady -- The line and quests last drawn, redrawn as the level's share changes
function ns.UpdateTurnInLine(line, readyQuests)
	lastLine, lastReady = line, readyQuests
	local source = QuestieXP()
	if not source or #readyQuests == 0 then
		line:Hide()
		return
	end
	local atCap = UnitLevel("player") >= GetMaxPlayerLevel()
	local totalXP, totalMoney = 0, 0
	local zones, zoneByName = {}, {}
	for _, ready in ipairs(readyQuests) do
		local xp = 0
		if not atCap then
			local found, value = pcall(source.GetQuestLogRewardXP, source, ready.questID)
			xp = found and type(value) == "number" and value or 0
		end
		local found, value = pcall(source.GetQuestRewardMoney, ready.questID)
		local money = found and type(value) == "number" and value or 0
		if xp > 0 or money > 0 then
			totalXP, totalMoney = totalXP + xp, totalMoney + money
			local name = ready.zone or OTHER
			local zone = zoneByName[name]
			if not zone then
				zone = { name = name, quests = {} }
				zoneByName[name] = zone
				zones[#zones + 1] = zone
			end
			zone.quests[#zone.quests + 1] = { title = ready.title, xp = xp, money = money }
		end
	end
	if #zones == 0 then
		line:Hide()
		return
	end
	line.zones = zones
	line.Text:SetText(SummaryText(totalXP, totalMoney))
	line:SetSize(line.Text:GetStringWidth(), line.Text:GetStringHeight())
	line:Show()
end

--[[
	Core's EVENTS (owner "turnInLine"): XP earned or a new level changes the share of a level the line
	shows, so it's drawn again from the quests it last had
]]
ns.turnInLine = {}

local function Redraw()
	if lastLine and lastLine:IsShown() then
		ns.UpdateTurnInLine(lastLine, lastReady)
	end
end

function ns.turnInLine:OnPlayerXpUpdate()
	Redraw()
end

function ns.turnInLine:OnPlayerLevelUp()
	Redraw()
end
