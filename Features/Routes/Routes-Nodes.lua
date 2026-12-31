local _, ns = ...

--[[
	Routes: the route's nodes, from Questie's quest log and database. Every objective not yet done becomes
	a node whose candidates are its blobs (Routes-Blobs.lua), and every done quest's turn-in a node too (a
	quest not yet done has its turn-in planned ahead, shown only with All Quests in Zone). A
	dungeon or raid quest's objectives are left out, as they're inside the instance, but its turn-in is a
	node like any other's, where the NPC or object is out in the world: one inside the instance is left out
	too. Routes-Solver.lua orders them; Routes-Stops.lua
	makes the stops.

	Only the zone the player is in counts, with the caves and cities inside it and a zone linked to it
	(routes.IsInZone), on the player's side of a city's walls (start.city): an objective's spawns or a
	turn-in elsewhere are left out, whichever zone the quest is filed under, so a quest from another zone
	with mobs in this one is on the route, and a quest of this zone's whose mobs are all elsewhere isn't.
	The one exception is a capital step's turn-in in its capital, with All Quests in Zone (Routes-Capitals.lua)
]]

local routes = ns.routes

local IsInstanceQuest = routes.IsInstanceQuest
local QuestLog = routes.QuestLog
local QuestState = routes.QuestState
local IsEscort = routes.IsEscort
local ForEachObjective = routes.ForEachObjective
local HasSpawns = routes.HasSpawns
local NewPoints = routes.NewPoints
local AddSpawns = routes.AddSpawns
local Cluster = routes.Cluster
local Candidates = routes.Candidates

local WORKED_MEMORY = 600 -- Seconds a spread-out objective's camp, worked and left, stays off the route for it

--------------------------------------------------------------------------------
-- Nodes
--------------------------------------------------------------------------------

--[[
	Blobs already worked out, by objective (for its spawns) and by quest (for its turn-in), for the zone
	(and side of a city's walls, and whether it was only a look at the other side) they were worked out
	in. Spawns don't move, so a later plan reuses them rather than gathering every spawn into blobs again.
	An objective's are worked out again only once Questie has changed its spawn list (how many entries it
	has). Weak keys, so a quest left behind lets go of its blobs
]]
local blobCache = setmetatable({}, { __mode = "k" })

local function CachedBlobs(owner, version, start, yield, Make)
	local cached = blobCache[owner]
	if
		cached
		and cached.zone == start.zone
		and cached.city == start.city
		and cached.instance == start.instance
		and cached.otherSide == start.otherSide
		and cached.version == version
	then
		return cached.blobs
	end
	local blobs = Make(owner, start, yield)
	blobCache[owner] = {
		zone = start.zone,
		city = start.city,
		instance = start.instance,
		otherSide = start.otherSide,
		version = version,
		blobs = blobs,
	}
	return blobs
end

local function GatherObjectiveBlobs(objective, start, yield)
	local points = NewPoints()
	for _, spawnData in pairs(objective.spawnList) do
		if type(spawnData) == "table" then
			AddSpawns(points, spawnData.Spawns, routes.SpawnName(objective, spawnData), start, yield)
		end
	end
	local blobs = Cluster(points, yield)
	-- The spawns themselves too, kept with the blobs, for telling whether the player is among them
	blobs.spawns = { x = points.x, y = points.y, cave = points.cave, count = points.count }
	return blobs
end

local function ObjectiveBlobs(objective, start, yield)
	return CachedBlobs(objective, routes.CountEntries(objective.spawnList), start, yield, GatherObjectiveBlobs)
end

-- Calls add(spawns, name) for every NPC and object that takes the quest, as Questie's database has them
local function ForEachFinisher(quest, add)
	local QuestieDB = ns.ImportQuestieModule("QuestieDB")
	local finisher = type(quest.Finisher) == "table" and quest.Finisher
	if not (QuestieDB and finisher) then
		return
	end
	for kind, query in pairs({ NPC = QuestieDB.QueryNPCSingle, GameObject = QuestieDB.QueryObjectSingle }) do
		if type(query) == "function" and type(finisher[kind]) == "table" then
			for _, id in ipairs(finisher[kind]) do
				local okSpawns, spawns = pcall(query, id, "spawns")
				local okName, name = pcall(query, id, "name")
				if okSpawns then
					add(spawns, okName and name or nil)
				end
			end
		end
	end
