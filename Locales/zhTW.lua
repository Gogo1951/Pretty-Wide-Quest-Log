local L = LibStub("AceLocale-3.0"):NewLocale("Pretty-Wide-Quest-Log", "zhTW")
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
	"版本 %s。設定（包括關閉此訊息的選項）位於 選項 > 插件 > Pretty Wide Quest Log。喜歡這個插件嗎？推薦給朋友，在 CurseForge 上收藏，或在 GitHub 上按 Star 吧。(="
L["CHAT_OPTIONS_IN_COMBAT"] = "基於安全考量，戰鬥中無法開啟設定介面。"
L["CHAT_KEY_BINDINGS_IN_COMBAT"] = "基於安全考量，戰鬥中無法開啟遊戲的按鍵設定。"
-- TRANSLATORS: the first %s is the game menu's Options label, the second its Key Bindings label, both from the client
L["KEY_BINDINGS_LOCATION"] =
	"開啟遊戲選單，點擊 %s，再點擊 %s，然後找到 Pretty Wide Quest Log 區塊。"
L["CHAT_QUESTIE_MISSING_FEATURES"] =
	"沒有 Questie 時，沒有任務路線和任務箭頭，任務地圖顯示的內容會變少，任務鏈和回報總計也會隱藏。請在插件列表中啟用 Questie 以顯示它們。"
L["CHAT_PREDECESSOR_LOADED"] =
	"Wide Quest Log Plus 也已啟用，兩者會互相搶奪任務日誌。請在插件列表中停用 Wide Quest Log Plus，然後重新載入介面。"

--------------------------------------------------------------------------------
-- Options: General Panel
--------------------------------------------------------------------------------

L["OPTIONS_RESET"] = "重設"
L["OPTIONS_DESCRIPTION"] =
	"寬版任務日誌與升級任務助手：一條串起你所選任務的任務路線、一個指向路徑點的箭頭，還有任務等級、標籤、獎勵、任務鏈、任務地圖，以及與隊伍分享任務。相容 Questie、Spoken、VoiceOver 和 ElvUI。"
L["ENABLE_WELCOME_MESSAGE"] = "啟用歡迎訊息"
L["ENABLE_WELCOME_MESSAGE_DESCRIPTION"] = "登入時顯示 Pretty Wide Quest Log 的歡迎訊息。"
L["OPTIONS_FEATURES_HEADER"] = "功能"
L["WIDE_QUEST_LOG"] = "寬版任務日誌"
L["FEATURE_WIDE_QUEST_LOG_DESCRIPTION"] =
	"將暴雪任務日誌換成寬版任務日誌，地圖就在旁邊。重新載入介面後生效。"
L["SHOW_EXPAND_ALL"] = "顯示全部展開和收合按鈕"
L["SHOW_EXPAND_ALL_DESCRIPTION"] =
	"在任務日誌的搜尋框旁新增一個按鈕，一次展開或收合所有區域。"
-- TRANSLATORS: the button SHOW_EXPAND_ALL adds to the quest log; opens every zone in the quest list, or closes them all
L["QUEST_LOG_EXPAND_ALL"] = "全部展開"
L["QUEST_LOG_COLLAPSE_ALL"] = "全部收合"
-- TRANSLATORS: a switch on the main page
L["QUEST_ROUTE"] = "任務路線"
L["QUEST_ARROW"] = "任務箭頭"
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["AUTOMATION"] = "自動化"
L["FEATURE_AUTOMATION_DESCRIPTION"] =
	'依"自動化"頁面的設定，替你接受任務、回報任務並選擇獎勵。關閉後，每次點擊都由你自己來。'
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["GROUP_QUESTING"] = "組隊解任務"
L["FEATURE_GROUP_QUESTING_DESCRIPTION"] =
	'分享、通報和一起解任務，依"組隊解任務"頁面的設定進行。'
-- TRANSLATORS: the page's name in the list of pages; TAB_QUESTS_TITLE is the title at its top
L["TAB_QUESTS"] = "任務"
L["TAB_QUESTS_TITLE"] = "可接任務"
L["QUEST_LEVELS_HEADER"] = "任務等級"
-- TRANSLATORS: the first %d is your level, then the lowest and the highest quest level that show
L["QUEST_LEVELS_RANGE"] = "你 %d 級時，就是 %d 級到 %d 級的任務。"
L["YOUR_ROUTE_HEADER"] = "你的路線"
L["TAB_MAPS"] = "地圖"
L["ZONE_MAP_HEADER"] = "區域地圖"
L["OTHER_MAPS_HEADER"] = "其他地圖"
L["TAB_AUTOMATION_DESCRIPTION"] = "插件替你點擊的操作。"
L["ENABLE_AUTOMATION"] = "啟用自動化"
L["ENABLE_AUTOMATION_DESCRIPTION"] = "關閉後，每次點擊都由你自己來。下方的選擇會保留。"
L["AUTOMATION_HOLD_SHIFT"] = "與任務NPC交談時按住Shift即可自己操作。"
L["TAB_GROUP_QUESTING_DESCRIPTION"] = "和朋友一起解任務。"
L["ENABLE_GROUP_QUESTING"] = "啟用組隊解任務"
L["ENABLE_GROUP_QUESTING_DESCRIPTION"] = "開啟或關閉此頁面上的所有功能。"
L["QUEST_TOOLTIPS"] = "任務滑鼠提示"
L["FEATURE_QUEST_TOOLTIPS_DESCRIPTION"] =
	"將Questie加入怪物、物件、物品和地圖圖示滑鼠提示中的任務行，依任務箭頭列出路徑點的方式排列，並在每個目標下顯示隊友的進度。關閉後顯示Questie自己的任務行。"
