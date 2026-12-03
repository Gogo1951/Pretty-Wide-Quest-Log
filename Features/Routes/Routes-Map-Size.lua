local _, ns = ...

-- Routes: the world map opened full size while the Routes map shows (routes.KeepFullSize)

local routes = ns.routes

--[[
	Through the miniWorldMap CVar, never the map's Maximize, which would run Blizzard's panel layout as add-on
	code; never written in combat. Leatrix Maps and Mapster never read it and lay out the full-size map too
]]
local function KeepFullSize()
	local settings = routes.Settings()
	if not (settings.fullSizeMap and settings.showMap) or InCombatLockdown() then
		return
	end
	if GetCVarBool("miniWorldMap") then
		ns.TrackerTaintStep("SetCVar", SetCVar, "miniWorldMap", "0")
	end
end
routes.KeepFullSize = KeepFullSize
