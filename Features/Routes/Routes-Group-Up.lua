local _, ns = ...

--[[
	Routes: Join Up with Group (groupUp, needs partyQuests; party only, as a raid has no one place to meet).
	Ends within TOGETHER, so drifting a little apart doesn't restart it; no skip, as nothing could undo it.
	While a member is dead the rest meet at the body: the game places only the player's own corpse, so a
	member's is where they were last seen alive
]]

local routes = ns.routes

-- The owner of this file's event handlers in Core.lua's EVENTS
local routesGroupUp = {}
ns.routesGroupUp = routesGroupUp

local CHECK_INTERVAL = 1 -- Seconds between checks of where everyone is
-- Off the minimap at its widest outdoor zoom, about 466 yards across
local APART = 233
local TOGETHER = 40 -- Yards from every member within which the group counts as together again

local joining = false -- Anyone went off the minimap, and not everyone is together since
local myZone -- The zone of the last check, so a new one starts afresh
local lastSeen = {} -- Each member's last known place, by unit name, kept while the client won't say
local corpses = {} -- Where each dead member's body lies, by unit name, kept until they're alive again
local meetingCorpse = false -- Whether the last spot to head for was a dead member's body

-- In world yards, one table moved in place each check
local place = {}
routes.groupUpTarget = nil

local function IsWanted()
	local settings = routes.Settings()
	return settings.groupUp and settings.partyQuests and routes.IsInParty() and (IsInInstance()) ~= true
end

-- A ghost is at the graveyard, not the body; nil where WoW Forever keeps it secret
local function DeathOf(unit)
	local dead, ghost = UnitIsDeadOrGhost(unit), UnitIsGhost(unit)
	if not ns.IsReadable(dead, ghost) then
		return nil
	end
	return dead and true or false, ghost and true or false
end

-- One who released within a check lies where last seen alive; an unreleased body is set with its place (Others)
local function NoteCorpse(name, dead, ghost)
	if not dead then
		corpses[name] = nil
	elseif ghost and not corpses[name] then
		local last = lastSeen[name]
		corpses[name] = last and { x = last.x, y = last.y, instance = last.instance, zone = last.zone } or nil
	end
end

-- Where WoW Forever keeps a member's map, position or connection secret, their last known place stands in
local function Others(zone, instance)
	local others, bodies, seen, anySecret = {}, {}, {}, false
	for _, member in ipairs(routes.PartyMembers(true)) do
		local name = member.name
		seen[name] = true
		local secret = member.unknown or not ns.IsReadable(C_Map.GetBestMapForUnit(member.unit))
		anySecret = anySecret or secret
		local dead, ghost
		if not member.offline then
			dead, ghost = DeathOf(member.unit)
			if dead == nil then
				-- Secret: as dead as last seen, and a body kept as it was, since they may have released
				dead = corpses[name] ~= nil
				ghost = dead
			else
				NoteCorpse(name, dead, ghost)
			end
		end
		local here = not member.offline and routes.UnitZone(member.unit) == zone
		if here and not ghost then
			local x, y, memberInstance = routes.UnitWorldPosition(member.unit)
			if x then
				lastSeen[name] = { x = x, y = y, instance = memberInstance, zone = zone }
				if dead then
					corpses[name] = lastSeen[name] -- Not released: where they stand is their body
				end
			end
		end
		if dead then
			local body = corpses[name]
			if body and body.zone == zone and body.instance == instance then
				bodies[#bodies + 1] = body
			end
		elseif here or secret then
			local last = lastSeen[name]
			if last and last.zone == zone and last.instance == instance then
				others[#others + 1] = last
			end
		end
	end
	for name in pairs(lastSeen) do
		if not seen[name] then
			lastSeen[name] = nil -- Gone from the party
		end
	end
	for name in pairs(corpses) do
		if not seen[name] then
			corpses[name] = nil
		end
	end
	return others, bodies, anySecret
end

local function GroupWaypoint(instance)
	local first
	for _, stop in ipairs(routes.stops) do
		if stop.instance == instance then
			first = first or stop
			for _, task in ipairs(stop.tasks or {}) do
				if task.party or (task.questID and routes.PartyHasQuest(task.questID)) then
					return stop
				end
			end
		end
	end
	return first
end

-- The middle of everyone and the group's first waypoint, so the meeting is on the way to it
local function Target()
	if not IsWanted() or UnitIsDeadOrGhost("player") then
		joining, meetingCorpse = false, false -- Dead, the arrow runs the player back to their corpse
		return nil
	end
	local zone = routes.PlayerZone()
	if zone ~= myZone then
		myZone, joining = zone, false
	end
	local x, y, instance = routes.PlayerPosition()
	local hereBeDragons = routes.HereBeDragons()
	if not (x and zone and hereBeDragons) then
		return nil
	end
	local others, bodies, anySecret = Others(zone, instance)
	meetingCorpse = #bodies > 0
	if meetingCorpse then
		local sumX, sumY = 0, 0
		for _, body in ipairs(bodies) do
			sumX, sumY = sumX + body.x, sumY + body.y
		end
		place.x, place.y, place.instance = sumX / #bodies, sumY / #bodies, instance
		local away = hereBeDragons:GetWorldDistance(instance, x, y, place.x, place.y) or 0
		if away <= TOGETHER then
			joining = false
		elseif away > APART then
			joining = true
		end
		return joining and place or nil
	end
	if #others == 0 and anySecret then
		-- Nobody can be placed while it's secret, so joining up and its spot stay as they were
		return joining and routes.groupUpTarget or nil
	end
	local farthest = 0
	for _, other in ipairs(others) do
		farthest = math.max(farthest, hereBeDragons:GetWorldDistance(instance, x, y, other.x, other.y) or 0)
	end
	if farthest <= TOGETHER then
		joining = false
	elseif farthest > APART then
		joining = true
	end
	if not joining then
		return nil
	end
	local sumX, sumY, count = x, y, #others + 1
	for _, other in ipairs(others) do
		sumX, sumY = sumX + other.x, sumY + other.y
	end
	local waypoint = GroupWaypoint(instance)
	if waypoint then
		sumX, sumY, count = sumX + waypoint.x, sumY + waypoint.y, count + 1
	end
	place.x, place.y = sumX / count, sumY / count
	place.instance = instance
	return place
end

local function Publish(target)
	local changed = (target ~= nil) ~= (routes.groupUpTarget ~= nil)
	routes.groupUpTarget = target
	if changed and routes.RefreshArrow then
		routes.RefreshArrow()
	end
	if changed and routes.RefreshGroupUpMarker then
		routes.RefreshGroupUpMarker() -- Its marker on the world map (Routes-Map.lua)
	end
end

-- For the Routes Context report: the state alone, no names or places
function routes.GroupUpState()
	if UnitIsDeadOrGhost("player") then
		return "off while dead"
	end
	local state = joining and "joining up" or "together"
	return meetingCorpse and state .. " at a member's corpse" or state
end

local checker = CreateFrame("Frame")
local sinceCheck = 0
checker:SetScript("OnUpdate", function(_, elapsed)
	sinceCheck = sinceCheck + elapsed
	if sinceCheck >= CHECK_INTERVAL then
		sinceCheck = 0
		Publish(Target())
	end
end)

function routesGroupUp:OnPlayerEnteringWorld()
	sinceCheck = CHECK_INTERVAL
end
