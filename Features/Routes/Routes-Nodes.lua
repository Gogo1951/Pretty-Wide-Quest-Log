local _, ns = ...

--[[
	Routes: the route's nodes from Questie's log and database. Only spawns in the player's zone count
	(routes.IsInZone), on the player's side of a city's walls (start.city), whichever zone the quest is filed under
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
	Blobs by objective or quest, for the zone they were made in; rebuilt only when Questie's spawn list count
	changes. Weak keys, so a quest left behind lets go of its blobs
]]
local blobCache = setmetatable({}, { __mode = "k" })

local function CachedBlobs(owner, version, start, yield, Make)
	local cached = blobCache[owner]
	if
		cached
		and cached.zone == start.zone
		and cached.city == start.city
		and cached.instance == start.instance
		and cached.version == version
	then
		return cached.blobs
	end
	local blobs = Make(owner, start, yield)
	blobCache[owner] =
		{ zone = start.zone, city = start.city, instance = start.instance, version = version, blobs = blobs }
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
	blobs.spawns = { x = points.x, y = points.y, count = points.count }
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

-- With outdoors, only spawns out in the world: a dungeon or raid quest's turn-in can be at the instance's end
local function GatherTurnInBlobs(quest, start, yield, outdoors)
	local points = NewPoints()
	ForEachFinisher(quest, function(spawns, name)
		AddSpawns(points, spawns, name, start, yield, outdoors)
	end)
	return Cluster(points, yield)
end

local function GatherOutdoorTurnInBlobs(quest, start, yield)
	return GatherTurnInBlobs(quest, start, yield, true)
end

-- Its own version outdoors, so a quest whose dungeon tag loads late doesn't keep the blobs from before
local function TurnInBlobs(quest, start, yield, outdoors)
	if outdoors then
		return CachedBlobs(quest, 2, start, yield, GatherOutdoorTurnInBlobs)
	end
	return CachedBlobs(quest, 1, start, yield, GatherTurnInBlobs)
end

local function ByKey(a, b)
	return a.key < b.key
end

-- Camps of a spread-out objective worked then left, by node key then BlobKey to when left; routes.ResetZone clears it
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
	Nodes, start ({ x, y, instance, zone }) and engaged; nil while Questie isn't ready or there's no position.
	quest and objective are Questie's live tables; requires lists the nodes one must wait on
]]
function routes.BuildNodes(yield)
	if not routes.IsQuestieReady() then
		return nil
	end
	local x, y, instance, zone, corpse, city = routes.Origin()
	if not (x and instance and zone) then
		return nil
	end
	-- city: the side of a city's walls the route keeps to (Routes-Blobs.lua's AddSpawns), nil outside one
	local start = { x = x, y = y, instance = instance, zone = zone, corpse = corpse, city = city }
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
			-- An objective left with no node (no spawns, or ignored) means the route can't finish it: no turn-in ahead
			local objectiveNodes, unplanned, helping = {}, false, false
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

			for _, node in ipairs(objectiveNodes) do
				nodes[#nodes + 1] = node
			end

			--[[
				Planned ahead, waiting on its objectives, until ready. Hidden without Plan Ahead but still planned,
				or the route would end in the fields and send the player to town for a ready turn-in first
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

	-- Party quests the player lacks, turn-ins planned as the player's own so the route heads back with the party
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

	-- Quests to pick up, nearby with Nearby Pick-Ups or Plan Ahead, across the zone with Plan Ahead (Routes-Pick-Ups.lua)
	local chainStarts = routes.AddLocalQuestNodes(nodes, start, log, yield)

	-- Quests the zone can finish, planned whole with their follow-ups, with Plan Ahead (Routes-Chains.lua)
	routes.AddChainNodes(nodes, start, log, chainStarts, yield)

	-- A quest whose item another quest hands out waits on that quest, done first (Routes-Sub-Quests.lua)
	routes.AddSubQuestNodes(nodes, start, log, yield)

	-- Party objectives of a quest the player is to pick up wait on the pick-up, so helping earns the credit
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

	-- Flight paths not yet discovered, with Discover Flight Paths on (Routes-Flights.lua)
	routes.AddFlightPathNodes(nodes, start, yield)

	-- Questie's log is a hash, so its order changes; the same quests always make the same route
	table.sort(nodes, ByKey)
	routes.LinkOverlaps(nodes, yield)
	return nodes, start, routes.PinEngaged(nodes, start)
end
