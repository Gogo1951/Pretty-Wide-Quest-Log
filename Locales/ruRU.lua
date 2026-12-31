local L = LibStub("AceLocale-3.0"):NewLocale("Pretty-Wide-Quest-Log", "ruRU")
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
	"Версия %s. Параметры (в том числе возможность отключить это сообщение) находятся в разделе Настройки > Модификации > Pretty Wide Quest Log. Нравится этот аддон? Расскажите о нём другу, добавьте его в избранное на CurseForge или поставьте ему Star на GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] =
	"В целях безопасности окно настроек нельзя открыть во время боя."
L["CHAT_KEY_BINDINGS_IN_COMBAT"] =
	"В целях безопасности окно назначения клавиш нельзя открыть во время боя."
-- TRANSLATORS: the first %s is the game menu's Options label, the second its Key Bindings label, both from the client
L["KEY_BINDINGS_LOCATION"] =
	"Откройте игровое меню, выберите %s, затем %s и найдите раздел Pretty Wide Quest Log."
L["CHAT_QUESTIE_MISSING_FEATURES"] =
	"Без Questie нет маршрута заданий и Стрелки заданий, карта заданий показывает меньше, а цепочки заданий и итог Сдача скрыты. Включите Questie в списке модификаций, чтобы их увидеть."
L["CHAT_PREDECESSOR_LOADED"] =
	"Wide Quest Log Plus тоже включён, и два аддона будут мешать друг другу в журнале заданий. Отключите Wide Quest Log Plus в списке модификаций и перезагрузите интерфейс."

--------------------------------------------------------------------------------
-- Options: General Panel
--------------------------------------------------------------------------------

L["OPTIONS_RESET"] = "Сбросить"
L["OPTIONS_DESCRIPTION"] =
	"Широкий журнал заданий и помощник по заданиям для прокачки: маршрут через выбранные вами задания, стрелка к путевым точкам, уровни заданий, метки, награды, цепочки заданий, карта заданий и передача заданий группе. Работает с Questie, Spoken, VoiceOver и ElvUI."
L["ENABLE_WELCOME_MESSAGE"] = "Включить приветственное сообщение"
L["ENABLE_WELCOME_MESSAGE_DESCRIPTION"] =
	"Показывает приветственное сообщение Pretty Wide Quest Log при входе в игру."
L["OPTIONS_FEATURES_HEADER"] = "Функции"
L["WIDE_QUEST_LOG"] = "Широкий журнал заданий"
L["FEATURE_WIDE_QUEST_LOG_DESCRIPTION"] =
	"Заменяет журнал заданий Blizzard широким, с картой рядом. Вступает в силу после перезагрузки интерфейса."
L["SHOW_EXPAND_ALL"] = "Показывать кнопку, чтобы развернуть и свернуть все"
L["SHOW_EXPAND_ALL_DESCRIPTION"] =
	"Добавляет рядом с полем поиска в журнале заданий кнопку, которая разворачивает или сворачивает сразу все зоны."
-- TRANSLATORS: the button SHOW_EXPAND_ALL adds to the quest log; opens every zone in the quest list, or closes them all
L["QUEST_LOG_EXPAND_ALL"] = "Развернуть все"
L["QUEST_LOG_COLLAPSE_ALL"] = "Свернуть все"
-- TRANSLATORS: a switch on the main page
L["QUEST_ROUTE"] = "Маршрут заданий"
L["QUEST_ARROW"] = "Стрелка заданий"
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["AUTOMATION"] = "Автоматизация"
L["FEATURE_AUTOMATION_DESCRIPTION"] =
	'Принимает задания, сдаёт их и выбирает награды за вас, как настроено на странице "Автоматизация". Если выключено, каждый щелчок за вами.'
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["GROUP_QUESTING"] = "Задания в группе"
L["FEATURE_GROUP_QUESTING_DESCRIPTION"] =
	'Передача, объявление и совместное выполнение заданий, как настроено на странице "Задания в группе".'
-- TRANSLATORS: the page's name in the list of pages; TAB_QUESTS_TITLE is the title at its top
L["TAB_QUESTS"] = "Задания"
L["TAB_QUESTS_TITLE"] = "Задания, которые можно взять"
L["QUEST_LEVELS_HEADER"] = "Уровни заданий"
-- TRANSLATORS: the first %d is your level, then the lowest and the highest quest level that show
L["QUEST_LEVELS_RANGE"] = "На уровне %d это задания с уровня %d по %d."
L["YOUR_ROUTE_HEADER"] = "Ваш маршрут"
L["TAB_MAPS"] = "Карты"
L["ZONE_MAP_HEADER"] = "Карта зоны"
L["OTHER_MAPS_HEADER"] = "Другие карты"
L["TAB_AUTOMATION_DESCRIPTION"] = "Что аддон нажимает за вас."
L["ENABLE_AUTOMATION"] = "Включить автоматизацию"
L["ENABLE_AUTOMATION_DESCRIPTION"] =
	"Если выключено, каждый щелчок за вами. Выбранное ниже сохраняется."
L["AUTOMATION_HOLD_SHIFT"] =
	"Чтобы сделать это самому, удерживайте Shift во время разговора с НИП."
L["TAB_GROUP_QUESTING_DESCRIPTION"] = "Задания вместе с друзьями."
L["ENABLE_GROUP_QUESTING"] = "Включить задания в группе"
L["ENABLE_GROUP_QUESTING_DESCRIPTION"] =
	"Включает или выключает всё на этой странице."
L["QUEST_TOOLTIPS"] = "Подсказки заданий"
L["FEATURE_QUEST_TOOLTIPS_DESCRIPTION"] =
	"Выстраивает строки заданий, которые Questie добавляет в подсказки существ, объектов, предметов и значков на карте, так же, как Стрелка заданий показывает путевую точку, с прогрессом группы под каждой целью. Выключите, чтобы видеть строки самого Questie."
