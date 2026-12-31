local L = LibStub("AceLocale-3.0"):NewLocale("Pretty-Wide-Quest-Log", "koKR")
if not L then
	return
end

--------------------------------------------------------------------------------
-- Add-on
--------------------------------------------------------------------------------

L["ADDON_TITLE"] = "Pretty Wide Quest Log"
L["ADDON_SHORT_NAME"] = "PWQL"
-- TRANSLATORS: joins the items of a list, such as quest links or party members' names
L["LIST_SEPARATOR"] = ", "
L["CHAT_LOADED"] =
	"버전 %s. 설정(이 메시지를 끄는 옵션 포함)은 설정 > 애드온 > Pretty Wide Quest Log에 있습니다. 이 애드온이 마음에 드시나요? 친구에게 알려 주시거나, CurseForge에서 즐겨찾기에 추가하시거나, GitHub에서 Star를 눌러 주세요. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "안전을 위해 전투 중에는 설정 창을 열 수 없습니다."
L["CHAT_KEY_BINDINGS_IN_COMBAT"] =
	"안전을 위해 전투 중에는 게임의 단축키 설정을 열 수 없습니다."
-- TRANSLATORS: the first %s is the game menu's Options label, the second its Key Bindings label, both from the client
L["KEY_BINDINGS_LOCATION"] =
	"게임 메뉴를 열고 %s, %s 순서로 들어간 다음 Pretty Wide Quest Log 항목을 찾으세요."
L["CHAT_QUESTIE_MISSING_FEATURES"] =
	"Questie가 없으면 퀘스트 경로와 퀘스트 화살표가 없고, 퀘스트 지도에 표시되는 내용이 줄며, 연계 퀘스트와 완료 보상 합계가 숨겨집니다. 보려면 애드온 목록에서 Questie를 켜세요."
L["CHAT_PREDECESSOR_LOADED"] =
	"Wide Quest Log Plus도 켜져 있어 두 애드온이 퀘스트 목록을 두고 충돌합니다. 애드온 목록에서 Wide Quest Log Plus를 끈 다음 UI를 다시 불러오세요."

--------------------------------------------------------------------------------
-- Options: General Panel
--------------------------------------------------------------------------------

L["OPTIONS_RESET"] = "초기화"
L["OPTIONS_DESCRIPTION"] =
	"레벨업을 위한 넓은 퀘스트 목록이자 퀘스트 도우미입니다. 직접 고른 퀘스트를 잇는 퀘스트 경로, 경유지 화살표, 퀘스트 레벨, 태그, 보상, 연계 퀘스트, 퀘스트 지도, 파티 퀘스트 공유를 지원합니다. Questie, Spoken, VoiceOver, ElvUI와 함께 작동합니다."
L["ENABLE_WELCOME_MESSAGE"] = "환영 메시지 사용"
L["ENABLE_WELCOME_MESSAGE_DESCRIPTION"] = "접속할 때 Pretty Wide Quest Log 환영 메시지를 표시합니다."
L["OPTIONS_FEATURES_HEADER"] = "기능"
L["WIDE_QUEST_LOG"] = "넓은 퀘스트 목록"
L["FEATURE_WIDE_QUEST_LOG_DESCRIPTION"] =
	"블리자드 퀘스트 목록을 지도가 옆에 붙은 넓은 퀘스트 목록으로 바꿉니다. UI를 다시 불러온 후에 적용됩니다."
L["SHOW_EXPAND_ALL"] = "모두 펼치기/접기 버튼 표시"
L["SHOW_EXPAND_ALL_DESCRIPTION"] =
	"퀘스트 목록의 검색창 옆에 모든 지역을 한 번에 펼치거나 접는 버튼을 추가합니다."
-- TRANSLATORS: the button SHOW_EXPAND_ALL adds to the quest log; opens every zone in the quest list, or closes them all
L["QUEST_LOG_EXPAND_ALL"] = "모두 펼치기"
L["QUEST_LOG_COLLAPSE_ALL"] = "모두 접기"
-- TRANSLATORS: a switch on the main page
L["QUEST_ROUTE"] = "퀘스트 경로"
L["QUEST_ARROW"] = "퀘스트 화살표"
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["AUTOMATION"] = "자동화"
L["FEATURE_AUTOMATION_DESCRIPTION"] =
	"자동화 페이지에서 정한 대로 퀘스트를 수락하고, 완료 보고하고, 보상을 골라 줍니다. 끄면 모든 클릭을 직접 합니다."
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["GROUP_QUESTING"] = "파티 플레이"
L["FEATURE_GROUP_QUESTING_DESCRIPTION"] =
	"파티 플레이 페이지에서 정한 대로 퀘스트를 공유하고, 알리고, 함께 진행합니다."
-- TRANSLATORS: the page's name in the list of pages; TAB_QUESTS_TITLE is the title at its top
L["TAB_QUESTS"] = "퀘스트"
L["TAB_QUESTS_TITLE"] = "받을 퀘스트"
L["QUEST_LEVELS_HEADER"] = "퀘스트 레벨"
-- TRANSLATORS: the first %d is your level, then the lowest and the highest quest level that show
L["QUEST_LEVELS_RANGE"] = "%d레벨에서는 %d레벨부터 %d레벨까지의 퀘스트입니다."
L["YOUR_ROUTE_HEADER"] = "내 경로"
L["TAB_MAPS"] = "지도"
L["ZONE_MAP_HEADER"] = "지역 지도"
L["OTHER_MAPS_HEADER"] = "다른 지도"
L["TAB_AUTOMATION_DESCRIPTION"] = "애드온이 대신 클릭해 주는 것들입니다."
L["ENABLE_AUTOMATION"] = "자동화 사용"
L["ENABLE_AUTOMATION_DESCRIPTION"] =
	"끄면 모든 클릭을 직접 합니다. 아래에서 고른 설정은 유지됩니다."
L["AUTOMATION_HOLD_SHIFT"] = "직접 하려면 퀘스트 NPC와 대화할 때 Shift 키를 누르고 있으세요."
L["TAB_GROUP_QUESTING_DESCRIPTION"] = "친구와 함께 퀘스트를 합니다."
L["ENABLE_GROUP_QUESTING"] = "파티 플레이 사용"
L["ENABLE_GROUP_QUESTING_DESCRIPTION"] = "이 페이지의 모든 기능을 켜거나 끕니다."
L["QUEST_TOOLTIPS"] = "퀘스트 툴팁"
L["FEATURE_QUEST_TOOLTIPS_DESCRIPTION"] =
	"Questie가 몬스터, 사물, 아이템, 지도 아이콘의 툴팁에 넣는 퀘스트 줄을 퀘스트 화살표가 경유지를 보여 주는 방식으로 정리하고, 각 목표 아래에 파티원의 진행도를 표시합니다. 끄면 Questie의 원래 줄이 표시됩니다."
