local ADDON_NAME, ns = ...

--[[
	Routes: the route's line on the world map, a line of small dots marching from the player through every
	waypoint (Routes-Map.lua draws it). While joining up with the group (Routes-Group-Up.lua) it runs to the
	join-up spot first, and on from there. A flight's leg runs from the flight master it leaves from to the one
	it lands at. Each dot has a dark ring under it so the line reads on any ground, and the legs past the next
	waypoint are fainter than the one under way
]]

local routes = ns.routes

local DOT_TEXTURE = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Route-Dot"
-- The same dots a screen pixel wider all round, in black: tiled the same under the line, a ring round each dot
local OUTLINE_TEXTURE = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Route-Dot-Outline"
local OUTLINE_ALPHA = 0.6 -- The ring's strength, times the dot's own
local LATER_ALPHA = 0.5 -- Legs past the next waypoint, behind the one under way
local LINE_WIDTH = ns.LAYOUT.SPACE.NEAR -- On screen, whatever the zoom; the dot art is three quarters of it across
local DOT_SPACING = ns.LAYOUT.SPACE.GROUP -- On screen: one dot and its gap
local UPDATE_INTERVAL = 0.05 -- Seconds between moves of the ants and the player's end of the line

--------------------------------------------------------------------------------
-- The line
--------------------------------------------------------------------------------

--[[
	One pin as large as the map. Each leg is a line of the dot art repeated along its length; sliding the
	art along makes the dots march. The pin zooms with the map, so the width and the dots' spacing are
	divided by the canvas scale, kept the same on screen
]]
local linePinMixin = {}

function linePinMixin:CanvasScale()
	return self:GetMap():GetCanvasScale()
end

-- A leg is one straight run of dots: its line, and the outline under it
function linePinMixin:NewLeg()
	local leg = {}
	leg.outline = self:CreateLine(nil, "BORDER")
	leg.outline:SetTexture(OUTLINE_TEXTURE, "REPEAT", "CLAMP")
	leg.line = self:CreateLine(nil, "ARTWORK")
	leg.line:SetTexture(DOT_TEXTURE, "REPEAT", "CLAMP")
	return leg
end

-- Puts a leg between two map positions (0-1)
function linePinMixin:PlaceLeg(leg, from, to)
	local width, height = self:GetSize()
	local ax, ay, bx, by = from.x * width, -from.y * height, to.x * width, -to.y * height
	leg.line:SetStartPoint("TOPLEFT", self, ax, ay)
	leg.line:SetEndPoint("TOPLEFT", self, bx, by)
	leg.line:Show()
	leg.outline:SetStartPoint("TOPLEFT", self, ax, ay)
	leg.outline:SetEndPoint("TOPLEFT", self, bx, by)
	leg.outline:Show()
	leg.length = math.sqrt((bx - ax) ^ 2 + (by - ay) ^ 2)
end

function linePinMixin:HideLeg(leg)
	leg.line:Hide()
	leg.outline:Hide()
	leg.length = nil
end

-- A leg's color, as see-through as the lineOpacity setting times alpha (1 if none), and its width
function linePinMixin:DressLeg(leg, alpha)
	local red, green, blue = ns.GetColorRGB("ROUTE_LINE")
	local opacity = routes.Settings().lineOpacity * (alpha or 1)
	local thickness = LINE_WIDTH / self:CanvasScale()
	leg.line:SetVertexColor(red, green, blue, opacity)
	leg.line:SetThickness(thickness)
	leg.outline:SetVertexColor(1, 1, 1, opacity * OUTLINE_ALPHA)
	leg.outline:SetThickness(thickness)
end

--[[
	The leg under way, to the next waypoint, is solid, and the ones past it LATER_ALPHA. Past the last waypoint
	shown (Routes-Map-More.lua) legs are the hidden tail at tailAlpha; the stub out of it stays as the rest
]]
function linePinMixin:LegAlpha(i)
	if self.lastShown and i > self.lastShown + 1 then
		return self.tailAlpha * LATER_ALPHA
	end
	return i > 1 and LATER_ALPHA or 1
end