-- TRANSLATORS: Maps is the page named TAB_MAPS
L["FEATURE_QUEST_ROUTE_DESCRIPTION"] =
	'Одна метка на каждую цель, а вместе они соединены в маршрут в том порядке, в каком их выполнять. Где он показывается, выбирается на странице "Карты".'
L["FEATURE_QUEST_ARROW_DESCRIPTION"] =
	"Показывает на экране стрелку, Стрелку заданий, которая указывает на следующую путевую точку маршрута, с заданиями и целями, которые там нужно выполнить. По умолчанию она скрывается в рейдовых группах и подземельях. Пока она включена, отслеживание заданий Blizzard скрыто."
L["RELOAD_PROMPT"] =
	"Pretty Wide Quest Log сменит журнал заданий после перезагрузки интерфейса. Перезагрузить сейчас?"
L["OPTIONS_KEY_BINDINGS_HEADER"] = "Назначение клавиш"
L["OPTIONS_KEY_SET"] = "Назначить клавишу"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Открывает окно назначения клавиш игры, где у Pretty Wide Quest Log есть свой раздел."

--------------------------------------------------------------------------------
-- Options: Automation Panel
--------------------------------------------------------------------------------

L["PICK_BEST_REWARD"] = "Выбирать лучшую награду"
L["PICK_BEST_REWARD_DESCRIPTION"] =
	"Выбирает улучшение по мнению Pawn, если вы им пользуетесь, а иначе награду, которая продаётся дороже всех. Щёлкните другую, чтобы взять её."
L["AUTO_ACCEPT"] = "Принимать задания"
-- TRANSLATORS: Quests is the page named TAB_QUESTS
L["AUTO_ACCEPT_DESCRIPTION"] =
	'Принимает задания тех уровней и типов, которые вы выбрали на странице "Задания". Остальные ждут вас.'
L["AUTO_TURN_IN"] = "Сдавать задания"
L["AUTO_TURN_IN_DESCRIPTION"] =
	"Сдаёт выполненные задания. Те, где есть выбор награды или нужно отдать золото либо материалы для ремесла, ждут вас."

--------------------------------------------------------------------------------
-- Options: Group Questing Panel
--------------------------------------------------------------------------------

L["SHARE_ON_PICK_UP"] = "Делиться взятыми заданиями"
L["SHARE_ON_PICK_UP_DESCRIPTION"] =
	"В группе передаёт взятое вами задание участникам, у которых его нет."
-- TRANSLATORS: the first %s is the quest's name, the second the party members' names, joined by LIST_SEPARATOR
L["SHARE_ON_PICK_UP_PRINT"] = "Вы поделились заданием %s с %s."
L["ZONE_SHARE_OFFERS"] = "Сообщать, что нужно новым участникам группы"
L["ZONE_SHARE_OFFERS_DESCRIPTION"] =
	"Когда кто-то вступает в группу, сообщает, сколько ваших здешних заданий могли бы ему пригодиться."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] =
	"Проигрывает этот звук сейчас, даже если звук выключен."
L["SAMPLE_EXAMPLE"] = "Пример"
L["SAMPLE_QUEST_LOADING"] = "Загрузка ID задания: %d"
L["DUNGEON_ANNOUNCE"] = "Объявлять задания подземелий"
L["DUNGEON_ANNOUNCE_DESCRIPTION"] =
	"Когда вы входите в подземелье, сообщает группе, какие задания у вас в нём есть."
L["DUNGEON_SHARE"] = "Передавать задания подземелий"
L["DUNGEON_SHARE_DESCRIPTION"] =
	"Когда вы входите в подземелье, передаёт группе его задания."
-- TRANSLATORS: the heading line above the quest lines; %s is the dungeon
L["DUNGEON_MISSED_QUESTS"] = "Пропущенные задания (%s)"
-- TRANSLATORS: one line per quest: the quest's link, who gives it, then the zone they stand in
L["DUNGEON_MISSED_QUEST"] = "%s выдаёт %s, %s."
-- TRANSLATORS: as DUNGEON_MISSED_QUEST, when the zone isn't known
L["DUNGEON_MISSED_QUEST_NO_ZONE"] = "%s выдаёт %s."
-- TRANSLATORS: %s is the quest's line, DUNGEON_MISSED_QUEST or just the quest's link; used when the quest can be shared
L["DUNGEON_MISSED_SHARABLE"] = "%s (можно передать)"
-- TRANSLATORS: a switch on the Group Questing page, and in the Quest Arrow menu's Plan sub-menu
L["PARTY_QUESTS"] = "Задания участников группы"
L["PARTY_QUESTS_DESCRIPTION"] =
	"Добавляет на ваш маршрут задания, которые есть у вашей группы, но нет у вас."
L["GROUP_UP"] = "Сбор группы"
L["GROUP_UP_DESCRIPTION"] =
	"Когда кто-то в вашей зоне находится за пределами вашей миникарты, Стрелка заданий ведёт вас друг к другу."

--------------------------------------------------------------------------------
-- Options: Maps Panel
--------------------------------------------------------------------------------

L["TAB_WAYPOINT_MARKERS_DESCRIPTION"] =
	"Одна метка на карте зоны для каждой цели и места сдачи вместо россыпи значков заданий."
L["ROUTES_NEED_QUESTIE"] =
	"Questie выключен, поэтому маршрута нет. Включите Questie в списке модификаций."
-- TRANSLATORS: %s is QUEST_ROUTE
L["MAPS_ROUTE_OFF"] =
	'Функция "%s" выключена, поэтому эти настройки не используются. Включить её можно на странице Pretty Wide Quest Log.'
L["SHOW_MINIMAP_MARKERS"] = "Показывать метки путевых точек на миникарте"
L["SHOW_MINIMAP_MARKERS_DESCRIPTION"] =
	"Ставит на миникарту маленькую метку для каждой путевой точки маршрута рядом со значками Questie. Наведите курсор на метку, чтобы увидеть её задания."
L["FULL_SIZE_MAP"] = "Открывать карту зоны в полном размере"
L["FULL_SIZE_MAP_DESCRIPTION"] =
	"Открывает карту зоны развёрнутой, чтобы маршруту хватало места."