-- TRANSLATORS: Maps is the page named TAB_MAPS
L["FEATURE_QUEST_ROUTE_DESCRIPTION"] =
	"목표마다 표식을 하나씩 두고, 할 순서대로 이어 경로를 만듭니다. 어디에 표시할지는 지도 페이지에서 정합니다."
L["FEATURE_QUEST_ARROW_DESCRIPTION"] =
	"경로의 다음 경유지를 가리키는 화살표인 퀘스트 화살표를 화면에 표시하고, 그곳에서 할 퀘스트와 목표를 함께 보여 줍니다. 기본적으로 공격대와 인스턴스에서는 숨겨집니다. 켜져 있는 동안 블리자드의 퀘스트 추적기를 숨깁니다."
L["RELOAD_PROMPT"] =
	"Pretty Wide Quest Log는 UI를 다시 불러온 후에 퀘스트 목록을 전환합니다. 지금 다시 불러오시겠습니까?"
L["OPTIONS_KEY_BINDINGS_HEADER"] = "단축키 설정"
L["OPTIONS_KEY_SET"] = "키 지정"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"게임의 단축키 설정을 엽니다. 그곳에 Pretty Wide Quest Log 전용 항목이 있습니다."

--------------------------------------------------------------------------------
-- Options: Automation Panel
--------------------------------------------------------------------------------

L["PICK_BEST_REWARD"] = "최고의 보상 선택"
L["PICK_BEST_REWARD_DESCRIPTION"] =
	"Pawn을 사용하면 Pawn이 업그레이드라고 판단한 보상을, 없으면 가장 비싸게 팔리는 보상을 고릅니다. 다른 보상을 클릭하면 그 보상을 받습니다."
L["AUTO_ACCEPT"] = "퀘스트 수락"
-- TRANSLATORS: Quests is the page named TAB_QUESTS
L["AUTO_ACCEPT_DESCRIPTION"] =
	"퀘스트 페이지에서 고른 레벨과 유형의 퀘스트를 수락합니다. 나머지는 그대로 남아 있습니다."
L["AUTO_TURN_IN"] = "퀘스트 완료 보고"
L["AUTO_TURN_IN_DESCRIPTION"] =
	"완료한 퀘스트를 보고합니다. 보상을 골라야 하거나 골드 또는 제작 재료가 드는 퀘스트는 직접 할 때까지 기다립니다."

--------------------------------------------------------------------------------
-- Options: Group Questing Panel
--------------------------------------------------------------------------------

L["SHARE_ON_PICK_UP"] = "수락한 퀘스트 공유"
L["SHARE_ON_PICK_UP_DESCRIPTION"] =
	"파티 중에 수락한 퀘스트를 아직 없는 파티원에게 공유합니다."
-- TRANSLATORS: the first %s is the quest's name, the second the party members' names, joined by LIST_SEPARATOR
L["SHARE_ON_PICK_UP_PRINT"] = "%s 퀘스트를 %s 님에게 공유했습니다."
L["ZONE_SHARE_OFFERS"] = "새 파티원에게 필요한 퀘스트 알림"
L["ZONE_SHARE_OFFERS_DESCRIPTION"] =
	"누군가 들어오면, 이곳의 내 퀘스트 중 그 사람에게 쓸모 있는 퀘스트가 몇 개인지 알려 줍니다."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "소리가 켜져 있든 꺼져 있든 이 소리를 지금 재생합니다."
L["SAMPLE_EXAMPLE"] = "예시"
L["SAMPLE_QUEST_LOADING"] = "퀘스트 ID 불러오는 중: %d"
L["DUNGEON_ANNOUNCE"] = "던전 퀘스트 알림"
L["DUNGEON_ANNOUNCE_DESCRIPTION"] =
	"던전에 들어가면 그 던전에서 내가 가진 퀘스트를 파티에 알립니다."
L["DUNGEON_SHARE"] = "던전 퀘스트 공유"
L["DUNGEON_SHARE_DESCRIPTION"] = "던전에 들어가면 그 던전의 퀘스트를 파티에 공유합니다."
-- TRANSLATORS: the heading line above the quest lines; %s is the dungeon
L["DUNGEON_MISSED_QUESTS"] = "%s의 놓친 퀘스트"
-- TRANSLATORS: one line per quest: the quest's link, who gives it, then the zone they stand in
L["DUNGEON_MISSED_QUEST"] = "%s - %s에게서 받을 수 있음, %s."
-- TRANSLATORS: as DUNGEON_MISSED_QUEST, when the zone isn't known
L["DUNGEON_MISSED_QUEST_NO_ZONE"] = "%s - %s에게서 받을 수 있음."
-- TRANSLATORS: %s is the quest's line, DUNGEON_MISSED_QUEST or just the quest's link; used when the quest can be shared
L["DUNGEON_MISSED_SHARABLE"] = "%s (공유 가능)"
-- TRANSLATORS: a switch on the Group Questing page, and in the Quest Arrow menu's Plan sub-menu
L["PARTY_QUESTS"] = "파티원의 퀘스트"
L["PARTY_QUESTS_DESCRIPTION"] = "파티원에게는 있고 나에게는 없는 퀘스트를 내 경로에 넣습니다."
L["GROUP_UP"] = "파티와 합류"
L["GROUP_UP_DESCRIPTION"] =
	"같은 지역의 누군가가 내 미니맵 밖에 있으면, 퀘스트 화살표가 서로 만나도록 안내합니다."

--------------------------------------------------------------------------------
-- Options: Maps Panel
--------------------------------------------------------------------------------

L["TAB_WAYPOINT_MARKERS_DESCRIPTION"] =
	"여러 퀘스트 아이콘 대신, 지역 지도에 목표와 완료 보고 장소마다 표식을 하나씩 표시합니다."
L["ROUTES_NEED_QUESTIE"] =
	"Questie가 꺼져 있어 표시할 경로가 없습니다. 애드온 목록에서 Questie를 켜세요."
-- TRANSLATORS: %s is QUEST_ROUTE
L["MAPS_ROUTE_OFF"] =
	"%s 기능이 꺼져 있어 이 설정은 사용되지 않습니다. 켜고 끄는 스위치는 Pretty Wide Quest Log 페이지에 있습니다."
