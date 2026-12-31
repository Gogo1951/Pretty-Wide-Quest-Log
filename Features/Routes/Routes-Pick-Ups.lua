local _, ns = ...

--[[
	Routes: quests to pick up nearby, as "pickUp" nodes at their giver. A quest counts where Questie shows it as
	available (its AvailableQuests module, which keeps to Questie's own level, repeatable, dungeon and hidden
	filters). The Quests panel only guides pick-ups; a log quest is always routed (Routes-Nodes.lua). Map-only
	pick-ups become camps (Routes-Camps.lua): a marker on the map with no route line to it, so the Quest
	Arrow never points there
]]
local routes = ns.routes

local Candidates = routes.Candidates

-- Which quests count, and how (Routes-Pick-Up-Rules.lua)
local helpers = routes.pickUpHelpers
local AvailableQuestIDs = helpers.AvailableQuestIDs
local StarterBlobs = helpers.StarterBlobs
local InRange = helpers.InRange
local IsTakenOrDone = helpers.IsTakenOrDone
local IsOutsideLevels = helpers.IsOutsideLevels
local Handling = helpers.Handling
local QuestInfo = helpers.QuestInfo
local ROUTE, MAP, OFF = helpers.ROUTE, helpers.MAP, helpers.OFF

--[[
	Yards from the player a quest giver can be and still count: localQuestRange, which has no control in Options. Its default, 400,
	is as far as the player walks before the route is planned again (REPLAN_DISTANCE in
	Routes-Planner.lua), so a giver they pass between plans isn't missed; a shorter range can miss one
]]
function routes.LocalQuestRange()
	return tonumber(routes.Settings().localQuestRange) or 400
end

-- "yours" (Only My Quests), "nearby" (Nearby Pick-Ups Too), "zone" (All Quests in Zone, Routes-Chains.lua)
local PLAN_AHEAD = { yours = true, nearby = true, zone = true }

function routes.PlanAhead()
	local value = routes.Settings().planAhead
	return PLAN_AHEAD[value] and value or "nearby"
end

function routes.PlansPickUps()
	return routes.PlanAhead() ~= "yours"
end

function routes.PlansZone()
	return routes.PlanAhead() == "zone"
end

--[[
	Map-only pick-ups from the last plan, each { task, blobs, instance }, for the camps (Routes-Camps.lua).
	A new table each plan, so a plan underway never changes the one the camps are reading
]]
routes.mapOnlyPickUps = {}

local function NearestYards(blobs, start)
	local nearest = math.huge
	for _, blob in ipairs(blobs) do
		local dx, dy = blob.x - start.x, blob.y - start.y
		nearest = math.min(nearest, math.sqrt(dx * dx + dy * dy))
	end
	return nearest
end

--[[
	How many more quests the log takes: the client's own limit where it says, else Classic's 20, less the
	quests in Questie's log. Planning pick-ups past it would send the player to a giver who can't give
]]
local function FreeQuestSlots(log)
	local most = 20
	if C_QuestLog and type(C_QuestLog.GetMaxNumQuestsCanAccept) == "function" then
		local ok, value = pcall(C_QuestLog.GetMaxNumQuestsCanAccept)
		most = ok and tonumber(value) or most
	elseif tonumber(MAX_QUESTS) then
		most = tonumber(MAX_QUESTS)
	end
	local taken = 0
	for _, quest in pairs(log) do
		if type(quest) == "table" then
			taken = taken + 1
		end
	end
	return math.max(0, most - taken)
end

--[[
	Quests Zone Info's + put on the route (Zone-Info-Data.lua), quest ID to true: each is picked up from
	anywhere in its giver's zone, whatever the settings below say, as the player asked for it
]]
local function WantedPickUps()
	local data = ns.zoneInfoData
	return data and data.WantedPickUps() or {}
end

--------------------------------------------------------------------------------
-- Plan by area
--------------------------------------------------------------------------------

-- Twice CLUSTER_RADIUS (Routes-Blobs.lua): two blobs whose middles are this close overlap
local SAME_AREA = 360
local AREA_BLOBS = 3 -- Densest blobs of each objective that count as where it's done

