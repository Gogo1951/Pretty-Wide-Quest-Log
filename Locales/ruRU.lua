local L = LibStub("AceLocale-3.0"):NewLocale("Pretty-Wide-Quest-Log", "ruRU")
if not L then
	return
end

--------------------------------------------------------------------------------
-- Add-on
--------------------------------------------------------------------------------

L["ADDON_TITLE"] = "Pretty Wide Quest Log"
L["ADDON_SHORT_NAME"] = "PWQL"
-- TRANSLATORS: joins the items of a list, such as quest links, party members' names, or the QUEST_LEVEL_LEGEND_ENTRY pairs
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
L["ENABLE_WIDE_QUEST_LOG"] = "Включить широкий журнал заданий"
L["FEATURE_QUEST_LOG_DESCRIPTION"] =
	"Заменяет журнал заданий Blizzard широким, с картой рядом. Вступает в силу после перезагрузки интерфейса."
L["ENABLE_QUALITY_OF_LIFE"] = "Включить обмен заданиями в группе"
L["FEATURE_QUALITY_OF_LIFE_SUMMARY"] =
	'Помогает группе получить ваши задания. Передаёт то, что вы берёте, шепчет тем, до кого передача не дошла, подсказывает, что нужно новым участникам группы, а также объявляет и передаёт задания подземелий. Кнопка "Поделиться заданиями" у зоны в журнале заданий работает и при выключенном параметре.'
L["QUEST_TOOLTIPS"] = "Подсказки заданий"
L["ENABLE_QUEST_TOOLTIPS"] = "Включить Подсказки заданий"
L["FEATURE_QUEST_TOOLTIPS_DESCRIPTION"] =
	"Выстраивает строки заданий, которые Questie добавляет в подсказки существ, объектов, предметов и значков на карте, так же, как Стрелка заданий показывает путевую точку, с прогрессом группы под каждой целью. Выключите, чтобы видеть строки самого Questie."
L["ENABLE_WAYPOINT_MARKERS"] = "Включить Карты и цели"
L["FEATURE_WAYPOINT_MARKERS_DESCRIPTION"] =
	"Собирает значки заданий для каждой цели на карте зоны в одну метку, путевую точку, там, где больше всего её существ или предметов, и ставит по метке на каждое место сдачи. Наведите курсор на метку, чтобы увидеть значки, которые она заменяет."
L["ENABLE_QUEST_ROUTE"] = "Включить Маршрут заданий"
L["FEATURE_QUEST_ROUTE_DESCRIPTION"] =
	"Прокладывает на карте зоны маршрут через ваши метки путевых точек в том порядке, в каком их стоит выполнять, в виде бегущих точек от вас к каждой метке по очереди. Нужны Карты и цели."
L["ENABLE_QUEST_ARROW"] = "Включить Стрелку заданий"
L["FEATURE_QUEST_ARROW_DESCRIPTION"] =
	"Показывает на экране стрелку, Стрелку заданий, которая указывает на следующую путевую точку маршрута, с заданиями и целями, которые там нужно выполнить. По умолчанию она скрывается в рейдовых группах и подземельях."
L["FEATURE_QUEST_LOG_RELOAD_PENDING"] =
	"Параметр Включить широкий журнал заданий вступит в силу после перезагрузки интерфейса, которую предложат при закрытии окна настроек."
L["RELOAD_PROMPT"] =
	"Pretty Wide Quest Log сменит журнал заданий после перезагрузки интерфейса. Перезагрузить сейчас?"
L["OPTIONS_KEY_BINDINGS_HEADER"] = "Назначение клавиш"
L["OPTIONS_KEY_SET"] = "Назначить клавишу"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Открывает окно назначения клавиш игры, где у Pretty Wide Quest Log есть свой раздел."
L["OPTIONS_KEY_BINDING_USE_QUEST_ITEM_DESCRIPTION"] =
	'Использует предмет с первой кнопки "Использовать предмет" у Стрелки заданий, как при щелчке по ней, в том числе в бою.'
L["OPTIONS_COMMANDS_HEADER"] = "/Команды"
L["OPTIONS_COMMAND"] = "/pwql"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Открывает окно настроек этого аддона."

--------------------------------------------------------------------------------
-- Options: Wide Quest Log Panels
--------------------------------------------------------------------------------

L["TAB_WIDE_QUEST_LOG"] = "Широкий журнал заданий"
L["TAB_QUEST_LOG_DESCRIPTION"] =
	"Заменяет журнал заданий Blizzard широким. Задания сгруппированы по зонам, а рядом видны подробности выбранного задания и его карта."
L["QUEST_LOG_SORTING_HEADER"] = "Сортировка"
L["QUEST_LOG_SORTING_DESCRIPTION"] = "Выберите порядок зон и заданий в них."
L["QUEST_LOG_ROWS_HEADER"] = "Строки заданий"
L["QUEST_LOG_ROWS_DESCRIPTION"] = "Выберите, что показывать в каждой строке."
L["TAB_WINDOW_MAP"] = "Окно и карта"
L["QUEST_LOG_WINDOW_MAP_DESCRIPTION"] =
	"Подгоните размер окна и карты под свой экран и выберите их поведение."
L["ZONE_ORDER"] = "Порядок зон"
L["ZONE_ORDER_DESCRIPTION"] = "Меняет порядок зон в списке заданий."
L["SORT_AVERAGE_LEVEL_HIGHEST_DEFAULT"] =
	"Средний уровень, сначала высокий (по умолчанию)"
L["SORT_AVERAGE_LEVEL_LOWEST"] = "Средний уровень, сначала низкий"
L["SORT_ALPHABETICAL"] = "По алфавиту"
L["CURRENT_ZONE_FIRST"] = "Показывать текущую зону первой"
L["CURRENT_ZONE_FIRST_DESCRIPTION"] =
	"Ставит зону, в которой вы находитесь, в начало списка при любом порядке зон."
L["ZONE_GAP"] = "Добавлять отступ над названиями зон"
L["ZONE_GAP_DESCRIPTION"] =
	"Добавляет небольшой отступ над каждым названием зоны. Удобно, если ваши задания разбросаны по многим зонам."