L["HIDE_PLANNED_MARKERS"] = "Скрывать пока недоступные путевые точки"
L["HIDE_PLANNED_MARKERS_DESCRIPTION"] =
	"Скрывает метки заданий, которые пока нельзя взять, а также метки их целей и мест сдачи."
-- TRANSLATORS: a setting on the Maps page, and the Quest Arrow menu's row whose sub-menu picks the same thing
L["WAYPOINTS_SHOWN"] = "Показывать на карте зоны"
L["WAYPOINTS_SHOWN_DESCRIPTION"] = "Какую часть маршрута рисует карта зоны."
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu; %d is how many waypoints, 5, 10 or 20
L["WAYPOINTS_SHOWN_NEXT"] = "Следующие %d целей"
L["WAYPOINTS_SHOWN_ALL"] = "Весь маршрут"
L["SHOW_WIDE_MAP_MARKERS"] =
	"Показывать метки путевых точек на картах континента и мира"
L["SHOW_WIDE_MAP_MARKERS_DESCRIPTION"] =
	"Ставит на карты континента и мира метку для каждой цели и сдачи задания вместо значков Questie. Выключите, чтобы видеть там значки Questie."

--------------------------------------------------------------------------------
-- Options: Quests Panel
--------------------------------------------------------------------------------

-- TRANSLATORS: the %s are QUEST_ROUTE and QUEST_ARROW
L["QUESTS_ROUTE_OFF"] =
	'Функции "%s" и "%s" выключены, поэтому эти настройки не используются. Включить их можно на странице Pretty Wide Quest Log.'
-- TRANSLATORS: as QUESTS_ROUTE_OFF, while Accept Quests (AUTO_ACCEPT) is on
L["QUESTS_ROUTE_OFF_ACCEPT"] =
	'Функции "%s" и "%s" выключены, поэтому выбранные здесь уровни и типы использует только "Принимать задания". Включить их можно на странице Pretty Wide Quest Log.'
-- TRANSLATORS: a popup with an Okay button each time Plan Ahead (PLAN_AHEAD_ZONE) is chosen
L["PREDICTIVE_ROUTES_POPUP"] =
	'Внимание! "Планировать заранее" планирует всю зону наперёд, поэтому карта может выглядеть немного безумно. Но в этом безумии есть система! Следуйте за Стрелкой заданий, чтобы меньше бегать и больше получать опыта. (='
-- TRANSLATORS: a switch on the Quests page, and in the Quest Arrow menu's Plan sub-menu
L["SHOW_FLIGHT_PATHS"] = "Неоткрытые пути полёта"
L["SHOW_FLIGHT_PATHS_DESCRIPTION"] =
	"Добавляет в маршрут распорядителей полётов, с которыми вы ещё не говорили."
L["LOCAL_ESCORT_QUESTS"] = "Задания сопровождения"
L["LOCAL_ESCORT_QUESTS_DESCRIPTION"] =
	"Охрана НИП в пути. Требует времени и часто группы."
L["LOCAL_OTHER_ZONE_QUESTS"] = "Цели в другой зоне"
L["LOCAL_OTHER_ZONE_QUESTS_DESCRIPTION"] =
	"Задания, у которых цель или место сдачи за пределами зоны, где вы находитесь."
L["LOCAL_QUEST_LEVEL"] = "Минимальный уровень задания"
L["LOCAL_QUEST_LEVEL_DESCRIPTION"] =
	'Задания ниже вашего уровня больше чем на столько не учитываются. "Без ограничений" берёт и серые задания, сколько их показывает Questie.'
L["LOCAL_HIGHEST_QUEST_LEVEL"] = "Максимальный уровень задания"
L["LOCAL_HIGHEST_QUEST_LEVEL_DESCRIPTION"] =
	"Задания выше вашего уровня больше чем на столько показываются на карте серым, с уровнем, с которого они попадут на маршрут, чтобы маршрут не отправил вас к пока слишком сложному."
-- TRANSLATORS: %d is a number of levels, 3, 6 or 9, above or below the player's own
L["LOCAL_LEVELS_ABOVE"] = "На %d выше вашего"
-- TRANSLATORS: Highest Quest Level's choice that leaves off every quest above the player's own level
L["LOCAL_LEVELS_YOUR_LEVEL"] = "Ваш уровень"
L["LOCAL_LEVELS_BELOW"] = "На %d ниже вашего"
-- TRANSLATORS: Lowest Quest Level's choice that leaves no quest off for being too low, gray ones included
L["LOCAL_LEVELS_NO_LIMIT"] = "Без ограничений"
L["WHAT_TO_ROUTE_DESCRIPTION"] =
	"Задания из журнала всегда на маршруте; эти настройки выбирают, какие задания он поведёт вас взять."
L["PLAN_AHEAD_HEADER"] = "Планировать заранее"
L["PLAN_AHEAD_DESCRIPTION"] =
	"Как далеко вперёд маршрут ищет задания, которые можно взять."
-- TRANSLATORS: Plan Ahead's three choices, also the choices under ROUTES_MENU_ROUTE_HEADER on the Quest Arrow's menu
L["PLAN_AHEAD_YOURS"] = "Только мои задания"
L["PLAN_AHEAD_NEARBY"] = "И задания поблизости"
-- TRANSLATORS: the choice that plans the whole zone ahead
L["PLAN_AHEAD_ZONE"] = "Все задания зоны"
L["QUEST_TYPES_HEADER"] = "Типы заданий"
-- TRANSLATORS: added to the end of each Quest Types switch's tooltip, but Objectives in Another Zone's
L["QUEST_TYPES_UNCHECKED"] = "Если не отмечено, они исчезают и с карты."
-- TRANSLATORS: added to the end of that one switch's tooltip
L["OTHER_ZONE_UNCHECKED"] =
	"Если не отмечено, они всё равно видны на карте серым, с причиной."
