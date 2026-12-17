local L = LibStub("AceLocale-3.0"):NewLocale("Pretty-Wide-Quest-Log", "zhCN")
if not L then
	return
end

--------------------------------------------------------------------------------
-- Add-on
--------------------------------------------------------------------------------

L["ADDON_TITLE"] = "Pretty Wide Quest Log"
L["ADDON_SHORT_NAME"] = "PWQL"
-- TRANSLATORS: joins the items of a list, such as quest links, party members' names, or the QUEST_LEVEL_LEGEND_ENTRY pairs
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
	"宽版任务日志与升级任务助手：一条串起你所选任务的任务路线、一个指向路径点的箭头，还有任务等级、标签、奖励、任务链、任务地图，以及与队伍分享任务。兼容 Questie、Spoken、VoiceOver 和 ElvUI。"
L["ENABLE_WELCOME_MESSAGE"] = "启用欢迎消息"
L["ENABLE_WELCOME_MESSAGE_DESCRIPTION"] = "登录时显示 Pretty Wide Quest Log 的欢迎消息。"
L["OPTIONS_FEATURES_HEADER"] = "功能"
L["ENABLE_WIDE_QUEST_LOG"] = "启用宽版任务日志"
L["FEATURE_QUEST_LOG_DESCRIPTION"] =
	"将暴雪任务日志换成宽版任务日志，地图就在旁边。重新加载界面后生效。"
L["ENABLE_QUALITY_OF_LIFE"] = "启用队伍任务共享"
L["FEATURE_QUALITY_OF_LIFE_SUMMARY"] =
	"帮助队友接到你的任务。分享你接取的任务，分享漏掉某人时发送密语，告诉你新队友需要什么，并通报和分享地下城任务。即使关闭此项，任务日志中每个区域的分享任务按钮仍然可用。"
L["QUEST_TOOLTIPS"] = "任务鼠标提示"
L["ENABLE_QUEST_TOOLTIPS"] = "启用任务鼠标提示"
L["FEATURE_QUEST_TOOLTIPS_DESCRIPTION"] =
	"将Questie添加到怪物、物体、物品和地图图标鼠标提示中的任务行，按任务箭头列出路径点的方式排列，并在每个目标下显示队友的进度。关闭后显示Questie自己的任务行。"
L["ENABLE_WAYPOINT_MARKERS"] = "启用地图与目标"
L["FEATURE_WAYPOINT_MARKERS_DESCRIPTION"] =
	"将区域地图上每个任务目标的任务图标合并为一个标记，即一个路径点，放在其怪物或物品最多的地方，每个交付地点也各有一个。将鼠标悬停在标记上可查看它所代替的图标。"
L["ENABLE_QUEST_ROUTE"] = "启用任务路线"
L["FEATURE_QUEST_ROUTE_DESCRIPTION"] =
	"在区域地图上画出一条经过你的路径点标记的路线，按应完成的顺序排列，以从你的位置依次通向每个标记的移动圆点显示。需要地图与目标。"
L["ENABLE_QUEST_ARROW"] = "启用任务箭头"
L["FEATURE_QUEST_ARROW_DESCRIPTION"] =
	"在屏幕上显示一个箭头，即任务箭头，指向路线上的下一个路径点，并列出要在那里完成的任务和目标。默认在团队和副本中隐藏。"
L["FEATURE_QUEST_LOG_RELOAD_PENDING"] =
	"启用宽版任务日志需要重新加载界面才能生效，关闭设置界面时会提示你重新加载。"
L["RELOAD_PROMPT"] = "Pretty Wide Quest Log 需要重新加载界面才能切换任务日志。现在重新加载吗？"
L["OPTIONS_KEY_BINDINGS_HEADER"] = "按键设置"
L["OPTIONS_KEY_SET"] = "设置按键"
L["OPTIONS_KEY_SET_DESCRIPTION"] = "打开游戏的按键设置，Pretty Wide Quest Log 在其中有自己的一栏。"
L["OPTIONS_KEY_BINDING_USE_QUEST_ITEM_DESCRIPTION"] =
	"使用任务箭头上第一个使用物品按钮中的物品，效果与点击该按钮相同，战斗中也可使用。"
L["OPTIONS_COMMANDS_HEADER"] = "/命令"
L["OPTIONS_COMMAND"] = "/pwql"
L["OPTIONS_COMMAND_DESCRIPTION"] = "打开此插件的设置界面。"

--------------------------------------------------------------------------------
-- Options: Wide Quest Log Panels
--------------------------------------------------------------------------------

L["TAB_WIDE_QUEST_LOG"] = "宽版任务日志"
L["TAB_QUEST_LOG_DESCRIPTION"] =
	"用宽版任务日志替换暴雪任务日志。任务按区域列出，旁边显示所选任务的详情及其地图。"
L["QUEST_LOG_SORTING_HEADER"] = "排序"
L["QUEST_LOG_SORTING_DESCRIPTION"] = "选择区域及其下任务的顺序。"
L["QUEST_LOG_ROWS_HEADER"] = "任务行"
L["QUEST_LOG_ROWS_DESCRIPTION"] = "选择每行显示的内容。"
L["TAB_WINDOW_MAP"] = "窗口与地图"
L["QUEST_LOG_WINDOW_MAP_DESCRIPTION"] =
	"调整窗口和地图大小以适合你的屏幕，并选择它们的行为方式。"
L["ZONE_ORDER"] = "区域顺序"
L["ZONE_ORDER_DESCRIPTION"] = "更改任务列表中区域的顺序。"
L["SORT_AVERAGE_LEVEL_HIGHEST_DEFAULT"] = "平均等级，从高到低（默认）"
L["SORT_AVERAGE_LEVEL_LOWEST"] = "平均等级，从低到高"
L["SORT_ALPHABETICAL"] = "按名称"
L["CURRENT_ZONE_FIRST"] = "优先显示当前区域"
L["CURRENT_ZONE_FIRST_DESCRIPTION"] = "无论区域顺序如何，都将你所在的区域置于列表顶部。"
L["ZONE_GAP"] = "在区域名称上方添加空白"
L["ZONE_GAP_DESCRIPTION"] =
	"在每个区域名称上方留出一点间距。如果你的任务分布在许多区域，会很方便。"