-- TRANSLATORS: Maps is the page named TAB_MAPS
L["FEATURE_QUEST_ROUTE_DESCRIPTION"] =
	'每個目標一個標記，依完成順序連成一條路線。顯示在哪裡可在"地圖"頁面設定。'
L["FEATURE_QUEST_ARROW_DESCRIPTION"] =
	"在畫面上顯示一個箭頭，即任務箭頭，指向路線上的下一個路徑點，並列出要在那裡完成的任務和目標。預設在團隊和副本中隱藏。開啟時會隱藏暴雪的任務追蹤器。"
L["RELOAD_PROMPT"] = "Pretty Wide Quest Log 需要重新載入介面才能切換任務日誌。現在重新載入嗎？"
L["OPTIONS_KEY_BINDINGS_HEADER"] = "按鍵設定"
L["OPTIONS_KEY_SET"] = "設定按鍵"
L["OPTIONS_KEY_SET_DESCRIPTION"] = "開啟遊戲的按鍵設定，Pretty Wide Quest Log 在其中有自己的區塊。"

--------------------------------------------------------------------------------
-- Options: Automation Panel
--------------------------------------------------------------------------------

L["PICK_BEST_REWARD"] = "選擇最佳獎勵"
L["PICK_BEST_REWARD_DESCRIPTION"] =
	"如果你使用 Pawn，就選它認為是提升的獎勵，否則選售價最高的那個。點擊其他獎勵即可改選。"
L["AUTO_ACCEPT"] = "接受任務"
-- TRANSLATORS: Quests is the page named TAB_QUESTS
L["AUTO_ACCEPT_DESCRIPTION"] = '接受你在"任務"頁面選擇的等級和類型的任務。其餘的等你處理。'
L["AUTO_TURN_IN"] = "回報任務"
L["AUTO_TURN_IN_DESCRIPTION"] =
	"回報你已完成的任務。有獎勵可選，或需要花費金幣或製作材料的任務會等你處理。"

--------------------------------------------------------------------------------
-- Options: Group Questing Panel
--------------------------------------------------------------------------------

L["SHARE_ON_PICK_UP"] = "分享接受的任務"
L["SHARE_ON_PICK_UP_DESCRIPTION"] = "在隊伍中時，把你接受的任務分享給還沒有該任務的隊友。"
-- TRANSLATORS: the first %s is the quest's name, the second the party members' names, joined by LIST_SEPARATOR
L["SHARE_ON_PICK_UP_PRINT"] = "已將%s分享給%s。"
L["ZONE_SHARE_OFFERS"] = "告訴我新隊友需要什麼"
L["ZONE_SHARE_OFFERS_DESCRIPTION"] =
	"有人加入時，告訴你在這裡的任務中有多少個是對方用得上的。"
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "立即播放這個音效，無論音效是否開啟。"
L["SAMPLE_EXAMPLE"] = "範例"
L["SAMPLE_QUEST_LOADING"] = "正在載入任務ID：%d"
L["DUNGEON_ANNOUNCE"] = "通報地城任務"
L["DUNGEON_ANNOUNCE_DESCRIPTION"] = "進入地城時，告訴隊友你在其中有哪些任務。"
L["DUNGEON_SHARE"] = "分享地城任務"
L["DUNGEON_SHARE_DESCRIPTION"] = "進入地城時，把該地城的任務分享給隊伍。"
-- TRANSLATORS: the heading line above the quest lines; %s is the dungeon
L["DUNGEON_MISSED_QUESTS"] = "%s錯過的任務"
-- TRANSLATORS: one line per quest: the quest's link, who gives it, then the zone they stand in
L["DUNGEON_MISSED_QUEST"] = "%s，由%s發布，位於%s。"
-- TRANSLATORS: as DUNGEON_MISSED_QUEST, when the zone isn't known
L["DUNGEON_MISSED_QUEST_NO_ZONE"] = "%s，由%s發布。"
-- TRANSLATORS: %s is the quest's line, DUNGEON_MISSED_QUEST or just the quest's link; used when the quest can be shared
L["DUNGEON_MISSED_SHARABLE"] = "%s（可分享）"
-- TRANSLATORS: a switch on the Group Questing page, and in the Quest Arrow menu's Plan sub-menu
L["PARTY_QUESTS"] = "隊友的任務"
L["PARTY_QUESTS_DESCRIPTION"] = "把隊友有而你沒有的任務加入你的路線。"
L["GROUP_UP"] = "與隊伍會合"
L["GROUP_UP_DESCRIPTION"] =
	"當同區域的隊友不在你的小地圖範圍內時，任務箭頭會引導你們會合。"

--------------------------------------------------------------------------------
-- Options: Maps Panel
--------------------------------------------------------------------------------

L["TAB_WAYPOINT_MARKERS_DESCRIPTION"] =
	"區域地圖上每個任務目標和回報地點各一個標記，取代成堆的任務圖示。"
L["ROUTES_NEED_QUESTIE"] = "Questie 已關閉，因此沒有可顯示的路線。請在插件列表中啟用 Questie。"
-- TRANSLATORS: %s is QUEST_ROUTE
L["MAPS_ROUTE_OFF"] = "%s已關閉，因此這些設定不會生效。開關在 Pretty Wide Quest Log 頁面上。"
L["SHOW_MINIMAP_MARKERS"] = "在小地圖上顯示路徑點標記"
L["SHOW_MINIMAP_MARKERS_DESCRIPTION"] =
	"在小地圖上為路線的每個路徑點放置一個小標記，位於 Questie 圖示旁邊。將滑鼠游標停在標記上可查看其任務。"