-- TRANSLATORS: Era and Forever call quests with tag 1 Elite; TBC and later call them Group (PICK_UP_GROUP)
L["PICK_UP_ELITE"] = "Элитные задания"
-- TRANSLATORS: the tooltip of PICK_UP_ELITE and PICK_UP_GROUP; One is a quest
L["PICK_UP_ELITE_DESCRIPTION"] =
	"Задание вашего уровня можно сделать в одиночку. Для задания на 4 уровня выше может понадобиться друг-другой."
L["PICK_UP_GROUP"] = "Групповые задания"
L["PICK_UP_PVP"] = "PvP-задания"
L["PICK_UP_PVP_DESCRIPTION"] = "Сражения с другими игроками или поле боя."
L["PICK_UP_DUNGEON"] = "Задания подземелий"
-- TRANSLATORS: PICK_UP_DUNGEON on games with heroic dungeons (TBC and later)
L["PICK_UP_DUNGEON_HEROIC"] = "Задания подземелий и героические"
L["PICK_UP_RAID"] = "Рейдовые задания"
L["PICK_UP_INSTANCE_DESCRIPTION"] = "Показывает, где их взять. Цели внутри."

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Помогите Pretty Wide Quest Log повысить уровень"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Этот аддон создали игроки, которые любят эту игру и хотят сделать её как можно интереснее для всех. Мы никогда не будем просить пожертвований. Настоящая награда для нас в том, чтобы знать, что наша работа делает игру для вас чуточку лучше. Если это так, мы будем рады об этом услышать!"
L["OPTIONS_LEVEL_UP_WAYS"] =
	"Вот несколько способов помочь нам охватить больше игроков."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Поделитесь отзывом: Нашли ошибку или есть идея? Напишите нам в Discord. Ваши отзывы помогают нам улучшать аддон, а пул-реквесты всегда приветствуются."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Расскажите другу: Знаете кого-то, кому может понравиться этот аддон? Расскажите ему. Сарафанное радио помогает большему числу игроков находить отличные аддоны."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Добавьте в избранное на CurseForge: Откройте ссылку на CurseForge ниже, войдите в аккаунт и нажмите на звёздочку под кнопкой загрузки. Избранное помогает большему числу игроков находить аддон."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Поставьте Star на GitHub: Откройте ссылку на GitHub ниже, войдите в аккаунт и нажмите Star в правом верхнем углу. Звёзды помогают проекту получать больше бесплатных инструментов для разработчиков."
L["OPTIONS_LEVEL_UP_THANKS"] = "Спасибо, что выбрали Pretty Wide Quest Log!"
L["OPTIONS_FEEDBACK"] = "Отзывы и поддержка"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Ссылки для отзывов и поддержки"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] =
	"Чтобы скопировать ссылку, щёлкните по её полю, затем нажмите Ctrl+A и Ctrl+C."
L["OPTIONS_VERSION"] = "Версия %s"

--------------------------------------------------------------------------------
-- Quest Log Window
--------------------------------------------------------------------------------

-- TRANSLATORS: each QUEST_SUFFIX_* is one letter shown after a quest's level, as in [40D]
L["QUEST_SUFFIX_DUNGEON"] = "Д"
L["QUEST_SUFFIX_RAID"] = "Р"
L["QUEST_SUFFIX_PVP"] = "П"
L["QUEST_SUFFIX_GROUP"] = "Г"
L["QUEST_SUFFIX_ELITE"] = "Э"
L["QUEST_ID"] = "ID задания %d"
-- TRANSLATORS: a quest reward choice's tooltip line, under the item; it has the coin that marks the choice worth the most at a vendor
L["REWARD_SELLS_MOST"] = "Продаётся дороже остальных наград."
L["REWARD_HONOR"] = "Честь:"
-- TRANSLATORS: over the items a later quest in a chain may reward; it isn't known whether they're all given or one is chosen
L["REWARD_POSSIBLE"] = "Возможные награды:"
-- TRANSLATORS: the first %d is this quest's step in its chain and the second is how many steps the chain has
L["QUEST_CHAIN_PROGRESS"] = "Цепочка заданий (%d из %d)"
-- TRANSLATORS: a quest in the chain's dropdown: %s is its name, the first %d its step and the second how many steps the chain has
L["QUEST_CHAIN_PART"] = "%s (%d из %d)"
-- TRANSLATORS: in the menu of a quest in the chain: a quest already handed in
L["QUEST_CHAIN_TURNED_IN"] = "Сдано"
-- TRANSLATORS: %s is the time left as the game writes it, such as "3 Hr 12 Min"
L["DAILY_RESET"] = "Ежедневные задания обновятся через %s."
-- TRANSLATORS: a row in the menu that opens on hovering a Quest ID; shows the quest's Wowhead address to copy
L["WOWHEAD_LINK_ACTION"] = "Получить ссылку на Wowhead"
L["WOWHEAD_LINK_COPY"] =
	"Нажмите Ctrl+C (Cmd+C на Mac), чтобы скопировать ссылку на Wowhead."
-- TRANSLATORS: in the quest list's place while the search box over it matches no quest
L["QUEST_LOG_SEARCH_NONE"] = "Нет подходящих заданий."
L["HIDE_MAP"] = "Скрыть карту"
-- TRANSLATORS: a menu row on a quest giver on the quest log's map, and on a world map marker, with one quest to pick up; hides the quest from the maps and the route
L["HIDE_QUEST"] = "Скрыть задание"
-- TRANSLATORS: as HIDE_QUEST, a row for each quest when there are several to pick up; %s is a quest's name
L["HIDE_QUEST_NAMED"] = "Скрыть %s"
-- TRANSLATORS: a row in the quest log map's zone menu and the world map button's menu; brings back the zone's quests hidden with HIDE_QUEST
L["RESTORE_HIDDEN_QUESTS"] = "Вернуть скрытые задания"
L["ZONE_INFO_QUESTS"] = "Задания, которые можно взять"
-- TRANSLATORS: Zone Info's Quests to Pick Up heading; %s is the zone the box shows, from the client
L["ZONE_INFO_QUESTS_OUTSIDE"] = "Задания за пределами зоны %s"
L["ZONE_INFO_ITEMS"] = "Что принести"
-- TRANSLATORS: Zone Info's Things to Bring heading; %s is the zone the box shows, from the client
L["ZONE_INFO_ITEMS_TO"] = "Что принести в зону %s"
L["ZONE_INFO_BACK"] = "Назад к заданию"
-- TRANSLATORS: the header of the menu that opens from the zone's name over the quest log's map
L["ZONE_INFO_MENU_TITLE"] = "Карта"
L["ZONE_INFO_ASK"] = "Попросить поделиться"
L["ZONE_INFO_ASK_DESCRIPTION"] =
	"Пишет в окно чата здешние задания, которыми игроки могут делиться, в канал 4 (Поиск спутников), если вы в нём. Ничего не отправляется, пока вы не нажмёте Enter."