L["QUEST_ORDER"] = "任务顺序"
L["QUEST_ORDER_DESCRIPTION"] = "更改每个区域下任务的顺序。"
L["SORT_LEVEL_HIGHEST_DEFAULT"] = "等级，从高到低（默认）"
L["SORT_LEVEL_LOWEST"] = "等级，从低到高"
L["COMPLETED_FIRST"] = "优先显示已完成任务"
L["COMPLETED_FIRST_DESCRIPTION"] = "将可以交付的任务移到所在区域的顶部。"
L["SHOW_QUEST_LEVELS"] = "显示任务等级"
-- TRANSLATORS: %s is the level tag for a level 40 dungeon quest, such as [40D], built from QUEST_SUFFIX_DUNGEON
L["SHOW_QUEST_LEVELS_DESCRIPTION"] =
	"在列表中每个任务名称前显示其等级和类型，例如 %s 表示40级地下城任务。"
L["MARK_UNTRACKED"] = "标记未追踪的任务"
-- TRANSLATORS: each %s is an icon that follows the word it pictures
L["MARK_UNTRACKED_DESCRIPTION"] =
	"已追踪的任务不再显示对勾 %s，改为在未追踪的任务前显示眼睛 %s。如果你几乎追踪所有任务，会很方便。"
L["CLOSE_IN_COMBAT"] = "战斗开始时关闭"
L["CLOSE_IN_COMBAT_DESCRIPTION"] = "战斗开始时关闭任务日志，避免遮挡战斗画面。"
L["SLEEK_BORDERS"] = "简洁黑色边框"
L["SLEEK_BORDERS_DESCRIPTION"] =
	"为任务日志使用细黑色边框和纯深色背景，以搭配使用 Leatrix 或类似插件美化的界面。"
L["SHOW_OBJECTIVE_AREAS"] = "显示目标范围"
L["SHOW_OBJECTIVE_AREAS_DESCRIPTION"] =
	"在任务日志旁的地图上，用阴影标出每个目标的怪物和物体所在的范围，每个范围只显示一个图标，而不是每个刷新点各显示一个。"
L["NEEDS_QUESTIE_HINT"] = "启用 Questie 后才能使用此功能。"
L["SHOW_ZONE_INFO"] = "显示区域信息"
L["SHOW_ZONE_INFO_DESCRIPTION"] =
	"在地图下方列出可在其他区域为地图所示区域接取的任务，以及该区域任务要求带去的物品。"
L["WINDOW_SCALE"] = "任务日志缩放"
L["WINDOW_SCALE_DESCRIPTION"] = "放大或缩小任务日志。旁边的地图会随之一起缩放。"
L["MAP_SCALE"] = "地图缩放"
L["MAP_SCALE_DESCRIPTION"] = "在任务日志缩放的基础上，放大或缩小任务日志旁的地图。"
L["RESET_WINDOW"] = "重置窗口"
L["RESET_WINDOW_MOVE_DESCRIPTION"] =
	"将任务日志的高度和缩放以及地图缩放恢复为默认值，并将窗口移回初始位置。"
L["RESET_WINDOW_MOVE_CONFIRM"] =
	"重置任务日志的高度和缩放、地图缩放以及窗口在屏幕上的位置？"
L["HANDY_CLICKS_HEADER"] = "实用点击"
L["HANDY_CLICK_TRACK"] = "Shift + 左键点击任务"
L["HANDY_CLICK_TRACK_DESCRIPTION"] = "追踪或取消追踪该任务。"
L["HANDY_CLICK_MENU"] = "右键点击任务"
L["HANDY_CLICK_MENU_DESCRIPTION"] = "追踪、分享或放弃该任务。"
L["HANDY_CLICK_ID"] = "左键点击任务ID"
L["HANDY_CLICK_ID_DESCRIPTION"] = "获取其 Wowhead 链接。"
L["QUEST_LOG_SUB_PANELS_DESCRIPTION"] =
	"其设置位于此页面下方的各个页面中。请查看任务列表、任务详情、窗口与地图，以及NPC对话。"
L["NEEDS_WIDE_QUEST_LOG"] =
	"宽版任务日志已关闭，因此这些设置不会生效。它的开关在宽版任务日志页面上。"
L["TAB_QUEST_LIST"] = "任务列表"
L["TAB_QUEST_LIST_DESCRIPTION"] = "你的任务，按区域列在任务日志左侧。"
L["TAB_QUEST_DETAILS"] = "任务详情"
L["TAB_QUEST_DETAILS_DESCRIPTION"] = "所选任务的详情，显示在任务列表旁的羊皮纸上。"

--------------------------------------------------------------------------------
-- Options: NPC Dialogue Panel
--------------------------------------------------------------------------------

L["TAB_NPC_DIALOGUE"] = "NPC对话"
L["TAB_NPC_DIALOGUE_DESCRIPTION"] =
	"与NPC交谈时打开的任务NPC窗口和对话窗口。无论是否使用宽版任务日志，这些设置都有效。"
L["QUEST_GIVERS_HEADER"] = "任务NPC"
L["QUEST_GIVERS_DESCRIPTION"] = "任务NPC打开的窗口，你在这里接受和交付任务。"
L["GIVER_CLEANUP"] = "任务NPC窗口整理"
L["GIVER_CLEANUP_DESCRIPTION"] =
	"让任务NPC窗口的文字排版与任务日志一致，使用相同的标题和行距，并在任务下方显示链接到 Wowhead 的任务ID。"
