local _, ns = ...

-- Quest text styling: the section heading font, Blizzard's style kept to put back, the QuestInfo pieces

--[[
	Not shrunk under ElvUI, whose title font is already small. Skins set QuestTitleFont after the headings are
	styled and on their font changes, so it follows every change to its font and shadow
]]
local sectionHeadingFont = CreateFont("PrettyWideQuestLogSectionHeadingFont")
local headingShrink = C_AddOns.IsAddOnLoaded("ElvUI") and 0 or ns.LAYOUT.SECTION_HEADING_SHRINK

local function SyncSectionHeadingFont()
	local file, size, flags = QuestTitleFont:GetFont()
	if file and size then
		sectionHeadingFont:CopyFontObject(QuestTitleFont)
		sectionHeadingFont:SetFont(file, size - headingShrink, flags)
	end
end
SyncSectionHeadingFont()
for _, method in ipairs({ "SetFont", "SetShadowColor", "SetShadowOffset" }) do
	hooksecurefunc(QuestTitleFont, method, SyncSectionHeadingFont)
end

local function SetFontObjectKeepingColor(region, fontObject)
	local red, green, blue, alpha = region:GetTextColor()
	region:SetFontObject(fontObject)
	region:SetTextColor(red, green, blue, alpha)
end

-- Each FontString's font and line spacing as Blizzard left it, kept the first time it's restyled
local blizzardStyle = {}

function ns.RememberBlizzardStyle(region)
	if blizzardStyle[region] then
		return
	end
	local file, size, flags = region:GetFont()
	blizzardStyle[region] = {
		fontObject = ns.FontBase(region:GetFontObject()),
		file = file,
		size = size,
		flags = flags,
		spacing = region:GetSpacing(),
	}
end

-- The font file Blizzard gave a remembered FontString, whatever it draws with since
function ns.BlizzardFontFile(region)
	local style = blizzardStyle[region]
	return style and style.file
end

-- One remembered before Blizzard gave it any font keeps the one it has (SetFont takes no empty font)
function ns.RestoreBlizzardStyle(region)
	local style = blizzardStyle[region]
	if not style then
		return
	end
	local red, green, blue, alpha = region:GetTextColor()
	if style.fontObject then
		region:SetFontObject(style.fontObject)
	elseif style.file and style.size then
		region:SetFont(style.file, style.size, style.flags or "")
	end
	region:SetTextColor(red, green, blue, alpha)
	region:SetSpacing(style.spacing)
end

-- Given a font area (Fonts.lua), the font is the area's copy of the heading font or of Blizzard's own
function ns.StyleQuestText(region, sectionHeading, area)
	local font
	if sectionHeading then
		font = area and ns.AreaFont(area, sectionHeadingFont) or sectionHeadingFont
	elseif area then
		local style = blizzardStyle[region]
		font = ns.AreaFont(area, style and style.fontObject or region:GetFontObject())
	end
	if font and region:GetFontObject() ~= font then
		SetFontObjectKeepingColor(region, font)
	end
	region:SetSpacing(ns.LAYOUT.LINE_SPACING)
end

--[[
	Shared by the quest giver window and, on WoW Forever and Mists, Blizzard's own quest details; they follow
	the giver cleanup (ns.ApplyQuestGiverCleanup), back to Blizzard's while it's off
]]
local QUEST_INFO_TEXT = {
	"QuestInfoTitleHeader",
	"QuestInfoObjectivesText",
	"QuestInfoDescriptionText",
	"QuestInfoRewardText",
}
local QUEST_INFO_HEADINGS = { "QuestInfoObjectivesHeader", "QuestInfoDescriptionHeader" }

local function EachQuestInfoPiece(callback)
	for _, name in ipairs(QUEST_INFO_TEXT) do
		if _G[name] then
			callback(_G[name], false)
		end
	end
	for _, name in ipairs(QUEST_INFO_HEADINGS) do
		if _G[name] then
			callback(_G[name], true)
		end
	end
	local rewards = QuestInfoRewardsFrame
	if rewards then
		for _, region in pairs({ rewards.ItemChooseText, rewards.ItemReceiveText }) do -- pairs, so any this client lacks drop out
			callback(region, false)
		end
		if rewards.Header then
			callback(rewards.Header, true)
		end
	end
end

local function StyleQuestInfoPiece(region, sectionHeading)
	ns.RememberBlizzardStyle(region)
	ns.StyleQuestText(region, sectionHeading, "dialogue")
end

function ns.StyleQuestInfo()
	EachQuestInfoPiece(StyleQuestInfoPiece)
end

function ns.RestoreQuestInfoStyle()
	EachQuestInfoPiece(ns.RestoreBlizzardStyle)
end

-- A scroll frame scrolls only as far as its last piece, so this keeps the page's margin under region at the bottom
function ns.CreateRoomBelow(parent, region)
	local room = parent:CreateTexture(nil, "BACKGROUND")
	room:SetColorTexture(0, 0, 0, 0)
	room:SetSize(1, ns.LAYOUT.PAGE_TOP)
	room:SetPoint("TOPRIGHT", region, "BOTTOMRIGHT")
	room:SetShown(region:IsShown())
	hooksecurefunc(region, "Show", function()
		room:Show()
	end)
	hooksecurefunc(region, "Hide", function()
		room:Hide()
	end)
	return room
end