L["QUEST_ORDER"] = "Порядок заданий"
L["QUEST_ORDER_DESCRIPTION"] = "Меняет порядок заданий внутри каждой зоны."
L["SORT_LEVEL_HIGHEST_DEFAULT"] = "Уровень, сначала высокий (по умолчанию)"
L["SORT_LEVEL_LOWEST"] = "Уровень, сначала низкий"
L["COMPLETED_FIRST"] = "Показывать выполненные задания первыми"
L["COMPLETED_FIRST_DESCRIPTION"] =
	"Поднимает задания, которые можно сдать, в начало их зоны."
L["SHOW_QUEST_LEVELS"] = "Показывать уровни заданий"
-- TRANSLATORS: %s is the level tag for a level 40 dungeon quest, such as [40D], built from QUEST_SUFFIX_DUNGEON
L["SHOW_QUEST_LEVELS_DESCRIPTION"] =
	"Ставит уровень и тип каждого задания перед его названием в списке, например %s для задания 40-го уровня в подземелье."
L["MARK_UNTRACKED"] = "Отмечать неотслеживаемые задания"
-- TRANSLATORS: each %s is an icon that follows the word it pictures
L["MARK_UNTRACKED_DESCRIPTION"] =
	"Отслеживаемые задания теряют галочку %s, а неотслеживаемые вместо этого получают глаз %s. Удобно, если вы отслеживаете почти всё."
L["CLOSE_IN_COMBAT"] = "Закрывать при начале боя"
L["CLOSE_IN_COMBAT_DESCRIPTION"] =
	"Закрывает журнал заданий, когда начинается бой, чтобы он никогда не загораживал происходящее."
L["SLEEK_BORDERS"] = "Тонкие чёрные рамки"
L["SLEEK_BORDERS_DESCRIPTION"] =
	"Делает рамки журнала заданий тонкими и чёрными, а фон ровным и тёмным, под интерфейс, оформленный с помощью Leatrix или похожих аддонов."
L["SHOW_OBJECTIVE_AREAS"] = "Показывать области целей"
L["SHOW_OBJECTIVE_AREAS_DESCRIPTION"] =
	"Выделяет цветом на карте рядом с журналом заданий места, где находятся противники и объекты каждой цели, с одним значком на область вместо значка на каждой точке появления."
L["NEEDS_QUESTIE_HINT"] = "Включите Questie, чтобы пользоваться этим."
L["SHOW_ZONE_INFO"] = "Показывать сведения о зоне"
L["SHOW_ZONE_INFO_DESCRIPTION"] =
	"Перечисляет под картой задания из других зон, которые можно взять для показанной зоны, и предметы, которые просят задания этой зоны."
L["WINDOW_SCALE"] = "Масштаб журнала заданий"
L["WINDOW_SCALE_DESCRIPTION"] =
	"Увеличивает или уменьшает журнал заданий. Карта рядом с ним меняет размер вместе с ним."
L["MAP_SCALE"] = "Масштаб карты"
L["MAP_SCALE_DESCRIPTION"] =
	"Увеличивает или уменьшает карту рядом с журналом заданий, в дополнение к масштабу журнала заданий."
L["RESET_WINDOW"] = "Сбросить окно"
L["RESET_WINDOW_MOVE_DESCRIPTION"] =
	"Возвращает высоту и масштаб журнала заданий, а также масштаб карты к значениям по умолчанию и перемещает окно на начальное место."
L["RESET_WINDOW_MOVE_CONFIRM"] =
	"Сбросить высоту и масштаб журнала заданий, масштаб карты и положение окна на экране?"
L["HANDY_CLICKS_HEADER"] = "Полезные щелчки"
L["HANDY_CLICK_TRACK"] = "Shift + левый щелчок по заданию"
L["HANDY_CLICK_TRACK_DESCRIPTION"] = "Отслеживать его или снять отслеживание."
L["HANDY_CLICK_MENU"] = "Правый щелчок по заданию"
L["HANDY_CLICK_MENU_DESCRIPTION"] = "Отслеживать, поделиться или отказаться."
L["HANDY_CLICK_ID"] = "Левый щелчок по ID задания"
L["HANDY_CLICK_ID_DESCRIPTION"] = "Получить ссылку на Wowhead."
L["QUEST_LOG_SUB_PANELS_DESCRIPTION"] =
	'Его параметры находятся на страницах под этой. Ищите страницы "Список заданий", "Подробности задания", "Окно и карта" и "Диалог с НИП".'
L["NEEDS_WIDE_QUEST_LOG"] =
	"Широкий журнал заданий выключен, поэтому эти параметры не используются. Его переключатель находится на странице Широкий журнал заданий."
L["TAB_QUEST_LIST"] = "Список заданий"
L["TAB_QUEST_LIST_DESCRIPTION"] =
	"Ваши задания, сгруппированные по зонам, в левой части журнала заданий."
L["TAB_QUEST_DETAILS"] = "Подробности задания"
L["TAB_QUEST_DETAILS_DESCRIPTION"] =
	"Подробности выбранного задания на пергаменте рядом со списком заданий."

--------------------------------------------------------------------------------
-- Options: NPC Dialogue Panel
--------------------------------------------------------------------------------

L["TAB_NPC_DIALOGUE"] = "Диалог с НИП"
L["TAB_NPC_DIALOGUE_DESCRIPTION"] =
	"Окно заданий и окно диалога, которые открывает НИП, когда вы с ним говорите. Эти параметры работают и с широким журналом заданий, и без него."
L["QUEST_GIVERS_HEADER"] = "НИП с заданиями"
L["QUEST_GIVERS_DESCRIPTION"] =
	"Окно, которое открывает НИП, где вы берёте и сдаёте задания."
L["GIVER_CLEANUP"] = "Улучшенное окно заданий НИП"
L["GIVER_CLEANUP_DESCRIPTION"] =
	"Оформляет текст окна заданий НИП так же, как в журнале заданий, с теми же заголовками и межстрочным интервалом, и показывает под заданием его ID со ссылкой на Wowhead."
-- TRANSLATORS: %s is a level tag such as [40D], as in SHOW_QUEST_LEVELS_DESCRIPTION
L["GIVER_LEVELS_DESCRIPTION"] =
	"Добавляет метки уровня из журнала заданий, например %s, в список заданий НИП."