-- TRANSLATORS: %s is quest links, or names in brackets, joined by LIST_SEPARATOR; it's written into the chat box, never sent
L["ZONE_INFO_ASK_MESSAGE"] = "Кто-нибудь может поделиться %s?"
-- TRANSLATORS: %s is a quest giver's name
L["ZONE_INFO_GIVER"] = "Выдаёт %s"
-- TRANSLATORS: where a quest giver stands: map coordinates ("55,52"), then the zone
L["ZONE_INFO_GIVER_PLACE"] = "%s, %s"
L["ZONE_INFO_SHAREABLE"] = "Можно передать"
L["ZONE_INFO_NOT_SHAREABLE"] = "Нельзя передать"
-- TRANSLATORS: a heading in an item's menu on Things to Bring; the quests that need the item are listed under it
L["ZONE_INFO_NEEDED_FOR"] = "Нужно для"
L["ZONE_INFO_LINK_ITEM"] = "Ссылка в чат"
L["ZONE_INFO_IN_BAGS"] = "В сумках"
L["ZONE_INFO_IN_BANK"] = "В банке"
L["ZONE_INFO_MENU_QUEST"] = "Это задание"
L["ZONE_INFO_MENU_HERE"] = "Где вы сейчас"
L["ZONE_INFO_MENU_LOG"] = "Ваши задания"
L["ZONE_INFO_MENU_AVAILABLE"] = "Больше всего заданий для вас"
L["ZONE_INFO_NO_QUESTS"] = "Нет заданий, которые можно взять в других зонах."
L["ZONE_INFO_NO_ITEMS"] = "Ничего не нужно покупать или приносить."
L["ZONE_INFO_WORKING"] = "Чтение заданий..."
-- TRANSLATORS: %d is the item's ID, shown until the client has loaded the item's name
L["ZONE_INFO_ITEM_LOADING"] = "Загрузка ID предмета: %d"
L["ZONE_INFO_NEEDS_QUESTIE"] = "Включите Questie, чтобы увидеть, что здесь есть."
-- TRANSLATORS: %s is an amount of experience with its thousands separators, such as "12,345"
L["TURN_IN_XP"] = "%s опыта"
-- TRANSLATORS: the Turn-In line's XP with its share of the player's current level; %s is the XP as in TURN_IN_XP, %d the whole percent, and %% a literal percent sign
L["TURN_IN_XP_LEVEL_SHARE"] = "%s опыта (%d%% уровня)"
L["TURN_IN_SEPARATOR"] = " / "
-- TRANSLATORS: %s is TURN_IN_XP and the money, joined by TURN_IN_SEPARATOR, such as "12,345 XP / 5g 12s"
L["TURN_IN_SUMMARY"] = "Сдача: %s"
L["TURN_IN_TOOLTIP"] = "Можно сдать"
-- TRANSLATORS: a row in the menu that opens on hovering the quest log's resize grip, beside ROUTES_CLICK_DRAG
L["RESIZE_ACTION"] = "Изменить размер журнала заданий"
-- TRANSLATORS: on a zone name in the quest log; the first %d is how many of the zone's quests are ready to turn in, the second all its quests
L["ZONE_READY_COUNT"] = "%d / %d"

--------------------------------------------------------------------------------
-- Zone Sharing
--------------------------------------------------------------------------------

L["SHARE_QUESTS"] = "Поделиться заданиями"
L["SHARE_ZONE_QUESTS_TOOLTIP"] =
	"Предлагает группе задания этой зоны, которые игра позволяет передать и которых ещё нет у кого-то из группы, по одному каждые %d сек."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_ONE"] = "Передаётся 1 задание из зоны %s."
-- TRANSLATORS: %d is how many quests, %s is the zone, and the last %d is the seconds between shares
L["CHAT_SHARING_ZONE"] =
	"Передача заданий (%d) из зоны %s, по одному каждые %d сек."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_NONE"] =
	"Ни одним из ваших заданий из зоны %s нельзя поделиться."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_PARTY_HAS"] =
	"У вашей группы уже есть все ваши задания из зоны %s."
-- TRANSLATORS: %s is the zone; printed when new party members are missing 1 of your quests there
L["CHAT_ZONE_SHARE_NOTICE_ONE"] =
	"У вас есть 1 задание из зоны %s, которым можно поделиться и которое может пригодиться вашей группе."
-- TRANSLATORS: %d is how many quests, %s is the zone; printed when new party members are missing them
L["CHAT_ZONE_SHARE_NOTICE"] =
	"Есть задания, которыми можно поделиться и которые могут пригодиться группе (%d, зона %s)."

--------------------------------------------------------------------------------
-- Waypoint Markers, Quest Route and the Quest Arrow
--------------------------------------------------------------------------------