L["FULL_SIZE_MAP"] = "以最大尺寸開啟區域地圖"
L["FULL_SIZE_MAP_DESCRIPTION"] = "以最大化狀態開啟區域地圖，讓路線有足夠空間。"
L["HIDE_PLANNED_MARKERS"] = "隱藏暫時無法完成的路徑點"
L["HIDE_PLANNED_MARKERS_DESCRIPTION"] =
	"隱藏暫時還不能接取的任務的標記，以及這些任務的目標和回報地點的標記。"
-- TRANSLATORS: a setting on the Maps page, and the Quest Arrow menu's row whose sub-menu picks the same thing
L["WAYPOINTS_SHOWN"] = "在區域地圖上顯示"
L["WAYPOINTS_SHOWN_DESCRIPTION"] = "區域地圖繪製多少路線。"
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu; %d is how many waypoints, 5, 10 or 20
L["WAYPOINTS_SHOWN_NEXT"] = "接下來 %d 個目標"
L["WAYPOINTS_SHOWN_ALL"] = "完整路線"
L["SHOW_WIDE_MAP_MARKERS"] = "在大陸和世界地圖上顯示路徑點標記"
L["SHOW_WIDE_MAP_MARKERS_DESCRIPTION"] =
	"在大陸和世界地圖上為每個目標和回報地點放置一個標記，取代 Questie 的圖示。關閉後會在那裡改為顯示 Questie 的圖示。"

--------------------------------------------------------------------------------
-- Options: Quests Panel
--------------------------------------------------------------------------------

-- TRANSLATORS: the %s are QUEST_ROUTE and QUEST_ARROW
L["QUESTS_ROUTE_OFF"] =
	"%s和%s已關閉，因此這些設定不會生效。開關在 Pretty Wide Quest Log 頁面上。"
-- TRANSLATORS: as QUESTS_ROUTE_OFF, while Accept Quests (AUTO_ACCEPT) is on
L["QUESTS_ROUTE_OFF_ACCEPT"] =
	'%s和%s已關閉，因此只有"接受任務"會使用這裡的等級和類型。開關在 Pretty Wide Quest Log 頁面上。'
-- TRANSLATORS: a popup with an Okay button each time Plan Ahead (PLAN_AHEAD_ZONE) is chosen
L["PREDICTIVE_ROUTES_POPUP"] =
	"提示！提前規劃會預先安排整個區域，所以你的地圖看起來可能有點亂。但亂中有序！跟著任務箭頭走，少跑路，多拿經驗。(="
-- TRANSLATORS: a switch on the Quests page, and in the Quest Arrow menu's Plan sub-menu
L["SHOW_FLIGHT_PATHS"] = "未發現的飛行點"
L["SHOW_FLIGHT_PATHS_DESCRIPTION"] = "把你還沒交談過的飛行管理員加入路線。"
L["LOCAL_ESCORT_QUESTS"] = "護送任務"
L["LOCAL_ESCORT_QUESTS_DESCRIPTION"] = "一路保護 NPC，耗時且常需隊伍。"
L["LOCAL_OTHER_ZONE_QUESTS"] = "目標在其他區域"
L["LOCAL_OTHER_ZONE_QUESTS_DESCRIPTION"] = "有目標或回報地點在目前區域之外的任務。"
L["LOCAL_QUEST_LEVEL"] = "最低任務等級"
L["LOCAL_QUEST_LEVEL_DESCRIPTION"] =
	'比你低這麼多級以上的任務不計入。"無限制"也包含灰色任務，以 Questie 顯示的為準。'
L["LOCAL_HIGHEST_QUEST_LEVEL"] = "最高任務等級"
L["LOCAL_HIGHEST_QUEST_LEVEL_DESCRIPTION"] =
	"比你高出這麼多級以上的任務會在地圖上顯示為灰色，並標出它們加入路線的等級，這樣路線不會帶你去仍然太難的任務。"
-- TRANSLATORS: %d is a number of levels, 3, 6 or 9, above or below the player's own
L["LOCAL_LEVELS_ABOVE"] = "比你高 %d 級"
-- TRANSLATORS: Highest Quest Level's choice that leaves off every quest above the player's own level
L["LOCAL_LEVELS_YOUR_LEVEL"] = "你的等級"
L["LOCAL_LEVELS_BELOW"] = "比你低 %d 級"
-- TRANSLATORS: Lowest Quest Level's choice that leaves no quest off for being too low, gray ones included
L["LOCAL_LEVELS_NO_LIMIT"] = "無限制"
L["WHAT_TO_ROUTE_DESCRIPTION"] =
	"任務日誌裡的任務總在路線上；這些設定選擇路線引導你去接什麼。"