L["SHOW_MINIMAP_MARKERS"] = "미니맵에 경유지 표식 표시"
L["SHOW_MINIMAP_MARKERS_DESCRIPTION"] =
	"경로의 각 경유지마다 미니맵의 Questie 아이콘 옆에 작은 표식을 표시합니다. 표식에 마우스를 올리면 해당 퀘스트를 볼 수 있습니다."
L["FULL_SIZE_MAP"] = "지역 지도를 최대 크기로 열기"
L["FULL_SIZE_MAP_DESCRIPTION"] =
	"지역 지도를 최대화해서 열어 경로가 들어갈 공간을 확보합니다."
L["HIDE_PLANNED_MARKERS"] = "아직 할 수 없는 경유지 숨기기"
L["HIDE_PLANNED_MARKERS_DESCRIPTION"] =
	"아직 받을 수 없는 퀘스트의 표식과 그 목표 및 완료 보고 표식을 숨깁니다."
-- TRANSLATORS: a setting on the Maps page, and the Quest Arrow menu's row whose sub-menu picks the same thing
L["WAYPOINTS_SHOWN"] = "지역 지도에 표시"
L["WAYPOINTS_SHOWN_DESCRIPTION"] = "지역 지도에 경로를 얼마나 그릴지 정합니다."
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu; %d is how many waypoints, 5, 10 or 20
L["WAYPOINTS_SHOWN_NEXT"] = "다음 목표 %d개"
L["WAYPOINTS_SHOWN_ALL"] = "전체 경로"
L["SHOW_WIDE_MAP_MARKERS"] = "대륙 및 세계 지도에 경유지 표식 표시"
L["SHOW_WIDE_MAP_MARKERS_DESCRIPTION"] =
	"대륙 및 세계 지도에 각 목표와 완료 보고마다 Questie 아이콘 대신 표식을 표시합니다. 끄면 그곳에 Questie 아이콘이 대신 표시됩니다."

--------------------------------------------------------------------------------
-- Options: Quests Panel
--------------------------------------------------------------------------------

-- TRANSLATORS: the %s are QUEST_ROUTE and QUEST_ARROW
L["QUESTS_ROUTE_OFF"] =
	"%s 및 %s 기능이 꺼져 있어 이 설정은 사용되지 않습니다. 켜고 끄는 스위치는 Pretty Wide Quest Log 페이지에 있습니다."
-- TRANSLATORS: as QUESTS_ROUTE_OFF, while Accept Quests (AUTO_ACCEPT) is on
L["QUESTS_ROUTE_OFF_ACCEPT"] =
	"%s 및 %s 기능이 꺼져 있어 여기서 고른 레벨과 유형은 퀘스트 수락에만 사용됩니다. 켜고 끄는 스위치는 Pretty Wide Quest Log 페이지에 있습니다."
-- TRANSLATORS: a popup with an Okay button each time Plan Ahead (PLAN_AHEAD_ZONE) is chosen
L["PREDICTIVE_ROUTES_POPUP"] =
	"알림! 미리 계획은 지역 전체를 미리 계획하므로 지도가 좀 복잡해 보일 수 있습니다. 하지만 다 이유가 있습니다! 퀘스트 화살표를 따라가면 달리는 시간은 줄고 경험치를 얻는 시간은 늘어납니다. (="
-- TRANSLATORS: a switch on the Quests page, and in the Quest Arrow menu's Plan sub-menu
L["SHOW_FLIGHT_PATHS"] = "발견하지 않은 비행 경로"
L["SHOW_FLIGHT_PATHS_DESCRIPTION"] = "아직 대화하지 않은 비행 조련사를 경로에 추가합니다."
L["LOCAL_ESCORT_QUESTS"] = "호위 퀘스트"
L["LOCAL_ESCORT_QUESTS_DESCRIPTION"] =
	"가는 길에 NPC를 지키는 퀘스트로, 시간이 걸리고 파티가 필요한 경우가 많습니다."
L["LOCAL_OTHER_ZONE_QUESTS"] = "다른 지역에 있는 목표"
L["LOCAL_OTHER_ZONE_QUESTS_DESCRIPTION"] =
	"목표나 완료 보고 장소가 현재 지역 밖에 있는 퀘스트입니다."
L["LOCAL_QUEST_LEVEL"] = "최저 퀘스트 레벨"
L["LOCAL_QUEST_LEVEL_DESCRIPTION"] =
	"내 레벨보다 이만큼 넘게 낮은 퀘스트는 제외됩니다. 제한 없음을 고르면 Questie가 보여 주는 만큼 회색 퀘스트도 포함합니다."
L["LOCAL_HIGHEST_QUEST_LEVEL"] = "최고 퀘스트 레벨"
L["LOCAL_HIGHEST_QUEST_LEVEL_DESCRIPTION"] =
	"내 레벨보다 이만큼 넘게 높은 퀘스트는 경로에 들어가는 레벨과 함께 지도에 회색으로 표시되어, 아직 너무 어려운 퀘스트로 보내지 않습니다."
-- TRANSLATORS: %d is a number of levels, 3, 6 or 9, above or below the player's own
L["LOCAL_LEVELS_ABOVE"] = "내 레벨 +%d"
-- TRANSLATORS: Highest Quest Level's choice that leaves off every quest above the player's own level
L["LOCAL_LEVELS_YOUR_LEVEL"] = "내 레벨"
L["LOCAL_LEVELS_BELOW"] = "내 레벨 -%d"
-- TRANSLATORS: Lowest Quest Level's choice that leaves no quest off for being too low, gray ones included
L["LOCAL_LEVELS_NO_LIMIT"] = "제한 없음"
L["WHAT_TO_ROUTE_DESCRIPTION"] =
	"퀘스트 목록의 퀘스트는 언제나 경로에 포함되며, 이 설정은 받으러 안내할 퀘스트를 고릅니다."
