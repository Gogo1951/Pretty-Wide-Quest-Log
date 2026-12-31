local L = LibStub("AceLocale-3.0"):NewLocale("Pretty-Wide-Quest-Log", "zhCN")
if not L then
	return
end

--------------------------------------------------------------------------------
-- Add-on
--------------------------------------------------------------------------------

L["ADDON_TITLE"] = "Pretty Wide Quest Log"
L["ADDON_SHORT_NAME"] = "PWQL"
-- TRANSLATORS: joins the items of a list, such as quest links or party members' names
L["LIST_SEPARATOR"] = "、"
L["CHAT_LOADED"] =
	"版本 %s。设置（包括关闭此消息的选项）位于 选项 > 插件 > Pretty Wide Quest Log。喜欢这个插件吗？推荐给朋友，在 CurseForge 上收藏，或在 GitHub 上点 Star 吧。(="
L["CHAT_OPTIONS_IN_COMBAT"] = "出于安全考虑，战斗中无法打开设置界面。"
L["CHAT_KEY_BINDINGS_IN_COMBAT"] = "出于安全考虑，战斗中无法打开游戏的按键设置。"
-- TRANSLATORS: the first %s is the game menu's Options label, the second its Key Bindings label, both from the client
L["KEY_BINDINGS_LOCATION"] =
	"打开游戏菜单，点击 %s，再点击 %s，然后找到 Pretty Wide Quest Log 一栏。"
L["CHAT_QUESTIE_MISSING_FEATURES"] =
	"没有 Questie 时，没有任务路线和任务箭头，任务地图显示的内容会变少，任务链和交付总计也会隐藏。请在插件列表中启用 Questie 以显示它们。"
L["CHAT_PREDECESSOR_LOADED"] =
	"Wide Quest Log Plus 也已启用，两者会争夺任务日志。请在插件列表中禁用 Wide Quest Log Plus，然后重新加载界面。"

--------------------------------------------------------------------------------
-- Options: General Panel
--------------------------------------------------------------------------------

L["OPTIONS_RESET"] = "重置"
L["OPTIONS_DESCRIPTION"] =
	"宽版任务日志与升级任务助手：一条串起你所选任务的任务路线、一个指向路径点的箭头，还有任务等级、标签、奖励、任务链、任务地图，以及与队伍共享任务。兼容 Questie、Spoken、VoiceOver 和 ElvUI。"
L["ENABLE_WELCOME_MESSAGE"] = "启用欢迎消息"
L["ENABLE_WELCOME_MESSAGE_DESCRIPTION"] = "登录时显示 Pretty Wide Quest Log 的欢迎消息。"
L["OPTIONS_FEATURES_HEADER"] = "功能"
L["WIDE_QUEST_LOG"] = "宽版任务日志"
L["FEATURE_WIDE_QUEST_LOG_DESCRIPTION"] =
	"将暴雪任务日志换成宽版任务日志，地图就在旁边。重新加载界面后生效。"
L["SHOW_EXPAND_ALL"] = "显示全部展开和折叠按钮"
L["SHOW_EXPAND_ALL_DESCRIPTION"] =
	"在任务日志的搜索框旁添加一个按钮，一次展开或折叠所有区域。"
-- TRANSLATORS: the button SHOW_EXPAND_ALL adds to the quest log; opens every zone in the quest list, or closes them all
L["QUEST_LOG_EXPAND_ALL"] = "全部展开"
L["QUEST_LOG_COLLAPSE_ALL"] = "全部折叠"
-- TRANSLATORS: a switch on the main page
L["QUEST_ROUTE"] = "任务路线"
L["QUEST_ARROW"] = "任务箭头"
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["AUTOMATION"] = "自动化"
L["FEATURE_AUTOMATION_DESCRIPTION"] =
	'按"自动化"页面的设置，替你接受任务、交付任务并选择奖励。关闭后，每次点击都由你自己来。'
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["GROUP_QUESTING"] = "组队做任务"
L["FEATURE_GROUP_QUESTING_DESCRIPTION"] =
	'共享、通报和一起做任务，按"组队做任务"页面的设置进行。'
-- TRANSLATORS: the page's name in the list of pages; TAB_QUESTS_TITLE is the title at its top
L["TAB_QUESTS"] = "任务"
L["TAB_QUESTS_TITLE"] = "可接任务"
L["QUEST_LEVELS_HEADER"] = "任务等级"
-- TRANSLATORS: the first %d is your level, then the lowest and the highest quest level that show
L["QUEST_LEVELS_RANGE"] = "你 %d 级时，就是 %d 级到 %d 级的任务。"
L["YOUR_ROUTE_HEADER"] = "你的路线"
L["TAB_MAPS"] = "地图"
L["ZONE_MAP_HEADER"] = "区域地图"
L["OTHER_MAPS_HEADER"] = "其他地图"
L["TAB_AUTOMATION_DESCRIPTION"] = "插件替你点击的操作。"
L["ENABLE_AUTOMATION"] = "启用自动化"
L["ENABLE_AUTOMATION_DESCRIPTION"] = "关闭后，每次点击都由你自己来。下方的选择会保留。"
L["AUTOMATION_HOLD_SHIFT"] = "与任务NPC交谈时按住Shift即可自己操作。"
L["TAB_GROUP_QUESTING_DESCRIPTION"] = "和朋友一起做任务。"
L["ENABLE_GROUP_QUESTING"] = "启用组队做任务"
L["ENABLE_GROUP_QUESTING_DESCRIPTION"] = "开启或关闭此页面上的所有功能。"
L["QUEST_TOOLTIPS"] = "任务鼠标提示"
L["FEATURE_QUEST_TOOLTIPS_DESCRIPTION"] =
	"将Questie添加到怪物、物体、物品和地图图标鼠标提示中的任务行，按任务箭头列出路径点的方式排列，并在每个目标下显示队友的进度。关闭后显示Questie自己的任务行。"