L["PLAN_AHEAD_HEADER"] = "提前規劃"
L["PLAN_AHEAD_DESCRIPTION"] = "路線向前尋找可接任務的範圍。"
-- TRANSLATORS: Plan Ahead's three choices, also the choices under ROUTES_MENU_ROUTE_HEADER on the Quest Arrow's menu
L["PLAN_AHEAD_YOURS"] = "僅我的任務"
L["PLAN_AHEAD_NEARBY"] = "加上附近可接任務"
-- TRANSLATORS: the choice that plans the whole zone ahead
L["PLAN_AHEAD_ZONE"] = "區域內所有任務"
L["QUEST_TYPES_HEADER"] = "任務類型"
-- TRANSLATORS: added to the end of each Quest Types switch's tooltip, but Objectives in Another Zone's
L["QUEST_TYPES_UNCHECKED"] = "未勾選時，它們也會從地圖上消失。"
-- TRANSLATORS: added to the end of that one switch's tooltip
L["OTHER_ZONE_UNCHECKED"] = "未勾選時，它們仍會以灰色顯示在地圖上，並註明原因。"
-- TRANSLATORS: Era and Forever call quests with tag 1 Elite; TBC and later call them Group (PICK_UP_GROUP)
L["PICK_UP_ELITE"] = "精英任務"
-- TRANSLATORS: the tooltip of PICK_UP_ELITE and PICK_UP_GROUP; One is a quest
L["PICK_UP_ELITE_DESCRIPTION"] = "與你同級的單人可解。高 4 級的可能需要一兩個朋友。"
L["PICK_UP_GROUP"] = "組隊任務"
L["PICK_UP_PVP"] = "PvP 任務"
L["PICK_UP_PVP_DESCRIPTION"] = "與其他玩家戰鬥，或前往戰場。"
L["PICK_UP_DUNGEON"] = "地城任務"
-- TRANSLATORS: PICK_UP_DUNGEON on games with heroic dungeons (TBC and later)
L["PICK_UP_DUNGEON_HEROIC"] = "地城和英雄任務"
L["PICK_UP_RAID"] = "團隊副本任務"
L["PICK_UP_INSTANCE_DESCRIPTION"] = "顯示去哪裡接取。目標在副本裡面。"

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "幫助 Pretty Wide Quest Log 升級"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"這個插件由熱愛這款遊戲、希望讓每個人都玩得盡可能開心的玩家打造。我們永遠不會請求捐款。真正的滿足感來自知道我們的努力讓你的遊戲體驗更好一點。如果真是如此，我們很想聽你說說！"
L["OPTIONS_LEVEL_UP_WAYS"] = "以下是你可以幫助我們接觸更多玩家的幾種方式。"
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• 分享意見：發現錯誤或有新點子？請在 Discord 上告訴我們。你的意見能幫助我們改進插件，也隨時歡迎提交拉取請求。"
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• 告訴朋友：認識可能會喜歡這個插件的人嗎？告訴他們吧。口碑能幫助更多玩家發現優秀的插件。"
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• 在 CurseForge 上收藏：開啟下方的 CurseForge 連結，登入後點擊下載按鈕下方的星號。收藏能幫助更多玩家發現這個插件。"
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• 在 GitHub 上按 Star：開啟下方的 GitHub 連結，登入後點擊右上角的 Star。星號能幫助專案取得更多免費開發者工具的資格。"
L["OPTIONS_LEVEL_UP_THANKS"] = "感謝你選擇 Pretty Wide Quest Log！"
L["OPTIONS_FEEDBACK"] = "意見回饋與支援"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "意見回饋與支援連結"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "要複製連結，請點擊連結框，然後按 Ctrl+A 和 Ctrl+C。"
L["OPTIONS_VERSION"] = "版本 %s"

--------------------------------------------------------------------------------
-- Quest Log Window
--------------------------------------------------------------------------------

-- TRANSLATORS: each QUEST_SUFFIX_* is one letter shown after a quest's level, as in [40D]
L["QUEST_SUFFIX_DUNGEON"] = "副"
L["QUEST_SUFFIX_RAID"] = "團"
L["QUEST_SUFFIX_PVP"] = "戰"
L["QUEST_SUFFIX_GROUP"] = "組"
L["QUEST_SUFFIX_ELITE"] = "精"
L["QUEST_ID"] = "任務ID %d"
-- TRANSLATORS: a quest reward choice's tooltip line, under the item; it has the coin that marks the choice worth the most at a vendor
L["REWARD_SELLS_MOST"] = "這些獎勵中售價最高。"
L["REWARD_HONOR"] = "榮譽："
-- TRANSLATORS: over the items a later quest in a chain may reward; it isn't known whether they're all given or one is chosen
L["REWARD_POSSIBLE"] = "可能的獎勵："
-- TRANSLATORS: the first %d is this quest's step in its chain and the second is how many steps the chain has
L["QUEST_CHAIN_PROGRESS"] = "任務鏈（%d/%d）"
-- TRANSLATORS: a quest in the chain's dropdown: %s is its name, the first %d its step and the second how many steps the chain has
L["QUEST_CHAIN_PART"] = "%s（%d/%d）"
-- TRANSLATORS: in the menu of a quest in the chain: a quest already handed in
L["QUEST_CHAIN_TURNED_IN"] = "已回報"
-- TRANSLATORS: %s is the time left as the game writes it, such as "3 Hr 12 Min"
L["DAILY_RESET"] = "每日任務將在 %s 後重置。"
-- TRANSLATORS: a row in the menu that opens on hovering a Quest ID; shows the quest's Wowhead address to copy
L["WOWHEAD_LINK_ACTION"] = "取得 Wowhead 連結"
L["WOWHEAD_LINK_COPY"] = "按 Ctrl+C（Mac 上為 Cmd+C）複製 Wowhead 連結。"
-- TRANSLATORS: in the quest list's place while the search box over it matches no quest
L["QUEST_LOG_SEARCH_NONE"] = "沒有符合的任務。"
L["HIDE_MAP"] = "隱藏地圖"
-- TRANSLATORS: a menu row on a quest giver on the quest log's map, and on a world map marker, with one quest to pick up; hides the quest from the maps and the route
L["HIDE_QUEST"] = "隱藏任務"
-- TRANSLATORS: as HIDE_QUEST, a row for each quest when there are several to pick up; %s is a quest's name
L["HIDE_QUEST_NAMED"] = "隱藏%s"
-- TRANSLATORS: a row in the quest log map's zone menu and the world map button's menu; brings back the zone's quests hidden with HIDE_QUEST
L["RESTORE_HIDDEN_QUESTS"] = "恢復隱藏的任務"
L["ZONE_INFO_QUESTS"] = "可接任務"
-- TRANSLATORS: Zone Info's Quests to Pick Up heading; %s is the zone the box shows, from the client
L["ZONE_INFO_QUESTS_OUTSIDE"] = "%s以外的可接任務"
L["ZONE_INFO_ITEMS"] = "需要帶的東西"
-- TRANSLATORS: Zone Info's Things to Bring heading; %s is the zone the box shows, from the client
L["ZONE_INFO_ITEMS_TO"] = "帶到%s的東西"
L["ZONE_INFO_BACK"] = "返回任務"
-- TRANSLATORS: the header of the menu that opens from the zone's name over the quest log's map
L["ZONE_INFO_MENU_TITLE"] = "地圖"
L["ZONE_INFO_ASK"] = "請求分享"
L["ZONE_INFO_ASK_DESCRIPTION"] =
	"把這裡可分享的任務寫進你的聊天框；若你在 4 號頻道（尋求組隊），就寫在該頻道。按 Enter 前不會送出任何內容。"