L["ROUTES_ARRIVED"] = "Вы на месте"
-- TRANSLATORS: where the Quest Arrow would be while its waypoint is on another continent
L["ROUTES_OTHER_MAP"] = "Путевая точка на другом континенте"
L["ROUTES_OBJECTIVE_AREA"] = "Текущая область цели"
L["ROUTES_DUNGEON_OBJECTIVES"] = "Цели в подземелье"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when an objective there can be done nowhere else on the route
L["ROUTES_AREA_FINISH"] = "Закончите здесь, прежде чем идти дальше"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when the route passes more of these mobs or objects later
L["ROUTES_AREA_MORE"] = "Ещё такие встретятся по маршруту"
-- TRANSLATORS: heads the one line under the Quest Arrow's list naming where the route goes after this area
L["ROUTES_NEXT_OBJECTIVE"] = "Следующая цель"
-- TRANSLATORS: heads the dimmed objectives the player is passing through, planned for later on the route
L["ROUTES_WHILE_HERE"] = "Раз уж вы здесь"
-- TRANSLATORS: heads the quests on a ticking clock under the Quest Arrow, a quest timer or an item that runs out
L["ROUTES_TIMED_QUESTS"] = "Задания на время"
-- TRANSLATORS: printed to chat after "PWQL //" when a timed quest has 5 minutes left; %s is the quest's link
L["TIMER_WARNING_FIVE"] = "У задания %s осталось 5 минут."
-- TRANSLATORS: as TIMER_WARNING_FIVE, at 1 minute left
L["TIMER_WARNING_ONE"] = "У задания %s осталась 1 минута."
-- TRANSLATORS: %d is a distance in yards
L["ROUTES_YARDS"] = "%d м"
-- TRANSLATORS: ROUTES_YARDS for a distance of exactly 1
L["ROUTES_YARD"] = "%d м"
-- TRANSLATORS: %d is how many more quests the Quest Arrow has at this waypoint than it lists
L["ROUTES_MORE_TASKS"] = "Ещё +%d здесь"
L["ROUTES_TURN_IN"] = "Сдать задание"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_TURN_IN_QUEST"] = "Сдать %s"
-- TRANSLATORS: as ROUTES_TURN_IN_QUEST, for a turn-in planned ahead on the route, one that can't be handed in yet
L["ROUTES_FUTURE_TURN_IN_QUEST"] = "Сдать %s после выполнения"
L["ROUTES_PICK_UP"] = "Взять задание"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_PICK_UP_QUEST"] = "Взять %s"
L["ROUTES_FLIGHT_PATH"] = "Открыть путь полёта"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_FLIGHT_PATH_FROM"] = "Открыть путь полёта у %s"
-- TRANSLATORS: first %s is the flight master's name, such as "Omusa Thunderhorn"; second is where the flight lands, as the flight map names it, such as "Camp Taurajo"
L["ROUTES_FLY_FROM"] = "Поговорите с %s, чтобы улететь в %s"
-- TRANSLATORS: %s is where a city's gate leads, the zone around it, the city itself or a zone past it, such as "Durotar", "Orgrimmar" or "The Barrens"
L["ROUTES_EXIT_TO"] = "Идите в %s"
-- TRANSLATORS: the waypoint at the way into a cave, mine, crypt or tunnel, and the one coming out of it again
L["ROUTES_CAVE_IN"] = "Идите ко входу в пещеру"
L["ROUTES_CAVE_OUT"] = "Выйдите из пещеры"
-- TRANSLATORS: either of those waypoints, named in a menu and in "Ignoring %s until you reset the zone."
L["ROUTES_MENU_CAVE"] = "Вход в пещеру"
-- TRANSLATORS: under a quest to pick up on the world map, why the route doesn't go there
L["ROUTES_OFF_ROUTE_ELSEWHERE"] = "Ведёт в другую зону, не на маршруте"
L["ROUTES_OFF_ROUTE_LOG_FULL"] = "Журнал заданий заполнен, не на маршруте"
L["ROUTES_OFF_ROUTE_FAR"] = "Слишком далеко, не на маршруте"
-- TRANSLATORS: %d is the player level at which the quest goes on the route
L["ROUTES_OFF_ROUTE_LEVEL"] = "На маршруте с уровня %d"
L["ROUTES_OFF_ROUTE_XP"] = "Мало опыта за дорогу, не на маршруте"
-- TRANSLATORS: under a quest to pick up on the map of a zone you are not in; a right-click puts it on the route for when you get there
L["ROUTES_OFF_ROUTE_ZONE"] = "Другая зона, пока не на маршруте"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"; over a quest's objectives planned before it's picked up
L["ROUTES_AFTER_PICK_UP"] = "После того как возьмёте %s"
-- TRANSLATORS: %s is the quest's title with its level; under a quest to pick up once another is turned in
L["ROUTES_AFTER_TURN_IN"] = "После того как сдадите %s"
-- TRANSLATORS: as ROUTES_AFTER_PICK_UP, for a party member's quest planned ahead, one you don't have
L["ROUTES_AFTER_PARTY_PICK_UP"] = "После того как группа возьмёт %s"
-- TRANSLATORS: as ROUTES_AFTER_TURN_IN, for a party member's quest
L["ROUTES_AFTER_PARTY_TURN_IN"] = "После того как группа сдаст %s"
L["ROUTES_CORPSE"] = "Вернитесь к своему телу"
-- TRANSLATORS: heads the list of NPCs, mobs and objects found at a route waypoint
L["ROUTES_LOOK_FOR"] = "Ищите"
-- TRANSLATORS: the title of a map marker's menu when every quest at the waypoint is a pick-up, or every one a turn-in; Future is one that can't be done yet
L["ROUTES_GROUP_PICK_UP"] = "Взять задание"
L["ROUTES_GROUP_FUTURE_PICK_UP"] = "Взять задание позже"
L["ROUTES_GROUP_TURN_IN"] = "Сдать задание"
L["ROUTES_GROUP_FUTURE_TURN_IN"] = "Сдать задание позже"
-- TRANSLATORS: %s is who to find at the waypoint, such as "Captain Grayson"
L["ROUTES_LOOK_FOR_NAMED"] = "Ищите %s"
-- TRANSLATORS: the title of the "…" marker's menu where the zone map stops drawing the route; in ROUTES_MORE_WAYPOINTS, %d is how many waypoints it hides
L["ROUTES_MORE_WAYPOINT"] = "Ещё 1 путевая точка"
L["ROUTES_MORE_WAYPOINTS"] = "Ещё путевые точки (%d)"
-- TRANSLATORS: Show on Zone Map is WAYPOINTS_SHOWN, and Maps is the page named TAB_MAPS
L["ROUTES_MORE_WAYPOINTS_DESCRIPTION"] =
	'Остальной маршрут, виден, пока вы наводите курсор. Сколько точек рисует карта, задаёт "Показывать на карте зоны" в разделе "Карты" окна настроек.'