-- TRANSLATORS: Maps is the page named TAB_MAPS
L["FEATURE_QUEST_ROUTE_DESCRIPTION"] =
	'每个目标一个标记，按完成顺序连成一条路线。显示在哪里可在"地图"页面设置。'
L["FEATURE_QUEST_ARROW_DESCRIPTION"] =
	"在屏幕上显示一个箭头，即任务箭头，指向路线上的下一个路径点，并列出要在那里完成的任务和目标。默认在团队和副本中隐藏。开启时会隐藏暴雪的任务追踪器。"
L["RELOAD_PROMPT"] = "Pretty Wide Quest Log 需要重新加载界面才能切换任务日志。现在重新加载吗？"
L["OPTIONS_KEY_BINDINGS_HEADER"] = "按键设置"
L["OPTIONS_KEY_SET"] = "设置按键"
L["OPTIONS_KEY_SET_DESCRIPTION"] = "打开游戏的按键设置，Pretty Wide Quest Log 在其中有自己的一栏。"

--------------------------------------------------------------------------------
-- Options: Automation Panel
--------------------------------------------------------------------------------

L["PICK_BEST_REWARD"] = "选择最佳奖励"
L["PICK_BEST_REWARD_DESCRIPTION"] =
	"如果你使用 Pawn，就选它认为是提升的奖励，否则选售价最高的那个。点击其他奖励即可改选。"
L["AUTO_ACCEPT"] = "接受任务"
-- TRANSLATORS: Quests is the page named TAB_QUESTS
L["AUTO_ACCEPT_DESCRIPTION"] = '接受你在"任务"页面选择的等级和类型的任务。其余的等你处理。'
L["AUTO_TURN_IN"] = "交付任务"
L["AUTO_TURN_IN_DESCRIPTION"] =
	"交付你已完成的任务。有奖励可选，或需要花费金币或制作材料的任务会等你处理。"

--------------------------------------------------------------------------------
-- Options: Group Questing Panel
--------------------------------------------------------------------------------

L["SHARE_ON_PICK_UP"] = "共享接受的任务"
L["SHARE_ON_PICK_UP_DESCRIPTION"] = "在队伍中时，把你接受的任务共享给还没有该任务的队友。"
-- TRANSLATORS: the first %s is the quest's name, the second the party members' names, joined by LIST_SEPARATOR
L["SHARE_ON_PICK_UP_PRINT"] = "已将%s共享给%s。"
L["ZONE_SHARE_OFFERS"] = "告诉我新队友需要什么"
L["ZONE_SHARE_OFFERS_DESCRIPTION"] =
	"有人加入时，告诉你在这里的任务中有多少个是对方用得上的。"
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "立即播放这个声音，无论声音是否开启。"
L["SAMPLE_EXAMPLE"] = "示例"
L["SAMPLE_QUEST_LOADING"] = "正在加载任务ID：%d"
L["DUNGEON_ANNOUNCE"] = "通报地下城任务"
L["DUNGEON_ANNOUNCE_DESCRIPTION"] = "进入地下城时，告诉队友你在其中有哪些任务。"
L["DUNGEON_SHARE"] = "共享地下城任务"
L["DUNGEON_SHARE_DESCRIPTION"] = "进入地下城时，把该地下城的任务共享给队伍。"
-- TRANSLATORS: the heading line above the quest lines; %s is the dungeon
L["DUNGEON_MISSED_QUESTS"] = "%s错过的任务"
-- TRANSLATORS: one line per quest: the quest's link, who gives it, then the zone they stand in
L["DUNGEON_MISSED_QUEST"] = "%s，由%s发布，位于%s。"
-- TRANSLATORS: as DUNGEON_MISSED_QUEST, when the zone isn't known
L["DUNGEON_MISSED_QUEST_NO_ZONE"] = "%s，由%s发布。"
-- TRANSLATORS: %s is the quest's line, DUNGEON_MISSED_QUEST or just the quest's link; used when the quest can be shared
L["DUNGEON_MISSED_SHARABLE"] = "%s（可共享）"
-- TRANSLATORS: a switch on the Group Questing page, and in the Quest Arrow menu's Plan sub-menu
L["PARTY_QUESTS"] = "队友的任务"
L["PARTY_QUESTS_DESCRIPTION"] = "把队友有而你没有的任务加入你的路线。"
L["GROUP_UP"] = "与队伍会合"
L["GROUP_UP_DESCRIPTION"] =
	"当同区域的队友不在你的小地图范围内时，任务箭头会引导你们会合。"

--------------------------------------------------------------------------------
-- Options: Maps Panel
--------------------------------------------------------------------------------

L["TAB_WAYPOINT_MARKERS_DESCRIPTION"] =
	"区域地图上每个任务目标和交付地点各一个标记，代替成堆的任务图标。"
L["ROUTES_NEED_QUESTIE"] = "Questie 已关闭，因此没有可显示的路线。请在插件列表中启用 Questie。"
-- TRANSLATORS: %s is QUEST_ROUTE
L["MAPS_ROUTE_OFF"] = "%s已关闭，因此这些设置不会生效。开关在 Pretty Wide Quest Log 页面上。"
L["SHOW_MINIMAP_MARKERS"] = "在小地图上显示路径点标记"
L["SHOW_MINIMAP_MARKERS_DESCRIPTION"] =
	"在小地图上为路线的每个路径点放置一个小标记，位于 Questie 图标旁边。将鼠标悬停在标记上可查看其任务。"