-- TRANSLATORS: %s is a level tag such as [40D], as in SHOW_QUEST_LEVELS_DESCRIPTION
L["GIVER_LEVELS_DESCRIPTION"] = "在任务NPC的任务列表中加上任务日志的等级标签，例如 %s。"
L["PICK_BEST_REWARD"] = "选择最佳奖励"
L["PICK_BEST_REWARD_DESCRIPTION"] =
	"交付有奖励可选的任务时，在你点击之前先选好一个。它会选Pawn认为是提升的第一个，否则选售价最高的那个。点击其他奖励即可改选。"
L["MARK_BEST_REWARD"] = "标记最值钱的奖励"
L["MARK_BEST_REWARD_DESCRIPTION"] =
	"在售价最高的奖励上显示一枚金币，任务NPC窗口和任务日志中都会显示。"
L["AUTO_ACCEPT"] = "自动接受任务"
L["AUTO_ACCEPT_DESCRIPTION"] =
	"接受你的任务路线设置会让你去接取的任务。护送、地下城及这些设置未包含的其他任务仍会等你处理。与任务NPC交谈时按住Shift即可自己操作。"
L["AUTO_TURN_IN"] = "自动交付任务"
L["AUTO_TURN_IN_DESCRIPTION"] =
	"交付你已完成的任务。有奖励可选的任务会等你选好一个。需要花费金币的任务也会等你。与任务NPC交谈时按住Shift即可自己操作。"
L["FONT_DIALOGUE_NEEDS_CLEANUP"] = "此字体是任务NPC窗口整理的一部分，因此需要开启该功能。"

--------------------------------------------------------------------------------
-- Options: Font Sections
--------------------------------------------------------------------------------

L["FONT_HEADER"] = "字体"
L["FONT_LIST_DESCRIPTION"] = "任务列表中区域名称和任务的字体。"
L["FONT_DETAILS_DESCRIPTION"] = "任务详情的字体，用于标题、小标题和任务文本。"
L["FONT_DIALOGUE_DESCRIPTION"] = "任务NPC窗口和对话窗口的字体，用于标题、小标题和任务文本。"
L["FONT_WINDOW_DESCRIPTION"] = "窗口标题、任务数量和交付行的字体。"
L["FONT_FACE"] = "字体样式"
L["FONT_FACE_DESCRIPTION"] =
	'字体样式。"游戏默认"会跟随游戏字体，以及任何更改游戏字体的插件。通过 SharedMedia 添加的字体也会列出。'
-- TRANSLATORS: the first choice of both the Typeface (FONT_FACE) and Outline (FONT_OUTLINE) dropdowns
L["FONT_GAME_DEFAULT"] = "游戏默认"
L["FONT_GAME_STANDARD"] = "标准文字"
L["FONT_GAME_NAMES"] = "角色名称"
L["FONT_GAME_DAMAGE"] = "伤害数字"
L["FONT_SIZE"] = "大小"
L["FONT_SIZE_DESCRIPTION"] = "以游戏字号为基准，按磅数放大或缩小文字。0 表示保持游戏字号。"
L["FONT_OUTLINE"] = "描边"
L["FONT_OUTLINE_DESCRIPTION"] =
	'每个字周围的黑色描边。"游戏默认"保留游戏字体原有的描边，"无"则去掉描边。'
L["FONT_OUTLINE_NONE"] = "无"
L["FONT_OUTLINE_THIN"] = "细"
L["FONT_OUTLINE_THICK"] = "粗"
L["FONT_SHADOW"] = "文字阴影"
L["FONT_SHADOW_DESCRIPTION"] =
	"保留游戏字体在文字后面的投影。关闭后会去掉阴影，有助于改善看起来模糊或发虚的字体。"
L["FONT_SLUG"] = "更清晰的文字（Slug）"
L["FONT_SLUG_DESCRIPTION"] =
	"使用暴雪较新的 Slug 渲染器绘制文字，在任何字号下都更清晰。Slug 无法绘制粗描边或阴影，因此带有其中任一效果的文字会按常规方式绘制。"
L["FONT_RESET"] = "重置字体"
L["FONT_RESET_CONFIRM"] = "将此字体的字型、大小、描边、阴影和 Slug 恢复为默认值？"
L["FONT_RESET_DESCRIPTION"] = "将此字体的设置恢复为默认值。"

--------------------------------------------------------------------------------
-- Options: Party Quest Sharing Panel
--------------------------------------------------------------------------------

L["TAB_QUALITY_OF_LIFE"] = "队伍任务共享"
L["TAB_QUALITY_OF_LIFE_DESCRIPTION"] = "帮助队友接到你的任务，无论在野外还是在地下城。"
L["QUEST_SHARING_HEADER"] = "任务分享"
L["QUEST_SHARING_INTRO"] =
	"任务日志中区域名称上的分享任务按钮会把该区域的任务逐一分享给队伍。"
L["ZONE_SHARE_NEEDS_WIDE_LOG"] =
	"区域名称上的分享任务按钮需要宽版任务日志。地下城任务分享无需此项即可使用。"
L["SHARE_INTERVAL"] = "分享间隔秒数"
L["SHARE_INTERVAL_DESCRIPTION"] =
	"分享一个任务后到下一个任务之间的等待时间，适用于分享区域或地下城的任务时。时间越长，队友就有越多时间接受每个任务。"
L["SHARE_WHISPERS"] = "分享失败时密语"
L["SHARE_WHISPERS_DESCRIPTION"] =
	"当队友正忙、距离太远或任务日志已满时，密语告诉对方你尝试分享的任务，并请对方提醒你。如果对方不符合任务条件、已经接了该任务或已经完成，则不发送任何消息。"
L["SHARE_ON_PICK_UP"] = "共享接受的任务"
L["SHARE_ON_PICK_UP_DESCRIPTION"] =
	"在队伍中时，你接受的任务会共享给还没有该任务的队友，并用一行聊天信息说明谁收到了。"