L["ROUTES_CLICK_DRAG"] = "Перетаскивание"
L["ROUTES_CLICK_RIGHT"] = "Правый щелчок"
L["ROUTES_CLICK_LEFT"] = "Левый щелчок"
L["ROUTES_CLICK_MIDDLE"] = "Средний щелчок"
-- TRANSLATORS: two ways to use a quest item: the first %s is ROUTES_CLICK_LEFT, the second the key the player bound, such as "F"
L["ROUTES_CLICK_OR_KEY"] = "%s или %s"
-- TRANSLATORS: beside ROUTES_CLICK_LEFT, or ROUTES_CLICK_OR_KEY with a key bound, on a Quest Arrow item button's tooltip
L["ROUTES_CLICK_USE_ITEM"] = "Использовать предмет"
-- TRANSLATORS: the key binding's name in the game's Key Bindings list, under the add-on's name
L["BINDING_USE_QUEST_ITEM"] = "Использовать предмет задания"
L["ROUTES_DRAG_MOVE"] = "Переместить Стрелку заданий"
L["ROUTES_RIGHT_CLICK_IGNORE_WAYPOINT"] = "Игнорировать эту путевую точку"
-- TRANSLATORS: right-clicking a map marker for one objective, which leaves it off the route or puts it back
L["ROUTES_RIGHT_CLICK_IGNORE"] = "Игнорировать эту цель"
L["ROUTES_RIGHT_CLICK_UNIGNORE"] = "Вернуть на маршрут"
-- TRANSLATORS: alone or beside ROUTES_CLICK_RIGHT, on Zone Info and on a map marker for a quest to pick up; puts the quest on the route
L["ROUTES_ADD_TO_ROUTE"] = "Добавить в маршрут"
-- TRANSLATORS: as ROUTES_ADD_TO_ROUTE, for a quest to pick up already put on the route; takes it back off. Also on the quest list's right-click menu, for a quest on the route
L["ROUTES_TAKE_OFF_ROUTE"] = "Убрать из маршрута"
-- TRANSLATORS: beside ROUTES_CLICK_MIDDLE, on a world map marker's menu and the Quest Arrow's
L["ROUTES_MIDDLE_CLICK_RESET_ZONE"] = "Сбросить эту зону"
-- TRANSLATORS: a row in the "…" marker's menu; the whole route shows until the map closes
L["ROUTES_CLICK_SHOW_ROUTE"] = "Показать весь маршрут"
-- TRANSLATORS: the rows of a zone's list on the continent and world maps, each with how many quests to pick up there have that level color (as WoW colors quests by level) on the right
L["ROUTES_ZONE_AVAILABLE_RED"] = "Доступные красные задания"
L["ROUTES_ZONE_AVAILABLE_ORANGE"] = "Доступные оранжевые задания"
L["ROUTES_ZONE_AVAILABLE_YELLOW"] = "Доступные жёлтые задания"
L["ROUTES_ZONE_AVAILABLE_GREEN"] = "Доступные зелёные задания"
L["ROUTES_ZONE_AVAILABLE_GRAY"] = "Доступные серые задания"
-- TRANSLATORS: the zone menu's row counting the group, dungeon and raid quests to pick up, on the continent and world maps
L["ROUTES_ZONE_AVAILABLE_GROUP"] =
	"Доступные задания для групп, подземелий и рейдов"
-- TRANSLATORS: the heading over the player's objectives in a zone, on the continent and world maps
L["ROUTES_ZONE_OBJECTIVES"] = "Текущие цели"
-- TRANSLATORS: under a zone's objectives, past the first few; %d is how many more it holds
L["ROUTES_ZONE_MORE"] = "Ещё +%d"
-- TRANSLATORS: %s is one or more quest links or waypoint names, joined by LIST_SEPARATOR
L["ROUTES_SKIPPED"] = "Маршрут игнорирует %s до сброса зоны."
-- TRANSLATORS: the heading line when several are ignored at once; each follows on its own line
L["ROUTES_SKIPPED_LIST"] = "Маршрут игнорирует следующее до сброса зоны."
-- TRANSLATORS: on the world map while the route is planned again after clicks on its markers
L["ROUTES_REROUTING"] = "Пересчёт маршрута..."
-- TRANSLATORS: the note under the switch in the menu of the world map's round button, which hides or shows the route and its objectives
L["ROUTES_MAP_TOGGLE_NOTE"] =
	"Когда они скрыты, вместо них видны значки самого Questie."
-- TRANSLATORS: a switch in the menu of the world map's route button, on a zone's map; ROUTES_MENU_ON or ROUTES_MENU_OFF beside it
L["ROUTES_MAP_ZONE_MAPS"] = "Карты зон"
-- TRANSLATORS: the same switch on a continent's or the world's map
L["ROUTES_MAP_WORLD_MAPS"] = "Карты континентов и мира"
L["ROUTES_ZONE_RESET"] =
	"Зона сброшена. Цели, игнорируемые здесь, снова на маршруте."
L["ROUTES_GROUP_LEFT_CLEARED"] =
	"Вы покинули группу. Игнорируемые цели группы и участники снова на маршруте."
-- TRANSLATORS: %s is a party member's name, or a list of them
L["ROUTES_MEMBER_LEFT_CLEARED"] =
	"%s больше не в группе. Игнорируемые для них цели снова на маршруте."
