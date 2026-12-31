local _, ns = ...

--[[
	Every client: the map's layers and the quest it follows (Quest-Map.lua builds the map itself). The
	selected quest comes from Questie's icons when it has any (Questie-Map.lua), otherwise on WoW Forever and
	Mists from Blizzard's own quest objective area and a marker of the window's own
]]

local questMap = ns.questMap
local canvas = questMap.canvas

--[[
	Classic Era and TBC have no quest objective areas or quest markers of Blizzard's, so their map shows the
	explored areas only, under Questie's icons, and without them the zone the quest was given in, or the
	player's zone where Questie doesn't know it
]]
local EXPLORATION_ONLY = ns.FLAVOR == "Vanilla" or ns.FLAVOR == "TBC"

local shownQuestID

--[[
	The quest Blizzard's objective area and the marker are drawn for: the shown one, unless Questie's icons
	have it or it's a quest chain's that isn't in the log, which Blizzard's map draws nothing for
]]
local function BlizzardQuestID()
	if shownQuestID and shownQuestID ~= questMap.questieQuestID and ns.GetLogIndexForQuestID(shownQuestID) then
		return shownQuestID
	end
end

--------------------------------------------------------------------------------
-- Map layers
--------------------------------------------------------------------------------

--[[
	Blizzard's explored areas, fog, quest objective area, dungeon entrances and flight points, the explored
	areas alone on Classic Era and TBC. The entrances and flight points are Blizzard's own pins, their names on
	hover; clicks on them do nothing (below). The explored areas and fog take no mouse, and the objective area
	shows only a tooltip on hover. The objective area draws the shown quest when Questie has no icons for it
	(below)
]]
local providers = {}

