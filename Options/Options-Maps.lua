local _, ns = ...
local L = ns.L
local Kit = ns.OptionsKit

--[[
	The Maps panel, registered where Routes (Features/Routes) is loaded: how the route's markers show on the
	zone map, then the other maps they can show on
]]

-- Show on Zone Map's choices: the next 5, 10 or 20, the whole route (0), or no markers there (NO_WAYPOINTS)
local NO_WAYPOINTS = -1
local WAYPOINTS_SHOWN_ORDER = { 5, 10, 20, 0, NO_WAYPOINTS }

local function WaypointsShownValues()
	local values = { [0] = L["WAYPOINTS_SHOWN_ALL"], [NO_WAYPOINTS] = L["ROUTES_MENU_NONE"] }
	for _, count in ipairs(WAYPOINTS_SHOWN_ORDER) do
		values[count] = values[count] or L["WAYPOINTS_SHOWN_NEXT"]:format(count)
	end
	return values
end

--[[
	One dropdown for two settings, as the Quest Arrow menu's Show on Zone Map is (SetMapShown in
	Routes-Arrow-Menu.lua): None turns showZoneMapMarkers off and keeps the count, and a count turns it back on
]]
local function WaypointsShownRow(order)
	return Kit.LabelRow(order, nil, L["WAYPOINTS_SHOWN"], {
		type = "select",
		desc = L["WAYPOINTS_SHOWN_DESCRIPTION"],
		values = WaypointsShownValues(),
		sorting = WAYPOINTS_SHOWN_ORDER,
		get = function()
			local settings = ns.routes.Settings()
			return settings.showZoneMapMarkers and settings.waypointsShown or NO_WAYPOINTS
		end,
		set = function(_, value)
			if value ~= NO_WAYPOINTS then
				ns.routes.SetSetting("waypointsShown", value)
			end
			ns.routes.SetSetting("showZoneMapMarkers", value ~= NO_WAYPOINTS)
			ns.RefreshSettings()
		end,
	})
end

-- Quest Route's switch is on the main page, so while it's off a silver line here says nothing below is used
local function RouteOn()
	return ns.routes.Settings().showMap
end

local function RouteOffText()
	if not RouteOn() then
		return L["MAPS_ROUTE_OFF"]:format(Kit.Color("TITLE", L["QUEST_ROUTE"]))
	end
end

function ns.BuildMapsOptions()
	local args = {
		descIntro = Kit.Desc(L["TAB_WAYPOINT_MARKERS_DESCRIPTION"], 1),
		needsQuestie = ns.RoutesNeedQuestieLine(2),
		spaceRouteOff = Kit.Spacer(2.5, RouteOn),
		routeOff = Kit.StatusLine(RouteOffText, 3),

		fullSizeMap = ns.OptionsRoutesToggle("fullSizeMap", "FULL_SIZE_MAP", 21),
		spaceFullSizeMap = Kit.Spacer(21.1),
		-- How much of the route the zone map draws before its "…" marker (Routes-Map.lua)
		waypointsShown = WaypointsShownRow(21.2),
		spaceWaypointsShown = Kit.Spacer(21.3),
		hidePlannedMarkers = ns.OptionsRoutesToggle("hidePlannedMarkers", "HIDE_PLANNED_MARKERS", 21.4),

		showWideMapMarkers = ns.OptionsRoutesToggle("showWideMapMarkers", "SHOW_WIDE_MAP_MARKERS", 31),
		spaceWideMapMarkers = Kit.Spacer(31.1),
		showMinimapMarkers = ns.OptionsRoutesToggle("showMinimapMarkers", "SHOW_MINIMAP_MARKERS", 31.2),
	}
	Kit.Section(args, "ZoneMap", 20, L["ZONE_MAP_HEADER"])
	Kit.Section(args, "OtherMaps", 30, L["OTHER_MAPS_HEADER"])
	return { type = "group", name = L["TAB_MAPS"], args = args }
end