L["PICK_BEST_REWARD"] = "Выбирать лучшую награду"
L["PICK_BEST_REWARD_DESCRIPTION"] =
	"При сдаче задания с выбором награды выбирает одну ещё до вашего щелчка. Берётся первая, которую Pawn считает улучшением, а если такой нет, та, что продаётся дороже всех. Щёлкните другую, чтобы взять её."
L["MARK_BEST_REWARD"] = "Отмечать самую ценную награду"
L["MARK_BEST_REWARD_DESCRIPTION"] =
	"Ставит золотую монету на награду, которая продаётся дороже всех, у НИП и в журнале заданий."
L["AUTO_ACCEPT"] = "Принимать задания автоматически"
L["AUTO_ACCEPT_DESCRIPTION"] =
	"Принимает задания, за которыми вас отправили бы параметры маршрута заданий. Задания сопровождения, подземелий и другие, не входящие в эти параметры, по-прежнему ждут вас. Чтобы сделать это самому, удерживайте Shift во время разговора с НИП."
L["AUTO_TURN_IN"] = "Сдавать задания автоматически"
L["AUTO_TURN_IN_DESCRIPTION"] =
	"Сдаёт выполненные задания. Сдача с выбором награды ждёт, пока вы её выберете. Сдача, за которую нужно заплатить золотом, тоже ждёт вас. Чтобы сделать это самому, удерживайте Shift во время разговора с НИП."
L["FONT_DIALOGUE_NEEDS_CLEANUP"] =
	'Шрифт входит в параметр "Улучшенное окно заданий НИП", поэтому тот должен быть включён.'

--------------------------------------------------------------------------------
-- Options: Font Sections
--------------------------------------------------------------------------------

L["FONT_HEADER"] = "Шрифт"
L["FONT_LIST_DESCRIPTION"] = "Шрифт названий зон и заданий в списке заданий."
L["FONT_DETAILS_DESCRIPTION"] =
	"Шрифт подробностей задания для названия, заголовков и текста задания."
L["FONT_DIALOGUE_DESCRIPTION"] =
	"Шрифт окна заданий НИП и окна диалога для названия, заголовков и текста задания."
L["FONT_WINDOW_DESCRIPTION"] =
	'Шрифт заголовка окна, счётчика заданий и строки "Сдача".'
L["FONT_FACE"] = "Гарнитура"
L["FONT_FACE_DESCRIPTION"] =
	'Гарнитура. Вариант "Как в игре" следует шрифту игры и любому аддону, который его меняет. Шрифты, добавленные через SharedMedia, тоже есть в списке.'
-- TRANSLATORS: the first choice of both the Typeface (FONT_FACE) and Outline (FONT_OUTLINE) dropdowns
L["FONT_GAME_DEFAULT"] = "Как в игре"
L["FONT_GAME_STANDARD"] = "Обычный текст"
L["FONT_GAME_NAMES"] = "Имена персонажей"
L["FONT_GAME_DAMAGE"] = "Числа урона"
L["FONT_SIZE"] = "Размер"
L["FONT_SIZE_DESCRIPTION"] =
	"Увеличивает или уменьшает текст на заданное число пунктов относительно размера в игре. 0 оставляет размер как в игре."
L["FONT_OUTLINE"] = "Контур"
L["FONT_OUTLINE_DESCRIPTION"] =
	'Чёрный контур вокруг каждой буквы. Вариант "Как в игре" сохраняет контур, который есть у шрифта игры, а "Нет" убирает его.'
L["FONT_OUTLINE_NONE"] = "Нет"
L["FONT_OUTLINE_THIN"] = "Тонкий"
L["FONT_OUTLINE_THICK"] = "Толстый"
L["FONT_SHADOW"] = "Тень текста"
L["FONT_SHADOW_DESCRIPTION"] =
	"Сохраняет тень за текстом, которая есть у шрифта игры. Выключите, чтобы убрать тень. Это помогает, если шрифт выглядит размытым или смазанным."
L["FONT_SLUG"] = "Более чёткий текст (Slug)"
L["FONT_SLUG_DESCRIPTION"] =
	"Рисует текст новым движком отрисовки Slug от Blizzard, чтобы буквы были чётче при любом размере. Slug не умеет рисовать толстый контур и тень, поэтому текст с любым из них рисуется обычным способом."
L["FONT_RESET"] = "Сбросить шрифт"
L["FONT_RESET_CONFIRM"] =
	"Вернуть начертание, размер, контур, тень и Slug этого шрифта к значениям по умолчанию?"
L["FONT_RESET_DESCRIPTION"] =
	"Возвращает параметры этого шрифта к значениям по умолчанию."

--------------------------------------------------------------------------------
-- Options: Party Quest Sharing Panel
--------------------------------------------------------------------------------

L["TAB_QUALITY_OF_LIFE"] = "Обмен заданиями в группе"
L["TAB_QUALITY_OF_LIFE_DESCRIPTION"] =
	"Помогает группе получить ваши задания, и в открытом мире, и в подземельях."
L["QUEST_SHARING_HEADER"] = "Передача заданий"
L["QUEST_SHARING_INTRO"] =
	'Кнопка "Поделиться заданиями" у названия зоны в журнале заданий по очереди предлагает группе её задания.'
L["ZONE_SHARE_NEEDS_WIDE_LOG"] =
	'Для кнопки "Поделиться заданиями" у названия зоны нужен Широкий журнал заданий. Передача заданий подземелья работает и без него.'
L["SHARE_INTERVAL"] = "Секунд между передачами"
L["SHARE_INTERVAL_DESCRIPTION"] =
	"Сколько ждать между одним переданным заданием и следующим, когда вы передаёте задания зоны или подземелья. Чем дольше, тем больше времени у группы, чтобы принять каждое."
L["SHARE_WHISPERS"] = "Шептать, если передача не удалась"
L["SHARE_WHISPERS_DESCRIPTION"] =
	"Если участник группы занят, слишком далеко или его журнал заданий заполнен, ему отправляется шёпот с названием задания, которое вы пытались передать, и просьбой напомнить вам. Ничего не отправляется, если задание ему недоступно, он уже выполняет его или уже выполнил."