-- TRANSLATORS: %s is quest links, or names in brackets, joined by LIST_SEPARATOR; it's written into the chat box, never sent
L["ZONE_INFO_ASK_MESSAGE"] = "有人能分享%s嗎？"
-- TRANSLATORS: %s is a quest giver's name
L["ZONE_INFO_GIVER"] = "由%s發布"
-- TRANSLATORS: where a quest giver stands: map coordinates ("55,52"), then the zone
L["ZONE_INFO_GIVER_PLACE"] = "%s，%s"
L["ZONE_INFO_SHAREABLE"] = "可分享"
L["ZONE_INFO_NOT_SHAREABLE"] = "不可分享"
-- TRANSLATORS: a heading in an item's menu on Things to Bring; the quests that need the item are listed under it
L["ZONE_INFO_NEEDED_FOR"] = "需要它的任務"
L["ZONE_INFO_LINK_ITEM"] = "在聊天中連結"
L["ZONE_INFO_IN_BAGS"] = "背包中"
L["ZONE_INFO_IN_BANK"] = "銀行中"
L["ZONE_INFO_MENU_QUEST"] = "此任務"
L["ZONE_INFO_MENU_HERE"] = "你所在的位置"
L["ZONE_INFO_MENU_LOG"] = "你的任務"
L["ZONE_INFO_MENU_AVAILABLE"] = "適合你的任務最多"
L["ZONE_INFO_NO_QUESTS"] = "其他區域沒有可接取的任務。"
L["ZONE_INFO_NO_ITEMS"] = "沒有需要購買或帶上的東西。"
L["ZONE_INFO_WORKING"] = "正在讀取任務..."
-- TRANSLATORS: %d is the item's ID, shown until the client has loaded the item's name
L["ZONE_INFO_ITEM_LOADING"] = "正在載入物品ID：%d"
L["ZONE_INFO_NEEDS_QUESTIE"] = "啟用 Questie 以查看這裡的內容。"
-- TRANSLATORS: %s is an amount of experience with its thousands separators, such as "12,345"
L["TURN_IN_XP"] = "%s 經驗"
-- TRANSLATORS: the Turn-In line's XP with its share of the player's current level; %s is the XP as in TURN_IN_XP, %d the whole percent, and %% a literal percent sign
L["TURN_IN_XP_LEVEL_SHARE"] = "%s 經驗（一級的 %d%%）"
L["TURN_IN_SEPARATOR"] = " / "
-- TRANSLATORS: %s is TURN_IN_XP and the money, joined by TURN_IN_SEPARATOR, such as "12,345 XP / 5g 12s"
L["TURN_IN_SUMMARY"] = "回報：%s"
L["TURN_IN_TOOLTIP"] = "可以回報"
-- TRANSLATORS: a row in the menu that opens on hovering the quest log's resize grip, beside ROUTES_CLICK_DRAG
L["RESIZE_ACTION"] = "調整任務日誌大小"
-- TRANSLATORS: on a zone name in the quest log; the first %d is how many of the zone's quests are ready to turn in, the second all its quests
L["ZONE_READY_COUNT"] = "%d / %d"

--------------------------------------------------------------------------------
-- Zone Sharing
--------------------------------------------------------------------------------

L["SHARE_QUESTS"] = "分享任務"
L["SHARE_ZONE_QUESTS_TOOLTIP"] =
	"把本區域中遊戲允許分享、且有隊友還沒有的任務提供給隊伍，每 %d 秒一個。"
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_ONE"] = "正在分享 %s 的 1 個任務。"
-- TRANSLATORS: %d is how many quests, %s is the zone, and the last %d is the seconds between shares
L["CHAT_SHARING_ZONE"] = "正在分享 %d 個任務，來自 %s，每 %d 秒一個。"
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_NONE"] = "%s 中沒有可以分享的任務。"
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_PARTY_HAS"] = "你的隊伍已經擁有你在 %s 的所有任務。"
-- TRANSLATORS: %s is the zone; printed when new party members are missing 1 of your quests there
L["CHAT_ZONE_SHARE_NOTICE_ONE"] = "你有 1 個可分享的 %s 任務，你的隊伍可能需要。"
-- TRANSLATORS: %d is how many quests, %s is the zone; printed when new party members are missing them
L["CHAT_ZONE_SHARE_NOTICE"] = "你有 %d 個可分享的 %s 任務，你的隊伍可能需要。"

--------------------------------------------------------------------------------
-- Waypoint Markers, Quest Route and the Quest Arrow
--------------------------------------------------------------------------------