-- Each is added only if this client has it
local function AddProvider(mixin)
	if mixin then
		local provider = CreateFromMixins(mixin)
		canvas:AddDataProvider(provider)
		providers[#providers + 1] = provider
		return provider
	end
end

AddProvider(MapExplorationDataProviderMixin)
local blobProvider
if not EXPLORATION_ONLY then
	-- Mists has the fog layer but not the frame it draws with
	AddProvider(FogOfWarFrameMixin and FogOfWarDataProviderMixin)
	blobProvider = AddProvider(QuestBlobDataProviderMixin)
	AddProvider(DungeonEntranceDataProviderMixin)
	AddProvider(FlightPointDataProviderMixin)
end

--[[
	A left-click on an entrance or flight point super-tracks it (C_SuperTrack), and a right-click on an
	entrance opens the Adventure Guide. On this map those pins are add-on code, so the click would fire
	SUPER_TRACKING_CHANGED from inside it: Blizzard's objective tracker would mark itself dirty tainted and
	carry the taint until a reload, erroring on secret auras in combat and in instances (GitHub #23). The
	canvas asks its pin click handlers before a pin's own click action, and true stops it. This map's own
	pins take no clicks, so every pin click on it is stopped
]]
local PIN_CLICK = MapCanvasMixin.MouseAction and MapCanvasMixin.MouseAction.Click
if PIN_CLICK and canvas.AddGlobalPinMouseActionHandler then
	canvas:AddGlobalPinMouseActionHandler(function(_, mouseAction)
		return mouseAction == PIN_CLICK
	end)
end

--[[
	A stopgap until Questie has icons for every quest: Blizzard draws objective areas only while the
	questPOI setting is on, and Questie turns it off when its own objectives are chosen, so this map would
	show a quest Questie has no icons for with no area at all. This is Blizzard's own redraw, less that
	check, on this map's copy only; the setting itself and the world map are left alone. It draws the
	shown quest only, and nothing while Questie's icons are drawing it (BlizzardQuestID). It acquires no
	pins, so it draws in combat too
]]
if blobProvider and blobProvider.pin then
	function blobProvider.pin:Refresh()
		self:DrawNone()
		if not self.mapAllowsBlobs then
			return
		end
		local questID = BlizzardQuestID()
		if questID then
			self:TryDrawQuest(questID)
		end
	end
end

--[[
	The canvas calls SetPassThroughButtons on every pin these layers acquire, which WoW blocks in combat
	when add-on code runs it, so their redraws wait out combat on this map's copies and run once it ends
]]
local heldProviders = {}
for _, provider in ipairs(providers) do
	local refresh = provider.RefreshAllData
	provider.RefreshAllData = function(self, ...)
		if InCombatLockdown() then
			heldProviders[self] = true
			return
		end
		return refresh(self, ...)
	end
end

function questMap:OnPlayerRegenEnabled()
	for provider in pairs(heldProviders) do
		heldProviders[provider] = nil
		provider:RefreshAllData()
	end
end

--[[
	The shown quest's marker, a pin of the window's own that takes no mouse (Quest-Map.xml): at the quest's
	place on the shown map, or on WoW Forever where to head next when its objectives are in another zone. A
	question mark once the quest is ready to turn in, an exclamation mark before. Its pins use the window's
	own pin mixin, so it draws in combat too. Not on Classic Era and TBC (EXPLORATION_ONLY)
]]
local MARKER_TEMPLATE = "PrettyWideQuestLogQuestMarkerPinTemplate"
local MARKER_TEXTURE = "Interface\\GossipFrame\\AvailableQuestIcon"
local MARKER_TEXTURE_COMPLETE = "Interface\\GossipFrame\\ActiveQuestIcon"
local GetNextWaypointForMap = C_QuestLog.GetNextWaypointForMap -- WoW Forever only

local function MarkerPosition(questID, mapID)
	for _, info in ipairs(C_QuestLog.GetQuestsOnMap and C_QuestLog.GetQuestsOnMap(mapID) or {}) do
		if info.questID == questID then
			return info.x, info.y
		end
	end
	if GetNextWaypointForMap then
		return GetNextWaypointForMap(questID, mapID)
	end
end

local markerProvider = CreateFromMixins(MapCanvasDataProviderMixin)

function markerProvider:RemoveAllData()
	self:GetMap():RemoveAllPinsByTemplate(MARKER_TEMPLATE)
end

function markerProvider:RefreshAllData()
	self:RemoveAllData()
	local map = self:GetMap()
	local mapID, questID = map:GetMapID(), BlizzardQuestID()
	local x, y
	if mapID and questID then
		x, y = MarkerPosition(questID, mapID)
	end
	if not (x and y) then
		return
	end
	local pin = map:AcquirePin(MARKER_TEMPLATE)
	pin.Texture:SetTexture(ns.IsQuestComplete(questID) and MARKER_TEXTURE_COMPLETE or MARKER_TEXTURE)
	pin:UseFrameLevelType("PIN_FRAME_LEVEL_QUEST_MARKER")
	pin:ApplyFrameLevel()
	-- The size set in its template, growing a little as the map zooms in, like Questie's icons (Questie-Map.lua)
	pin:SetScalingLimits(1, 1.0, 1.2)
	pin:SetPosition(x, y)
	pin:ApplyCurrentScale()
end

-- Left off the map on Classic Era and TBC, and nil there, so following a quest skips it
if EXPLORATION_ONLY then
	markerProvider = nil
else
	canvas:AddDataProvider(markerProvider)
end

-- Bottom to top, in the world map's order, the marker over Questie's icons and the player over everything
local levels = canvas:GetPinFrameLevelsManager()
levels:AddFrameLevel("PIN_FRAME_LEVEL_MAP_EXPLORATION")
levels:AddFrameLevel("PIN_FRAME_LEVEL_FOG_OF_WAR")
levels:AddFrameLevel("PIN_FRAME_LEVEL_QUEST_BLOB") -- Questie's objective areas too (Questie-Map-Area-Layer.lua)
levels:AddFrameLevel("PIN_FRAME_LEVEL_DUNGEON_ENTRANCE")
levels:AddFrameLevel("PIN_FRAME_LEVEL_FLIGHT_POINT")
levels:AddFrameLevel("PIN_FRAME_LEVEL_ACTIVE_QUEST")
levels:AddFrameLevel("PIN_FRAME_LEVEL_QUEST_MARKER")
ns.AddPlayerPinLevel(canvas) -- The player (Player-Map-Pin.lua)

--------------------------------------------------------------------------------
-- Following the selected quest
--------------------------------------------------------------------------------

--[[
	Questie's icons for the quest when it has any, otherwise the quest's zone (the zone it was given in
	when it has none, then the player's) with Blizzard's objective area and the marker on it. Classic Era and
	TBC go straight to the zone it was given in, then the player's
]]
local function ShowQuest(questID)
	shownQuestID = questID
	local mapID = questID and not EXPLORATION_ONLY and GetQuestUiMapID and GetQuestUiMapID(questID)
	if not mapID or mapID == 0 then
		mapID = questMap.QuestGiverMapID(questID) or MapUtil.GetDisplayableMapForPlayer()
	end

	if questMap.FollowQuestieQuest(questID, mapID) or not BlizzardQuestID() then
		canvas:TriggerEvent("ClearFocusedQuestID")
	else
		canvas:TriggerEvent("SetFocusedQuestID", questID)
	end
	if blobProvider and blobProvider.pin then
		blobProvider.pin:Refresh()
	end
	if markerProvider then
		markerProvider:RefreshAllData()
	end
end

function questMap.FollowQuest()
	ShowQuest(ns.ShownQuestID())
end

hooksecurefunc(ns, "DisplayQuestDetails", function()
	if ns.ShownQuestID() ~= shownQuestID then
		ShowQuest(ns.ShownQuestID())
	end
	questMap.RequestRefresh() -- Questie's icons can arrive after the quest log changes
end)
