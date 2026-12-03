local _, ns = ...

--[[
	Classic Era and TBC: the quest list's rows (Classic-Quest-List.lua). Made when the list's part builds, as
	Blizzard's rows are only measured then
]]

function ns.CreateClassicQuestRows(hookRow)
	local LAYOUT = ns.LAYOUT

	local frameHeight = (QuestLogTitle1 and QuestLogTitle1:GetHeight() or 0)
	if frameHeight < 8 then
		frameHeight = QUESTLOG_QUEST_HEIGHT
	end

	-- A quest's slot is the list's row step, which the window's height snaps to and counts rows by
	local questPitch = frameHeight + LAYOUT.QUEST_ROW_HEIGHT - LAYOUT.ROW_HEIGHT
	local headerPitch = frameHeight + LAYOUT.HEADER_ROW_HEIGHT - LAYOUT.ROW_HEIGHT

	-- QuestLog_Update() fills rows only up to QUESTS_DISPLAYED; rows past it must be hidden here or they draw past the bottom
	local createdRows = QUESTS_DISPLAYED
	local function ShowRowCount(count)
		if count == QUESTS_DISPLAYED then
			return false
		end
		for i = createdRows + 1, count do
			local button = CreateFrame("Button", "QuestLogTitle" .. i, QuestLogFrame, "QuestLogTitleButtonTemplate")
			button:SetID(i)
			hookRow(button)
			button:Hide()
			button:SetPoint("TOPLEFT", QuestLogTitle1, "TOPLEFT", 0, -(i - 1) * questPitch)
		end
		createdRows = math.max(createdRows, count)
		for i = count + 1, createdRows do
			_G["QuestLogTitle" .. i]:Hide()
		end
		QUESTS_DISPLAYED = count
		return true
	end

	-- Set from Classic-Quest-Log.lua; the list may show fewer (RowsThatFit)
	local rowCapacity = QUESTS_DISPLAYED
	local function SetQuestRowCount(count)
		if count == rowCapacity then
			return false
		end
		rowCapacity = count
		ShowRowCount(count)
		return true
	end

	--------------------------------------------------------------------------------
	-- Row Spacing
	--------------------------------------------------------------------------------

	local function ZoneGap()
		return (ns.db and ns.db.profile.zoneGap) and LAYOUT.HEADER_GAP or 0
	end

	local function RowTops(order, offset, count)
		local gap = ZoneGap()
		local entryCount = GetNumQuestLogEntries()
		local tops, slotTop, firstInset = {}, 0, 0
		for i = 1, count or QUESTS_DISPLAYED do
			local position = offset + i
			local isHeader = position <= entryCount and select(4, GetQuestLogTitle(ns.ClassicEntryAt(order, position)))
			if isHeader and i > 1 then
				slotTop = slotTop + gap
			end
			local pitch = isHeader and headerPitch or questPitch
			local inset = (pitch - frameHeight) / 2
			if i == 1 then
				firstInset = inset
			end
			tops[i] = slotTop + inset - firstInset
			slotTop = slotTop + pitch
		end
		return tops
	end

	--[[
		As many as fit scrolled to the end, so Blizzard's scroll range reaches the last entry: QuestLog_Update()
		resets that range on every update, so a wider one made here would be lost
	]]
	local function RowsThatFit(order)
		local entryCount = GetNumQuestLogEntries()
		local paneHeight = QuestLogListScrollFrame:GetHeight()
		local count = rowCapacity
		while count > 1 do
			local offset = math.max(0, entryCount - count)
			local last = math.min(count, entryCount - offset)
			if last == 0 or RowTops(order, offset, count)[last] + frameHeight <= paneHeight then
				break
			end
			count = count - 1
		end
		return count
	end

	-- Moves Blizzard's own rows rather than replacing them
	local function PositionRows(order)
		local offset = FauxScrollFrame_GetOffset(QuestLogListScrollFrame)
		local paneHeight = QuestLogListScrollFrame:GetHeight()
		local tops = RowTops(order, offset)
		for i = 2, QUESTS_DISPLAYED do
			local row = _G["QuestLogTitle" .. i]
			local top = tops[i]
			row:ClearAllPoints()
			row:SetPoint("TOPLEFT", QuestLogTitle1, "TOPLEFT", 0, -top)
			if top + frameHeight > paneHeight then
				row:Hide()
				if select(2, QuestLogHighlightFrame:GetPoint(1)) == row then
					QuestLogHighlightFrame:Hide()
				end
			end
		end
	end

	function ns.GetQuestRowHeight()
		return questPitch
	end

	ns.SetQuestRowCount = SetQuestRowCount

	return { ShowRowCount = ShowRowCount, RowsThatFit = RowsThatFit, PositionRows = PositionRows }
end