L["ROUTES_ARRIVED"] = "已到達"
-- TRANSLATORS: where the Quest Arrow would be while its waypoint is on another continent
L["ROUTES_OTHER_MAP"] = "路徑點在另一塊大陸上"
L["ROUTES_OBJECTIVE_AREA"] = "目前目標範圍"
L["ROUTES_DUNGEON_OBJECTIVES"] = "地城目標"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when an objective there can be done nowhere else on the route
L["ROUTES_AREA_FINISH"] = "完成這裡再繼續"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when the route passes more of these mobs or objects later
L["ROUTES_AREA_MORE"] = "路線後面還有這些"
-- TRANSLATORS: heads the one line under the Quest Arrow's list naming where the route goes after this area
L["ROUTES_NEXT_OBJECTIVE"] = "下一個目標"
-- TRANSLATORS: heads the dimmed objectives the player is passing through, planned for later on the route
L["ROUTES_WHILE_HERE"] = "順路可做"
-- TRANSLATORS: heads the quests on a ticking clock under the Quest Arrow, a quest timer or an item that runs out
L["ROUTES_TIMED_QUESTS"] = "限時任務"
-- TRANSLATORS: printed to chat after "PWQL //" when a timed quest has 5 minutes left; %s is the quest's link
L["TIMER_WARNING_FIVE"] = "%s剩餘5分鐘。"
-- TRANSLATORS: as TIMER_WARNING_FIVE, at 1 minute left
L["TIMER_WARNING_ONE"] = "%s剩餘1分鐘。"
-- TRANSLATORS: %d is a distance in yards
L["ROUTES_YARDS"] = "%d碼"
-- TRANSLATORS: ROUTES_YARDS for a distance of exactly 1
L["ROUTES_YARD"] = "%d碼"
-- TRANSLATORS: %d is how many more quests the Quest Arrow has at this waypoint than it lists
L["ROUTES_MORE_TASKS"] = "此處還有 +%d 個"
L["ROUTES_TURN_IN"] = "回報任務"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_TURN_IN_QUEST"] = "回報 %s"
-- TRANSLATORS: as ROUTES_TURN_IN_QUEST, for a turn-in planned ahead on the route, one that can't be handed in yet
L["ROUTES_FUTURE_TURN_IN_QUEST"] = "完成後回報 %s"
L["ROUTES_PICK_UP"] = "接受任務"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_PICK_UP_QUEST"] = "接受 %s"
L["ROUTES_FLIGHT_PATH"] = "取得飛行點"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_FLIGHT_PATH_FROM"] = "從%s處取得飛行點"
-- TRANSLATORS: first %s is the flight master's name, such as "Omusa Thunderhorn"; second is where the flight lands, as the flight map names it, such as "Camp Taurajo"
L["ROUTES_FLY_FROM"] = "與%s交談，飛往%s"
-- TRANSLATORS: %s is where a city's gate leads, the zone around it, the city itself or a zone past it, such as "Durotar", "Orgrimmar" or "The Barrens"
L["ROUTES_EXIT_TO"] = "前往%s"
-- TRANSLATORS: the waypoint at the way into a cave, mine, crypt or tunnel, and the one coming out of it again
L["ROUTES_CAVE_IN"] = "前往洞穴入口"
L["ROUTES_CAVE_OUT"] = "離開洞穴"
-- TRANSLATORS: either of those waypoints, named in a menu and in "Ignoring %s until you reset the zone."
L["ROUTES_MENU_CAVE"] = "洞穴入口"
-- TRANSLATORS: under a quest to pick up on the world map, why the route doesn't go there
L["ROUTES_OFF_ROUTE_ELSEWHERE"] = "通往其他區域，不在路線上"
L["ROUTES_OFF_ROUTE_LOG_FULL"] = "任務日誌已滿，不在路線上"
L["ROUTES_OFF_ROUTE_FAR"] = "距離太遠，不在路線上"
-- TRANSLATORS: %d is the player level at which the quest goes on the route
L["ROUTES_OFF_ROUTE_LEVEL"] = "%d 級時加入路線"
L["ROUTES_OFF_ROUTE_XP"] = "路程經驗太少，不在路線上"
-- TRANSLATORS: under a quest to pick up on the map of a zone you are not in; a right-click puts it on the route for when you get there
L["ROUTES_OFF_ROUTE_ZONE"] = "其他區域，尚未加入路線"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"; over a quest's objectives planned before it's picked up
L["ROUTES_AFTER_PICK_UP"] = "接受 %s 後"
-- TRANSLATORS: %s is the quest's title with its level; under a quest to pick up once another is turned in
L["ROUTES_AFTER_TURN_IN"] = "回報 %s 後"
-- TRANSLATORS: as ROUTES_AFTER_PICK_UP, for a party member's quest planned ahead, one you don't have
L["ROUTES_AFTER_PARTY_PICK_UP"] = "隊友接受 %s 後"
-- TRANSLATORS: as ROUTES_AFTER_TURN_IN, for a party member's quest
L["ROUTES_AFTER_PARTY_TURN_IN"] = "隊友回報 %s 後"
L["ROUTES_CORPSE"] = "跑回你的屍體處"
-- TRANSLATORS: heads the list of NPCs, mobs and objects found at a route waypoint
L["ROUTES_LOOK_FOR"] = "尋找"
-- TRANSLATORS: the title of a map marker's menu when every quest at the waypoint is a pick-up, or every one a turn-in; Future is one that can't be done yet
L["ROUTES_GROUP_PICK_UP"] = "接取任務"
L["ROUTES_GROUP_FUTURE_PICK_UP"] = "稍後接取任務"
L["ROUTES_GROUP_TURN_IN"] = "回報任務"
L["ROUTES_GROUP_FUTURE_TURN_IN"] = "稍後回報任務"
-- TRANSLATORS: %s is who to find at the waypoint, such as "Captain Grayson"
L["ROUTES_LOOK_FOR_NAMED"] = "尋找%s"
-- TRANSLATORS: the title of the "…" marker's menu where the zone map stops drawing the route; in ROUTES_MORE_WAYPOINTS, %d is how many waypoints it hides
L["ROUTES_MORE_WAYPOINT"] = "還有 1 個路徑點"
L["ROUTES_MORE_WAYPOINTS"] = "還有 %d 個路徑點"
-- TRANSLATORS: Show on Zone Map is WAYPOINTS_SHOWN, and Maps is the page named TAB_MAPS
L["ROUTES_MORE_WAYPOINTS_DESCRIPTION"] =
	'懸停時顯示的其餘路線。在設定介面的地圖中，用"在區域地圖上顯示"設定地圖繪製多少個。'