-- TRANSLATORS: the first %s is the quest's name, the second the party members' names, joined by LIST_SEPARATOR
L["SHARE_ON_PICK_UP_PRINT"] = "已将%s共享给%s。"
L["ZONE_SHARE_OFFERS"] = "告诉我新队友需要什么"
L["ZONE_SHARE_OFFERS_DESCRIPTION"] =
	"有人加入你的队伍时，在聊天框告诉你在这个区域的任务中有多少是对方没有而你可以分享的，方便你点击分享任务。不会向任何人发送消息。在地下城或团队中不会提醒。"
L["ZONE_SHARE_OFFERS_SOUND"] = "播放声音"
L["ZONE_SHARE_OFFERS_SOUND_DESCRIPTION"] = "在消息的同时播放提示音，适合聊天繁忙的时候。"
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "立即播放这个声音，无论声音是否开启。"
L["SAMPLE_EXAMPLE"] = "示例"
L["SAMPLE_QUEST_LOADING"] = "正在加载任务ID：%d"
L["DUNGEON_QUESTS_HEADER"] = "地下城任务"
L["DUNGEON_QUESTS_INTRO"] =
	"当你和队伍进入地下城时，会通报并分享你在其中的任务，并在聊天中列出你漏掉的任务。"
L["DUNGEON_ANNOUNCE"] = "地下城任务自动通报"
L["DUNGEON_ANNOUNCE_DESCRIPTION"] =
	"告诉队友你在刚进入的地下城里还有哪些任务要做，让大家知道要留意什么。可以交付的任务不会列出。装有 Questie 时，目标位于其中的任务也算在内，包括职业任务。在团队中不会进行。"
L["DUNGEON_SHARE"] = "地下城任务自动分享"
L["DUNGEON_SHARE_DESCRIPTION"] =
	"按任务分享中设定的节奏，把你刚进入的地下城里的每个任务分享给还没有该任务的每位队友。每位队友在每个地下城只会收到一次，所以晚加入的人也会收到。在所有人都进入范围后开始，在 WoW Forever 上立即开始。"
L["DUNGEON_MISSED"] = "错过的地下城任务"
L["DUNGEON_MISSED_DESCRIPTION"] =
	"进入地下城时，在聊天中逐行列出你本可以接取但没有的该地下城任务，并注明任务发布者、所在区域以及能否共享。"
-- TRANSLATORS: the heading line above the quest lines; %s is the dungeon
L["DUNGEON_MISSED_QUESTS"] = "%s错过的任务"
-- TRANSLATORS: one line per quest: the quest's link, who gives it, then the zone they stand in
L["DUNGEON_MISSED_QUEST"] = "%s，由%s发布，位于%s。"
-- TRANSLATORS: as DUNGEON_MISSED_QUEST, when the zone isn't known
L["DUNGEON_MISSED_QUEST_NO_ZONE"] = "%s，由%s发布。"
-- TRANSLATORS: %s is the quest's line, DUNGEON_MISSED_QUEST or just the quest's link; used when the quest can be shared
L["DUNGEON_MISSED_SHARABLE"] = "%s（可共享）"

--------------------------------------------------------------------------------
-- Options: Maps & Objectives Panels
--------------------------------------------------------------------------------

L["TAB_MAPS_OBJECTIVES"] = "地图与目标"
L["TAB_WAYPOINT_MARKERS_DESCRIPTION"] =
	"区域地图上每个任务目标和交付地点各一个标记，代替成堆的任务图标。"
L["MAPS_SUB_PANELS_DESCRIPTION"] =
	"每张地图的设置位于此页面下方的各个页面中。请查看小地图、区域地图，以及大陆与世界地图。"
L["ROUTES_NEED_QUESTIE"] = "Questie 已关闭，因此没有可显示的路线。请在插件列表中启用 Questie。"
L["MAPS_NEED_MARKERS"] =
	"地图与目标已关闭，因此这些设置不会生效。它的开关在地图与目标页面上。"
L["TAB_MINIMAP"] = "小地图"
L["TAB_MINIMAP_DESCRIPTION"] = "路线的路径点标记可以显示在小地图上的 Questie 图标旁边。"
L["SHOW_MINIMAP_MARKERS"] = "在小地图上显示路径点标记"
L["SHOW_MINIMAP_MARKERS_DESCRIPTION"] =
	"在小地图上为路线的每个路径点放置一个小标记，位于 Questie 图标旁边。将鼠标悬停在标记上可查看其任务。"
L["MINIMAP_MARKER_SIZE_DESCRIPTION"] = "路线标记在小地图上的大小。"
L["TAB_ZONE_MAP"] = "区域地图"
L["TAB_ZONE_MAP_DESCRIPTION"] = "区域的地图，路线在其中的路径点标记之间延伸。"
L["FULL_SIZE_MAP"] = "以最大尺寸打开区域地图"
L["FULL_SIZE_MAP_DESCRIPTION"] =
	"像地图自带的最大化按钮一样，以最大化状态打开区域地图，让路线有足够空间。即使你把地图缩小，下次也会再次以最大尺寸打开。"
L["HIDE_QUESTIE_ICONS"] = "隐藏路线上的任务图标"
L["HIDE_QUESTIE_ICONS_DESCRIPTION"] =
	"隐藏路线上目标的 Questie 地图图标，以及暴雪自带的任务标识和目标区域，由路线标记代替显示。队友目标的 Questie 半透明图标也会隐藏。将鼠标悬停在标记上可查看 Questie 图标。"
L["HIDE_PLANNED_MARKERS"] = "隐藏暂时无法完成的路径点"
L["HIDE_PLANNED_MARKERS_DESCRIPTION"] =
	'隐藏暂时还不能接取的任务及其目标和交还处的标记，即显示"……后"的那些。路线仍会经过这些位置，等你能接取或交还该任务时，标记就会显示。'