L["FULL_SIZE_MAP"] = "以最大尺寸打开区域地图"
L["FULL_SIZE_MAP_DESCRIPTION"] = "以最大化状态打开区域地图，让路线有足够空间。"
L["HIDE_PLANNED_MARKERS"] = "隐藏暂时无法完成的路径点"
L["HIDE_PLANNED_MARKERS_DESCRIPTION"] =
	"隐藏暂时还不能接取的任务的标记，以及这些任务的目标和交付地点的标记。"
-- TRANSLATORS: a setting on the Maps page, and the Quest Arrow menu's row whose sub-menu picks the same thing
L["WAYPOINTS_SHOWN"] = "在区域地图上显示"
L["WAYPOINTS_SHOWN_DESCRIPTION"] = "区域地图绘制多少路线。"
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu; %d is how many waypoints, 5, 10 or 20
L["WAYPOINTS_SHOWN_NEXT"] = "接下来 %d 个目标"
L["WAYPOINTS_SHOWN_ALL"] = "完整路线"
L["SHOW_WIDE_MAP_MARKERS"] = "在大陆和世界地图上显示路径点标记"
L["SHOW_WIDE_MAP_MARKERS_DESCRIPTION"] =
	"在大陆和世界地图上为每个目标和交付地点放置一个标记，取代 Questie 的图标。关闭后会在那里改为显示 Questie 的图标。"

--------------------------------------------------------------------------------
-- Options: Quests Panel
--------------------------------------------------------------------------------

-- TRANSLATORS: the %s are QUEST_ROUTE and QUEST_ARROW
L["QUESTS_ROUTE_OFF"] =
	"%s和%s已关闭，因此这些设置不会生效。开关在 Pretty Wide Quest Log 页面上。"
-- TRANSLATORS: as QUESTS_ROUTE_OFF, while Accept Quests (AUTO_ACCEPT) is on
L["QUESTS_ROUTE_OFF_ACCEPT"] =
	'%s和%s已关闭，因此只有"接受任务"会使用这里的等级和类型。开关在 Pretty Wide Quest Log 页面上。'
-- TRANSLATORS: a popup with an Okay button each time Plan Ahead (PLAN_AHEAD_ZONE) is chosen
L["PREDICTIVE_ROUTES_POPUP"] =
	"提示！提前规划会预先安排整个区域，所以你的地图看起来可能有点乱。但乱中有序！跟着任务箭头走，少跑路，多拿经验。(="
-- TRANSLATORS: a switch on the Quests page, and in the Quest Arrow menu's Plan sub-menu
L["SHOW_FLIGHT_PATHS"] = "未发现的飞行点"
L["SHOW_FLIGHT_PATHS_DESCRIPTION"] = "把你还没交谈过的飞行管理员加入路线。"
L["LOCAL_ESCORT_QUESTS"] = "护送任务"
L["LOCAL_ESCORT_QUESTS_DESCRIPTION"] = "一路保护 NPC，耗时且常需队伍。"
L["LOCAL_OTHER_ZONE_QUESTS"] = "目标在其他区域"
L["LOCAL_OTHER_ZONE_QUESTS_DESCRIPTION"] = "有目标或交付地点在当前区域之外的任务。"
L["LOCAL_QUEST_LEVEL"] = "最低任务等级"
L["LOCAL_QUEST_LEVEL_DESCRIPTION"] =
	'比你低这么多级以上的任务不计入。"无限制"也包括灰色任务，以 Questie 显示的为准。'
L["LOCAL_HIGHEST_QUEST_LEVEL"] = "最高任务等级"
L["LOCAL_HIGHEST_QUEST_LEVEL_DESCRIPTION"] =
	"比你高出这么多级以上的任务会在地图上显示为灰色，并标出它们加入路线的等级，这样路线不会把你带去仍然太难的任务。"
-- TRANSLATORS: %d is a number of levels, 3, 6 or 9, above or below the player's own
L["LOCAL_LEVELS_ABOVE"] = "比你高 %d 级"
-- TRANSLATORS: Highest Quest Level's choice that leaves off every quest above the player's own level
L["LOCAL_LEVELS_YOUR_LEVEL"] = "你的等级"
L["LOCAL_LEVELS_BELOW"] = "比你低 %d 级"
-- TRANSLATORS: Lowest Quest Level's choice that leaves no quest off for being too low, gray ones included
L["LOCAL_LEVELS_NO_LIMIT"] = "无限制"
L["WHAT_TO_ROUTE_DESCRIPTION"] =
	"任务日志里的任务总在路线上；这些设置选择路线引导你去接什么。"
