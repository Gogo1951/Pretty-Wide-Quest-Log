local _, ns = ...

--[[
	The docked map's player arrow (Blizzard's world map arrow art); the world map and minimap keep Blizzard's own.
	Only the art hides, never the pin, so its OnUpdate keeps watching. Template in Quest-Map.xml.
]]

local PLAYER_TEMPLATE = "PrettyWideQuestLogPlayerPinTemplate"
-- The level it's drawn at, added last on the map so it's over everything
local PLAYER_LEVEL = "PIN_FRAME_LEVEL_PWQL_PLAYER"
local INTERVAL = 0.03 -- Seconds between moves, as often as the Quest Arrow turns

-- 0 to 1 across the map, past it when off it: HereBeDragons as the route uses, else Blizzard's answer
local function PlayerMapPosition(mapID)
	local routes = ns.routes
	local hereBeDragons = routes and routes.HereBeDragons()
	if hereBeDragons then
		local x, y, instance = routes.PlayerPosition()
		if ns.IsReadable(x, y, instance) and x then
			local mapX, mapY = hereBeDragons:GetZoneCoordinatesFromWorldInstance(x, y, instance, mapID, true)
			if mapX and mapY then
				return mapX, mapY
			end
		end
	end
	local position = C_Map.GetPlayerMapPosition(mapID, "player")
	if position then
		local x, y = position:GetXY()
		if ns.IsReadable(x, y) then
			return x, y
		end
	end
end

local function PlacePlayer(pin)
	local mapID = pin:GetMap():GetMapID()
	local x, y
	if mapID then
		x, y = PlayerMapPosition(mapID)
	end
	local facing = GetPlayerFacing()
	if not (x and y) or x < 0 or x > 1 or y < 0 or y > 1 or not (ns.IsReadable(facing) and facing) then
		pin.Arrow:Hide()
		return
	end
	pin:SetPosition(x, y)
	pin.Arrow:SetRotation(facing)
	pin.Arrow:Show()
end

local function OnUpdate(pin, elapsed)
	pin.sinceMove = (pin.sinceMove or 0) + elapsed
	if pin.sinceMove >= INTERVAL then
		pin.sinceMove = 0
		PlacePlayer(pin)
	end
end

local providerMixin = CreateFromMixins(MapCanvasDataProviderMixin)

function providerMixin:RemoveAllData()
	self:GetMap():RemoveAllPinsByTemplate(PLAYER_TEMPLATE)
end

function providerMixin:RefreshAllData()
	self:RemoveAllData()
	local pin = self:GetMap():AcquirePin(PLAYER_TEMPLATE)
	pin:UseFrameLevelType(PLAYER_LEVEL)
	pin:ApplyFrameLevel()
	pin:SetScript("OnUpdate", OnUpdate)
	PlacePlayer(pin)
	pin:ApplyCurrentScale()
end

-- Call after the map's other levels, before its first draw, or the player falls under them
function ns.AddPlayerPinLevel(map)
	map:GetPinFrameLevelsManager():AddFrameLevel(PLAYER_LEVEL)
end

function ns.AddPlayerPin(map)
	map:AddDataProvider(CreateFromMixins(providerMixin))
end