L["MARKER_SIZE"] = "标记大小"
L["MARKER_SIZE_DESCRIPTION"] = "路线标记在区域地图上的大小。"
L["MARKER_SIZE_SMALL"] = "小"
L["MARKER_SIZE_MEDIUM"] = "中"
L["MARKER_SIZE_LARGE"] = "大"
L["MARKER_SIZE_HUGE"] = "特大"
-- TRANSLATORS: a setting on the Zone Map page, and the Quest Arrow menu's row whose sub-menu picks the same thing
L["WAYPOINTS_SHOWN"] = "在区域地图上显示"
L["WAYPOINTS_SHOWN_DESCRIPTION"] =
	"区域地图绘制多少路线。完整路线仍会规划。在这些路径点之后，一个 … 标记指向路线的下一步，鼠标悬停即可看到其余部分。点击它会显示完整路线，直到你关闭地图。"
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Zone Map page and the Quest Arrow's menu; %d is how many waypoints, 5, 10 or 20
L["WAYPOINTS_SHOWN_NEXT"] = "接下来 %d 个目标"
L["WAYPOINTS_SHOWN_ALL"] = "完整路线"
L["TAB_WIDE_MAP"] = "大陆与世界地图"
L["TAB_WIDE_MAP_DESCRIPTION"] =
	"同时包含许多区域的地图，每个目标和交付地点在这里各有一个较小的标记。"
L["SHOW_WIDE_MAP_MARKERS"] = "在大陆和世界地图上显示路径点标记"
L["SHOW_WIDE_MAP_MARKERS_DESCRIPTION"] =
	"在大陆和世界地图上为每个目标和交付地点放置一个标记，取代 Questie 的图标。关闭后会在那里改为显示 Questie 的图标。"
L["WIDE_MAP_MARKER_SIZE_DESCRIPTION"] =
	"路线标记在大陆和世界地图上的大小。由于这些地图包含许多区域，每种大小在那里都比区域地图上小。"

--------------------------------------------------------------------------------
-- Options: Quest Route Panel
--------------------------------------------------------------------------------

L["TAB_QUEST_ROUTE"] = "任务路线"
L["TAB_QUEST_ROUTE_DESCRIPTION"] =
	"区域地图上的一条路线，从你所在的位置出发，按完成顺序经过你的路径点标记。"
L["FEATURE_QUEST_ROUTE_NEEDS_MARKERS"] =
	"任务路线连接各个路径点标记，因此只有在地图与目标开启时才会显示。"
L["QUEST_ROUTE_OFF_STILL_ARROW"] =
	"任务路线已关闭，因此不会绘制线条。这些设置仍会决定任务箭头的路径点。"
L["ROUTES_LINE_HEADER"] = "路线线条"
L["ROUTES_LINE_DESCRIPTION"] = "从你的位置通向每个标记的移动圆点。"
L["LINE_SPEED"] = "线条速度"
L["LINE_SPEED_DESCRIPTION"] = "圆点向下一个标记移动的速度。"
L["LINE_SPEED_STILL"] = "静止"
L["LINE_SPEED_SLOW"] = "慢"
L["LINE_SPEED_NORMAL"] = "正常"
L["LINE_SPEED_FAST"] = "快"
L["LINE_OPACITY"] = "线条不透明度"
L["LINE_OPACITY_DESCRIPTION"] = "圆点的不透明程度；越低，透出的地图越多。"
-- TRANSLATORS: a popup with an Okay button each time Plan Ahead (PLAN_AHEAD_ZONE) is chosen
L["PREDICTIVE_ROUTES_POPUP"] =
	"提示！提前规划会预先安排整个区域，所以你的地图看起来可能有点乱。但乱中有序！跟着任务箭头走，少跑路，多拿经验。(="
-- TRANSLATORS: the same setting is a switch on the Quest Arrow's menu, labeled ROUTES_MENU_SHOWN_FLIGHTS
L["SHOW_FLIGHT_PATHS"] = "将未发现的飞行点显示为目标"
L["SHOW_FLIGHT_PATHS_DESCRIPTION"] =
	"把你所在区域中你还没有获得其飞行点的每位飞行管理员加入路线，并以飞行管理员图标标出。如果角色之前已经拥有飞行点，请先打开任意飞行地图一次，让路线知道你拥有哪些；在此之前不会加入任何飞行点。"
L["LOCAL_QUEST_RANGE"] = "搜索范围"
L["LOCAL_QUEST_RANGE_DESCRIPTION"] =
	"发布任务者离你多少码以内才算数。低于 400 时，你可能会在路线发现任务发布者之前就从其身边走过。"
L["LOCAL_ESCORT_QUESTS"] = "护送任务"
L["LOCAL_ESCORT_QUESTS_DESCRIPTION"] = "引导你接取需要一路保护 NPC 的任务，耗时且常需队伍。"
L["LOCAL_OTHER_ZONE_QUESTS"] = "目标在其他区域的任务"
L["LOCAL_OTHER_ZONE_QUESTS_DESCRIPTION"] =
	"引导你接取目标或交任务地点只在你所在区域之外的任务，例如让你前往下一个城镇的任务。"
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
-- TRANSLATORS: a section of the Quest Route panel: which quests the route guides you to pick up
L["WHAT_TO_ROUTE_HEADER"] = "路线包含什么"
L["WHAT_TO_ROUTE_DESCRIPTION"] =
	"任务日志里的任务总在路线上；这些设置选择路线引导你去接什么。"