--[[
	The leg out of the last waypoint shown: the whole leg while the tail shows, else the stub to the "…"
	marker. Nothing to do while the whole route is drawn
]]
function linePinMixin:PlaceStubLeg()
	local i = self.lastShown and self.lastShown + 1
	local leg = i and self.legs[i]
	local from = i and (self.landings[i - 1] or self.positions[i - 1])
	if not (leg and from) then
		return
	end
	local to = self.tailAlpha > 0 and self.positions[i] or self.stub
	if to then
		self:PlaceLeg(leg, from, to)
	else
		self:HideLeg(leg)
	end
end

-- Hovering the "…" marker brings the tail in at alpha, and leaving it hides it again (0)
function linePinMixin:ShowTail(alpha)
	if not (self.lastShown and self:GetMap()) then -- Nothing hidden, or released off its map
		return
	end
	self.tailAlpha = alpha
	self:PlaceStubLeg()
	self:DressLegs()
	self:MarchAnts()
end

-- Every leg's look, the flights' as the leg out of the waypoint they leave from
function linePinMixin:DressLegs()
	for i, leg in ipairs(self.legs) do
		self:DressLeg(leg, self:LegAlpha(i))
	end
	for _, leg in ipairs(self.flightLegs) do
		self:DressLeg(leg, self:LegAlpha(leg.after))
	end
end

-- Every leg's width, the flights' and the join-up leg's too (PlacePlayerLeg)
function linePinMixin:ApplyWidths()
	local thickness = LINE_WIDTH / self:CanvasScale()
	for _, leg in ipairs(self.legs) do
		leg.line:SetThickness(thickness)
		leg.outline:SetThickness(thickness)
	end
	for _, leg in ipairs(self.flightLegs) do
		leg.line:SetThickness(thickness)
		leg.outline:SetThickness(thickness)
	end
	if self.meetLeg then
		self.meetLeg.line:SetThickness(thickness)
		self.meetLeg.outline:SetThickness(thickness)
	end
end

local function MarchLeg(leg, scale, phase)
	if leg.length then
		local dots = leg.length * scale / DOT_SPACING
		leg.line:SetTexCoord(-phase, dots - phase, 0, 1)
		leg.outline:SetTexCoord(-phase, dots - phase, 0, 1)
	end
end

-- Slides the dot art along every leg, the flights and the join-up leg too, by the time, so they march toward the next stop
function linePinMixin:MarchAnts()
	local scale = self:CanvasScale()
	local phase = (GetTime() * (self.speed or 0)) % 1
	for _, leg in ipairs(self.legs) do
		MarchLeg(leg, scale, phase)
	end
	for _, leg in ipairs(self.flightLegs) do
		MarchLeg(leg, scale, phase)
	end
	if self.meetLeg then
		MarchLeg(self.meetLeg, scale, phase)
	end
end

-- One table each, reused: these run many times a second while the map is open
local playerPosition, meetPosition = {}, {}

-- A place in world yards on this pin's map, into the table given, or nothing off its continent
function linePinMixin:MapPoint(into, x, y, instance)
	local hereBeDragons = routes.HereBeDragons()
	if not (hereBeDragons and x) then
		return nil
	end
	local mapX, mapY = hereBeDragons:GetZoneCoordinatesFromWorldInstance(x, y, instance, self.mapID, true)
	if not (mapX and mapY) then
		return nil
	end
	into.x, into.y = mapX, mapY
	return into
end

-- Whether the player is at or through the first waypoint's gate, going out of a city (routes.ExitPlace)
function linePinMixin:IsThroughGate()
	local exit = self.exit
	if not exit then
		return false
	end
	local x, y = routes.PlayerPosition()
	return x ~= nil and routes.ExitPlace(exit.task, exit.gate, x, y) == exit.task.aim
end

-- Once through the first waypoint's gate, the leg out of it starts at the gate's hidden point; the stub when the gate is the last shown
function linePinMixin:PlaceGateLeg(through)
	self.landings[1] = through and self.exit.position or nil
	if self.lastShown == 1 then
		self:PlaceStubLeg()
		return
	end
	local leg = self.legs[2]
	local from, to = self.landings[1] or self.positions[1], self.positions[2]
	if leg and from and to then
		self:PlaceLeg(leg, from, to)
	elseif leg then
		self:HideLeg(leg)
	end
end