L["SHARE_ON_PICK_UP"] = "Делиться взятыми заданиями"
L["SHARE_ON_PICK_UP_DESCRIPTION"] =
	"В группе взятое задание передаётся участникам, у которых его ещё нет, а одна строка в чате называет, кто его получил."
-- TRANSLATORS: the first %s is the quest's name, the second the party members' names, joined by LIST_SEPARATOR
L["SHARE_ON_PICK_UP_PRINT"] = "Вы поделились заданием %s с %s."
L["ZONE_SHARE_OFFERS"] = "Сообщать, что нужно новым участникам группы"
L["ZONE_SHARE_OFFERS_DESCRIPTION"] =
	'Когда кто-то вступает в вашу группу, сообщает вам в чате, скольких ваших заданий в этой зоне у него нет и какими вы можете поделиться, чтобы вы могли нажать "Поделиться заданиями". Никому ничего не отправляется. Не работает в подземельях и рейдовых группах.'
L["ZONE_SHARE_OFFERS_SOUND"] = "Проигрывать звук"
L["ZONE_SHARE_OFFERS_SOUND_DESCRIPTION"] =
	"Проигрывает сигнал вместе с сообщением на случай, если в чате оживлённо."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] =
	"Проигрывает этот звук сейчас, даже если звук выключен."
L["SAMPLE_EXAMPLE"] = "Пример"
L["SAMPLE_QUEST_LOADING"] = "Загрузка ID задания: %d"
L["DUNGEON_QUESTS_HEADER"] = "Задания подземелий"
L["DUNGEON_QUESTS_INTRO"] =
	"Когда вы входите в подземелье с группой, ваши задания для него объявляются и передаются, а в чате появляется список тех, что вы пропустили."
L["DUNGEON_ANNOUNCE"] = "Автоматическое объявление заданий подземелья"
L["DUNGEON_ANNOUNCE_DESCRIPTION"] =
	"Сообщает группе, какие ваши задания ещё нужно выполнить в подземелье, куда вы только что вошли, чтобы все знали, на что обратить внимание. Задания, готовые к сдаче, не упоминаются. С Questie учитываются и задания, цели которых находятся внутри, включая классовые. В рейдовой группе ничего не происходит."
L["DUNGEON_SHARE"] = "Автоматическая передача заданий подземелья"
L["DUNGEON_SHARE_DESCRIPTION"] =
	"Передаёт каждое задание подземелья, куда вы только что вошли, каждому участнику группы, у которого его нет, в темпе, заданном в разделе Передача заданий. Каждый участник получает их один раз за подземелье, поэтому тот, кто присоединится позже, тоже их получит. Начинается, как только все окажутся в зоне досягаемости, в WoW Forever сразу."
L["DUNGEON_MISSED"] = "Пропущенные задания подземелья"
L["DUNGEON_MISSED_DESCRIPTION"] =
	"При входе в подземелье чат перечисляет задания для него, которые вы могли взять, но не взяли, по одному в строке, с тем, кто их выдаёт, где и можно ли ими поделиться."
-- TRANSLATORS: the heading line above the quest lines; %s is the dungeon
L["DUNGEON_MISSED_QUESTS"] = "Пропущенные задания (%s)"
-- TRANSLATORS: one line per quest: the quest's link, who gives it, then the zone they stand in
L["DUNGEON_MISSED_QUEST"] = "%s выдаёт %s, %s."
-- TRANSLATORS: as DUNGEON_MISSED_QUEST, when the zone isn't known
L["DUNGEON_MISSED_QUEST_NO_ZONE"] = "%s выдаёт %s."
-- TRANSLATORS: %s is the quest's line, DUNGEON_MISSED_QUEST or just the quest's link; used when the quest can be shared
L["DUNGEON_MISSED_SHARABLE"] = "%s (можно передать)"

--------------------------------------------------------------------------------
-- Options: Maps & Objectives Panels
--------------------------------------------------------------------------------

L["TAB_MAPS_OBJECTIVES"] = "Карты и цели"
L["TAB_WAYPOINT_MARKERS_DESCRIPTION"] =
	"Одна метка на карте зоны для каждой цели и места сдачи вместо россыпи значков заданий."
L["MAPS_SUB_PANELS_DESCRIPTION"] =
	'Параметры каждой карты находятся на страницах под этой. Ищите страницы "Миникарта", "Карта зоны" и "Карта континента и мира".'
L["ROUTES_NEED_QUESTIE"] =
	"Questie выключен, поэтому маршрута нет. Включите Questie в списке модификаций."
L["MAPS_NEED_MARKERS"] =
	"Карты и цели выключены, поэтому эти параметры не используются. Их переключатель находится на странице Карты и цели."
L["TAB_MINIMAP"] = "Миникарта"
L["TAB_MINIMAP_DESCRIPTION"] =
	"Метки путевых точек маршрута могут показываться на миникарте рядом со значками Questie."
L["SHOW_MINIMAP_MARKERS"] = "Показывать метки путевых точек на миникарте"
L["SHOW_MINIMAP_MARKERS_DESCRIPTION"] =
	"Ставит на миникарту маленькую метку для каждой путевой точки маршрута рядом со значками Questie. Наведите курсор на метку, чтобы увидеть её задания."
L["MINIMAP_MARKER_SIZE_DESCRIPTION"] =
	"Насколько крупные метки маршрута на миникарте."
L["TAB_ZONE_MAP"] = "Карта зоны"
L["TAB_ZONE_MAP_DESCRIPTION"] =
	"Карта зоны, на которой маршрут проходит между метками путевых точек."
L["FULL_SIZE_MAP"] = "Открывать карту зоны в полном размере"
L["FULL_SIZE_MAP_DESCRIPTION"] =
	"Открывает карту зоны развёрнутой, как это делает её собственная кнопка развёртывания, чтобы маршруту хватало места. Если вы уменьшите карту, в следующий раз она снова откроется в полном размере."
L["HIDE_QUESTIE_ICONS"] = "Скрывать значки заданий на маршруте"
L["HIDE_QUESTIE_ICONS_DESCRIPTION"] =
	"Для всего, что есть на маршруте, скрывает значки Questie на карте, а также маркеры заданий и области целей Blizzard, чтобы их заменили метки маршрута. Также скрывает бледные значки Questie для целей участников группы. Наведите курсор на метку, чтобы увидеть значки Questie."