L["PLAN_AHEAD_HEADER"] = "提前规划"
L["PLAN_AHEAD_DESCRIPTION"] = "路线向前寻找可接任务的范围。"
-- TRANSLATORS: Plan Ahead's three choices, also the choices under ROUTES_MENU_ROUTE_HEADER on the Quest Arrow's menu
L["PLAN_AHEAD_YOURS"] = "仅我的任务"
L["PLAN_AHEAD_YOURS_DESCRIPTION"] = "只有你任务日志里的任务，就像以前的 QuestHelper 插件。"
L["PLAN_AHEAD_NEARBY"] = "我的任务 + 附近可接任务"
L["PLAN_AHEAD_NEARBY_DESCRIPTION"] = "你附近的任务发布者，作为去接任务的路径点。"
-- TRANSLATORS: the choice that plans the whole zone ahead
L["PLAN_AHEAD_ZONE"] = "区域内所有任务"
L["PLAN_AHEAD_ZONE_DESCRIPTION"] =
	"整个区域的接任务、目标和交任务，以及后续任务，让你在去区域某处之前就接好那里的所有任务。尚未接受的任务目标显示为灰色标记。规划得越远，计算时间越长。"
L["QUEST_DIFFICULTY_HEADER"] = "任务难度"
L["QUEST_DIFFICULTY_DESCRIPTION"] = "路线引导你去接的任务等级。"
L["QUEST_TYPES_HEADER"] = "沿途要接的任务类型"
L["QUEST_TYPES_DESCRIPTION"] = "路线引导你去接的任务类型。"
-- TRANSLATORS: added to the end of each Quest Types switch's tooltip
L["QUEST_TYPES_UNCHECKED"] = "未勾选时仍会以灰色显示在地图上并注明原因。"
-- TRANSLATORS: Era and Forever call quests with tag 1 Elite; TBC and later call them Group (PICK_UP_GROUP)
L["PICK_UP_ELITE"] = "精英任务"
L["PICK_UP_ELITE_DESCRIPTION"] =
	"引导你接取精英任务。与你同级的单人可做；高 4 级的可能需要一两个朋友。"
L["PICK_UP_GROUP"] = "团体任务"
L["PICK_UP_GROUP_DESCRIPTION"] =
	"引导你接取为小队设计的任务。与你同级的通常单人可做；高几级的可能需要一两个朋友。"
L["PICK_UP_PVP"] = "PvP 任务"
L["PICK_UP_PVP_DESCRIPTION"] = "引导你接取需要与其他玩家战斗，或把你送进战场的任务。"
L["PICK_UP_DUNGEON"] = "地下城任务"
-- TRANSLATORS: PICK_UP_DUNGEON on games with heroic dungeons (TBC and later)
L["PICK_UP_DUNGEON_HEROIC"] = "地下城和英雄任务"
L["PICK_UP_RAID"] = "团队副本任务"
L["PICK_UP_INSTANCE_DESCRIPTION"] = "只引导你去接任务；目标在副本里面。"
L["ROUTE_FOCUS_HEADER"] = "路线侧重"
L["ROUTE_FOCUS_DESCRIPTION"] = "路线如何选择和安排你要接的任务。"
L["ROUTE_FOCUS_FASTEST"] = "最快完成"
L["ROUTE_FOCUS_FASTEST_DESCRIPTION"] = "你的设置允许的所有任务，走最少的路。"
-- TRANSLATORS: Experimental: the option is new and may change
L["ROUTE_FOCUS_XP"] = "每小时最多经验（实验性）"
L["ROUTE_FOCUS_XP_DESCRIPTION"] = "跳过路程远、回报少的任务。这是新功能，欢迎反馈。"
L["ROUTES_PARTY_HEADER"] = "队伍"
L["ROUTES_PARTY_DESCRIPTION"] = "你的队伍为路线增加的内容。"
L["PARTY_QUESTS"] = "包括队友的任务"
L["PARTY_QUESTS_DESCRIPTION"] =
	"在队伍中，路线和任务箭头也会包括队友有而你没有的任务，显示方式与你自己的任务相同。双方都需要装有 Questie 才能共享这些任务。他们的地下城任务会被排除，因为任务目标在地下城内。"
L["GROUP_UP"] = "与队伍会合"
L["GROUP_UP_DESCRIPTION"] =
	'在队伍中，当你所在区域有任何队友不在你的小地图范围内时，任务箭头会显示"与队伍会合"并指向该队友，或所有人的中间位置，世界地图也会标出该位置，方便你们一起做任务。'

--------------------------------------------------------------------------------
-- Options: Quest Arrow Panel
--------------------------------------------------------------------------------

L["TAB_QUEST_ARROW"] = "任务箭头"
L["TAB_QUEST_ARROW_DESCRIPTION"] =
	"屏幕上的一个箭头，指向路线上的下一个路径点，并列出要在那里做的事。鼠标悬停在它上面可打开它的菜单。"
L["QUEST_ARROW_HEADER"] = "箭头"
L["QUEST_ARROW_DESCRIPTION"] = "任务箭头的位置和大小。"
L["ARROW_SIZE"] = "箭头大小"
L["ARROW_SIZE_DESCRIPTION"] = "任务箭头及其下方文字的大小。"
L["LOCK_ARROW"] = "锁定任务箭头"
L["LOCK_ARROW_DESCRIPTION"] = "将任务箭头固定在原位，拖动不起作用。"
L["RESET_ARROW"] = "重置箭头位置"
L["RESET_ARROW_DESCRIPTION"] = "将任务箭头放回初始位置，即屏幕顶部中间。"
L["QUEST_ARROW_TEXT_HEADER"] = "箭头下方"
L["QUEST_ARROW_TEXT_DESCRIPTION"] = "任务箭头在下方列出的内容。"
L["SHOW_DISTANCE"] = "显示到下一个目标的距离"
-- TRANSLATORS: the first %s is ROUTES_OBJECTIVE_AREA and the second is ROUTES_ARRIVED, as the Quest Arrow shows them
L["SHOW_DISTANCE_DESCRIPTION"] =
	'显示下一个路径点还有多少码。无论是否开启，都会显示"%s"和"%s"。'
L["SHOW_ARROW_QUESTS"] = "显示任务和目标"
L["SHOW_ARROW_QUESTS_DESCRIPTION"] =
	"列出下一个路径点的任务，每个任务都附带在那里还需要做的事。"