L["PLAN_AHEAD_HEADER"] = "미리 계획"
L["PLAN_AHEAD_DESCRIPTION"] = "경로가 받을 퀘스트를 얼마나 멀리까지 찾는지입니다."
-- TRANSLATORS: Plan Ahead's three choices, also the choices under ROUTES_MENU_ROUTE_HEADER on the Quest Arrow's menu
L["PLAN_AHEAD_YOURS"] = "내 퀘스트만"
L["PLAN_AHEAD_NEARBY"] = "주변에서 받을 퀘스트도"
-- TRANSLATORS: the choice that plans the whole zone ahead
L["PLAN_AHEAD_ZONE"] = "지역의 모든 퀘스트"
L["QUEST_TYPES_HEADER"] = "퀘스트 유형"
-- TRANSLATORS: added to the end of each Quest Types switch's tooltip, but Objectives in Another Zone's
L["QUEST_TYPES_UNCHECKED"] = "선택하지 않으면 지도에서도 사라집니다."
-- TRANSLATORS: added to the end of that one switch's tooltip
L["OTHER_ZONE_UNCHECKED"] =
	"선택하지 않아도 이 퀘스트들은 이유와 함께 지도에 회색으로 표시됩니다."
-- TRANSLATORS: Era and Forever call quests with tag 1 Elite; TBC and later call them Group (PICK_UP_GROUP)
L["PICK_UP_ELITE"] = "정예 퀘스트"
-- TRANSLATORS: the tooltip of PICK_UP_ELITE and PICK_UP_GROUP; One is a quest
L["PICK_UP_ELITE_DESCRIPTION"] =
	"내 레벨이면 혼자 할 만합니다. 4레벨 높으면 친구 한두 명이 필요할 수 있습니다."
L["PICK_UP_GROUP"] = "파티 퀘스트"
L["PICK_UP_PVP"] = "PvP 퀘스트"
L["PICK_UP_PVP_DESCRIPTION"] = "다른 플레이어와 싸우거나 전장에 가는 퀘스트입니다."
L["PICK_UP_DUNGEON"] = "던전 퀘스트"
-- TRANSLATORS: PICK_UP_DUNGEON on games with heroic dungeons (TBC and later)
L["PICK_UP_DUNGEON_HEROIC"] = "던전 및 영웅 퀘스트"
L["PICK_UP_RAID"] = "공격대 퀘스트"
L["PICK_UP_INSTANCE_DESCRIPTION"] = "퀘스트를 받는 곳을 표시합니다. 목표는 안에 있습니다."

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Pretty Wide Quest Log의 레벨 업을 도와주세요"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"이 애드온은 이 게임을 사랑하고 모두가 최대한 즐겁게 플레이하기를 바라는 플레이어들이 만들었습니다. 후원을 요청하는 일은 절대 없을 겁니다. 저희의 작업이 여러분의 게임을 조금 더 좋게 만든다는 것이 진정한 보람입니다. 그렇다면 꼭 이야기해 주세요!"
L["OPTIONS_LEVEL_UP_WAYS"] =
	"더 많은 플레이어에게 다가갈 수 있도록 도와주실 수 있는 방법을 소개합니다."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• 피드백 공유: 버그를 찾으셨거나 아이디어가 있으신가요? Discord에서 알려 주세요. 여러분의 피드백은 애드온을 개선하는 데 도움이 되며, 풀 리퀘스트도 언제나 환영합니다."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• 친구에게 알리기: 이 애드온을 좋아할 만한 사람을 알고 계신가요? 그분께 알려 주세요. 입소문은 더 많은 플레이어가 좋은 애드온을 발견하는 데 도움이 됩니다."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• CurseForge에서 즐겨찾기: 아래 CurseForge 링크를 열고 로그인한 다음, 다운로드 버튼 아래의 별을 클릭하세요. 즐겨찾기는 더 많은 플레이어가 애드온을 발견하는 데 도움이 됩니다."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• GitHub에서 Star 누르기: 아래 GitHub 링크를 열고 로그인한 다음, 오른쪽 위의 Star를 클릭하세요. 별이 많을수록 프로젝트가 더 많은 무료 개발자 도구를 받을 자격을 얻는 데 도움이 됩니다."
L["OPTIONS_LEVEL_UP_THANKS"] = "Pretty Wide Quest Log를 선택해 주셔서 감사합니다!"
L["OPTIONS_FEEDBACK"] = "피드백 및 지원"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "피드백 및 지원 링크"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "링크를 복사하려면 링크 상자를 클릭한 다음 Ctrl+A와 Ctrl+C를 누르세요."
L["OPTIONS_VERSION"] = "버전 %s"

--------------------------------------------------------------------------------
-- Quest Log Window
--------------------------------------------------------------------------------

-- TRANSLATORS: each QUEST_SUFFIX_* is one letter shown after a quest's level, as in [40D]
L["QUEST_SUFFIX_DUNGEON"] = "던"
L["QUEST_SUFFIX_RAID"] = "공"
L["QUEST_SUFFIX_PVP"] = "전"
L["QUEST_SUFFIX_GROUP"] = "파"
L["QUEST_SUFFIX_ELITE"] = "정"
L["QUEST_ID"] = "퀘스트 ID %d"
-- TRANSLATORS: a quest reward choice's tooltip line, under the item; it has the coin that marks the choice worth the most at a vendor
L["REWARD_SELLS_MOST"] = "이 보상 중 상점에 가장 비싸게 팔립니다."
L["REWARD_HONOR"] = "명예:"
-- TRANSLATORS: over the items a later quest in a chain may reward; it isn't known whether they're all given or one is chosen
L["REWARD_POSSIBLE"] = "획득 가능한 보상:"
-- TRANSLATORS: the first %d is this quest's step in its chain and the second is how many steps the chain has
L["QUEST_CHAIN_PROGRESS"] = "연계 퀘스트 (%d/%d)"
-- TRANSLATORS: a quest in the chain's dropdown: %s is its name, the first %d its step and the second how many steps the chain has
L["QUEST_CHAIN_PART"] = "%s (%d/%d)"
-- TRANSLATORS: in the menu of a quest in the chain: a quest already handed in
L["QUEST_CHAIN_TURNED_IN"] = "완료 보고함"
-- TRANSLATORS: %s is the time left as the game writes it, such as "3 Hr 12 Min"
L["DAILY_RESET"] = "일일 퀘스트 초기화까지 %s 남았습니다."
-- TRANSLATORS: a row in the menu that opens on hovering a Quest ID; shows the quest's Wowhead address to copy
L["WOWHEAD_LINK_ACTION"] = "Wowhead 링크 받기"
L["WOWHEAD_LINK_COPY"] = "Ctrl+C(Mac에서는 Cmd+C)를 눌러 Wowhead 링크를 복사하세요."
-- TRANSLATORS: in the quest list's place while the search box over it matches no quest
L["QUEST_LOG_SEARCH_NONE"] = "일치하는 퀘스트가 없습니다."
L["HIDE_MAP"] = "지도 숨기기"
-- TRANSLATORS: a menu row on a quest giver on the quest log's map, and on a world map marker, with one quest to pick up; hides the quest from the maps and the route
L["HIDE_QUEST"] = "퀘스트 숨기기"
-- TRANSLATORS: as HIDE_QUEST, a row for each quest when there are several to pick up; %s is a quest's name
L["HIDE_QUEST_NAMED"] = "%s 숨기기"
-- TRANSLATORS: a row in the quest log map's zone menu and the world map button's menu; brings back the zone's quests hidden with HIDE_QUEST
L["RESTORE_HIDDEN_QUESTS"] = "숨긴 퀘스트 복원"
L["ZONE_INFO_QUESTS"] = "받을 수 있는 퀘스트"
-- TRANSLATORS: Zone Info's Quests to Pick Up heading; %s is the zone the box shows, from the client
L["ZONE_INFO_QUESTS_OUTSIDE"] = "%s 밖에서 받을 퀘스트"
L["ZONE_INFO_ITEMS"] = "챙겨 갈 것"
-- TRANSLATORS: Zone Info's Things to Bring heading; %s is the zone the box shows, from the client
L["ZONE_INFO_ITEMS_TO"] = "%s에 챙겨 갈 것"
L["ZONE_INFO_BACK"] = "퀘스트로 돌아가기"
-- TRANSLATORS: the header of the menu that opens from the zone's name over the quest log's map
L["ZONE_INFO_MENU_TITLE"] = "지도"
L["ZONE_INFO_ASK"] = "공유 요청"
L["ZONE_INFO_ASK_DESCRIPTION"] =
	"이곳에서 공유할 수 있는 퀘스트를 대화창에 적어 둡니다. 4번 채널(파티 찾기)에 들어가 있으면 그 채널로 적습니다. Enter를 누르기 전에는 아무것도 보내지 않습니다."