L["PLAN_AHEAD_HEADER"] = "提前规划"
L["PLAN_AHEAD_DESCRIPTION"] = "路线向前寻找可接任务的范围。"
-- TRANSLATORS: Plan Ahead's three choices, also the choices under ROUTES_MENU_ROUTE_HEADER on the Quest Arrow's menu
L["PLAN_AHEAD_YOURS"] = "仅我的任务"
L["PLAN_AHEAD_NEARBY"] = "加上附近可接任务"
-- TRANSLATORS: the choice that plans the whole zone ahead
L["PLAN_AHEAD_ZONE"] = "区域内所有任务"
L["QUEST_TYPES_HEADER"] = "任务类型"
-- TRANSLATORS: added to the end of each Quest Types switch's tooltip, but Objectives in Another Zone's
L["QUEST_TYPES_UNCHECKED"] = "未勾选时，它们也会从地图上消失。"
-- TRANSLATORS: added to the end of that one switch's tooltip
L["OTHER_ZONE_UNCHECKED"] = "未勾选时，它们仍会以灰色显示在地图上，并注明原因。"
-- TRANSLATORS: Era and Forever call quests with tag 1 Elite; TBC and later call them Group (PICK_UP_GROUP)
L["PICK_UP_ELITE"] = "精英任务"
-- TRANSLATORS: the tooltip of PICK_UP_ELITE and PICK_UP_GROUP; One is a quest
L["PICK_UP_ELITE_DESCRIPTION"] = "与你同级的单人可做。高 4 级的可能需要一两个朋友。"
L["PICK_UP_GROUP"] = "组队任务"
L["PICK_UP_PVP"] = "PvP 任务"
L["PICK_UP_PVP_DESCRIPTION"] = "与其他玩家战斗，或前往战场。"
L["PICK_UP_DUNGEON"] = "地下城任务"
-- TRANSLATORS: PICK_UP_DUNGEON on games with heroic dungeons (TBC and later)
L["PICK_UP_DUNGEON_HEROIC"] = "地下城和英雄任务"
L["PICK_UP_RAID"] = "团队副本任务"
L["PICK_UP_INSTANCE_DESCRIPTION"] = "显示去哪里接取。目标在副本里面。"

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "帮助 Pretty Wide Quest Log 升级"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"这个插件由热爱这款游戏、希望让每个人都玩得尽可能开心的玩家打造。我们永远不会请求捐赠。真正的满足感来自知道我们的工作让你的游戏体验更好一点。如果确实如此，我们很想听你说说！"
L["OPTIONS_LEVEL_UP_WAYS"] = "以下是你可以帮助我们触及更多玩家的几种方式。"
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• 分享反馈：发现了错误或有新点子？请在 Discord 上告诉我们。你的反馈能帮助我们改进插件，也随时欢迎提交拉取请求。"
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• 告诉朋友：认识可能会喜欢这个插件的人吗？告诉他们吧。口碑能帮助更多玩家发现优秀的插件。"
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• 在 CurseForge 上收藏：打开下方的 CurseForge 链接，登录后点击下载按钮下方的星标。收藏能帮助更多玩家发现这个插件。"
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• 在 GitHub 上点 Star：打开下方的 GitHub 链接，登录后点击右上角的 Star。星标能帮助项目获得更多免费开发者工具的资格。"
L["OPTIONS_LEVEL_UP_THANKS"] = "感谢你选择 Pretty Wide Quest Log！"
L["OPTIONS_FEEDBACK"] = "反馈与支持"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "反馈与支持链接"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "要复制链接，请点击链接框，然后按 Ctrl+A 和 Ctrl+C。"
L["OPTIONS_VERSION"] = "版本 %s"

--------------------------------------------------------------------------------
-- Quest Log Window
--------------------------------------------------------------------------------

-- TRANSLATORS: each QUEST_SUFFIX_* is one letter shown after a quest's level, as in [40D]
L["QUEST_SUFFIX_DUNGEON"] = "副"
L["QUEST_SUFFIX_RAID"] = "团"
L["QUEST_SUFFIX_PVP"] = "战"
L["QUEST_SUFFIX_GROUP"] = "组"
L["QUEST_SUFFIX_ELITE"] = "精"
L["QUEST_ID"] = "任务ID %d"
-- TRANSLATORS: a quest reward choice's tooltip line, under the item; it has the coin that marks the choice worth the most at a vendor
L["REWARD_SELLS_MOST"] = "这些奖励中售价最高。"
L["REWARD_HONOR"] = "荣誉："
-- TRANSLATORS: over the items a later quest in a chain may reward; it isn't known whether they're all given or one is chosen
L["REWARD_POSSIBLE"] = "可能的奖励："
-- TRANSLATORS: the first %d is this quest's step in its chain and the second is how many steps the chain has
L["QUEST_CHAIN_PROGRESS"] = "任务链（%d/%d）"
-- TRANSLATORS: a quest in the chain's dropdown: %s is its name, the first %d its step and the second how many steps the chain has
L["QUEST_CHAIN_PART"] = "%s（%d/%d）"
-- TRANSLATORS: in the menu of a quest in the chain: a quest already handed in
L["QUEST_CHAIN_TURNED_IN"] = "已交付"
-- TRANSLATORS: %s is the time left as the game writes it, such as "3 Hr 12 Min"
L["DAILY_RESET"] = "日常任务将在 %s 后重置。"
-- TRANSLATORS: a row in the menu that opens on hovering a Quest ID; shows the quest's Wowhead address to copy
L["WOWHEAD_LINK_ACTION"] = "获取 Wowhead 链接"
L["WOWHEAD_LINK_COPY"] = "按 Ctrl+C（Mac 上为 Cmd+C）复制 Wowhead 链接。"
-- TRANSLATORS: in the quest list's place while the search box over it matches no quest
L["QUEST_LOG_SEARCH_NONE"] = "没有匹配的任务。"
L["HIDE_MAP"] = "隐藏地图"
-- TRANSLATORS: a menu row on a quest giver on the quest log's map, and on a world map marker, with one quest to pick up; hides the quest from the maps and the route
L["HIDE_QUEST"] = "隐藏任务"
-- TRANSLATORS: as HIDE_QUEST, a row for each quest when there are several to pick up; %s is a quest's name
L["HIDE_QUEST_NAMED"] = "隐藏%s"
-- TRANSLATORS: a row in the quest log map's zone menu and the world map button's menu; brings back the zone's quests hidden with HIDE_QUEST
L["RESTORE_HIDDEN_QUESTS"] = "恢复隐藏的任务"
L["ZONE_INFO_QUESTS"] = "可接任务"
-- TRANSLATORS: Zone Info's Quests to Pick Up heading; %s is the zone the box shows, from the client
L["ZONE_INFO_QUESTS_OUTSIDE"] = "%s以外的可接任务"
L["ZONE_INFO_ITEMS"] = "需要带的东西"
-- TRANSLATORS: Zone Info's Things to Bring heading; %s is the zone the box shows, from the client
L["ZONE_INFO_ITEMS_TO"] = "带到%s的东西"
L["ZONE_INFO_BACK"] = "返回任务"
-- TRANSLATORS: the header of the menu that opens from the zone's name over the quest log's map
L["ZONE_INFO_MENU_TITLE"] = "地图"
L["ZONE_INFO_ASK"] = "请求共享"
L["ZONE_INFO_ASK_DESCRIPTION"] =
	"把这里可共享的任务写进你的聊天框；若你在 4 号频道（寻求组队），就写在该频道。按回车前不会发送任何内容。"