L["QUESTS_LISTED"] = "最多列出任务数"
-- TRANSLATORS: %s is ROUTES_MORE_TASKS for 2 quests, as the Quest Arrow shows it
L["QUESTS_LISTED_DESCRIPTION"] =
	'任务箭头在一个路径点下方最多列出的任务数。其余的任务会在单独一行中计数，例如"%s"。'
L["SHOW_ITEM_BUTTONS"] = "显示任务物品按钮"
L["SHOW_ITEM_BUTTONS_DESCRIPTION"] =
	"在任务箭头列出的每个有可用物品的任务旁放一个按钮，例如需要投掷、种下或对目标使用的物品。点击按钮即可使用该物品，也可以在 Pretty Wide Quest Log 页面的按键设置中为使用任务物品设置按键，以使用第一个物品。战斗中按钮会保持原位，直到战斗结束。"
-- TRANSLATORS: the same setting is a switch on the Quest Arrow's menu, labeled ROUTES_MENU_SHOWN_NEXT
L["SHOW_NEXT_OBJECTIVE"] = "显示后续目标"
-- TRANSLATORS: the first %s is ROUTES_OBJECTIVE_AREA and the second is ROUTES_NEXT_OBJECTIVE, as the Quest Arrow shows them
L["SHOW_NEXT_OBJECTIVE_DESCRIPTION"] =
	'在"%s"时，于其下方以暗色列出"%s"，附带一个指向再下一个路径点的小箭头，以及在那里要做的事。'
L["QUEST_ARROW_HIDING_HEADER"] = "隐藏"
L["QUEST_ARROW_HIDING_DESCRIPTION"] = "任务箭头何时自动隐藏。"
L["HIDE_IN_RAIDS"] = "在团队中隐藏"
L["HIDE_IN_RAIDS_DESCRIPTION"] = "当你在团队中时隐藏任务箭头。"
L["HIDE_IN_INSTANCES"] = "在副本中隐藏"
L["HIDE_IN_INSTANCES_DESCRIPTION"] = "在地下城、团队副本和战场中隐藏任务箭头。"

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
-- TRANSLATORS: each QUEST_TYPE_* is what the matching QUEST_SUFFIX_* letter above stands for
L["QUEST_TYPE_DUNGEON"] = "地下城"
L["QUEST_TYPE_RAID"] = "团队副本"
L["QUEST_TYPE_GROUP"] = "组队"
L["QUEST_TYPE_ELITE"] = "精英"
L["QUEST_TYPE_PVP"] = "PvP"
-- TRANSLATORS: %s is the QUEST_LEVEL_LEGEND_ENTRY pairs, joined by LIST_SEPARATOR
L["QUEST_LEVEL_LEGEND"] = "等级后的字表示任务类型。%s。"
-- TRANSLATORS: the first %s is a QUEST_SUFFIX_* letter and the second is its QUEST_TYPE_* word, as in "D dungeon"
L["QUEST_LEVEL_LEGEND_ENTRY"] = "%s（%s）"
L["QUEST_ID"] = "任务ID %d"
-- TRANSLATORS: a quest reward choice's tooltip line, under the item; it has the coin that marks the choice worth the most at a vendor
L["REWARD_SELLS_MOST"] = "这些奖励中售价最高。"
L["REWARD_HONOR"] = "荣誉："
-- TRANSLATORS: the first %d is this quest's step in its chain and the second is how many steps the chain has
L["QUEST_CHAIN_PROGRESS"] = "任务链（%d/%d）"
-- TRANSLATORS: %s is the time left as the game writes it, such as "3 Hr 12 Min"
L["DAILY_RESET"] = "日常任务将在 %s 后重置。"
-- TRANSLATORS: a row in the menu that opens on hovering a Quest ID; shows the quest's Wowhead address to copy
L["WOWHEAD_LINK_ACTION"] = "获取 Wowhead 链接"
L["WOWHEAD_LINK_COPY"] = "按 Ctrl+C（Mac 上为 Cmd+C）复制 Wowhead 链接。"
-- TRANSLATORS: in the quest list's place while the search box over it matches no quest
L["QUEST_LOG_SEARCH_NONE"] = "没有匹配的任务。"
L["QUEST_MENU_LEAVE_OFF_ROUTE"] = "移出路线"
L["HIDE_MAP"] = "隐藏地图"
-- TRANSLATORS: a menu row, beside ROUTES_CLICK_LEFT on a quest giver on the quest log's map, and on a world map marker with one quest to pick up; hides the quest from the maps and the route
L["HIDE_QUEST"] = "隐藏任务"
-- TRANSLATORS: a world map marker's menu row when the marker has several quests to pick up; %s is a quest's name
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
-- TRANSLATORS: an item tooltip's heading after "PWQL //"; the quests that need the item are listed under it
L["ZONE_INFO_NEEDED_FOR"] = "需要它的任务"
L["ZONE_INFO_LINK_ITEM"] = "在聊天中链接"
L["ZONE_INFO_IN_BAGS"] = "背包中"
L["ZONE_INFO_IN_BANK"] = "银行中"
L["ZONE_INFO_MENU_QUEST"] = "此任务"
L["ZONE_INFO_MENU_HERE"] = "你所在的位置"
L["ZONE_INFO_MENU_LOG"] = "你的任务"
L["ZONE_INFO_MENU_AVAILABLE"] = "适合你的任务最多"
L["ZONE_INFO_NO_QUESTS"] = "没有可在其他区域为这里接取的任务。"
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

