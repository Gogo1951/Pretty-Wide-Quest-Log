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
	A rest on it or a Left-Click opens a menu listing each quest under its zone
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

-- A menu row's rewards, "12,345 XP / 5g 12s", leaving out either side that's zero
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
	The list opens as a menu on the Quest Arrow menu's plate (Style Guide → MENUS), 2 points under the line,
	once the cursor rests on the line or on a Left-Click: "Ready to Turn In … PWQL", each zone in gold, and
	under it each quest in its level color with its rewards. A quest's row shows it in the log. The menu
	closes once the window hides, or MENU_CLOSE_DELAY after the cursor has left it and the line. Made on first
	use, as Routes loads after this file
]]
local MENU_CLOSE_DELAY = 0.4
local turnInMenu, menuOver, menuLine = nil, 0, nil

local function TurnInMenu()
	if turnInMenu then
		return turnInMenu
	end
	turnInMenu = ns.routes.arrowMenuPanels.NewPanel("PrettyWideQuestLogTurnInMenu", nil, "FULLSCREEN_DIALOG")
	turnInMenu.OnAction = function()
		turnInMenu:Hide()
	end
	turnInMenu:SetScript("OnUpdate", function(self)
		if not (menuLine and menuLine:IsVisible()) then
			self:Hide()
		elseif ns.routes.IsCursorOver(self) or ns.routes.IsCursorOver(menuLine) then
			menuOver = GetTime()
		elseif GetTime() - menuOver > MENU_CLOSE_DELAY then
			self:Hide()
		end
	end)
	return turnInMenu
end

local function MenuEntries(line)
	local entries = {
		{ kind = "header", left = L["TURN_IN_TOOLTIP"], right = L["ADDON_SHORT_NAME"], rightColor = "MUTED" },
		{ kind = "spacer" },
	}
	for _, zone in ipairs(line.zones) do
		entries[#entries + 1] = { kind = "section", left = zone.name }
		for _, quest in ipairs(zone.quests) do
			local questID = quest.questID
			local tagID, isElite = ns.GetQuestTagByID(questID)
			local color = ns.QuestColor(questID, quest.level)
			entries[#entries + 1] = {
				kind = "action",
				left = ns.QuestListTitle(quest.level, quest.title, ns.QuestSuffix(tagID, isElite)),
				leftColor = { color.r, color.g, color.b },
				right = RewardText(quest.xp, quest.money),
				rightColor = "VALUE",
				action = function()
					ns.ShowQuest(questID)
				end,
			}
		end
	end
	return entries
end

local function FillMenu(line)
	local panels = ns.routes.arrowMenuPanels
	local entries = MenuEntries(line)
	panels.Fill(TurnInMenu(), entries, panels.EntriesKey(entries))
end

local function OpenMenu(line)
	local panel = TurnInMenu()
	menuLine, menuOver = line, GetTime()
	panel.shownKey = nil
	FillMenu(line)
	panel:ClearAllPoints()
	panel:SetPoint("TOPLEFT", line, "BOTTOMLEFT", 0, -LAYOUT.SPACE.TIGHT)
	panel:Show()
end

local function CloseMenu()
	if turnInMenu then
		turnInMenu:Hide()
	end
end

-- Returns the line, at the left end of the bottom line; fill it with ns.UpdateTurnInLine
function ns.CreateTurnInLine(parent)
	local line = CreateFrame("Frame", nil, parent)
	line.Text = line:CreateFontString(nil, "OVERLAY")
	line.Text:SetFontObject(ns.AreaFont("window", "GameFontNormalSmall"))
	line.Text:SetPoint("LEFT")
	line:SetPoint("LEFT", parent, "BOTTOMLEFT", LAYOUT.BOTTOM_LINE_INSET, LAYOUT.BUTTON_Y)
	line:SetScript("OnEnter", function(self)
		if turnInMenu and turnInMenu:IsShown() then
			menuOver = GetTime()
			return
		end
		ns.routes.OpenOnRest(self, function()
			OpenMenu(self)
		end)
	end)
	line:SetScript("OnLeave", function(self)
		ns.routes.CancelRest(self)
	end)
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
		CloseMenu()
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
			zone.quests[#zone.quests + 1] = {
				questID = ready.questID,
				level = ready.difficultyLevel or ready.level,
				title = ready.title,
				xp = xp,
				money = money,
			}
		end
	end
	if #zones == 0 then
		line:Hide()
		CloseMenu()
		return
	end
	line.zones = zones
	line.Text:SetText(SummaryText(totalXP, totalMoney))
	line:SetSize(line.Text:GetStringWidth(), line.Text:GetStringHeight())
	line:Show()
	if turnInMenu and turnInMenu:IsShown() and menuLine == line then
		FillMenu(line)
	end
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