end
routes.ForEachFinisher = ForEachFinisher

--[[
	Where the quest is turned in: every spawn of every NPC and object that takes it. With outdoors, only
	those out in the world, for a dungeon or raid quest whose turn-in can be at the end of the instance.
	With none in the zone, in its capital for a capital step (Routes-Capitals.lua)
]]
local function GatherTurnInBlobs(quest, start, yield, outdoors)
	local points = NewPoints()
	ForEachFinisher(quest, function(spawns, name)
		AddSpawns(points, spawns, name, start, yield, outdoors)
	end)
	local blobs = Cluster(points, yield)
	local QuestieDB = ns.ImportQuestieModule("QuestieDB")
	if #blobs == 0 and QuestieDB and quest.Id then
		blobs = routes.CapitalTurnInBlobs(QuestieDB, quest.Id, start, yield)
	end
	return blobs
end

local function GatherOutdoorTurnInBlobs(quest, start, yield)
	return GatherTurnInBlobs(quest, start, yield, true)
end

--[[
	Its own version outdoors, so a quest whose dungeon tag loads late doesn't keep the blobs from before,
	and with All Quests in Zone, which can find a capital's
]]
local function TurnInBlobs(quest, start, yield, outdoors)
	local version = routes.PlansZone() and 10 or 0
	if outdoors then
		return CachedBlobs(quest, version + 2, start, yield, GatherOutdoorTurnInBlobs)
	end
	return CachedBlobs(quest, version + 1, start, yield, GatherTurnInBlobs)
end

local function ByKey(a, b)
	return a.key < b.key
end

--[[
	Camps of a spread-out objective the player worked (its count went up there) and then walked out of, by
	node key, each blob's place (BlobKey) to when they left. Leaving one says "more along the route will do":
	for WORKED_MEMORY the route plans that objective at another of its camps, or picks it up on the way,
	rather than pointing back. routes.ResetZone clears it
]]
routes.worked = {}

local function BlobKey(blob)
	return math.floor(blob.x) .. ":" .. math.floor(blob.y)
end
routes.BlobKey = BlobKey -- The camps left lately, by place (Routes-Pinning.lua)