L["HIDE_PLANNED_MARKERS"] = "Скрывать пока недоступные путевые точки"
L["HIDE_PLANNED_MARKERS_DESCRIPTION"] =
	'Скрывает метки заданий, которые пока нельзя взять, а также их целей и сдачи, то есть те, где написано "После того как…". Маршрут по-прежнему проходит через эти места, а каждая метка появляется, как только задание можно взять или сдать.'
L["MARKER_SIZE"] = "Размер меток"
L["MARKER_SIZE_DESCRIPTION"] = "Насколько крупные метки маршрута на карте зоны."
L["MARKER_SIZE_SMALL"] = "Маленький"
L["MARKER_SIZE_MEDIUM"] = "Средний"
L["MARKER_SIZE_LARGE"] = "Большой"
L["MARKER_SIZE_HUGE"] = "Огромный"
-- TRANSLATORS: a setting on the Zone Map page, and the Quest Arrow menu's row whose sub-menu picks the same thing
L["WAYPOINTS_SHOWN"] = "Показывать на карте зоны"
L["WAYPOINTS_SHOWN_DESCRIPTION"] =
	"Какую часть маршрута рисует карта зоны. Весь маршрут по-прежнему планируется. После этих путевых точек метка … показывает, куда он идёт дальше, а при наведении на неё виден остальной путь. Щелчок по ней показывает весь маршрут, пока вы не закроете карту."
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Zone Map page and the Quest Arrow's menu; %d is how many waypoints, 5, 10 or 20
L["WAYPOINTS_SHOWN_NEXT"] = "Следующие %d целей"
L["WAYPOINTS_SHOWN_ALL"] = "Весь маршрут"
L["TAB_WIDE_MAP"] = "Карта континента и мира"
L["TAB_WIDE_MAP_DESCRIPTION"] =
	"Карты, на которых сразу много зон и где каждая цель и каждая сдача задания получает одну метку поменьше."
L["SHOW_WIDE_MAP_MARKERS"] =
	"Показывать метки путевых точек на картах континента и мира"
L["SHOW_WIDE_MAP_MARKERS_DESCRIPTION"] =
	"Ставит на карты континента и мира метку для каждой цели и сдачи задания вместо значков Questie. Выключите, чтобы видеть там значки Questie."
L["WIDE_MAP_MARKER_SIZE_DESCRIPTION"] =
	"Насколько крупные метки маршрута на картах континента и мира. Каждый размер там меньше, чем на карте зоны, так как эти карты вмещают много зон."

--------------------------------------------------------------------------------
-- Options: Quest Route Panel
--------------------------------------------------------------------------------

L["TAB_QUEST_ROUTE"] = "Маршрут заданий"
L["TAB_QUEST_ROUTE_DESCRIPTION"] =
	"Маршрут через ваши метки путевых точек на карте зоны, в том порядке, в котором их выполнять, от того места, где вы стоите."
L["FEATURE_QUEST_ROUTE_NEEDS_MARKERS"] =
	"Маршрут заданий проходит между метками путевых точек, поэтому он виден, только пока включены Карты и цели."
L["QUEST_ROUTE_OFF_STILL_ARROW"] =
	"Маршрут заданий выключен, поэтому линия не рисуется. Эти параметры по-прежнему выбирают путевые точки Стрелки заданий."
L["ROUTES_LINE_HEADER"] = "Линия маршрута"
L["ROUTES_LINE_DESCRIPTION"] = "Бегущие точки, ведущие от вас к каждой метке."
L["LINE_SPEED"] = "Скорость линии"
L["LINE_SPEED_DESCRIPTION"] = "Как быстро точки бегут к следующей метке."
L["LINE_SPEED_STILL"] = "Неподвижная"
L["LINE_SPEED_SLOW"] = "Медленная"
L["LINE_SPEED_NORMAL"] = "Обычная"
L["LINE_SPEED_FAST"] = "Быстрая"
L["LINE_OPACITY"] = "Непрозрачность линии"
L["LINE_OPACITY_DESCRIPTION"] =
	"Насколько плотные точки; чем ниже, тем больше карты просвечивает сквозь них."
-- TRANSLATORS: a popup with an Okay button each time Plan Ahead (PLAN_AHEAD_ZONE) is chosen
L["PREDICTIVE_ROUTES_POPUP"] =
	'Внимание! "Планировать заранее" планирует всю зону наперёд, поэтому карта может выглядеть немного безумно. Но в этом безумии есть система! Следуйте за стрелкой заданий, чтобы меньше бегать и больше получать опыта. (='
-- TRANSLATORS: the same setting is a switch on the Quest Arrow's menu, labeled ROUTES_MENU_SHOWN_FLIGHTS
L["SHOW_FLIGHT_PATHS"] = "Показывать неоткрытые пути полёта как цели"
L["SHOW_FLIGHT_PATHS_DESCRIPTION"] =
	"Добавляет в маршрут распорядителей полётов вашей зоны, чей путь полёта у вас ещё не открыт, со значком распорядителя полётов. Если у персонажа уже были пути полёта, откройте один раз любую карту полётов, чтобы маршрут узнал, какие у вас есть; до этого ни один не добавляется."
L["LOCAL_QUEST_RANGE"] = "Радиус поиска"
L["LOCAL_QUEST_RANGE_DESCRIPTION"] =
	"На скольких метрах от вас может стоять тот, кто даёт задание, чтобы оно учитывалось. Если меньше 400, можно пройти мимо того, кто даёт задание, раньше, чем маршрут его заметит."
L["LOCAL_ESCORT_QUESTS"] = "Задания сопровождения"
L["LOCAL_ESCORT_QUESTS_DESCRIPTION"] =
	"Ведёт вас за заданиями, где вы охраняете НИП в пути. Они требуют времени и часто группы."
L["LOCAL_OTHER_ZONE_QUESTS"] = "Задания с целями в другой зоне"
L["LOCAL_OTHER_ZONE_QUESTS_DESCRIPTION"] =
	"Ведёт вас за заданиями, у которых цель или сдача есть только за пределами вашей зоны, например отправляющими в следующий город."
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
-- TRANSLATORS: a section of the Quest Route panel: which quests the route guides you to pick up
L["WHAT_TO_ROUTE_HEADER"] = "Что вести по маршруту"
L["WHAT_TO_ROUTE_DESCRIPTION"] =
	"Задания из журнала всегда на маршруте; эти настройки выбирают, какие задания он поведёт вас взять."