-- TRANSLATORS: %s is quest links, or names in brackets, joined by LIST_SEPARATOR; it's written into the chat box, never sent
L["ZONE_INFO_ASK_MESSAGE"] = "%s 공유해 주실 분 있나요?"
-- TRANSLATORS: %s is a quest giver's name
L["ZONE_INFO_GIVER"] = "%s 제공"
-- TRANSLATORS: where a quest giver stands: map coordinates ("55,52"), then the zone
L["ZONE_INFO_GIVER_PLACE"] = "%s - %s"
L["ZONE_INFO_SHAREABLE"] = "공유 가능"
L["ZONE_INFO_NOT_SHAREABLE"] = "공유 불가"
-- TRANSLATORS: a heading in an item's menu on Things to Bring; the quests that need the item are listed under it
L["ZONE_INFO_NEEDED_FOR"] = "필요한 퀘스트"
L["ZONE_INFO_LINK_ITEM"] = "대화창에 링크"
L["ZONE_INFO_IN_BAGS"] = "가방에 있음"
L["ZONE_INFO_IN_BANK"] = "은행에 있음"
L["ZONE_INFO_MENU_QUEST"] = "이 퀘스트"
L["ZONE_INFO_MENU_HERE"] = "현재 위치"
L["ZONE_INFO_MENU_LOG"] = "내 퀘스트"
L["ZONE_INFO_MENU_AVAILABLE"] = "퀘스트가 가장 많은 곳"
L["ZONE_INFO_NO_QUESTS"] = "다른 지역에서 받을 퀘스트가 없습니다."
L["ZONE_INFO_NO_ITEMS"] = "사거나 챙겨 갈 것이 없습니다."
L["ZONE_INFO_WORKING"] = "퀘스트 읽는 중..."
-- TRANSLATORS: %d is the item's ID, shown until the client has loaded the item's name
L["ZONE_INFO_ITEM_LOADING"] = "아이템 ID 불러오는 중: %d"
L["ZONE_INFO_NEEDS_QUESTIE"] = "Questie를 켜면 이곳의 정보를 볼 수 있습니다."
-- TRANSLATORS: %s is an amount of experience with its thousands separators, such as "12,345"
L["TURN_IN_XP"] = "경험치 %s"
-- TRANSLATORS: the Turn-In line's XP with its share of the player's current level; %s is the XP as in TURN_IN_XP, %d the whole percent, and %% a literal percent sign
L["TURN_IN_XP_LEVEL_SHARE"] = "경험치 %s (레벨의 %d%%)"
L["TURN_IN_SEPARATOR"] = " / "
-- TRANSLATORS: %s is TURN_IN_XP and the money, joined by TURN_IN_SEPARATOR, such as "12,345 XP / 5g 12s"
L["TURN_IN_SUMMARY"] = "완료 보상: %s"
L["TURN_IN_TOOLTIP"] = "완료 보고 가능"
-- TRANSLATORS: a row in the menu that opens on hovering the quest log's resize grip, beside ROUTES_CLICK_DRAG
L["RESIZE_ACTION"] = "퀘스트 목록 크기 조절"
-- TRANSLATORS: on a zone name in the quest log; the first %d is how many of the zone's quests are ready to turn in, the second all its quests
L["ZONE_READY_COUNT"] = "%d / %d"

--------------------------------------------------------------------------------
-- Zone Sharing
--------------------------------------------------------------------------------

L["SHARE_QUESTS"] = "퀘스트 공유"
L["SHARE_ZONE_QUESTS_TOOLTIP"] =
	"이 지역에서 게임이 공유를 허용하고 아직 없는 파티원이 있는 퀘스트를 %d초마다 하나씩 파티에 제안합니다."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_ONE"] = "%s의 퀘스트 1개를 공유합니다."
-- TRANSLATORS: %d is how many quests, %s is the zone, and the last %d is the seconds between shares
L["CHAT_SHARING_ZONE"] = "퀘스트 %d개를 공유합니다 (%s), %d초마다 하나씩."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_NONE"] = "%s의 퀘스트 중 공유할 수 있는 퀘스트가 없습니다."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_PARTY_HAS"] = "파티원 모두가 %s의 내 퀘스트를 이미 가지고 있습니다."
-- TRANSLATORS: %s is the zone; printed when new party members are missing 1 of your quests there
L["CHAT_ZONE_SHARE_NOTICE_ONE"] =
	"파티에 필요할 수 있는 공유 가능한 퀘스트 1개가 %s에 있습니다."
-- TRANSLATORS: %d is how many quests, %s is the zone; printed when new party members are missing them
L["CHAT_ZONE_SHARE_NOTICE"] = "파티에 필요할 수 있는 공유 가능한 퀘스트 %d개가 %s에 있습니다."