local function PlannedSpots(QuestieDB, questID, start, yield)
	local spots = {}
	local plan = routes.QuestPlan and routes.QuestPlan(QuestieDB, questID, start, yield)
	for _, objective in ipairs(plan and plan.objectives or {}) do
		for i = 1, math.min(AREA_BLOBS, #objective.blobs) do
			spots[#spots + 1] = objective.blobs[i]
		end
	end
	return spots
end

local function SharesArea(spots, others)
	local reach = SAME_AREA * SAME_AREA
	for _, spot in ipairs(spots) do
		for _, other in ipairs(others) do
			local dx, dy = spot.x - other.x, spot.y - other.y
			if dx * dx + dy * dy <= reach then
				return true
			end
		end
	end
	return false
end

--[[
	Wanted, right-clicked and party pick-ups stay first; then the nearest quest with work where the route
	already goes, else the nearest: the Samophlange in Ratchet before the trip to the Sludge Fen, going once
]]
local function OrderByArea(entries, nodes, QuestieDB, start, yield)
	local ordered, rest = {}, {}
	for _, entry in ipairs(entries) do
		local task = entry.task
		if task.wanted or task.added or task.shared then
			ordered[#ordered + 1] = entry
		else
			rest[#rest + 1] = entry
		end
	end
	local spotsOf, touches = {}, {}
	for _, entry in ipairs(entries) do
		if entry.task.chained then
			spotsOf[entry] = PlannedSpots(QuestieDB, entry.task.questID, start, yield)
		end
	end
	local function AddArea(spots)
		if #spots == 0 then
			return
		end
		for _, entry in ipairs(rest) do
			if not touches[entry] and spotsOf[entry] and SharesArea(spotsOf[entry], spots) then
				touches[entry] = true
			end
		end
		yield()
	end
	for _, node in ipairs(nodes) do
		if node.kind == "objective" and node.candidates then
			AddArea(node.candidates)
		end
	end
	for _, entry in ipairs(ordered) do
		AddArea(spotsOf[entry] or {})
	end
	while #rest > 0 do
		local index = 1
		for i, entry in ipairs(rest) do
			if touches[entry] then
				index = i
				break
			end
		end
		local entry = table.remove(rest, index)
		ordered[#ordered + 1] = entry
		AddArea(spotsOf[entry] or {})
	end
	return ordered
end

--[[
	Map-only and ignored pick-ups go on routes.mapOnlyPickUps. All Quests in Zone's chain quests, wanted, added and
	party quests count zone-wide, not only within localQuestRange. Returns the chain starts, which
	Routes-Chains.lua plans whole
]]
function routes.AddLocalQuestNodes(nodes, start, log, yield)
	local mapOnly = {}
	routes.mapOnlyPickUps = mapOnly
	local settings = routes.Settings()
	local nearby, planChains = routes.PlansPickUps(), routes.PlansZone()
	local wanted = WantedPickUps()
	if not (nearby or planChains or next(wanted) or next(routes.added) ~= nil or routes.ShowsParty()) then
		return {}
	end
	local available = AvailableQuestIDs()
	local QuestieDB = ns.ImportQuestieModule("QuestieDB")
	if not (available and QuestieDB and type(QuestieDB.QueryQuestSingle) == "function") then
		return {}
	end
	local skipped = routes.skipped
	local range = routes.LocalQuestRange()
	local questIDs = {}
	for questID in pairs(available) do
		questIDs[#questIDs + 1] = questID
	end
	table.sort(questIDs)
	local onRoute = {}
	for _, questID in ipairs(questIDs) do
		local key = questID .. ":pickUp"
		--[[
			Its givers first, worked out once a zone, so a quest with none in this zone, most of them, skips the
			tag and level lookups
		]]
		local starters = available[questID]
			and not routes.IsQuestHidden(questID) -- Hidden from a giver's menu (Routes-Ignore.lua)
			and not IsTakenOrDone(questID, log)
			and StarterBlobs(QuestieDB, questID, start, yield)
		local isWanted = wanted[questID] == true
		local outside, opensAt = false, nil
		-- One put on the route from its map marker (routes.added) is on it whatever its level, as a wanted one is
		if starters and #starters > 0 and not isWanted and not routes.added[key] then
			outside, opensAt = IsOutsideLevels(QuestieDB, questID, settings)
		end
		if outside == "high" and nearby and not helpers.IsUnchecked(questID, settings) then
			--[[
				Too hard yet: on the map only, wherever in the zone its giver is, saying the level it goes on the
				route at, so the player sees it's held back, not missed; a right-click puts it on the route. One
				of a kind unchecked under Quest Types isn't on the map at any level
			]]
			local info, name = QuestInfo(QuestieDB, questID)
			mapOnly[#mapOnly + 1] = {
				task = {
					key = key,
					kind = "pickUp",
					questID = questID,
					questName = name,
					quest = info,
					ready = true,
					escort = routes.IsEscort(questID) or nil,
					offRoute = "level",
					opensAt = opensAt,
				},
				blobs = starters,
				instance = start.instance,
			}
		elseif starters and #starters > 0 and not outside then
			local chained = planChains
				and #starters > 0
				and routes.IsChainQuest(QuestieDB, questID, start, yield)
				and Handling(QuestieDB, questID, start.zone, settings, yield) == ROUTE
			--[[
				Given here in a capital for the zone the player came from (Routes-Capitals.lua): from anywhere in
				the city, as the route won't be back for it
			]]
			local errand = not chained and routes.IsCapitalErrand(QuestieDB, questID, start, yield)
			--[[
				One someone in the party has (Party Members' Quests on): from across the zone, whatever
				localQuestRange, as taking it lets the two do it together and both get the credit
			]]
			local shared = routes.PartyHasQuest(questID)
			--[[
				One put on the route from its map marker (routes.added) counts from across the zone, as a wanted
				one does: else a giver past localQuestRange would fall straight back to "far", off the route
			]]
			local isAdded = routes.added[key] ~= nil
			local blobs = (chained or errand or shared or isWanted or isAdded) and starters
				or InRange(starters, start, range)
			local handling, reason = OFF, nil
			if chained or errand or isWanted or isAdded then
				handling = ROUTE
			elseif (nearby or shared) and #blobs > 0 then
				handling, reason = Handling(QuestieDB, questID, start.zone, settings, yield)
			elseif nearby then
				--[[
					Givers in the zone but past localQuestRange stay on the map, off the route, so Questie's own
					icon for them is hidden as for every other pick-up; a right-click puts one on the route
				]]
				handling, reason = Handling(QuestieDB, questID, start.zone, settings, yield)
				if handling ~= OFF then
					blobs, handling, reason = starters, MAP, handling == ROUTE and "far" or reason
				end
			end
			if handling ~= OFF then
				local info, name = QuestInfo(QuestieDB, questID)
				local task = {
					key = key,
					kind = "pickUp",
					questID = questID,
					questName = name,
					quest = info,
					ready = true,
					escort = routes.IsEscort(questID) or nil,
				}
				--[[
					One ignored stays on the map, off the route: its marker gets the gray ring, and a right-click
					on it puts it back (Routes-Map.lua)
				]]
				if handling == ROUTE and skipped[key] then
					mapOnly[#mapOnly + 1] = { task = task, blobs = blobs, instance = start.instance }
				elseif handling == ROUTE then
					task.candidates = Candidates(blobs, start, false)
					task.blobs = blobs
					task.chained = chained or nil
					task.shared = shared or nil
					task.wanted = isWanted or nil
					task.added = isAdded or nil
					onRoute[#onRoute + 1] = { task = task, yards = NearestYards(blobs, start) }
				else
					task.offRoute = reason
					mapOnly[#mapOnly + 1] = { task = task, blobs = blobs, instance = start.instance }
				end
			end
		end
		yield()
	end

	--[[
		Who keeps a place in a full log: wanted, then right-clicked (never pushed back off), then party, then
		nearest; the quest ID breaks a tie, so the same quests always win
	]]
	table.sort(onRoute, function(a, b)
		if (a.task.wanted ~= nil) ~= (b.task.wanted ~= nil) then
			return a.task.wanted ~= nil
		end
		if (a.task.added ~= nil) ~= (b.task.added ~= nil) then
			return a.task.added ~= nil
		end
		if (a.task.shared ~= nil) ~= (b.task.shared ~= nil) then
			return a.task.shared ~= nil
		end
		if a.yards ~= b.yards then
			return a.yards < b.yards
		end
		return a.task.questID < b.task.questID
	end)
	if planChains then
		onRoute = OrderByArea(onRoute, nodes, QuestieDB, start, yield)
	end
	-- No cap on All Quests in Zone's quests: only the log's room limits them
	local chainStarts, added = {}, 0
	local free = FreeQuestSlots(log)
	for _, entry in ipairs(onRoute) do
		local task = entry.task
		if added < free and task.candidates then
			added = added + 1
			nodes[#nodes + 1] = task
			if task.chained then
				chainStarts[#chainStarts + 1] = task
			end
		elseif task.blobs and #task.blobs > 0 then
			--[[
				One the log has no room for stays on the map, off the route, so Questie's own icon for it is
				hidden as for every other pick-up; a right-click on it puts it on the route ahead of the rest
			]]
			task.offRoute = "full"
			task.candidates, task.chained = nil, nil
			mapOnly[#mapOnly + 1] = { task = task, blobs = task.blobs, instance = start.instance }
		end
	end
	return chainStarts
end

--------------------------------------------------------------------------------
-- Givers inside another quest's camp
--------------------------------------------------------------------------------

local CAMP_EDGE = 40 -- Yards past a camp's farthest spawn its mobs still stand around a giver

local function InCamp(point, camps)
	for _, camp in ipairs(camps) do
		local reach = (camp.radius or routes.MIN_STOP_RADIUS) + CAMP_EDGE
		local dx, dy = point.x - camp.x, point.y - camp.y
		if dx * dx + dy * dy <= reach * reach then
			return true
		end
	end
	return false
end

--[[
	A giver standing among the mobs of another quest's camp the route goes to waits for that visit, so the
	route doesn't fight in for the pick-up and come back for the camp. A camp already worked out is no
	candidate (routes.Unworked), so its giver goes whenever. Never when the camp waits on the pick-up, nor for
	the player's chosen heading (Routes-Pinning.lua's PinHeading)
]]
function routes.WaitForCampPickUps(nodes)
	local heading = routes.heading and routes.heading.key
	local objectives = {}
	for _, node in ipairs(nodes) do
		if node.kind == "objective" and node.candidates and #node.candidates > 0 then
			objectives[#objectives + 1] = node
		end
	end
	if #objectives == 0 then
		return
	end
	for _, node in ipairs(nodes) do
		local givers = node.kind == "pickUp" and node.key ~= heading and node.candidates
		if givers and #givers > 0 then
			for _, camp in ipairs(objectives) do
				if camp.questID ~= node.questID and not routes.WaitsFor(camp, node, {}) then
					local inside = true
					for _, giver in ipairs(givers) do
						if not InCamp(giver, camp.candidates) then
							inside = false
							break
						end
					end
					if inside then
						local requires = {}
						for _, required in ipairs(node.requires or {}) do
							requires[#requires + 1] = required
						end
						requires[#requires + 1] = camp
						node.requires = requires
					end
				end
			end
		end
	end
end

-- Quest Types' settings, in the signature's order
local TYPE_SETTINGS = { "pickUpElite", "pickUpPvP", "pickUpDungeon", "pickUpRaid", "pickUpEscort", "pickUpOtherZone" }

--[[
	Count and ID sum of Questie's available set (thousands of quests): a change to Questie's own filters
	replans and redraws the map without a reload
]]
local function AvailableSignature()
	local available = AvailableQuestIDs()
	if not available then
		return "available:none"
	end
	local count, sum = 0, 0
	for questID, isAvailable in pairs(available) do
		if isAvailable and type(questID) == "number" and not routes.IsQuestHidden(questID) then
			count, sum = count + 1, sum + questID
		end
	end
	return "available:" .. count .. "/" .. sum
end

--[[
	The level counts as Questie offers more quests with each; with Only My Quests, routeFocus still
	counts as it orders the log's quests. Which quests are near enough is worked out each plan
]]
function routes.LocalQuestSignature()
	local settings = routes.Settings()
	local wantedIDs = {}
	for questID in pairs(WantedPickUps()) do
		if routes.HasGiverHere(questID) then -- Not one for another zone, planned once the player gets there
			wantedIDs[#wantedIDs + 1] = questID
		end
	end
	-- The pick-ups put on the route from the map count as Zone Info's do, but those for another zone (routes.IsChangeHere)
	for key, entry in pairs(routes.added) do
		if routes.IsChangeHere(entry.zone) then
			wantedIDs[#wantedIDs + 1] = key
		end
	end
	table.sort(wantedIDs, function(a, b)
		return tostring(a) < tostring(b)
	end)
	local wanted = "wanted=" .. table.concat(wantedIDs, ",")
	if not routes.PlansPickUps() then
		return table.concat({
			"no-local:" .. wanted,
			tostring(UnitLevel("player")),
			tostring(settings.routeFocus),
		}, ":")
	end
	local types = {}
	for _, key in ipairs(TYPE_SETTINGS) do
		types[#types + 1] = settings[key] and "1" or "0"
	end
	return table.concat({
		wanted,
		routes.PlanAhead(),
		tostring(UnitLevel("player")),
		tostring(routes.LocalQuestRange()),
		tostring(settings.highestQuestLevel),
		tostring(settings.lowestQuestLevel),
		table.concat(types),
		tostring(settings.routeFocus),
		AvailableSignature(),
	}, ":")
end