L["PLAN_AHEAD_HEADER"] = "Планировать заранее"
L["PLAN_AHEAD_DESCRIPTION"] =
	"Как далеко вперёд маршрут ищет задания, которые можно взять."
-- TRANSLATORS: Plan Ahead's three choices, also the choices under ROUTES_MENU_ROUTE_HEADER on the Quest Arrow's menu
L["PLAN_AHEAD_YOURS"] = "Только мои задания"
L["PLAN_AHEAD_YOURS_DESCRIPTION"] =
	"Только задания из вашего журнала, как в старом аддоне QuestHelper."
L["PLAN_AHEAD_NEARBY"] = "Мои задания + задания поблизости"
L["PLAN_AHEAD_NEARBY_DESCRIPTION"] =
	"Персонажи с заданиями рядом с вами, как точки маршрута, где их взять."
-- TRANSLATORS: the choice that plans the whole zone ahead
L["PLAN_AHEAD_ZONE"] = "Все задания зоны"
L["PLAN_AHEAD_ZONE_DESCRIPTION"] =
	"Взятие, цели и сдача по всей зоне, с последующими заданиями, чтобы вы брали всё для части зоны до того, как туда идти. Цели ещё не взятых заданий отмечены серым. Чем дальше план, тем дольше он рассчитывается."
L["QUEST_DIFFICULTY_HEADER"] = "Сложность заданий"
L["QUEST_DIFFICULTY_DESCRIPTION"] =
	"Уровни заданий, к которым маршрут ведёт вас, чтобы их взять."
L["QUEST_TYPES_HEADER"] = "Типы заданий, которые брать по пути"
L["QUEST_TYPES_DESCRIPTION"] =
	"Типы заданий, к которым маршрут ведёт вас, чтобы их взять."
-- TRANSLATORS: added to the end of each Quest Types switch's tooltip
L["QUEST_TYPES_UNCHECKED"] =
	"Если не отмечено, всё равно видно на карте серым, с причиной."
-- TRANSLATORS: Era and Forever call quests with tag 1 Elite; TBC and later call them Group (PICK_UP_GROUP)
L["PICK_UP_ELITE"] = "Элитные задания"
L["PICK_UP_ELITE_DESCRIPTION"] =
	"Ведёт вас за элитными заданиями. Задание вашего уровня можно сделать в одиночку; на 4 уровня выше может понадобиться друг-другой."
L["PICK_UP_GROUP"] = "Групповые задания"
L["PICK_UP_GROUP_DESCRIPTION"] =
	"Ведёт вас за заданиями для группы. Задание вашего уровня часто можно сделать в одиночку; на несколько уровней выше может понадобиться друг-другой."
L["PICK_UP_PVP"] = "PvP-задания"
L["PICK_UP_PVP_DESCRIPTION"] =
	"Ведёт вас за заданиями, где вы сражаетесь с другими игроками или отправляетесь на поле боя."
L["PICK_UP_DUNGEON"] = "Задания подземелий"
-- TRANSLATORS: PICK_UP_DUNGEON on games with heroic dungeons (TBC and later)
L["PICK_UP_DUNGEON_HEROIC"] = "Задания подземелий и героические"
L["PICK_UP_RAID"] = "Рейдовые задания"
L["PICK_UP_INSTANCE_DESCRIPTION"] = "Ведёт только к месту взятия; цели внутри."
L["ROUTE_FOCUS_HEADER"] = "Приоритет маршрута"
L["ROUTE_FOCUS_DESCRIPTION"] =
	"Как маршрут выбирает и упорядочивает то, что вы берёте."
L["ROUTE_FOCUS_FASTEST"] = "Быстрее всего"
L["ROUTE_FOCUS_FASTEST_DESCRIPTION"] =
	"Все задания, что позволяют ваши настройки, с наименьшей ходьбой."
-- TRANSLATORS: Experimental: the option is new and may change
L["ROUTE_FOCUS_XP"] = "Больше всего опыта в час (экспериментально)"
L["ROUTE_FOCUS_XP_DESCRIPTION"] =
	"Пропускает задания, которые дают слишком мало за дорогу к ним. Это новинка, поэтому отзывы приветствуются."
L["ROUTES_PARTY_HEADER"] = "Группа"
L["ROUTES_PARTY_DESCRIPTION"] = "Что ваша группа добавляет к маршруту."
L["PARTY_QUESTS"] = "Учитывать задания участников группы"
L["PARTY_QUESTS_DESCRIPTION"] =
	"В группе маршрут и Стрелка заданий учитывают и задания, которые есть у участников группы, но нет у вас, и показывают их так же, как ваши. Чтобы делиться ими, Questie нужен у обеих сторон. Их задания подземелий не учитываются, так как их цели находятся внутри подземелья."
L["GROUP_UP"] = "Сбор группы"
L["GROUP_UP_DESCRIPTION"] =
	'В группе, когда кто-то в вашей зоне находится за пределами вашей миникарты, Стрелка заданий показывает "Сбор группы" и указывает на него или на середину между всеми, а карта мира отмечает это место, чтобы вы выполняли задания вместе.'

--------------------------------------------------------------------------------
-- Options: Quest Arrow Panel
--------------------------------------------------------------------------------

L["TAB_QUEST_ARROW"] = "Стрелка заданий"
L["TAB_QUEST_ARROW_DESCRIPTION"] =
	"Стрелка на экране, указывающая на следующую путевую точку маршрута, с тем, что там нужно сделать. Наведите на неё курсор, чтобы открыть её меню."
L["QUEST_ARROW_HEADER"] = "Стрелка"
L["QUEST_ARROW_DESCRIPTION"] =
	"Где находится Стрелка заданий и какого она размера."
L["ARROW_SIZE"] = "Размер стрелки"
L["ARROW_SIZE_DESCRIPTION"] =
	"Насколько крупная Стрелка заданий вместе с текстом под ней."