--------------------------------------------------------------------------------
-- Waypoint Markers, Quest Route and the Quest Arrow
--------------------------------------------------------------------------------

L["ROUTES_ARRIVED"] = "도착"
-- TRANSLATORS: where the Quest Arrow would be while its waypoint is on another continent
L["ROUTES_OTHER_MAP"] = "다른 대륙에 있는 경유지"
L["ROUTES_OBJECTIVE_AREA"] = "현재 목표 구역"
L["ROUTES_DUNGEON_OBJECTIVES"] = "던전 목표"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when an objective there can be done nowhere else on the route
L["ROUTES_AREA_FINISH"] = "다음으로 가기 전에 여기서 마치세요"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when the route passes more of these mobs or objects later
L["ROUTES_AREA_MORE"] = "경로를 따라 더 있음"
-- TRANSLATORS: heads the one line under the Quest Arrow's list naming where the route goes after this area
L["ROUTES_NEXT_OBJECTIVE"] = "다음 목표"
-- TRANSLATORS: heads the dimmed objectives the player is passing through, planned for later on the route
L["ROUTES_WHILE_HERE"] = "여기 온 김에"
-- TRANSLATORS: heads the quests on a ticking clock under the Quest Arrow, a quest timer or an item that runs out
L["ROUTES_TIMED_QUESTS"] = "시간제한 퀘스트"
-- TRANSLATORS: printed to chat after "PWQL //" when a timed quest has 5 minutes left; %s is the quest's link
L["TIMER_WARNING_FIVE"] = "%s 퀘스트는 5분 남았습니다."
-- TRANSLATORS: as TIMER_WARNING_FIVE, at 1 minute left
L["TIMER_WARNING_ONE"] = "%s 퀘스트는 1분 남았습니다."
-- TRANSLATORS: %d is a distance in yards
L["ROUTES_YARDS"] = "%d미터"
-- TRANSLATORS: ROUTES_YARDS for a distance of exactly 1
L["ROUTES_YARD"] = "%d미터"
-- TRANSLATORS: %d is how many more quests the Quest Arrow has at this waypoint than it lists
L["ROUTES_MORE_TASKS"] = "여기에 +%d개 더"
L["ROUTES_TURN_IN"] = "퀘스트 완료 보고"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_TURN_IN_QUEST"] = "%s 완료 보고"
-- TRANSLATORS: as ROUTES_TURN_IN_QUEST, for a turn-in planned ahead on the route, one that can't be handed in yet
L["ROUTES_FUTURE_TURN_IN_QUEST"] = "완료하면 %s 완료 보고"
L["ROUTES_PICK_UP"] = "퀘스트 받기"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_PICK_UP_QUEST"] = "%s 받기"
L["ROUTES_FLIGHT_PATH"] = "비행 경로 얻기"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_FLIGHT_PATH_FROM"] = "%s에게서 비행 경로 얻기"
-- TRANSLATORS: first %s is the flight master's name, such as "Omusa Thunderhorn"; second is where the flight lands, as the flight map names it, such as "Camp Taurajo"
L["ROUTES_FLY_FROM"] = "%s에게 말을 걸어 %s(으)로 비행하기"
-- TRANSLATORS: %s is where a city's gate leads, the zone around it, the city itself or a zone past it, such as "Durotar", "Orgrimmar" or "The Barrens"
L["ROUTES_EXIT_TO"] = "%s(으)로 이동"
-- TRANSLATORS: the waypoint at the way into a cave, mine, crypt or tunnel, and the one coming out of it again
L["ROUTES_CAVE_IN"] = "동굴 입구로 이동"
L["ROUTES_CAVE_OUT"] = "동굴 밖으로 이동"
-- TRANSLATORS: either of those waypoints, named in a menu and in "Ignoring %s until you reset the zone."
L["ROUTES_MENU_CAVE"] = "동굴 입구"
-- TRANSLATORS: under a quest to pick up on the world map, why the route doesn't go there
L["ROUTES_OFF_ROUTE_ELSEWHERE"] = "다른 지역으로 이어짐, 경로에 없음"
L["ROUTES_OFF_ROUTE_LOG_FULL"] = "퀘스트 목록 가득 참, 경로에 없음"
L["ROUTES_OFF_ROUTE_FAR"] = "너무 멀리 있음, 경로에 없음"
-- TRANSLATORS: %d is the player level at which the quest goes on the route
L["ROUTES_OFF_ROUTE_LEVEL"] = "%d레벨에 경로에 추가"
L["ROUTES_OFF_ROUTE_XP"] = "거리 대비 경험치 적음, 경로에 없음"
-- TRANSLATORS: under a quest to pick up on the map of a zone you are not in; a right-click puts it on the route for when you get there
L["ROUTES_OFF_ROUTE_ZONE"] = "다른 지역, 아직 경로에 없음"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"; over a quest's objectives planned before it's picked up
L["ROUTES_AFTER_PICK_UP"] = "%s 받은 후"
-- TRANSLATORS: %s is the quest's title with its level; under a quest to pick up once another is turned in
L["ROUTES_AFTER_TURN_IN"] = "%s 완료 보고 후"
-- TRANSLATORS: as ROUTES_AFTER_PICK_UP, for a party member's quest planned ahead, one you don't have
L["ROUTES_AFTER_PARTY_PICK_UP"] = "파티원이 %s 받은 후"
-- TRANSLATORS: as ROUTES_AFTER_TURN_IN, for a party member's quest
L["ROUTES_AFTER_PARTY_TURN_IN"] = "파티원이 %s 완료 보고 후"
L["ROUTES_CORPSE"] = "내 시체로 달려가세요"
-- TRANSLATORS: heads the list of NPCs, mobs and objects found at a route waypoint
L["ROUTES_LOOK_FOR"] = "찾을 대상"
-- TRANSLATORS: the title of a map marker's menu when every quest at the waypoint is a pick-up, or every one a turn-in; Future is one that can't be done yet
L["ROUTES_GROUP_PICK_UP"] = "퀘스트 받기"
L["ROUTES_GROUP_FUTURE_PICK_UP"] = "나중에 받을 퀘스트"
L["ROUTES_GROUP_TURN_IN"] = "퀘스트 완료 보고"
L["ROUTES_GROUP_FUTURE_TURN_IN"] = "나중에 완료 보고할 퀘스트"
-- TRANSLATORS: %s is who to find at the waypoint, such as "Captain Grayson"
L["ROUTES_LOOK_FOR_NAMED"] = "%s 찾기"
-- TRANSLATORS: the title of the "…" marker's menu where the zone map stops drawing the route; in ROUTES_MORE_WAYPOINTS, %d is how many waypoints it hides
L["ROUTES_MORE_WAYPOINT"] = "경유지 1개 더"
L["ROUTES_MORE_WAYPOINTS"] = "경유지 %d개 더"
-- TRANSLATORS: Show on Zone Map is WAYPOINTS_SHOWN, and Maps is the page named TAB_MAPS
L["ROUTES_MORE_WAYPOINTS_DESCRIPTION"] =
	'마우스를 올린 동안 보이는 나머지 경로입니다. 설정 창의 지도에 있는 "지역 지도에 표시"에서 지도에 그릴 수를 정합니다.'
