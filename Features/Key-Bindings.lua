local _, ns = ...
local L = ns.L

--------------------------------------------------------------------------------
-- Opening Key Bindings
--------------------------------------------------------------------------------

--[[
	The clients disagree on where Key Bindings is, so each way is tried at click time (a Settings category can
	register after login); with none, a line says where to look
]]
local function FindKeyBindingsCategoryID()
	if Settings and Settings.KEYBINDINGS_CATEGORY_ID then
		return Settings.KEYBINDINGS_CATEGORY_ID
	end
	if not (SettingsPanel and SettingsPanel.GetCategoryList) then
		return nil
	end
	local list = SettingsPanel:GetCategoryList()
	local categories = list and list.GetAllCategories and list:GetAllCategories()
	for _, category in ipairs(categories or {}) do
		local name = category.GetName and category:GetName()
		if name and (name == KEY_BINDINGS or name == SETTINGS_KEYBINDINGS_LABEL) and category.GetID then
			return category:GetID()
		end
	end
end

-- The fallback line names the menus by the client's own labels, so it matches what the player sees
local KEY_BINDINGS_LABEL = SETTINGS_KEYBINDINGS_LABEL ~= nil and SETTINGS_KEYBINDINGS_LABEL or KEY_BINDINGS

function ns:OpenKeyBindings()
	if InCombatLockdown() then
		ns:PrintMessage(L["CHAT_KEY_BINDINGS_IN_COMBAT"])
		return
	end
	local categoryID = FindKeyBindingsCategoryID()
	if categoryID and Settings and Settings.OpenToCategory then
		Settings.OpenToCategory(categoryID)
		return
	end
	if not KeyBindingFrame and type(KeyBindingFrame_LoadUI) == "function" then
		KeyBindingFrame_LoadUI()
	end
	if type(KeyBindingFrame) == "table" then
		ShowUIPanel(KeyBindingFrame)
		return
	end
	ns:PrintMessage(L["KEY_BINDINGS_LOCATION"]:format(GAMEMENU_OPTIONS, KEY_BINDINGS_LABEL))
end

-- Core's EVENTS (owner "keyBindings"): the General panel's keys repaint after a change in the game's own list
ns.keyBindings = {}

function ns.keyBindings:OnUpdateBindings()
	ns.RefreshSettings()
end