-- TRANSLATORS: rows on the Quest Arrow's menu that each open a sub-menu of its switches
L["ROUTES_MENU_SECTION_ROUTE"] = "План"
L["ROUTES_MENU_SECTION_SHOW"] = "Стрелка"
-- TRANSLATORS: the label over the switches under the Plan Ahead choices, in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_SECTION_ALSO_ROUTE"] = "Также включать"
-- TRANSLATORS: the Quest Arrow menu's row that opens its ignore list, with how many are ignored once any are
L["ROUTES_MENU_IGNORED"] = "Игнорировать"
-- TRANSLATORS: the label over the Plan Ahead choices in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_ROUTE_HEADER"] = "Маршрут"
-- TRANSLATORS: a switch in the Quest Arrow menu's Arrow sub-menu: the dimmed Next Objective line under the arrow
L["ROUTES_MENU_SHOWN_NEXT"] = "Следующие цели"
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu (no markers on the zone map), and the gray row in the Ignore sub-menu while nothing is ignored
L["ROUTES_MENU_NONE"] = "Нет"
-- TRANSLATORS: the Quest Arrow menu's row naming what a right-click on the arrow does
L["ROUTES_MENU_IGNORE_CURRENT"] = "Игнорировать текущие цели"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_TURN_IN"] = "Сдача задания %s"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_PICK_UP"] = "Получение задания %s"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_MENU_FLIGHT_PATH"] = "Путь полёта у %s"
-- TRANSLATORS: %s is where the flight lands, such as "Camp Taurajo"
L["ROUTES_MENU_FLY"] = "Полёт в %s"
-- TRANSLATORS: %s is where a city's gate leads, such as "Durotar"
L["ROUTES_MENU_EXIT"] = "Путь в %s"
L["ROUTES_MENU_ON"] = "Вкл."
L["ROUTES_MENU_OFF"] = "Выкл."
-- TRANSLATORS: beside Arrow on the Quest Arrow's menu, how many of its switches are on; %d is the count
L["ROUTES_MENU_COUNT_ON"] = "%d вкл."
-- TRANSLATORS: the same, for the switches that are off
L["ROUTES_MENU_COUNT_OFF"] = "%d выкл."
L["ROUTES_MENU_OUT_OF_ZONE"] = "В другой зоне"
L["ROUTES_MENU_NO_QUESTIE"] = "Нет Questie"
L["ROUTES_MENU_OFFLINE"] = "Не в сети"
L["ROUTES_MENU_SHOWN_DISTANCE"] = "Расстояние до следующей цели"
L["ROUTES_MENU_SHOWN_QUESTS"] = "Задания и цели"
L["ROUTES_MENU_SHOWN_ITEM_BUTTONS"] = "Кнопки предметов заданий"
L["ROUTES_MENU_OPTIONS"] = "Показать настройки"
-- TRANSLATORS: printed after "PWQL //" when nothing is left on the route in a zone; %s is the zone
L["ROUTES_ZONE_DONE"] =
	"В зоне %s всё сделано. Возьмите ещё задания, чтобы продолжить маршрут."
-- TRANSLATORS: under the Quest Arrow when only turn-ins are left, all in the town the Hearthstone goes to; %s is that town
L["ROUTES_HEARTH_TO"] = "Камнем возвращения в %s"
-- TRANSLATORS: %s is a party member's name; On or Off shows beside it
L["ROUTES_MENU_MEMBER_OBJECTIVES"] = "Цели участника %s"
-- TRANSLATORS: the first %s is an objective or ROUTES_MENU_TURN_IN, the second a quest link
L["ROUTES_IGNORED"] = "Маршрут игнорирует %s для задания %s до сброса зоны."
-- TRANSLATORS: as ROUTES_IGNORED, for a party member's objective, a quest the player doesn't have
L["ROUTES_IGNORED_PARTY"] =
	"Маршрут игнорирует %s для задания %s, пока участники группы с этим заданием не покинут группу."
-- TRANSLATORS: %s is an objective or ROUTES_MENU_TURN_IN
L["ROUTES_UNIGNORED"] = "%s снова на маршруте."
-- TRANSLATORS: %s is a quest link
L["ROUTES_ADDED"] = "%s на маршруте до сброса зоны."
-- TRANSLATORS: %s is a quest link
L["ROUTES_REMOVED"] = "%s больше не на маршруте."
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_IGNORED"] = "Цели участника %s убраны с маршрута."
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_INCLUDED"] = "Цели участника %s снова на маршруте."
-- TRANSLATORS: on the Quest Arrow and the world map's marker, while it points to where to join up with your party
L["ROUTES_GROUP_UP"] = "Сбор группы"
-- TRANSLATORS: under ROUTES_GROUP_UP in the menu of its marker on the world map
L["ROUTES_GROUP_UP_DESC"] =
	"Место сбора группы. Стрелка заданий ведёт сюда, пока вы не соберётесь вместе."

--------------------------------------------------------------------------------
-- Messages to Other Players
--------------------------------------------------------------------------------

--[[
	TRANSLATORS: every line in this section is sent to other players in chat, 255 bytes at most, with no closing period;
	each %s is a quest link or a list of them,
	and each %d is how many quests
]]
L["WHISPER_SHARE_FAILED"] =
	"Не вышло передать %s. Нужно задание? Напиши, как сможешь, передам снова"
L["WHISPER_SHARE_FAILED_AGAIN"] = "И %s тоже"
L["DUNGEON_QUESTS_ANNOUNCE"] = "У меня здесь есть задания (%d). %s"
L["DUNGEON_QUESTS_ANNOUNCE_ONE"] = "У меня здесь есть задание. %s"
L["DUNGEON_QUESTS_ANNOUNCE_CONTINUED"] = "У меня здесь есть ещё задания. %s"

--------------------------------------------------------------------------------
-- Questie Tracking
--------------------------------------------------------------------------------

-- TRANSLATORS: %s is a quest link, or the quest's name or ID when there's no link
L["QUESTIE_CANNOT_SHOW"] =
	"Отслеживание Questie не может показать %s, потому что этого задания нет в базе данных Questie."
L["QUESTIE_CANNOT_TRACK"] = "Questie пока не может отслеживать это задание."
