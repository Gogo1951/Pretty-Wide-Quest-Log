local _, ns = ...

--[[
	Every client: the menu on the selected quest's Questie icons drawn on the map (Questie-Map.lua), opened as
	a quest giver's is (routes.OpenMapMenu): the quest in its level color with PWQL on the right, then what's
	around the hovered icon, as Questie's own world map groups them, a step in
]]

ns.AddWideQuestLogPart(function()
	local questMap = ns.questMap
	local canvas = questMap.canvas

	local PIN_TEMPLATE = questMap.QUESTIE_PIN_TEMPLATE
	local CLUSTER_DISTANCE = 0.015 -- Icons this close, as a share of the map, share one menu

	-- An icon's objective: its description, its progress where it counts something, and whether it's done
	local function ObjectiveRow(data)
		local objective = data.ObjectiveData
		if not (objective and objective.Description) then
			return nil
		end
		local have, need = objective.Collected or 0, objective.Needed
		return {
			description = objective.Description,
			count = need and string.format("%s / %s", tostring(have), tostring(need)) or nil,
			done = objective.Completed or (need ~= nil and have >= need) or false,
		}
	end

	local function HasObjective(objectives, row)
		for _, other in ipairs(objectives) do
			if other.description == row.description then
				return true
			end
		end
		return false
	end

	--[[
		The menu's rows: the quest, then every NPC or object around the hovered icon with its objectives, as
		Questie's world map groups them. An area's marker stands for every NPC or object in the area. Nothing
		once the pin shows something else, which closes the menu
	]]
	function questMap.PinMenuEntries(pin, data)
		if pin.data ~= data or pin.giver then
			return nil
		end
		local x, y = pin:GetPosition()
		local entries, byName = {}, {}
		for other in canvas:EnumeratePinsByTemplate(PIN_TEMPLATE) do
			local otherX, otherY = other:GetPosition()
			-- A quest giver's marker in a zone looked at from Zone Info has its own menu (Questie-Map.lua)
			if
				not other.giver
				and math.abs(otherX - x) < CLUSTER_DISTANCE
				and math.abs(otherY - y) < CLUSTER_DISTANCE
			then
				local objective = ObjectiveRow(other.data)
				for _, name in ipairs(other.area and other.area.names or { other.data.Name or "" }) do
					local entry = byName[name]
					if not entry then
						entry = { name = name, objectives = {} }
						byName[name] = entry
						entries[#entries + 1] = entry
					end
					if objective and not HasObjective(entry.objectives, objective) then
						entry.objectives[#entry.objectives + 1] = objective
					end
				end
			end
		end

		local rows = ns.routes.MapMenuRows()
		local quest = data.QuestData
		if not (quest and quest.name) then
			return nil
		end
		-- The level from Questie's database, as a chain part's icon carries only its quest's ID and name; the name alone, in gold, with none
		local _, _, level = ns.QuestChainPartLabel(data.Id)
		local color = ns.QuestChainPartColor(data.Id, level)
		local tagID, isElite = ns.GetQuestTagByID(data.Id)
		rows:Add({
			kind = "status",
			left = level and ns.QuestListTitle(level, quest.name, ns.QuestSuffix(tagID, isElite)) or quest.name,
			leftColor = color and { color.r, color.g, color.b } or nil,
		})
		rows:MakeHeader()
		for _, entry in ipairs(entries) do
			rows:Add({ kind = "status", left = entry.name, indent = 1, leftColor = "TEXT" })
			-- Each objective leads with the quest log's check once it's done, and its count sits on the right
			for _, objective in ipairs(entry.objectives) do
				rows:Add({
					kind = "status",
					left = ns.CheckIcon(GameTooltipText, objective.done) .. " " .. objective.description,
					indent = 1,
					leftColor = objective.done and "HELP" or "TEXT",
					right = objective.count,
					rightColor = "VALUE",
				})
			end
		end
		return rows.entries
	end
end)
