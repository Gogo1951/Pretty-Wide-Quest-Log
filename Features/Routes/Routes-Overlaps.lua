local _, ns = ...

-- Routes: two objectives at once, where one's spawns lie near another's or share its mobs (routes.LinkOverlaps)

local routes = ns.routes

local Unworked = routes.Unworked

-- Yards from a one-place objective's spot another objective's spawns can be and still ride along: a short walk out and back
local RIDE_REACH = 300
local RIDE_RADIUS = 2 * routes.MIN_STOP_RADIUS -- Yards a rider's area reaches at least, so the arrow treats it as an area
local SHARED_CREDIT = 300 -- Yards nearer a blob counts for each other objective done there too, the sparse penalty's scale

--------------------------------------------------------------------------------
-- Two objectives at once
--------------------------------------------------------------------------------

-- How many of a node's spawns lie within reach of a point
local function SpawnsNear(spawns, x, y, reach)
	local count, reachSquared = 0, reach * reach
	local xs, ys = spawns.x, spawns.y
	for i = 1, spawns.count do
		local dx, dy = xs[i] - x, ys[i] - y
		if dx * dx + dy * dy <= reachSquared then
			count = count + 1
		end
	end
	return count
end

-- Whether a node's blobs name any of the mobs or objects named, so each kill there serves both
local function SharesName(names, blobs)
	for _, blob in ipairs(blobs) do
		for _, name in ipairs(blob.names or {}) do
			if tContains(names, name) then
				return true
			end
		end
	end
	return false
end

local function NearestBlob(node, x, y)
	local best, bestDistance
	for _, blob in ipairs(node.blobs) do
		local dx, dy = blob.x - x, blob.y - y
		local distance = dx * dx + dy * dy
		if not bestDistance or distance < bestDistance then
			best, bestDistance = blob, distance
		end
	end
	return best
end

--[[
	Runs before PinEngaged, which can still pin any of them. A rider's only candidate is its one-blob anchor's
	place (node.rider); between spread-out objectives each blob counts SHARED_CREDIT yards nearer per other
	objective near it, so a camp serving two beats a slightly denser one serving one
]]
function routes.LinkOverlaps(nodes, yield)
	local objectives = {}
	for _, node in ipairs(nodes) do
		if node.kind == "objective" and node.spawns and node.blobs and #node.blobs > 0 then
			objectives[#objectives + 1] = node
		end
	end

	for _, anchor in ipairs(objectives) do
		-- A quest not taken yet (Routes-Chains.lua) may never be, so nothing is held to its one place
		if #anchor.blobs == 1 and not anchor.predicted then
			local spot = anchor.blobs[1]
			for _, other in ipairs(objectives) do
				if other ~= anchor and not other.rider and not other.urgent and #other.blobs > 1 then
					local near = SpawnsNear(other.spawns, spot.x, spot.y, RIDE_REACH)
					if near > 0 or SharesName(spot.names or {}, other.blobs) then
						local own = NearestBlob(other, spot.x, spot.y)
						other.rider = anchor
						other.candidates = {
							{
								x = spot.x,
								y = spot.y,
								count = math.max(near, 2),
								radius = math.max(spot.radius, RIDE_RADIUS),
								names = own and own.names or {},
								penalty = 0,
							},
						}
					end
				end
			end
			yield()
		end
	end

	for _, node in ipairs(objectives) do
		if not node.rider and #node.blobs > 1 then
			local usable = Unworked(node.key, node.blobs)
			local shared, best, bestShared = {}, nil, 0
			for _, blob in ipairs(usable) do
				local count = 0
				for _, other in ipairs(objectives) do
					if other ~= node then
						for _, otherBlob in ipairs(other.blobs) do
							local dx, dy = otherBlob.x - blob.x, otherBlob.y - blob.y
							if dx * dx + dy * dy <= RIDE_REACH * RIDE_REACH then
								count = count + 1
								break
							end
						end
					end
				end
				shared[blob] = count
				if count > bestShared then
					best, bestShared = blob, count
				end
			end
			if best then
				if not tContains(node.candidates, best) then
					local densest = usable[1].count or 1
					best.penalty = routes.SPARSE_PENALTY * (1 - (best.count or 1) / densest)
					node.candidates[#node.candidates + 1] = best
				end
				for _, candidate in ipairs(node.candidates) do
					candidate.penalty = (candidate.penalty or 0)
						+ SHARED_CREDIT * (bestShared - (shared[candidate] or 0))
				end
			end
			yield()
		end
	end
end