-- TRANSLATORS: %s is quest links, or names in brackets, joined by LIST_SEPARATOR; it's written into the chat box, never sent
L["ZONE_INFO_ASK_MESSAGE"] = "有人能共享%s吗？"
-- TRANSLATORS: %s is a quest giver's name
L["ZONE_INFO_GIVER"] = "由%s发布"
-- TRANSLATORS: where a quest giver stands: map coordinates ("55,52"), then the zone
L["ZONE_INFO_GIVER_PLACE"] = "%s，%s"
L["ZONE_INFO_SHAREABLE"] = "可共享"
L["ZONE_INFO_NOT_SHAREABLE"] = "不可共享"
-- TRANSLATORS: a heading in an item's menu on Things to Bring; the quests that need the item are listed under it
L["ZONE_INFO_NEEDED_FOR"] = "需要它的任务"
L["ZONE_INFO_LINK_ITEM"] = "在聊天中链接"
L["ZONE_INFO_IN_BAGS"] = "背包中"
L["ZONE_INFO_IN_BANK"] = "银行中"
L["ZONE_INFO_MENU_QUEST"] = "此任务"
L["ZONE_INFO_MENU_HERE"] = "你所在的位置"
L["ZONE_INFO_MENU_LOG"] = "你的任务"
L["ZONE_INFO_MENU_AVAILABLE"] = "适合你的任务最多"
L["ZONE_INFO_NO_QUESTS"] = "其他区域没有可接取的任务。"
L["ZONE_INFO_NO_ITEMS"] = "没有需要购买或带上的东西。"
L["ZONE_INFO_WORKING"] = "正在读取任务..."
-- TRANSLATORS: %d is the item's ID, shown until the client has loaded the item's name
L["ZONE_INFO_ITEM_LOADING"] = "正在加载物品ID：%d"
L["ZONE_INFO_NEEDS_QUESTIE"] = "启用 Questie 以查看这里的内容。"
-- TRANSLATORS: %s is an amount of experience with its thousands separators, such as "12,345"
L["TURN_IN_XP"] = "%s 经验"
-- TRANSLATORS: the Turn-In line's XP with its share of the player's current level; %s is the XP as in TURN_IN_XP, %d the whole percent, and %% a literal percent sign
L["TURN_IN_XP_LEVEL_SHARE"] = "%s 经验（一级的 %d%%）"
L["TURN_IN_SEPARATOR"] = " / "
-- TRANSLATORS: %s is TURN_IN_XP and the money, joined by TURN_IN_SEPARATOR, such as "12,345 XP / 5g 12s"
L["TURN_IN_SUMMARY"] = "交付：%s"
L["TURN_IN_TOOLTIP"] = "可以交付"
-- TRANSLATORS: a row in the menu that opens on hovering the quest log's resize grip, beside ROUTES_CLICK_DRAG
L["RESIZE_ACTION"] = "调整任务日志大小"
-- TRANSLATORS: on a zone name in the quest log; the first %d is how many of the zone's quests are ready to turn in, the second all its quests
L["ZONE_READY_COUNT"] = "%d / %d"

--------------------------------------------------------------------------------
-- Zone Sharing
--------------------------------------------------------------------------------

L["SHARE_QUESTS"] = "共享任务"
L["SHARE_ZONE_QUESTS_TOOLTIP"] =
	"把本区域中游戏允许共享、且有队友还没有的任务提供给队伍，每 %d 秒一个。"
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_ONE"] = "正在共享 %s 的 1 个任务。"
-- TRANSLATORS: %d is how many quests, %s is the zone, and the last %d is the seconds between shares
L["CHAT_SHARING_ZONE"] = "正在共享 %d 个任务，来自 %s，每 %d 秒一个。"
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_NONE"] = "%s 中没有可以共享的任务。"
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_PARTY_HAS"] = "你的队伍已经拥有你在 %s 的所有任务。"
-- TRANSLATORS: %s is the zone; printed when new party members are missing 1 of your quests there
L["CHAT_ZONE_SHARE_NOTICE_ONE"] = "你有 1 个可共享的 %s 任务，你的队伍可能需要。"
-- TRANSLATORS: %d is how many quests, %s is the zone; printed when new party members are missing them
L["CHAT_ZONE_SHARE_NOTICE"] = "你有 %d 个可共享的 %s 任务，你的队伍可能需要。"

--------------------------------------------------------------------------------
-- Waypoint Markers, Quest Route and the Quest Arrow
--------------------------------------------------------------------------------