L["ROUTES_CLICK_DRAG"] = "끌기"
L["ROUTES_CLICK_RIGHT"] = "오른쪽 클릭"
L["ROUTES_CLICK_LEFT"] = "왼쪽 클릭"
L["ROUTES_CLICK_MIDDLE"] = "가운데 클릭"
-- TRANSLATORS: two ways to use a quest item: the first %s is ROUTES_CLICK_LEFT, the second the key the player bound, such as "F"
L["ROUTES_CLICK_OR_KEY"] = "%s 또는 %s"
-- TRANSLATORS: beside ROUTES_CLICK_LEFT, or ROUTES_CLICK_OR_KEY with a key bound, on a Quest Arrow item button's tooltip
L["ROUTES_CLICK_USE_ITEM"] = "아이템 사용"
-- TRANSLATORS: the key binding's name in the game's Key Bindings list, under the add-on's name
L["BINDING_USE_QUEST_ITEM"] = "퀘스트 아이템 사용"
L["ROUTES_DRAG_MOVE"] = "퀘스트 화살표 이동"
L["ROUTES_RIGHT_CLICK_IGNORE_WAYPOINT"] = "이 경유지 무시"
-- TRANSLATORS: right-clicking a map marker for one objective, which leaves it off the route or puts it back
L["ROUTES_RIGHT_CLICK_IGNORE"] = "이 목표 무시"
L["ROUTES_RIGHT_CLICK_UNIGNORE"] = "경로에 다시 넣기"
-- TRANSLATORS: alone or beside ROUTES_CLICK_RIGHT, on Zone Info and on a map marker for a quest to pick up; puts the quest on the route
L["ROUTES_ADD_TO_ROUTE"] = "경로에 추가"
-- TRANSLATORS: as ROUTES_ADD_TO_ROUTE, for a quest to pick up already put on the route; takes it back off. Also on the quest list's right-click menu, for a quest on the route
L["ROUTES_TAKE_OFF_ROUTE"] = "경로에서 제외"
-- TRANSLATORS: beside ROUTES_CLICK_MIDDLE, on a world map marker's menu and the Quest Arrow's
L["ROUTES_MIDDLE_CLICK_RESET_ZONE"] = "이 지역 초기화"
-- TRANSLATORS: a row in the "…" marker's menu; the whole route shows until the map closes
L["ROUTES_CLICK_SHOW_ROUTE"] = "전체 경로 표시"
-- TRANSLATORS: the rows of a zone's list on the continent and world maps, each with how many quests to pick up there have that level color (as WoW colors quests by level) on the right
L["ROUTES_ZONE_AVAILABLE_RED"] = "수락 가능한 빨간색 퀘스트"
L["ROUTES_ZONE_AVAILABLE_ORANGE"] = "수락 가능한 주황색 퀘스트"
L["ROUTES_ZONE_AVAILABLE_YELLOW"] = "수락 가능한 노란색 퀘스트"
L["ROUTES_ZONE_AVAILABLE_GREEN"] = "수락 가능한 초록색 퀘스트"
L["ROUTES_ZONE_AVAILABLE_GRAY"] = "수락 가능한 회색 퀘스트"
-- TRANSLATORS: the zone menu's row counting the group, dungeon and raid quests to pick up, on the continent and world maps
L["ROUTES_ZONE_AVAILABLE_GROUP"] = "수락 가능한 파티, 던전 및 공격대 퀘스트"
-- TRANSLATORS: the heading over the player's objectives in a zone, on the continent and world maps
L["ROUTES_ZONE_OBJECTIVES"] = "현재 목표"
-- TRANSLATORS: under a zone's objectives, past the first few; %d is how many more it holds
L["ROUTES_ZONE_MORE"] = "+%d개 더"
-- TRANSLATORS: %s is one or more quest links or waypoint names, joined by LIST_SEPARATOR
L["ROUTES_SKIPPED"] = "지역을 초기화할 때까지 %s 항목을 무시합니다."
-- TRANSLATORS: the heading line when several are ignored at once; each follows on its own line
L["ROUTES_SKIPPED_LIST"] = "지역을 초기화할 때까지 다음 항목을 무시합니다."
-- TRANSLATORS: on the world map while the route is planned again after clicks on its markers
L["ROUTES_REROUTING"] = "경로 재계산 중..."
-- TRANSLATORS: the note under the switch in the menu of the world map's round button, which hides or shows the route and its objectives
L["ROUTES_MAP_TOGGLE_NOTE"] = "숨기면 Questie 자체 아이콘이 대신 표시됩니다."
-- TRANSLATORS: a switch in the menu of the world map's route button, on a zone's map; ROUTES_MENU_ON or ROUTES_MENU_OFF beside it
L["ROUTES_MAP_ZONE_MAPS"] = "지역 지도"
-- TRANSLATORS: the same switch on a continent's or the world's map
L["ROUTES_MAP_WORLD_MAPS"] = "대륙 및 세계 지도"
L["ROUTES_ZONE_RESET"] =
	"지역을 초기화했습니다. 이곳에서 무시한 목표가 다시 경로에 포함되었습니다."
L["ROUTES_GROUP_LEFT_CLEARED"] =
	"파티를 떠났습니다. 무시한 파티 목표와 파티원이 다시 경로에 포함되었습니다."
-- TRANSLATORS: %s is a party member's name, or a list of them
L["ROUTES_MEMBER_LEFT_CLEARED"] =
	"%s 님이 파티를 떠났습니다. 무시했던 해당 목표가 다시 경로에 포함되었습니다."