-- An objective's blobs without the camps it was worked in and left lately; all of them if that leaves none
local function Unworked(key, blobs)
	local worked = routes.worked[key]
	if not worked then
		return blobs
	end
	local now, kept = GetTime(), {}
	for _, blob in ipairs(blobs) do
		local leftAt = worked[BlobKey(blob)]
		if not (leftAt and now - leftAt <= WORKED_MEMORY) then
			kept[#kept + 1] = blob
		end
	end
	return #kept > 0 and kept or blobs
end
routes.Unworked = Unworked -- For the camps Routes-Overlaps.lua shares

-- Yards from the start to the nearest of a quest's turn-in places in the zone, or math.huge for none here
local function TurnInDistance(quest, start, yield, outdoors)
	local nearest = math.huge
	for _, blob in ipairs(TurnInBlobs(quest, start, yield, outdoors)) do
		local dx, dy = blob.x - start.x, blob.y - start.y
		nearest = math.min(nearest, math.sqrt(dx * dx + dy * dy))
	end
	return nearest
end

--[[
	Where the items a quest needs that are no objective of its own drop (routes.SourceItemSpecs), as one
	blob list each: the Samophlange Manual's pages and cover. Its own version a zone, as the specs are kept
]]
local function GatherSourceBlobs(spec, start, yield)
	local points = NewPoints()
	for _, source in ipairs(spec.sources) do
		if type(source[1]) == "table" then
			AddSpawns(points, source[1], source[2], start, yield)
		end
	end
	local blobs = Cluster(points, yield)
	blobs.spawns = { x = points.x, y = points.y, cave = points.cave, count = points.count }
	return blobs
end

local function HasItem(itemID)
	local ok, count = pcall(C_Item.GetItemCount, itemID)
	return ok and (tonumber(count) or 0) > 0
end

--[[
	Objective nodes for a logged quest's items made from others that drop, one per item still to get (none
	once it's in the bags), each named by the game's name for the item. Nil when one has nowhere in the
	zone, as the route can't finish the quest then either
]]
local function SourceItemNodes(quest, questID, questName, start, yield)
	local QuestieDB = ns.ImportQuestieModule("QuestieDB")
	if not (QuestieDB and type(QuestieDB.QueryQuestSingle) == "function") then
		return nil
	end
	local specs = routes.SourceItemSpecs(QuestieDB, questID)
	if #specs == 0 then
		return nil
	end
	local nodes = {}
	for index, spec in ipairs(specs) do
		local key = questID .. ":s" .. index
		if not HasItem(spec.itemID) then
			local blobs = not routes.skipped[key] and CachedBlobs(spec, 1, start, yield, GatherSourceBlobs)
			if not (blobs and #blobs > 0) then
				return nil
			end
			nodes[#nodes + 1] = {
				key = key,
				kind = "objective",
				questID = questID,
				questName = questName,
				quest = quest,
				-- Shaped as Questie's own, for the arrow, the map and their tooltips: the item's name, no count
				objective = { itemID = spec.itemID, Icon = spec.icon, Index = 100 + index, Completed = false },
				candidates = Candidates(Unworked(key, blobs), start, true),
				blobs = blobs,
				spawns = blobs.spawns,
				npcs = spec.npcs,
			}
		end
	end
	return nodes
end

--[[
	Nodes, start ({ x, y, instance, zone }) and engaged; nil while Questie isn't ready or there's no position.
	quest and objective are Questie's live tables; requires lists the nodes one must wait on
]]
--[[
	side: a city's map, or false for outside its walls, to plan that side of the zone instead of the player's.
	inZone: with side, a zone to plan instead of the player's (routes.WayBack)
]]
function routes.BuildNodes(yield, side, inZone)
	if not routes.IsQuestieReady() then
		return nil
	end
	local x, y, instance, zone, corpse, city = routes.Origin()
	if not (x and instance and zone) then
		return nil
	end
	if side ~= nil then
		city, zone = side or nil, inZone or zone
	end
	-- city: the side of a city's walls the route keeps to (Routes-Blobs.lua's AddSpawns), nil outside one
	-- otherSide: planned only to see what's left on the zone's other side (Routes-Planner.lua) or in another zone
	local start =
		{ x = x, y = y, instance = instance, zone = zone, corpse = corpse, city = city, otherSide = side ~= nil }
	if side == nil then
		routes.NoteTripZone(start) -- The zone a player in a capital came from (Routes-Capitals.lua)
	end
	routes.NoteLeftCamps(x, y)
	local skipped = routes.skipped
	local timed = routes.TimedQuests()

	local nodes = {}
	local log = QuestLog()
	for _, questID in ipairs(routes.LoggedQuestIDs(log)) do
		local quest = log[questID]
		if type(quest) == "table" then
			-- A dungeon or raid quest's objectives are inside the instance, so only its turn-in is on the route
			local instanceQuest = IsInstanceQuest(questID)
			local state = QuestState(quest)
			local questName = quest.name or tostring(questID)
			-- Timed and escort quests go ahead of the rest, the one turned in nearest first
			local urgent = state ~= -1 and (timed[questID] or IsEscort(questID)) or nil
			local turnInDistance = urgent and TurnInDistance(quest, start, yield, instanceQuest) or nil
			--[[
				Its objectives' nodes, and whether any objective left has none (no spawns to go to, or
				ignored), in which case the route can't finish the quest and plans no turn-in ahead for it.
				One the player has done that the party still needs is helping; one the route can't plan is
				simply left off, and the player turns in
			]]
			local objectiveNodes, unplanned, helping = {}, false, false
			-- An objective of the player's own with no spawns at all, which the items it's made from can stand in for
			local noPlace, otherwiseUnplanned = false, false
			local needs = state ~= -1 and not instanceQuest and routes.PartyNeeds(questID) or nil
			if (state == 0 or needs) and not instanceQuest then
				ForEachObjective(quest, function(objectiveKey, objective)
					if type(objective) ~= "table" then
						return
					end
					local helps = objective.Completed
						and needs
						and objective.Index
						and needs[objective.Index]
						and quest.Objectives[objective.Index] == objective
					if not objective.Completed or helps then
						local key = questID .. ":" .. objectiveKey
						local blobs = HasSpawns(objective)
							and not skipped[key]
							and ObjectiveBlobs(objective, start, yield)
						if not (blobs and #blobs > 0) then
							unplanned = unplanned or not helps
							if not helps and not HasSpawns(objective) and not skipped[key] then
								noPlace = true
							elseif not helps then
								otherwiseUnplanned = true
							end
						else
							helping = helping or helps == true
							objectiveNodes[#objectiveNodes + 1] = {
								key = key,
								kind = "objective",
								questID = questID,
								questName = questName,
								quest = quest,
								objective = objective,
								candidates = Candidates(Unworked(key, blobs), start, true),
								blobs = blobs,
								spawns = blobs.spawns,
								urgent = urgent,
								turnInDistance = turnInDistance,
								helping = helps == true or nil, -- Done by the player, still needed by the party
							}
						end
					end
				end)
			end

			--[[
				An objective with nowhere to go, made from items that drop (the Samophlange Manual, from its
				pages and cover): those items' places instead, so the quest is planned whole
			]]
			if noPlace and not otherwiseUnplanned then
				local sourceNodes = SourceItemNodes(quest, questID, questName, start, yield)
				if sourceNodes then
					unplanned = false
					for _, node in ipairs(sourceNodes) do
						objectiveNodes[#objectiveNodes + 1] = node
					end
				end
			end

			for _, node in ipairs(objectiveNodes) do
				nodes[#nodes + 1] = node
			end

			--[[
				The turn-in: once the quest is done and the party needs none of it, ready now; before then
				(or while helping), planned ahead, waiting on every one of its objectives' nodes (requires),
				so the route and the Quest Arrow's Next Objective show it where it falls once they're done.
				Without All Quests in Zone (routes.PlansZone) it's still planned, hidden: the player
				walks back to hand the quest in either way, and a route planned as if they didn't would end
				out in the fields, sending them to town first for a turn-in that's ready and then back out
				again. The planner drops hidden ones from what's drawn (Routes-Planner.lua). None ahead for a
				quest with an objective the route can't do, nor a dungeon or raid quest's until it's done. A
				dungeon or raid quest's only where it's out in the world, not at the end of the instance
			]]
			local key = questID .. ":turnIn"
			local ready = state == 1 and not helping
			local ahead = (state == 0 or helping) and not instanceQuest and not unplanned and #objectiveNodes > 0
			if (ready or ahead) and not skipped[key] and routes.IsOnQuest(questID) then
				local blobs = TurnInBlobs(quest, start, yield, instanceQuest)
				if #blobs > 0 then
					nodes[#nodes + 1] = {
						key = key,
						kind = "turnIn",
						questID = questID,
						questName = questName,
						quest = quest,
						candidates = Candidates(blobs, start, false),
						blobs = blobs,
						ready = ready, -- Done: it can be turned in now
						hidden = not ready and not routes.PlansZone() or nil, -- Planned, not drawn
						requires = not ready and objectiveNodes or nil,
						urgent = urgent,
						turnInDistance = turnInDistance,
					}
				end
			end
		end
		yield()
	end

	--[[
		The party's quests the player doesn't have, their objectives planned as the player's own, and their
		turn-ins (questID:pt), from Questie's database: ready once nobody needs any of it, else planned ahead
		of the objectives and hidden without All Quests in Zone, as the player's own are. The route
		then heads back to town with the party rather than ending out where their last objective is, and the
		party's follow-ups grow from these (Routes-Chains.lua). None of a dungeon's, and no turn-in ahead
		while an objective the party still needs has nowhere to go
	]]
	local predictive = routes.PlansZone()
	for questID, quest in pairs(routes.PartyQuests(QuestLog(), yield)) do
		if not IsInstanceQuest(questID) then
			local questName = quest.name or tostring(questID)
			local objectiveNodes, unplanned = {}, false
			for index, objective in pairs(quest.Objectives) do
				local key = questID .. ":p" .. tostring(index)
				if not objective.Completed then
					local blobs = HasSpawns(objective) and not skipped[key] and ObjectiveBlobs(objective, start, yield)
					if blobs and #blobs > 0 then
						local node = {
							key = key,
							kind = "objective",
							questID = questID,
							questName = questName,
							quest = quest,
							objective = objective,
							candidates = Candidates(Unworked(key, blobs), start, true),
							blobs = blobs,
							spawns = blobs.spawns,
							party = true,
						}
						nodes[#nodes + 1] = node
						objectiveNodes[#objectiveNodes + 1] = node
					else
						unplanned = true
					end
				end
			end
			local key = questID .. ":pt"
			local ready = #objectiveNodes == 0
			if not unplanned and not skipped[key] then
				local blobs = routes.QuestTurnInBlobs(questID, start, yield)
				if blobs and #blobs > 0 then
					nodes[#nodes + 1] = {
						key = key,
						kind = "turnIn",
						questID = questID,
						questName = questName,
						quest = quest,
						candidates = Candidates(blobs, start, false),
						blobs = blobs,
						ready = ready,
						hidden = not ready and not predictive or nil,
						requires = not ready and objectiveNodes or nil,
						party = true,
					}
				end
			end
		end
		yield()
	end

	-- An item a quest needs and the player doesn't have, one that ran out too, got first (Routes-Missing-Items.lua)
	routes.AddMissingItemNodes(nodes, start, yield)

	-- Quests to pick up, nearby with Nearby Pick-Ups Too, across the zone with All Quests in Zone (Routes-Pick-Ups.lua)
	local chainStarts = routes.AddLocalQuestNodes(nodes, start, log, yield)

	-- Quests the zone can finish, planned whole with their follow-ups, with All Quests in Zone (Routes-Chains.lua)
	routes.AddChainNodes(nodes, start, log, chainStarts, yield)

	-- A quest whose item another quest hands out waits on that quest, done first (Routes-Sub-Quests.lua)
	routes.AddSubQuestNodes(nodes, start, log, yield)

	--[[
		A quest the party has that the player is to pick up: its party objectives wait on the pick-up, so the
		two do them together once both have it, rather than the player helping before they'd get the credit
	]]
	local pickUpOf = {}
	for _, node in ipairs(nodes) do
		if node.kind == "pickUp" and not node.party then
			pickUpOf[node.questID] = node
		end
	end
	for _, node in ipairs(nodes) do
		local pickUp = node.party and node.kind == "objective" and pickUpOf[node.questID]
		if pickUp then
			local requires = { pickUp }
			for _, required in ipairs(node.requires or {}) do
				requires[#requires + 1] = required
			end
			node.requires = requires
		end
	end

	-- A pick-up only one creature drops waits for the route's trip to kill it (Routes-Chains.lua)
	routes.WaitForDropperKills(nodes)

	-- Flight paths not yet discovered, with Undiscovered Flight Paths on (Routes-Flights.lua)
	routes.AddFlightPathNodes(nodes, start, yield)

	-- Questie's log is a hash, so its order changes; the same quests always make the same route
	table.sort(nodes, ByKey)
	routes.LinkOverlaps(nodes, yield)
	-- After LinkOverlaps, so each camp is where the route can do it (Routes-Pick-Ups.lua)
	routes.WaitForCampPickUps(nodes)
	-- The capitals the route goes to, whose flight masters it can fly to (Routes-Capitals.lua)
	routes.NoteCapitals(nodes, start)
	return nodes, start, routes.PinEngaged(nodes, start)
end