L["ROUTES_ARRIVED"] = "已到达"
-- TRANSLATORS: where the Quest Arrow would be while its waypoint is on another continent
L["ROUTES_OTHER_MAP"] = "路径点在另一块大陆上"
L["ROUTES_OBJECTIVE_AREA"] = "当前目标范围"
L["ROUTES_DUNGEON_OBJECTIVES"] = "地下城目标"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when an objective there can be done nowhere else on the route
L["ROUTES_AREA_FINISH"] = "完成这里再继续"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when the route passes more of these mobs or objects later
L["ROUTES_AREA_MORE"] = "路线后面还有这些"
-- TRANSLATORS: heads the one line under the Quest Arrow's list naming where the route goes after this area
L["ROUTES_NEXT_OBJECTIVE"] = "下一个目标"
-- TRANSLATORS: heads the dimmed objectives the player is passing through, planned for later on the route
L["ROUTES_WHILE_HERE"] = "顺路可做"
-- TRANSLATORS: heads the quests on a ticking clock under the Quest Arrow, a quest timer or an item that runs out
L["ROUTES_TIMED_QUESTS"] = "限时任务"
-- TRANSLATORS: printed to chat after "PWQL //" when a timed quest has 5 minutes left; %s is the quest's link
L["TIMER_WARNING_FIVE"] = "%s剩余5分钟。"
-- TRANSLATORS: as TIMER_WARNING_FIVE, at 1 minute left
L["TIMER_WARNING_ONE"] = "%s剩余1分钟。"
-- TRANSLATORS: %d is a distance in yards
L["ROUTES_YARDS"] = "%d码"
-- TRANSLATORS: ROUTES_YARDS for a distance of exactly 1
L["ROUTES_YARD"] = "%d码"
-- TRANSLATORS: %d is how many more quests the Quest Arrow has at this waypoint than it lists
L["ROUTES_MORE_TASKS"] = "此处还有 +%d 个"
L["ROUTES_TURN_IN"] = "交付任务"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_TURN_IN_QUEST"] = "交付 %s"
-- TRANSLATORS: as ROUTES_TURN_IN_QUEST, for a turn-in planned ahead on the route, one that can't be handed in yet
L["ROUTES_FUTURE_TURN_IN_QUEST"] = "完成后交付 %s"
L["ROUTES_PICK_UP"] = "接受任务"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_PICK_UP_QUEST"] = "接受 %s"
L["ROUTES_FLIGHT_PATH"] = "获取飞行点"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_FLIGHT_PATH_FROM"] = "从%s处获取飞行点"
-- TRANSLATORS: first %s is the flight master's name, such as "Omusa Thunderhorn"; second is where the flight lands, as the flight map names it, such as "Camp Taurajo"
L["ROUTES_FLY_FROM"] = "与%s交谈，飞往%s"
-- TRANSLATORS: %s is where a city's gate leads, the zone around it, the city itself or a zone past it, such as "Durotar", "Orgrimmar" or "The Barrens"
L["ROUTES_EXIT_TO"] = "前往%s"
-- TRANSLATORS: the waypoint at the way into a cave, mine, crypt or tunnel, and the one coming out of it again
L["ROUTES_CAVE_IN"] = "前往洞穴入口"
L["ROUTES_CAVE_OUT"] = "离开洞穴"
-- TRANSLATORS: either of those waypoints, named in a menu and in "Ignoring %s until you reset the zone."
L["ROUTES_MENU_CAVE"] = "洞穴入口"
-- TRANSLATORS: under a quest to pick up on the world map, why the route doesn't go there
L["ROUTES_OFF_ROUTE_ELSEWHERE"] = "通往其他区域，不在路线上"
L["ROUTES_OFF_ROUTE_LOG_FULL"] = "任务日志已满，不在路线上"
L["ROUTES_OFF_ROUTE_FAR"] = "距离太远，不在路线上"
-- TRANSLATORS: %d is the player level at which the quest goes on the route
L["ROUTES_OFF_ROUTE_LEVEL"] = "%d 级时加入路线"
L["ROUTES_OFF_ROUTE_XP"] = "路程经验太少，不在路线上"
-- TRANSLATORS: under a quest to pick up on the map of a zone you are not in; a right-click puts it on the route for when you get there
L["ROUTES_OFF_ROUTE_ZONE"] = "其他区域，尚未加入路线"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"; over a quest's objectives planned before it's picked up
L["ROUTES_AFTER_PICK_UP"] = "接受 %s 后"
-- TRANSLATORS: %s is the quest's title with its level; under a quest to pick up once another is turned in
L["ROUTES_AFTER_TURN_IN"] = "交付 %s 后"
-- TRANSLATORS: as ROUTES_AFTER_PICK_UP, for a party member's quest planned ahead, one you don't have
L["ROUTES_AFTER_PARTY_PICK_UP"] = "队友接受 %s 后"
-- TRANSLATORS: as ROUTES_AFTER_TURN_IN, for a party member's quest
L["ROUTES_AFTER_PARTY_TURN_IN"] = "队友交付 %s 后"
L["ROUTES_CORPSE"] = "跑回你的尸体处"
-- TRANSLATORS: heads the list of NPCs, mobs and objects found at a route waypoint
L["ROUTES_LOOK_FOR"] = "寻找"
-- TRANSLATORS: the title of a map marker's menu when every quest at the waypoint is a pick-up, or every one a turn-in; Future is one that can't be done yet
L["ROUTES_GROUP_PICK_UP"] = "接取任务"
L["ROUTES_GROUP_FUTURE_PICK_UP"] = "稍后接取任务"
L["ROUTES_GROUP_TURN_IN"] = "交付任务"
L["ROUTES_GROUP_FUTURE_TURN_IN"] = "稍后交付任务"
-- TRANSLATORS: %s is who to find at the waypoint, such as "Captain Grayson"
L["ROUTES_LOOK_FOR_NAMED"] = "寻找%s"
-- TRANSLATORS: the title of the "…" marker's menu where the zone map stops drawing the route; in ROUTES_MORE_WAYPOINTS, %d is how many waypoints it hides
L["ROUTES_MORE_WAYPOINT"] = "还有 1 个路径点"
L["ROUTES_MORE_WAYPOINTS"] = "还有 %d 个路径点"
-- TRANSLATORS: Show on Zone Map is WAYPOINTS_SHOWN, and Maps is the page named TAB_MAPS
L["ROUTES_MORE_WAYPOINTS_DESCRIPTION"] =
	'悬停时显示的其余路线。在设置界面的地图中，用"在区域地图上显示"设置地图绘制多少个。'