-- TRANSLATORS: rows on the Quest Arrow's menu that each open a sub-menu of its switches
L["ROUTES_MENU_SECTION_ROUTE"] = "계획"
L["ROUTES_MENU_SECTION_SHOW"] = "화살표"
-- TRANSLATORS: the label over the switches under the Plan Ahead choices, in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_SECTION_ALSO_ROUTE"] = "함께 포함"
-- TRANSLATORS: the Quest Arrow menu's row that opens its ignore list, with how many are ignored once any are
L["ROUTES_MENU_IGNORED"] = "무시"
-- TRANSLATORS: the label over the Plan Ahead choices in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_ROUTE_HEADER"] = "경로"
-- TRANSLATORS: a switch in the Quest Arrow menu's Arrow sub-menu: the dimmed Next Objective line under the arrow
L["ROUTES_MENU_SHOWN_NEXT"] = "다음 목표"
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu (no markers on the zone map), and the gray row in the Ignore sub-menu while nothing is ignored
L["ROUTES_MENU_NONE"] = "없음"
-- TRANSLATORS: the Quest Arrow menu's row naming what a right-click on the arrow does
L["ROUTES_MENU_IGNORE_CURRENT"] = "현재 목표 무시"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_TURN_IN"] = "%s 완료 보고"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_PICK_UP"] = "%s 받기"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_MENU_FLIGHT_PATH"] = "%s 비행 경로"
-- TRANSLATORS: %s is where the flight lands, such as "Camp Taurajo"
L["ROUTES_MENU_FLY"] = "%s(으)로 비행"
-- TRANSLATORS: %s is where a city's gate leads, such as "Durotar"
L["ROUTES_MENU_EXIT"] = "%s 가는 길"
L["ROUTES_MENU_ON"] = "켜짐"
L["ROUTES_MENU_OFF"] = "꺼짐"
-- TRANSLATORS: beside Arrow on the Quest Arrow's menu, how many of its switches are on; %d is the count
L["ROUTES_MENU_COUNT_ON"] = "%d개 켜짐"
-- TRANSLATORS: the same, for the switches that are off
L["ROUTES_MENU_COUNT_OFF"] = "%d개 꺼짐"
L["ROUTES_MENU_OUT_OF_ZONE"] = "다른 지역"
L["ROUTES_MENU_NO_QUESTIE"] = "Questie 없음"
L["ROUTES_MENU_OFFLINE"] = "오프라인"
L["ROUTES_MENU_SHOWN_DISTANCE"] = "다음 목표까지 거리"
L["ROUTES_MENU_SHOWN_QUESTS"] = "퀘스트 및 목표"
L["ROUTES_MENU_SHOWN_ITEM_BUTTONS"] = "퀘스트 아이템 버튼"
L["ROUTES_MENU_OPTIONS"] = "옵션 표시"
-- TRANSLATORS: printed after "PWQL //" when nothing is left on the route in a zone; %s is the zone
L["ROUTES_ZONE_DONE"] = "%s 완료. 경로를 이어가려면 퀘스트를 더 받으세요."
-- TRANSLATORS: under the Quest Arrow when only turn-ins are left, all in the town the Hearthstone goes to; %s is that town
L["ROUTES_HEARTH_TO"] = "귀환석으로 %s(으)로 이동"
-- TRANSLATORS: %s is a party member's name; On or Off shows beside it
L["ROUTES_MENU_MEMBER_OBJECTIVES"] = "%s 님의 목표"
-- TRANSLATORS: the first %s is an objective or ROUTES_MENU_TURN_IN, the second a quest link
L["ROUTES_IGNORED"] = "%s 항목(%s)을 지역을 초기화할 때까지 무시합니다."
-- TRANSLATORS: as ROUTES_IGNORED, for a party member's objective, a quest the player doesn't have
L["ROUTES_IGNORED_PARTY"] =
	"%s 항목(%s)을 해당 퀘스트를 가진 파티원이 파티를 떠날 때까지 무시합니다."
-- TRANSLATORS: %s is an objective or ROUTES_MENU_TURN_IN
L["ROUTES_UNIGNORED"] = "%s 항목이 다시 경로에 포함되었습니다."
-- TRANSLATORS: %s is a quest link
L["ROUTES_ADDED"] = "지역을 초기화할 때까지 %s 퀘스트가 경로에 포함됩니다."
-- TRANSLATORS: %s is a quest link
L["ROUTES_REMOVED"] = "%s 퀘스트가 경로에서 제외되었습니다."
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_IGNORED"] = "%s 님의 목표를 경로에서 제외합니다."
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_INCLUDED"] = "%s 님의 목표가 다시 경로에 포함되었습니다."
-- TRANSLATORS: on the Quest Arrow and the world map's marker, while it points to where to join up with your party
L["ROUTES_GROUP_UP"] = "파티와 합류"
-- TRANSLATORS: under ROUTES_GROUP_UP in the menu of its marker on the world map
L["ROUTES_GROUP_UP_DESC"] =
	"파티가 모이는 곳입니다. 모일 때까지 퀘스트 화살표가 이곳으로 안내합니다."

--------------------------------------------------------------------------------
-- Messages to Other Players
--------------------------------------------------------------------------------

--[[
	TRANSLATORS: every line in this section is sent to other players in chat, 255 bytes at most, with no closing period;
	each %s is a quest link or a list of them,
	and each %d is how many quests
]]
L["WHISPER_SHARE_FAILED"] =
	"%s 퀘스트를 공유하려고 했는데 전달되지 않았어요. 필요하면 준비됐을 때 말해 주세요. 다시 공유해 드릴게요"
L["WHISPER_SHARE_FAILED_AGAIN"] = "%s 퀘스트도 마찬가지예요"
L["DUNGEON_QUESTS_ANNOUNCE"] = "여기서 할 퀘스트가 %d개 있어요. %s"
L["DUNGEON_QUESTS_ANNOUNCE_ONE"] = "여기서 할 퀘스트가 1개 있어요. %s"
L["DUNGEON_QUESTS_ANNOUNCE_CONTINUED"] = "여기서 할 퀘스트가 더 있어요. %s"

--------------------------------------------------------------------------------
-- Questie Tracking
--------------------------------------------------------------------------------

-- TRANSLATORS: %s is a quest link, or the quest's name or ID when there's no link
L["QUESTIE_CANNOT_SHOW"] =
	"Questie 데이터베이스에 없는 퀘스트라서 Questie 추적기에 %s 퀘스트를 표시할 수 없습니다."
L["QUESTIE_CANNOT_TRACK"] = "Questie가 아직 이 퀘스트를 추적할 수 없습니다."