L["ROUTES_CLICK_DRAG"] = "拖曳"
L["ROUTES_CLICK_RIGHT"] = "右鍵點擊"
L["ROUTES_CLICK_LEFT"] = "左鍵點擊"
L["ROUTES_CLICK_MIDDLE"] = "中鍵點擊"
-- TRANSLATORS: two ways to use a quest item: the first %s is ROUTES_CLICK_LEFT, the second the key the player bound, such as "F"
L["ROUTES_CLICK_OR_KEY"] = "%s或%s"
-- TRANSLATORS: beside ROUTES_CLICK_LEFT, or ROUTES_CLICK_OR_KEY with a key bound, on a Quest Arrow item button's tooltip
L["ROUTES_CLICK_USE_ITEM"] = "使用物品"
-- TRANSLATORS: the key binding's name in the game's Key Bindings list, under the add-on's name
L["BINDING_USE_QUEST_ITEM"] = "使用任務物品"
L["ROUTES_DRAG_MOVE"] = "移動任務箭頭"
L["ROUTES_RIGHT_CLICK_IGNORE_WAYPOINT"] = "忽略此路徑點"
-- TRANSLATORS: right-clicking a map marker for one objective, which leaves it off the route or puts it back
L["ROUTES_RIGHT_CLICK_IGNORE"] = "忽略此目標"
L["ROUTES_RIGHT_CLICK_UNIGNORE"] = "恢復到路線"
-- TRANSLATORS: alone or beside ROUTES_CLICK_RIGHT, on Zone Info and on a map marker for a quest to pick up; puts the quest on the route
L["ROUTES_ADD_TO_ROUTE"] = "加入路線"
-- TRANSLATORS: as ROUTES_ADD_TO_ROUTE, for a quest to pick up already put on the route; takes it back off. Also on the quest list's right-click menu, for a quest on the route
L["ROUTES_TAKE_OFF_ROUTE"] = "移出路線"
-- TRANSLATORS: beside ROUTES_CLICK_MIDDLE, on a world map marker's menu and the Quest Arrow's
L["ROUTES_MIDDLE_CLICK_RESET_ZONE"] = "重設此區域"
-- TRANSLATORS: a row in the "…" marker's menu; the whole route shows until the map closes
L["ROUTES_CLICK_SHOW_ROUTE"] = "顯示完整路線"
-- TRANSLATORS: the rows of a zone's list on the continent and world maps, each with how many quests to pick up there have that level color (as WoW colors quests by level) on the right
L["ROUTES_ZONE_AVAILABLE_RED"] = "可接的紅色任務"
L["ROUTES_ZONE_AVAILABLE_ORANGE"] = "可接的橙色任務"
L["ROUTES_ZONE_AVAILABLE_YELLOW"] = "可接的黃色任務"
L["ROUTES_ZONE_AVAILABLE_GREEN"] = "可接的綠色任務"
L["ROUTES_ZONE_AVAILABLE_GRAY"] = "可接的灰色任務"
-- TRANSLATORS: the zone menu's row counting the group, dungeon and raid quests to pick up, on the continent and world maps
L["ROUTES_ZONE_AVAILABLE_GROUP"] = "可接的組隊、地城和團隊副本任務"
-- TRANSLATORS: the heading over the player's objectives in a zone, on the continent and world maps
L["ROUTES_ZONE_OBJECTIVES"] = "目前目標"
-- TRANSLATORS: under a zone's objectives, past the first few; %d is how many more it holds
L["ROUTES_ZONE_MORE"] = "還有 +%d 個"
-- TRANSLATORS: %s is one or more quest links or waypoint names, joined by LIST_SEPARATOR
L["ROUTES_SKIPPED"] = "忽略 %s，直到重設區域。"
-- TRANSLATORS: the heading line when several are ignored at once; each follows on its own line
L["ROUTES_SKIPPED_LIST"] = "在重設區域之前忽略以下內容。"
-- TRANSLATORS: on the world map while the route is planned again after clicks on its markers
L["ROUTES_REROUTING"] = "正在重新規劃路線..."
-- TRANSLATORS: the note under the switch in the menu of the world map's round button, which hides or shows the route and its objectives
L["ROUTES_MAP_TOGGLE_NOTE"] = "隱藏後，改為顯示Questie自己的圖示。"
-- TRANSLATORS: a switch in the menu of the world map's route button, on a zone's map; ROUTES_MENU_ON or ROUTES_MENU_OFF beside it
L["ROUTES_MAP_ZONE_MAPS"] = "區域地圖"
-- TRANSLATORS: the same switch on a continent's or the world's map
L["ROUTES_MAP_WORLD_MAPS"] = "大陸和世界地圖"
L["ROUTES_ZONE_RESET"] = "區域已重設。在此忽略的目標已回到路線上。"
L["ROUTES_GROUP_LEFT_CLEARED"] = "已離開隊伍。已忽略的隊伍目標和隊友已回到路線上。"
-- TRANSLATORS: %s is a party member's name, or a list of them
L["ROUTES_MEMBER_LEFT_CLEARED"] = "%s 已離開隊伍。為其忽略的目標已回到路線上。"
-- TRANSLATORS: rows on the Quest Arrow's menu that each open a sub-menu of its switches
L["ROUTES_MENU_SECTION_ROUTE"] = "規劃"
L["ROUTES_MENU_SECTION_SHOW"] = "箭頭"
-- TRANSLATORS: the label over the switches under the Plan Ahead choices, in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_SECTION_ALSO_ROUTE"] = "同時包含"
-- TRANSLATORS: the Quest Arrow menu's row that opens its ignore list, with how many are ignored once any are
L["ROUTES_MENU_IGNORED"] = "忽略"
-- TRANSLATORS: the label over the Plan Ahead choices in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_ROUTE_HEADER"] = "路線"
-- TRANSLATORS: a switch in the Quest Arrow menu's Arrow sub-menu: the dimmed Next Objective line under the arrow
L["ROUTES_MENU_SHOWN_NEXT"] = "後續目標"
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu (no markers on the zone map), and the gray row in the Ignore sub-menu while nothing is ignored
L["ROUTES_MENU_NONE"] = "無"
-- TRANSLATORS: the Quest Arrow menu's row naming what a right-click on the arrow does
L["ROUTES_MENU_IGNORE_CURRENT"] = "忽略目前目標"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_TURN_IN"] = "回報 %s"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_PICK_UP"] = "接受 %s"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_MENU_FLIGHT_PATH"] = "%s飛行點"
-- TRANSLATORS: %s is where the flight lands, such as "Camp Taurajo"
L["ROUTES_MENU_FLY"] = "飛往%s"
-- TRANSLATORS: %s is where a city's gate leads, such as "Durotar"
L["ROUTES_MENU_EXIT"] = "通往%s"
L["ROUTES_MENU_ON"] = "開啟"
L["ROUTES_MENU_OFF"] = "關閉"
-- TRANSLATORS: beside Arrow on the Quest Arrow's menu, how many of its switches are on; %d is the count
L["ROUTES_MENU_COUNT_ON"] = "%d 開啟"
-- TRANSLATORS: the same, for the switches that are off
L["ROUTES_MENU_COUNT_OFF"] = "%d 關閉"
L["ROUTES_MENU_OUT_OF_ZONE"] = "不在本區域"
L["ROUTES_MENU_NO_QUESTIE"] = "無 Questie"
L["ROUTES_MENU_OFFLINE"] = "離線"
L["ROUTES_MENU_SHOWN_DISTANCE"] = "到下一個目標的距離"
L["ROUTES_MENU_SHOWN_QUESTS"] = "任務與目標"
L["ROUTES_MENU_SHOWN_ITEM_BUTTONS"] = "任務物品按鈕"
L["ROUTES_MENU_OPTIONS"] = "顯示選項"
-- TRANSLATORS: printed after "PWQL //" when nothing is left on the route in a zone; %s is the zone
L["ROUTES_ZONE_DONE"] = "%s已完成。接取更多任務以繼續路線。"
-- TRANSLATORS: under the Quest Arrow when only turn-ins are left, all in the town the Hearthstone goes to; %s is that town
L["ROUTES_HEARTH_TO"] = "爐石回到%s"
-- TRANSLATORS: %s is a party member's name; On or Off shows beside it
L["ROUTES_MENU_MEMBER_OBJECTIVES"] = "%s 的目標"
-- TRANSLATORS: the first %s is an objective or ROUTES_MENU_TURN_IN, the second a quest link
L["ROUTES_IGNORED"] = "忽略 %s（%s），直到重設區域。"
-- TRANSLATORS: as ROUTES_IGNORED, for a party member's objective, a quest the player doesn't have
L["ROUTES_IGNORED_PARTY"] = "忽略 %s（%s），直到有該任務的隊友離開隊伍。"
-- TRANSLATORS: %s is an objective or ROUTES_MENU_TURN_IN
L["ROUTES_UNIGNORED"] = "%s 已回到路線上。"
-- TRANSLATORS: %s is a quest link
L["ROUTES_ADDED"] = "%s 已加入路線，直到重設區域。"
-- TRANSLATORS: %s is a quest link
L["ROUTES_REMOVED"] = "%s 已移出路線。"
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_IGNORED"] = "%s 的目標已移出路線。"
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_INCLUDED"] = "%s 的目標已回到路線上。"
-- TRANSLATORS: on the Quest Arrow and the world map's marker, while it points to where to join up with your party
L["ROUTES_GROUP_UP"] = "與隊伍會合"
-- TRANSLATORS: under ROUTES_GROUP_UP in the menu of its marker on the world map
L["ROUTES_GROUP_UP_DESC"] = "你的隊伍集合的地方。在你們會合之前，任務箭頭會指向這裡。"