L["ROUTES_CLICK_DRAG"] = "拖动"
L["ROUTES_CLICK_RIGHT"] = "右键点击"
L["ROUTES_CLICK_LEFT"] = "左键点击"
L["ROUTES_CLICK_MIDDLE"] = "中键点击"
-- TRANSLATORS: two ways to use a quest item: the first %s is ROUTES_CLICK_LEFT, the second the key the player bound, such as "F"
L["ROUTES_CLICK_OR_KEY"] = "%s或%s"
-- TRANSLATORS: beside ROUTES_CLICK_LEFT, or ROUTES_CLICK_OR_KEY with a key bound, on a Quest Arrow item button's tooltip
L["ROUTES_CLICK_USE_ITEM"] = "使用物品"
-- TRANSLATORS: the key binding's name in the game's Key Bindings list, under the add-on's name
L["BINDING_USE_QUEST_ITEM"] = "使用任务物品"
L["ROUTES_DRAG_MOVE"] = "移动任务箭头"
L["ROUTES_RIGHT_CLICK_IGNORE_WAYPOINT"] = "忽略此路径点"
-- TRANSLATORS: right-clicking a map marker for one objective, which leaves it off the route or puts it back
L["ROUTES_RIGHT_CLICK_IGNORE"] = "忽略此目标"
L["ROUTES_RIGHT_CLICK_UNIGNORE"] = "恢复到路线"
-- TRANSLATORS: alone or beside ROUTES_CLICK_RIGHT, on Zone Info and on a map marker for a quest to pick up; puts the quest on the route
L["ROUTES_ADD_TO_ROUTE"] = "加入路线"
-- TRANSLATORS: as ROUTES_ADD_TO_ROUTE, for a quest to pick up already put on the route; takes it back off. Also on the quest list's right-click menu, for a quest on the route
L["ROUTES_TAKE_OFF_ROUTE"] = "移出路线"
-- TRANSLATORS: beside ROUTES_CLICK_MIDDLE, on a world map marker's menu and the Quest Arrow's
L["ROUTES_MIDDLE_CLICK_RESET_ZONE"] = "重置此区域"
-- TRANSLATORS: a row in the "…" marker's menu; the whole route shows until the map closes
L["ROUTES_CLICK_SHOW_ROUTE"] = "显示完整路线"
-- TRANSLATORS: the rows of a zone's list on the continent and world maps, each with how many quests to pick up there have that level color (as WoW colors quests by level) on the right
L["ROUTES_ZONE_AVAILABLE_RED"] = "可接的红色任务"
L["ROUTES_ZONE_AVAILABLE_ORANGE"] = "可接的橙色任务"
L["ROUTES_ZONE_AVAILABLE_YELLOW"] = "可接的黄色任务"
L["ROUTES_ZONE_AVAILABLE_GREEN"] = "可接的绿色任务"
L["ROUTES_ZONE_AVAILABLE_GRAY"] = "可接的灰色任务"
-- TRANSLATORS: the zone menu's row counting the group, dungeon and raid quests to pick up, on the continent and world maps
L["ROUTES_ZONE_AVAILABLE_GROUP"] = "可接的组队、地下城和团队副本任务"
-- TRANSLATORS: the heading over the player's objectives in a zone, on the continent and world maps
L["ROUTES_ZONE_OBJECTIVES"] = "当前目标"
-- TRANSLATORS: under a zone's objectives, past the first few; %d is how many more it holds
L["ROUTES_ZONE_MORE"] = "还有 +%d 个"
-- TRANSLATORS: %s is one or more quest links or waypoint names, joined by LIST_SEPARATOR
L["ROUTES_SKIPPED"] = "忽略 %s，直到重置区域。"
-- TRANSLATORS: the heading line when several are ignored at once; each follows on its own line
L["ROUTES_SKIPPED_LIST"] = "在重置区域之前忽略以下内容。"
-- TRANSLATORS: on the world map while the route is planned again after clicks on its markers
L["ROUTES_REROUTING"] = "正在重新规划路线..."
-- TRANSLATORS: the note under the switch in the menu of the world map's round button, which hides or shows the route and its objectives
L["ROUTES_MAP_TOGGLE_NOTE"] = "隐藏后，改为显示Questie自己的图标。"
-- TRANSLATORS: a switch in the menu of the world map's route button, on a zone's map; ROUTES_MENU_ON or ROUTES_MENU_OFF beside it
L["ROUTES_MAP_ZONE_MAPS"] = "区域地图"
-- TRANSLATORS: the same switch on a continent's or the world's map
L["ROUTES_MAP_WORLD_MAPS"] = "大陆和世界地图"
L["ROUTES_ZONE_RESET"] = "区域已重置。在此忽略的目标已回到路线上。"
L["ROUTES_GROUP_LEFT_CLEARED"] = "已离开队伍。已忽略的队伍目标和队友已回到路线上。"
-- TRANSLATORS: %s is a party member's name, or a list of them
L["ROUTES_MEMBER_LEFT_CLEARED"] = "%s 已离开队伍。为其忽略的目标已回到路线上。"
-- TRANSLATORS: rows on the Quest Arrow's menu that each open a sub-menu of its switches
L["ROUTES_MENU_SECTION_ROUTE"] = "规划"
L["ROUTES_MENU_SECTION_SHOW"] = "箭头"
-- TRANSLATORS: the label over the switches under the Plan Ahead choices, in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_SECTION_ALSO_ROUTE"] = "同时包含"
-- TRANSLATORS: the Quest Arrow menu's row that opens its ignore list, with how many are ignored once any are
L["ROUTES_MENU_IGNORED"] = "忽略"
-- TRANSLATORS: the label over the Plan Ahead choices in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_ROUTE_HEADER"] = "路线"
-- TRANSLATORS: a switch in the Quest Arrow menu's Arrow sub-menu: the dimmed Next Objective line under the arrow
L["ROUTES_MENU_SHOWN_NEXT"] = "后续目标"
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu (no markers on the zone map), and the gray row in the Ignore sub-menu while nothing is ignored
L["ROUTES_MENU_NONE"] = "无"
-- TRANSLATORS: the Quest Arrow menu's row naming what a right-click on the arrow does
L["ROUTES_MENU_IGNORE_CURRENT"] = "忽略当前目标"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_TURN_IN"] = "交付 %s"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_PICK_UP"] = "接受 %s"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_MENU_FLIGHT_PATH"] = "%s飞行点"
-- TRANSLATORS: %s is where the flight lands, such as "Camp Taurajo"
L["ROUTES_MENU_FLY"] = "飞往%s"
-- TRANSLATORS: %s is where a city's gate leads, such as "Durotar"
L["ROUTES_MENU_EXIT"] = "通往%s"
L["ROUTES_MENU_ON"] = "开启"
L["ROUTES_MENU_OFF"] = "关闭"
-- TRANSLATORS: beside Arrow on the Quest Arrow's menu, how many of its switches are on; %d is the count
L["ROUTES_MENU_COUNT_ON"] = "%d 开启"
-- TRANSLATORS: the same, for the switches that are off
L["ROUTES_MENU_COUNT_OFF"] = "%d 关闭"
L["ROUTES_MENU_OUT_OF_ZONE"] = "不在本区域"
L["ROUTES_MENU_NO_QUESTIE"] = "无 Questie"
L["ROUTES_MENU_OFFLINE"] = "离线"
L["ROUTES_MENU_SHOWN_DISTANCE"] = "到下一个目标的距离"
L["ROUTES_MENU_SHOWN_QUESTS"] = "任务和目标"
L["ROUTES_MENU_SHOWN_ITEM_BUTTONS"] = "任务物品按钮"
L["ROUTES_MENU_OPTIONS"] = "显示选项"
-- TRANSLATORS: printed after "PWQL //" when nothing is left on the route in a zone; %s is the zone
L["ROUTES_ZONE_DONE"] = "%s已完成。接取更多任务以继续路线。"
-- TRANSLATORS: under the Quest Arrow when only turn-ins are left, all in the town the Hearthstone goes to; %s is that town
L["ROUTES_HEARTH_TO"] = "炉石回到%s"
-- TRANSLATORS: %s is a party member's name; On or Off shows beside it
L["ROUTES_MENU_MEMBER_OBJECTIVES"] = "%s 的目标"
-- TRANSLATORS: the first %s is an objective or ROUTES_MENU_TURN_IN, the second a quest link
L["ROUTES_IGNORED"] = "忽略 %s（%s），直到重置区域。"
-- TRANSLATORS: as ROUTES_IGNORED, for a party member's objective, a quest the player doesn't have
L["ROUTES_IGNORED_PARTY"] = "忽略 %s（%s），直到有该任务的队友离开队伍。"
-- TRANSLATORS: %s is an objective or ROUTES_MENU_TURN_IN
L["ROUTES_UNIGNORED"] = "%s 已回到路线上。"
-- TRANSLATORS: %s is a quest link
L["ROUTES_ADDED"] = "%s 已加入路线，直到重置区域。"
-- TRANSLATORS: %s is a quest link
L["ROUTES_REMOVED"] = "%s 已移出路线。"
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_IGNORED"] = "%s 的目标已移出路线。"
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_INCLUDED"] = "%s 的目标已回到路线上。"
-- TRANSLATORS: on the Quest Arrow and the world map's marker, while it points to where to join up with your party
L["ROUTES_GROUP_UP"] = "与队伍会合"
-- TRANSLATORS: under ROUTES_GROUP_UP in the menu of its marker on the world map
L["ROUTES_GROUP_UP_DESC"] = "你的队伍集合的地方。在你们会合之前，任务箭头会指向这里。"