L["LOCK_ARROW"] = "Закрепить Стрелку заданий"
L["LOCK_ARROW_DESCRIPTION"] =
	"Оставляет Стрелку заданий на месте, так что перетаскивание ничего не делает."
L["RESET_ARROW"] = "Сбросить положение стрелки"
L["RESET_ARROW_DESCRIPTION"] =
	"Возвращает Стрелку заданий на исходное место, вверху по центру экрана."
L["QUEST_ARROW_TEXT_HEADER"] = "Под стрелкой"
L["QUEST_ARROW_TEXT_DESCRIPTION"] = "Что Стрелка заданий перечисляет под собой."
L["SHOW_DISTANCE"] = "Показывать расстояние до следующей цели"
-- TRANSLATORS: the first %s is ROUTES_OBJECTIVE_AREA and the second is ROUTES_ARRIVED, as the Quest Arrow shows them
L["SHOW_DISTANCE_DESCRIPTION"] =
	'Показывает, сколько метров до следующей путевой точки. "%s" и "%s" показываются в любом случае.'
L["SHOW_ARROW_QUESTS"] = "Показывать задания и цели"
L["SHOW_ARROW_QUESTS_DESCRIPTION"] =
	"Перечисляет задания у следующей путевой точки, у каждого то, что там осталось сделать."
L["QUESTS_LISTED"] = "Максимум заданий в списке"
-- TRANSLATORS: %s is ROUTES_MORE_TASKS for 2 quests, as the Quest Arrow shows it
L["QUESTS_LISTED_DESCRIPTION"] =
	'Сколько заданий самое большее Стрелка заданий перечисляет под собой для одной путевой точки. Остальные считаются отдельной строкой, например "%s".'
L["SHOW_ITEM_BUTTONS"] = "Показывать кнопки предметов заданий"
L["SHOW_ITEM_BUTTONS_DESCRIPTION"] =
	'Ставит кнопку рядом с каждым заданием в списке Стрелки заданий, для которого нужно использовать предмет, например бросить его, посадить или применить на цель. Нажмите кнопку, чтобы использовать предмет, или назначьте клавишу для команды "Использовать предмет задания" в разделе Назначение клавиш на странице Pretty Wide Quest Log, чтобы использовать первый из них. В бою кнопки остаются на месте, пока бой не закончится.'
-- TRANSLATORS: the same setting is a switch on the Quest Arrow's menu, labeled ROUTES_MENU_SHOWN_NEXT
L["SHOW_NEXT_OBJECTIVE"] = "Показывать следующие цели"
-- TRANSLATORS: the first %s is ROUTES_OBJECTIVE_AREA and the second is ROUTES_NEXT_OBJECTIVE, as the Quest Arrow shows them
L["SHOW_NEXT_OBJECTIVE_DESCRIPTION"] =
	'Когда показана "%s", ниже приглушённо выводится "%s" с маленькой стрелкой к следующей путевой точке и тем, что там нужно сделать.'
L["QUEST_ARROW_HIDING_HEADER"] = "Скрытие"
L["QUEST_ARROW_HIDING_DESCRIPTION"] =
	"Когда Стрелка заданий скрывается, чтобы не мешать."
L["HIDE_IN_RAIDS"] = "Скрывать в рейдовых группах"
L["HIDE_IN_RAIDS_DESCRIPTION"] =
	"Скрывает Стрелку заданий, пока вы в рейдовой группе."
L["HIDE_IN_INSTANCES"] = "Скрывать в подземельях"
L["HIDE_IN_INSTANCES_DESCRIPTION"] =
	"Скрывает Стрелку заданий в подземельях, рейдах и на полях боя."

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
	"Чтобы скопировать ссылку, щелкните по её полю, затем нажмите Ctrl+A и Ctrl+C."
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
-- TRANSLATORS: each QUEST_TYPE_* is what the matching QUEST_SUFFIX_* letter above stands for
L["QUEST_TYPE_DUNGEON"] = "подземелье"
L["QUEST_TYPE_RAID"] = "рейд"
L["QUEST_TYPE_GROUP"] = "группа"
L["QUEST_TYPE_ELITE"] = "элитное"
L["QUEST_TYPE_PVP"] = "ПвП"
-- TRANSLATORS: %s is the QUEST_LEVEL_LEGEND_ENTRY pairs, joined by LIST_SEPARATOR
L["QUEST_LEVEL_LEGEND"] = "Буквы после уровня обозначают тип задания. %s."
-- TRANSLATORS: the first %s is a QUEST_SUFFIX_* letter and the second is its QUEST_TYPE_* word, as in "D dungeon"
L["QUEST_LEVEL_LEGEND_ENTRY"] = "%s %s"
L["QUEST_ID"] = "ID задания %d"
-- TRANSLATORS: a quest reward choice's tooltip line, under the item; it has the coin that marks the choice worth the most at a vendor
L["REWARD_SELLS_MOST"] = "Продаётся дороже остальных наград."
L["REWARD_HONOR"] = "Честь:"
-- TRANSLATORS: the first %d is this quest's step in its chain and the second is how many steps the chain has
L["QUEST_CHAIN_PROGRESS"] = "Цепочка заданий (%d из %d)"
-- TRANSLATORS: %s is the time left as the game writes it, such as "3 Hr 12 Min"
L["DAILY_RESET"] = "Ежедневные задания обновятся через %s."
-- TRANSLATORS: a row in the menu that opens on hovering a Quest ID; shows the quest's Wowhead address to copy
L["WOWHEAD_LINK_ACTION"] = "Получить ссылку на Wowhead"
L["WOWHEAD_LINK_COPY"] =
	"Нажмите Ctrl+C (Cmd+C на Mac), чтобы скопировать ссылку на Wowhead."
