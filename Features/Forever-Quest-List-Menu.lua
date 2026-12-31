local _, ns = ...

--[[
	The quest list's right-click menu (Forever-Quest-List.lua): Track or Untrack Quest, Share Quest, Take off
	or Put Back on the Route, the Wowhead link, and Abandon Quest. It closes when the window closes, or once the
	cursor has been off it for QUEST_MENU_CLOSE_DELAY
]]

local L = ns.L
local SPACE = ns.LAYOUT.SPACE
local frame = ns.questLogFrame -- The quest log window (Forever-Quest-Log.lua)

-- On the Quest Arrow menu's plate: made on first use, as Routes loads after this file
local QUEST_MENU_CLOSE_DELAY = 0.4
local questMenu, questMenuOver = nil, 0

local function QuestMenu()
	if questMenu then
		return questMenu
	end
	questMenu = ns.routes.arrowMenuPanels.NewPanel("PrettyWideQuestLogQuestMenu", nil, "FULLSCREEN_DIALOG")
	questMenu.OnAction = function()
		questMenu:Hide()
	end
	questMenu:SetScript("OnUpdate", function(self)
		if not frame:IsVisible() then
			self:Hide()
		elseif ns.routes.IsCursorOver(self) then
			questMenuOver = GetTime()
		elseif GetTime() - questMenuOver > QUEST_MENU_CLOSE_DELAY then
			self:Hide()
		end
	end)
	return questMenu
end

function ns.CloseQuestMenu()
	if questMenu then
		questMenu:Hide()
	end
end

--[[
	Opens at the cursor for a quest row, its title in color (the row's own), in place of the row's menu of party
	members (Forever-Quest-List-Party.lua). Abandon Quest comes last, in red, under a spacer and a line, away
	from Share where a slip would land on it
]]
function ns.OpenQuestMenu(row, color)
	ns.routes.CancelRest()
	ns.routes.CloseMapMenu()
	local data = row.data
	local questID = data.questID
	-- The same rules as the Share and Abandon buttons, and whether it's tracked (ns.QuestActions)
	local actions = ns.QuestActions(questID)
	local tagID, elite = ns.GetQuestTagByID(questID)
	local trackLabel = actions.tracked and UNTRACK_QUEST or TRACK_QUEST
	local entries = {
		{
			kind = "header",
			left = ns.QuestListTitle(data.difficultyLevel or data.level, data.title, ns.QuestSuffix(tagID, elite)),
			leftColor = { color.r, color.g, color.b },
			right = L["ADDON_SHORT_NAME"],
			rightColor = "MUTED",
		},
		{ kind = "spacer" },
		{
			kind = "action",
			left = trackLabel,
			leftColor = "INFO",
			disabled = not actions.canTrack,
			action = function()
				ns.ToggleTracking(questID)
			end,
		},
		{
			kind = "action",
			left = SHARE_QUEST,
			leftColor = "INFO",
			disabled = not actions.canShare,
			action = function()
				ns.ShareQuest(questID)
			end,
		},
	}
	-- Take off the Route while the route has the quest, Put Back on the Route once it's off
	local routes = ns.routes
	if routes and routes.IsWanted() then
		local ignoredKeys = routes.IgnoredQuestKeys(questID)
		if #ignoredKeys > 0 then
			entries[#entries + 1] = {
				kind = "action",
				left = L["ROUTES_RIGHT_CLICK_UNIGNORE"],
				leftColor = "INFO",
				action = function()
					for _, key in ipairs(ignoredKeys) do
						routes.UnignoreTask(key)
					end
				end,
			}
		elseif #routes.QuestTasksOnRoute(questID) > 0 then
			entries[#entries + 1] = {
				kind = "action",
				left = L["ROUTES_TAKE_OFF_ROUTE"],
				leftColor = "INFO",
				action = function()
					routes.IgnoreQuest(questID, data.title)
				end,
			}
		end
	end
	if ns.WOWHEAD_QUEST_URL then
		entries[#entries + 1] = {
			kind = "action",
			left = L["WOWHEAD_LINK_ACTION"],
			leftColor = "INFO",
			action = function()
				StaticPopup_Show("PRETTYWIDEQUESTLOG_WOWHEAD", nil, nil, ns.WOWHEAD_QUEST_URL .. questID)
			end,
		}
	end
	if ns.CanAbandonQuest(questID) then
		entries[#entries + 1] = { kind = "spacer" }
		entries[#entries + 1] = { kind = "separator" }
		entries[#entries + 1] = {
			kind = "action",
			left = ABANDON_QUEST,
			leftColor = "OFF",
			disabled = not actions.canAbandon,
			action = function()
				ns.AskToAbandonQuest(questID)
			end,
		}
	end
	local menu = QuestMenu()
	local panels = ns.routes.arrowMenuPanels
	menu.shownKey = nil
	panels.Fill(menu, entries, panels.EntriesKey(entries))
	-- The cursor just inside its top left corner, so it opens over the menu
	local scale = UIParent:GetEffectiveScale()
	local x, y = GetCursorPosition()
	menu:ClearAllPoints()
	menu:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", x / scale - SPACE.TIGHT, y / scale + SPACE.TIGHT)
	questMenuOver = GetTime()
	menu:Show()
end
