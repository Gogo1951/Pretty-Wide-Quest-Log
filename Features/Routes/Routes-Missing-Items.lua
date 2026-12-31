local _, ns = ...

--[[
	Routes: a quest item the player needs and lacks (Questie's sourceItemId and requiredSourceItems), such as one
	that ran out (Routes-Timed-Items.lua). Getting one is a node of its own where Questie says it drops, is looted
	or sold in the zone, and every objective of the quest waits on it. Nowhere here to get it (one only the quest
	giver hands out) adds nothing
]]

local routes = ns.routes

local AddSpawns = routes.AddSpawns
local NewPoints = routes.NewPoints
local Cluster = routes.Cluster
local Candidates = routes.Candidates

local function Query(query, id, field)
	if type(query) ~= "function" then
		return nil
	end
	local ok, value = pcall(query, id, field)
	return ok and value or nil
end

local function List(value)
	return type(value) == "table" and value or {}
end

--[[
	The items a quest hands its work to, by Questie. One another node already covers (an item objective, or
	an item a quest objective is made from, Routes-Nodes.lua) is skipped in routes.AddMissingItemNodes
]]
local neededItems = {}
local function NeededItems(questID)
	local items = neededItems[questID]
	if items then
		return items
	end
	items = {}
	local QuestieDB = ns.ImportQuestieModule("QuestieDB")
	if QuestieDB then
		local source = Query(QuestieDB.QueryQuestSingle, questID, "sourceItemId")
		if type(source) == "number" and source > 0 then
			items[#items + 1] = source
		end
		for _, itemID in pairs(List(Query(QuestieDB.QueryQuestSingle, questID, "requiredSourceItems"))) do
			if type(itemID) == "number" and itemID > 0 and itemID ~= source then
				items[#items + 1] = itemID
			end
		end
	end
	neededItems[questID] = items
	return items
end

local function HasItem(itemID)
	local ok, count = pcall(C_Item.GetItemCount, itemID)
	return ok and (tonumber(count) or 0) > 0
end

-- Quest ID to the item IDs it lacks; none for a dungeon or raid quest, whose work is inside
local function MissingItems()
	local missing = {}
	for questID, quest in pairs(routes.QuestLog()) do
		if type(quest) == "table" and routes.QuestState(quest) == 0 and not routes.IsInstanceQuest(questID) then
			for _, itemID in ipairs(NeededItems(questID)) do
				if not HasItem(itemID) then
					missing[questID] = missing[questID] or {}
					table.insert(missing[questID], itemID)
				end
			end
		end
	end
	return missing
end

-- Every creature, object and vendor with it in the zone, as blobs; worked out once an item and zone, as spawns don't move
local blobCache = {}
local function ItemBlobs(itemID, start, yield)
	local cached = blobCache[itemID]
	if cached and cached.zone == start.zone and cached.city == start.city and cached.instance == start.instance then
		return cached.blobs
	end
	local QuestieDB = ns.ImportQuestieModule("QuestieDB")
	local points = NewPoints()
	if QuestieDB then
		local NPC, Object, Item = QuestieDB.QueryNPCSingle, QuestieDB.QueryObjectSingle, QuestieDB.QueryItemSingle
		for _, field in ipairs({ "npcDrops", "vendors" }) do
			for _, npcID in ipairs(List(Query(Item, itemID, field))) do
				local spawns = Query(NPC, npcID, "spawns")
				if type(spawns) == "table" then
					AddSpawns(points, spawns, Query(NPC, npcID, "name"), start, yield)
				end
			end
		end
		for _, objectID in ipairs(List(Query(Item, itemID, "objectDrops"))) do
			local spawns = Query(Object, objectID, "spawns")
			if type(spawns) == "table" then
				AddSpawns(points, spawns, Query(Object, objectID, "name"), start, yield)
			end
		end
	end
	local blobs = Cluster(points, yield)
	blobs.spawns = { x = points.x, y = points.y, cave = points.cave, count = points.count }
	blobCache[itemID] = { zone = start.zone, city = start.city, instance = start.instance, blobs = blobs }
	return blobs
end

--[[
	Keyed questID:item<itemID>, its objective shaped as Questie's own (0 / 1) for the arrow, the map and their
	tooltips, carrying the item's ID for its name (routes.ObjectiveName); each of the quest's objective nodes
	waits on it
]]
function routes.AddMissingItemNodes(nodes, start, yield)
	local missing = MissingItems()
	if not next(missing) then
		return
	end
	local skipped = routes.skipped
	local objectivesOf = {}
	-- Quest ID to the item IDs a node already goes after, so no item gets a second node
	local covered = {}
	for _, node in ipairs(nodes) do
		if node.kind == "objective" and not node.party and not node.predicted and missing[node.questID] then
			objectivesOf[node.questID] = objectivesOf[node.questID] or {}
			table.insert(objectivesOf[node.questID], node)
			local objective = node.objective
			local itemID = type(objective) == "table"
				and (objective.itemID or (objective.Type == "item" and objective.Id))
			if itemID then
				covered[node.questID] = covered[node.questID] or {}
				covered[node.questID][itemID] = true
			end
		end
	end
	local log = routes.QuestLog()
	for questID, itemIDs in pairs(missing) do
		local quest = log[questID]
		local objectives = objectivesOf[questID] or {}
		local example = objectives[1] or {}
		local already = covered[questID] or {}
		for _, itemID in ipairs(itemIDs) do
			local key = questID .. ":item" .. itemID
			local blobs = not skipped[key] and not already[itemID] and ItemBlobs(itemID, start, yield)
			if blobs and #blobs > 0 then
				local node = {
					key = key,
					kind = "objective",
					questID = questID,
					questName = quest and quest.name or tostring(questID),
					quest = quest,
					objective = {
						itemID = itemID,
						Icon = Questie and Questie.ICON_TYPE_LOOT,
						Color = example.objective and example.objective.Color,
						Collected = 0,
						Needed = 1,
						Completed = false,
						questId = questID,
					},
					candidates = Candidates(blobs, start, true),
					blobs = blobs,
					spawns = blobs.spawns,
					urgent = example.urgent,
					turnInDistance = example.turnInDistance,
					item = itemID,
				}
				nodes[#nodes + 1] = node
				for _, objective in ipairs(objectives) do
					local requires = { node }
					for _, required in ipairs(objective.requires or {}) do
						requires[#requires + 1] = required
					end
					objective.requires = requires
				end
			end
			yield()
		end
	end
end

-- So the route plans again the moment an item runs out or a new one is in the bags
function routes.MissingItemSignature()
	local parts = {}
	for questID, itemIDs in pairs(MissingItems()) do
		parts[#parts + 1] = questID .. ":" .. table.concat(itemIDs, "+")
	end
	table.sort(parts)
	return "missing:" .. table.concat(parts, ",")
end