L["SHARE_QUESTS"] = "分享任务"
L["SHARE_ZONE_QUESTS_TOOLTIP"] =
	"把本区域中游戏允许分享、且有队友还没有的任务提供给队伍，每 %d 秒一个。"
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_ONE"] = "正在分享 %s 的 1 个任务。"
-- TRANSLATORS: %d is how many quests, %s is the zone, and the last %d is the seconds between shares
L["CHAT_SHARING_ZONE"] = "正在分享 %d 个任务，来自 %s，每 %d 秒一个。"
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_NONE"] = "%s 中没有可以分享的任务。"
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_PARTY_HAS"] = "你的队伍已经拥有你在 %s 的所有任务。"
-- TRANSLATORS: %s is the zone; printed when new party members are missing 1 of your quests there
L["CHAT_ZONE_SHARE_NOTICE_ONE"] = "你有 1 个可分享的 %s 任务，你的队伍可能需要。"
-- TRANSLATORS: %d is how many quests, %s is the zone; printed when new party members are missing them
L["CHAT_ZONE_SHARE_NOTICE"] = "你有 %d 个可分享的 %s 任务，你的队伍可能需要。"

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
-- TRANSLATORS: %s is where a city's gate leads, the zone around it or the city itself, such as "Durotar" or "Orgrimmar"
L["ROUTES_EXIT_TO"] = "前往%s"
-- TRANSLATORS: under a quest to pick up on the world map, why the route doesn't go there
L["ROUTES_OFF_ROUTE_ESCORT"] = "护送任务，不在路线上"
L["ROUTES_OFF_ROUTE_ELSEWHERE"] = "通往其他区域，不在路线上"
L["ROUTES_OFF_ROUTE_DUNGEON"] = "地下城任务，不在路线上"
L["ROUTES_OFF_ROUTE_RAID"] = "团队副本任务，不在路线上"
L["ROUTES_OFF_ROUTE_LOG_FULL"] = "任务日志已满，不在路线上"
L["ROUTES_OFF_ROUTE_FAR"] = "超出搜索范围，不在路线上"
L["ROUTES_OFF_ROUTE_ELITE"] = "精英任务，不在路线上"
L["ROUTES_OFF_ROUTE_GROUP"] = "团体任务，不在路线上"
L["ROUTES_OFF_ROUTE_PVP"] = "PvP 任务，不在路线上"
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
-- TRANSLATORS: the title of the "…" marker's tooltip where the zone map stops drawing the route; in ROUTES_MORE_WAYPOINTS, %d is how many waypoints it hides
L["ROUTES_MORE_WAYPOINT"] = "还有 1 个路径点"
L["ROUTES_MORE_WAYPOINTS"] = "还有 %d 个路径点"
L["ROUTES_MORE_WAYPOINTS_DESCRIPTION"] =
	'悬停时显示的其余路线。在设置界面的区域地图中，用"在区域地图上显示"设置地图绘制多少个。'
L["ROUTES_CLICK_DRAG"] = "拖动"
L["ROUTES_CLICK_RIGHT"] = "右键点击"
L["ROUTES_CLICK_LEFT"] = "左键点击"
L["ROUTES_CLICK_MIDDLE"] = "中键点击"
L["ROUTES_CLICK"] = "点击"
-- TRANSLATORS: beside ROUTES_CLICK, or the bound key, on a Quest Arrow item button's tooltip
L["ROUTES_CLICK_USE_ITEM"] = "使用物品"
-- TRANSLATORS: the title of a Quest Arrow target button's tooltip; %s is the mob a click targets
L["ROUTES_TARGET_TIP"] = "选中%s"
-- TRANSLATORS: the key binding's name in the game's Key Bindings list, under the add-on's name
L["BINDING_USE_QUEST_ITEM"] = "使用任务物品"
L["ROUTES_DRAG_MOVE"] = "移动任务箭头"
L["ROUTES_RIGHT_CLICK_IGNORE_WAYPOINT"] = "忽略此路径点"
-- TRANSLATORS: right-clicking a map marker for one objective, which leaves it off the route or puts it back
L["ROUTES_RIGHT_CLICK_IGNORE"] = "忽略此目标"
L["ROUTES_RIGHT_CLICK_UNIGNORE"] = "恢复到路线"
-- TRANSLATORS: beside ROUTES_CLICK or ROUTES_CLICK_RIGHT, on Zone Info and on a map marker for a quest to pick up; puts the quest on the route
L["ROUTES_ADD_TO_ROUTE"] = "加入路线"
-- TRANSLATORS: as ROUTES_ADD_TO_ROUTE, for a quest to pick up already put on the route; takes it back off
L["ROUTES_TAKE_OFF_ROUTE"] = "移出路线"
L["ROUTES_MIDDLE_CLICK_RESET_ZONE"] = "重置此区域"
-- TRANSLATORS: beside ROUTES_CLICK on the "…" marker's tooltip; the whole route shows until the map closes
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
-- TRANSLATORS: the menu of the world map's round button that hides or shows the route: its title, and the note under its switch
L["ROUTES_MAP_TOGGLE"] = "路线和目标"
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
-- TRANSLATORS: a choice under WAYPOINTS_SHOWN on the Quest Arrow's menu (no markers on the zone map), and the gray row in the Ignore sub-menu while nothing is ignored
L["ROUTES_MENU_NONE"] = "无"
-- TRANSLATORS: the Quest Arrow menu's row naming what a right-click on the arrow does
L["ROUTES_MENU_IGNORE_CURRENT"] = "忽略当前目标"
-- TRANSLATORS: the Quest Arrow menu's row naming what a middle-click on the arrow does
L["ROUTES_MENU_RESET_ZONE"] = "重置当前区域"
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
L["ROUTES_MENU_SHOWN_FLIGHTS"] = "飞行点"
L["ROUTES_MENU_SHOWN_PARTY"] = "队友的任务"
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
-- TRANSLATORS: a switch in the Quest Arrow menu's Arrow sub-menu, beside Quest Item Buttons
L["ROUTES_MENU_SHOWN_TARGET_BUTTON"] = "选中按钮"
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
	"我刚才想把 %s 分享给你，但没成功。如果需要，等你准备好时喊我一声，我再分享一次"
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