-- TRANSLATORS: in the quest list's place while the search box over it matches no quest
L["QUEST_LOG_SEARCH_NONE"] = "Нет подходящих заданий."
L["QUEST_MENU_LEAVE_OFF_ROUTE"] = "Убрать с маршрута"
L["HIDE_MAP"] = "Скрыть карту"
-- TRANSLATORS: a menu row, beside ROUTES_CLICK_LEFT on a quest giver on the quest log's map, and on a world map marker with one quest to pick up; hides the quest from the maps and the route
L["HIDE_QUEST"] = "Скрыть задание"
-- TRANSLATORS: a world map marker's menu row when the marker has several quests to pick up; %s is a quest's name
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
-- TRANSLATORS: an item tooltip's heading after "PWQL //"; the quests that need the item are listed under it
L["ZONE_INFO_NEEDED_FOR"] = "Нужно для"
L["ZONE_INFO_LINK_ITEM"] = "Ссылка в чат"
L["ZONE_INFO_IN_BAGS"] = "В сумках"
L["ZONE_INFO_IN_BANK"] = "В банке"
L["ZONE_INFO_MENU_QUEST"] = "Это задание"
L["ZONE_INFO_MENU_HERE"] = "Где вы сейчас"
L["ZONE_INFO_MENU_LOG"] = "Ваши задания"
L["ZONE_INFO_MENU_AVAILABLE"] = "Больше всего заданий для вас"
L["ZONE_INFO_NO_QUESTS"] = "Нет заданий из других зон для этой зоны."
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
-- TRANSLATORS: %s is where a city's gate leads, the zone around it or the city itself, such as "Durotar" or "Orgrimmar"
L["ROUTES_EXIT_TO"] = "Идите в %s"
-- TRANSLATORS: under a quest to pick up on the world map, why the route doesn't go there
L["ROUTES_OFF_ROUTE_ESCORT"] = "Задание сопровождения, не на маршруте"
L["ROUTES_OFF_ROUTE_ELSEWHERE"] = "Ведёт в другую зону, не на маршруте"
L["ROUTES_OFF_ROUTE_DUNGEON"] = "Задание подземелья, не на маршруте"
L["ROUTES_OFF_ROUTE_RAID"] = "Задание рейда, не на маршруте"
L["ROUTES_OFF_ROUTE_LOG_FULL"] = "Журнал заданий заполнен, не на маршруте"
L["ROUTES_OFF_ROUTE_FAR"] = "За радиусом поиска, не на маршруте"
L["ROUTES_OFF_ROUTE_ELITE"] = "Элитное задание, не на маршруте"
L["ROUTES_OFF_ROUTE_GROUP"] = "Групповое задание, не на маршруте"
L["ROUTES_OFF_ROUTE_PVP"] = "PvP-задание, не на маршруте"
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
-- TRANSLATORS: the title of the "…" marker's tooltip where the zone map stops drawing the route; in ROUTES_MORE_WAYPOINTS, %d is how many waypoints it hides
L["ROUTES_MORE_WAYPOINT"] = "Ещё 1 путевая точка"
L["ROUTES_MORE_WAYPOINTS"] = "Ещё путевые точки (%d)"
L["ROUTES_MORE_WAYPOINTS_DESCRIPTION"] =
	'Остальной маршрут, виден, пока вы наводите курсор. Сколько точек рисует карта, задаёт "Показывать на карте зоны" в разделе "Карта зоны" окна настроек.'
L["ROUTES_CLICK_DRAG"] = "Перетаскивание"
L["ROUTES_CLICK_RIGHT"] = "Правый щелчок"
L["ROUTES_CLICK_LEFT"] = "Левый щелчок"
L["ROUTES_CLICK_MIDDLE"] = "Средний щелчок"
L["ROUTES_CLICK"] = "Щелчок"
-- TRANSLATORS: beside ROUTES_CLICK, or the bound key, on a Quest Arrow item button's tooltip
L["ROUTES_CLICK_USE_ITEM"] = "Использовать предмет"
-- TRANSLATORS: the title of a Quest Arrow target button's tooltip; %s is the mob a click targets
L["ROUTES_TARGET_TIP"] = "Выбрать %s целью"
-- TRANSLATORS: the key binding's name in the game's Key Bindings list, under the add-on's name
L["BINDING_USE_QUEST_ITEM"] = "Использовать предмет задания"
L["ROUTES_DRAG_MOVE"] = "Переместить Стрелку заданий"
L["ROUTES_RIGHT_CLICK_IGNORE_WAYPOINT"] = "Игнорировать эту путевую точку"
-- TRANSLATORS: right-clicking a map marker for one objective, which leaves it off the route or puts it back
L["ROUTES_RIGHT_CLICK_IGNORE"] = "Игнорировать эту цель"
L["ROUTES_RIGHT_CLICK_UNIGNORE"] = "Вернуть на маршрут"
-- TRANSLATORS: beside ROUTES_CLICK or ROUTES_CLICK_RIGHT, on Zone Info and on a map marker for a quest to pick up; puts the quest on the route
L["ROUTES_ADD_TO_ROUTE"] = "Добавить в маршрут"
-- TRANSLATORS: as ROUTES_ADD_TO_ROUTE, for a quest to pick up already put on the route; takes it back off
L["ROUTES_TAKE_OFF_ROUTE"] = "Убрать из маршрута"
L["ROUTES_MIDDLE_CLICK_RESET_ZONE"] = "Сбросить эту зону"
-- TRANSLATORS: beside ROUTES_CLICK on the "…" marker's tooltip; the whole route shows until the map closes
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
-- TRANSLATORS: the menu of the world map's round button that hides or shows the route: its title, and the note under its switch
L["ROUTES_MAP_TOGGLE"] = "Маршрут и цели"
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
-- TRANSLATORS: a choice under WAYPOINTS_SHOWN on the Quest Arrow's menu (no markers on the zone map), and the gray row in the Ignore sub-menu while nothing is ignored
L["ROUTES_MENU_NONE"] = "Нет"
-- TRANSLATORS: the Quest Arrow menu's row naming what a right-click on the arrow does
L["ROUTES_MENU_IGNORE_CURRENT"] = "Игнорировать текущие цели"
-- TRANSLATORS: the Quest Arrow menu's row naming what a middle-click on the arrow does
L["ROUTES_MENU_RESET_ZONE"] = "Сбросить текущую зону"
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
L["ROUTES_MENU_SHOWN_FLIGHTS"] = "Пути полёта"
L["ROUTES_MENU_SHOWN_PARTY"] = "Задания участников группы"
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
-- TRANSLATORS: a switch in the Quest Arrow menu's Arrow sub-menu, beside Quest Item Buttons
L["ROUTES_MENU_SHOWN_TARGET_BUTTON"] = "Кнопки выбора цели"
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