--[[
	The player's end moves with the player. While joining up the first leg runs from the join-up spot, the
	join-up leg from the player to it; through a city's gate going out, to the gate's hidden point past the map's edge
]]
function linePinMixin:PlacePlayerLeg()
	local leg, first = self.legs[1], self.positions[1]
	local through = self:IsThroughGate()
	if self.exit and through ~= self.through then
		self.through = through
		self:PlaceGateLeg(through)
	end
	if first and through then
		first = self.exit.position
	end
	local player = first and self:MapPoint(playerPosition, routes.PlayerPosition())
	local target = routes.groupUpTarget
	local meet = player and target and self:MapPoint(meetPosition, target.x, target.y, target.instance)
	if meet then
		if not self.meetLeg then
			self.meetLeg = self:NewLeg()
			self:DressLeg(self.meetLeg) -- Made between draws, so it takes the line's look now
		end
		self:PlaceLeg(self.meetLeg, player, meet)
		self:PlaceLeg(leg, meet, first)
	elseif player then
		self:PlaceLeg(leg, player, first)
	else
		self:HideLeg(leg)
	end
	if self.meetLeg and not meet then
		self:HideLeg(self.meetLeg)
	end
end

--[[
	positions[i] is stop i's, or false; landings[i], for a fly waypoint, where the flight's leg lands and the
	next leg starts. Past lastShown legs hide and the one out of it runs only to stub, the "…" marker's place.
	exit, for a first waypoint at a city's gate going out: its task, the gate and its hidden point's place
]]
function linePinMixin:Draw(mapID, positions, landings, lastShown, stub, exit)
	local settings = routes.Settings()
	if not settings.showLine then
		positions = {} -- Quest Route off, Waypoint Markers only: no legs, and nothing to follow the player with
	end
	self.mapID, self.positions, self.speed = mapID, positions, settings.lineSpeed
	-- A copy, as PlaceGateLeg changes the first; the map draws the fly waypoints' markers from the original
	self.landings = {}
	for i, landing in pairs(landings or {}) do
		self.landings[i] = landing
	end
	self.exit, self.through = exit, nil -- PlacePlayerLeg works out through again
	if lastShown and lastShown >= #positions then
		lastShown = nil
	end
	self.lastShown, self.stub, self.tailAlpha = lastShown, stub, 0
	local needed = #positions
	for i = #self.legs + 1, needed do
		self.legs[i] = self:NewLeg()
	end
	for i = 2, needed do
		local from, to = landings and landings[i - 1] or positions[i - 1], positions[i]
		if from and to then
			self:PlaceLeg(self.legs[i], from, to)
		else
			self:HideLeg(self.legs[i])
		end
	end
	for i = needed + 1, #self.legs do
		self:HideLeg(self.legs[i])
	end
	-- Each flight, from the flight master it leaves from to the one it lands at; it looks like the leg after it
	local flights = 0
	for i = 1, needed do
		local from, to = positions[i], landings and landings[i]
		if from and to then
			flights = flights + 1
			local leg = self.flightLegs[flights] or self:NewLeg()
			self.flightLegs[flights], leg.after = leg, i + 1
			self:PlaceLeg(leg, from, to)
		end
	end
	for i = flights + 1, #self.flightLegs do
		self:HideLeg(self.flightLegs[i])
	end
	if needed > 0 then
		self:PlacePlayerLeg()
	elseif self.meetLeg then
		self:HideLeg(self.meetLeg)
	end
	self:PlaceStubLeg()
	self:DressLegs()
	if self.meetLeg then
		self:DressLeg(self.meetLeg)
	end
	self:MarchAnts()
end

function linePinMixin:OnCanvasScaleChanged()
	self:ApplyWidths()
	self:MarchAnts()
end

local function OnLinePinUpdate(self, elapsed)
	if not self:GetMap() then -- Released off its map: nothing to move
		return
	end
	self.elapsed = (self.elapsed or 0) + elapsed
	if self.elapsed < UPDATE_INTERVAL then
		return
	end
	self.elapsed = 0
	if #self.positions > 0 then
		self:PlacePlayerLeg()
	end
	self:MarchAnts()
end

-- The line pin takes these as Routes-Map.lua acquires it
routes.RouteLinePinMixin = linePinMixin
routes.OnRouteLinePinUpdate = OnLinePinUpdate