--------------------------------------------------------------------------------
-- Messages to Other Players
--------------------------------------------------------------------------------

--[[
	TRANSLATORS: every line in this section is sent to other players in chat, 255 bytes at most, with no closing period;
	each %s is a quest link or a list of them,
	and each %d is how many quests
]]
L["WHISPER_SHARE_FAILED"] =
	"我剛才想把 %s 分享給你，但沒成功。如果需要，等你準備好時叫我一聲，我再分享一次"
L["WHISPER_SHARE_FAILED_AGAIN"] = "%s 也一樣"
L["DUNGEON_QUESTS_ANNOUNCE"] = "我在這裡還有 %d 個任務要做。%s"
L["DUNGEON_QUESTS_ANNOUNCE_ONE"] = "我在這裡還有 1 個任務要做。%s"
L["DUNGEON_QUESTS_ANNOUNCE_CONTINUED"] = "我在這裡還有更多任務要做。%s"

--------------------------------------------------------------------------------
-- Questie Tracking
--------------------------------------------------------------------------------

-- TRANSLATORS: %s is a quest link, or the quest's name or ID when there's no link
L["QUESTIE_CANNOT_SHOW"] = "Questie 追蹤器無法顯示 %s，因為 Questie 資料庫中缺少該任務。"
L["QUESTIE_CANNOT_TRACK"] = "Questie 暫時無法追蹤此任務。"