--------------------------------------------------------------------------------
-- Messages to Other Players
--------------------------------------------------------------------------------

--[[
	TRANSLATORS: every line in this section is sent to other players in chat, 255 bytes at most, with no closing period;
	each %s is a quest link or a list of them,
	and each %d is how many quests
]]
L["WHISPER_SHARE_FAILED"] =
	"我刚才想把 %s 共享给你，但没成功。如果需要，等你准备好时喊我一声，我再共享一次"
L["WHISPER_SHARE_FAILED_AGAIN"] = "%s 也一样"
L["DUNGEON_QUESTS_ANNOUNCE"] = "我在这里还有 %d 个任务要做。%s"
L["DUNGEON_QUESTS_ANNOUNCE_ONE"] = "我在这里还有 1 个任务要做。%s"
L["DUNGEON_QUESTS_ANNOUNCE_CONTINUED"] = "我在这里还有更多任务要做。%s"

--------------------------------------------------------------------------------
-- Questie Tracking
--------------------------------------------------------------------------------

-- TRANSLATORS: %s is a quest link, or the quest's name or ID when there's no link
L["QUESTIE_CANNOT_SHOW"] = "Questie 追踪器无法显示 %s，因为 Questie 数据库中缺少该任务。"
L["QUESTIE_CANNOT_TRACK"] = "Questie 暂时无法追踪此任务。"
