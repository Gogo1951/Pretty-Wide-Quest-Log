local L = LibStub("AceLocale-3.0"):NewLocale("Pretty-Wide-Quest-Log", "deDE")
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
	"Version %s. Die Einstellungen (einschließlich der Option, diese Nachricht zu deaktivieren) findest du unter Optionen > AddOns > Pretty Wide Quest Log. Gefällt dir dieses Add-on? Erzähl einem Freund davon, füge es auf CurseForge zu deinen Favoriten hinzu oder gib ihm auf GitHub einen Star. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "Aus Sicherheitsgründen kann das Optionsmenü im Kampf nicht geöffnet werden."
L["CHAT_KEY_BINDINGS_IN_COMBAT"] =
	"Aus Sicherheitsgründen kann die Tastaturbelegung des Spiels im Kampf nicht geöffnet werden."
-- TRANSLATORS: the first %s is the game menu's Options label, the second its Key Bindings label, both from the client
L["KEY_BINDINGS_LOCATION"] = "Öffne das Spielmenü, dann %s, dann %s, und suche den Abschnitt Pretty Wide Quest Log."
L["CHAT_QUESTIE_MISSING_FEATURES"] =
	"Ohne Questie gibt es keine Questroute und keinen Questpfeil, die Questkarte zeigt weniger, und Questreihen sowie die Abgabe-Übersicht bleiben verborgen. Aktiviere Questie in der AddOn-Liste, um sie zu sehen."
L["CHAT_PREDECESSOR_LOADED"] =
	"Wide Quest Log Plus ist ebenfalls aktiviert, und die beiden kommen sich beim Questlog in die Quere. Deaktiviere Wide Quest Log Plus in der AddOn-Liste und lade dann neu."

--------------------------------------------------------------------------------
-- Options: General Panel
--------------------------------------------------------------------------------

L["OPTIONS_RESET"] = "Zurücksetzen"
L["OPTIONS_DESCRIPTION"] =
	"Breites Questlog und Questhelfer zum Leveln: eine Questroute durch die Quests, die du wählst, ein Wegpunkt-Pfeil, Queststufen, Kürzel, Belohnungen, Questreihen, eine Questkarte und Quests mit der Gruppe teilen. Funktioniert mit Questie, Spoken, VoiceOver und ElvUI."
L["ENABLE_WELCOME_MESSAGE"] = "Willkommensnachricht aktivieren"
L["ENABLE_WELCOME_MESSAGE_DESCRIPTION"] = "Zeigt beim Einloggen die Willkommensnachricht von Pretty Wide Quest Log."
L["OPTIONS_FEATURES_HEADER"] = "Funktionen"
L["WIDE_QUEST_LOG"] = "Breites Questlog"
L["FEATURE_WIDE_QUEST_LOG_DESCRIPTION"] =
	"Ersetzt Blizzards Questlog durch das breite, mit der Karte daneben. Wird nach einem Neuladen wirksam."
L["SHOW_EXPAND_ALL"] = "Schaltfläche zum Aus- und Einklappen aller Zonen zeigen"
L["SHOW_EXPAND_ALL_DESCRIPTION"] =
	"Fügt neben dem Suchfeld des Questlogs eine Schaltfläche hinzu, die alle Zonen auf einmal aus- oder einklappt."
-- TRANSLATORS: the button SHOW_EXPAND_ALL adds to the quest log; opens every zone in the quest list, or closes them all
L["QUEST_LOG_EXPAND_ALL"] = "Alle ausklappen"
L["QUEST_LOG_COLLAPSE_ALL"] = "Alle einklappen"
-- TRANSLATORS: a switch on the main page
L["QUEST_ROUTE"] = "Questroute"
L["QUEST_ARROW"] = "Questpfeil"
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["AUTOMATION"] = "Automatisierung"
L["FEATURE_AUTOMATION_DESCRIPTION"] =
	"Nimmt Quests an, gibt sie ab und wählt Belohnungen für dich, wie unter Automatisierung eingestellt. Ist es aus, machst du jeden Klick selbst."
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["GROUP_QUESTING"] = "Questen in der Gruppe"
L["FEATURE_GROUP_QUESTING_DESCRIPTION"] =
	"Teilen, Ansagen und gemeinsames Questen, wie unter Questen in der Gruppe eingestellt."
-- TRANSLATORS: the page's name in the list of pages; TAB_QUESTS_TITLE is the title at its top
L["TAB_QUESTS"] = "Quests"
L["TAB_QUESTS_TITLE"] = "Quests zum Annehmen"
L["QUEST_LEVELS_HEADER"] = "Queststufen"
-- TRANSLATORS: the first %d is your level, then the lowest and the highest quest level that show
L["QUEST_LEVELS_RANGE"] = "Auf Stufe %d sind das Quests von Stufe %d bis %d."
L["YOUR_ROUTE_HEADER"] = "Deine Route"
L["TAB_MAPS"] = "Karten"
L["ZONE_MAP_HEADER"] = "Zonenkarte"
L["OTHER_MAPS_HEADER"] = "Andere Karten"
L["TAB_AUTOMATION_DESCRIPTION"] = "Was das Add-on für dich klickt."
L["ENABLE_AUTOMATION"] = "Automatisierung aktivieren"
L["ENABLE_AUTOMATION_DESCRIPTION"] = "Ist es aus, machst du jeden Klick selbst. Deine Auswahl darunter bleibt erhalten."
L["AUTOMATION_HOLD_SHIFT"] = "Halte Umschalt gedrückt, während du mit einem Questgeber sprichst, um es selbst zu tun."
L["TAB_GROUP_QUESTING_DESCRIPTION"] = "Questen mit Freunden."
L["ENABLE_GROUP_QUESTING"] = "Questen in der Gruppe aktivieren"
L["ENABLE_GROUP_QUESTING_DESCRIPTION"] = "Schaltet alles auf dieser Seite ein oder aus."
L["QUEST_TOOLTIPS"] = "Quest-Tooltips"
L["FEATURE_QUEST_TOOLTIPS_DESCRIPTION"] =
	"Ordnet die Questzeilen, die Questie den Tooltips von Gegnern, Objekten, Gegenständen und Kartensymbolen hinzufügt, so an, wie der Questpfeil einen Wegpunkt auflistet, mit dem Fortschritt deiner Gruppe unter jedem Ziel. Schalte es aus, um Questies eigene Zeilen zu sehen."
-- TRANSLATORS: Maps is the page named TAB_MAPS
L["FEATURE_QUEST_ROUTE_DESCRIPTION"] =
	"Eine Markierung für jedes Ziel, verbunden zu einer Route in der Reihenfolge, in der du sie erledigst. Wo sie erscheint, steht unter Karten."
L["FEATURE_QUEST_ARROW_DESCRIPTION"] =
	"Zeigt einen Pfeil auf dem Bildschirm, den Questpfeil, der zum nächsten Wegpunkt der Route zeigt, mit den Quests und Zielen, die dort zu erledigen sind. Standardmäßig wird er in Schlachtzugsgruppen und Instanzen ausgeblendet. Solange er an ist, blendet er Blizzards Questverfolgung aus."
L["RELOAD_PROMPT"] = "Pretty Wide Quest Log wechselt das Questlog erst nach einem Neuladen. Jetzt neu laden?"
L["OPTIONS_KEY_BINDINGS_HEADER"] = "Tastaturbelegung"
L["OPTIONS_KEY_SET"] = "Taste festlegen"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Öffnet die Tastaturbelegung des Spiels, in der Pretty Wide Quest Log einen eigenen Abschnitt hat."

--------------------------------------------------------------------------------
-- Options: Automation Panel
--------------------------------------------------------------------------------

L["PICK_BEST_REWARD"] = "Beste Belohnung auswählen"
L["PICK_BEST_REWARD_DESCRIPTION"] =
	"Wählt Pawns Verbesserung, wenn du Pawn nutzt, sonst die Belohnung, die beim Händler am meisten bringt. Klicke eine andere an, um sie stattdessen zu nehmen."
L["AUTO_ACCEPT"] = "Quests annehmen"
-- TRANSLATORS: Quests is the page named TAB_QUESTS
L["AUTO_ACCEPT_DESCRIPTION"] =
	"Nimmt Quests der Stufen und Arten an, die du auf der Seite Quests gewählt hast. Der Rest wartet auf dich."
L["AUTO_TURN_IN"] = "Quests abgeben"
L["AUTO_TURN_IN_DESCRIPTION"] =
	"Gibt deine fertigen Quests ab. Eine mit Belohnungsauswahl oder eine, die Gold oder Handwerksmaterialien kostet, wartet auf dich."

--------------------------------------------------------------------------------
-- Options: Group Questing Panel
--------------------------------------------------------------------------------

L["SHARE_ON_PICK_UP"] = "Angenommene Quests teilen"
L["SHARE_ON_PICK_UP_DESCRIPTION"] =
	"Teilt in einer Gruppe eine angenommene Quest mit den Mitgliedern, die sie nicht haben."
-- TRANSLATORS: the first %s is the quest's name, the second the party members' names, joined by LIST_SEPARATOR
L["SHARE_ON_PICK_UP_PRINT"] = "%s geteilt mit %s."
L["ZONE_SHARE_OFFERS"] = "Mir sagen, was neue Gruppenmitglieder brauchen"
L["ZONE_SHARE_OFFERS_DESCRIPTION"] =
	"Wenn jemand beitritt, erfährst du, wie viele deiner Quests hier dieser Person nützen könnten."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Spielt diesen Ton jetzt ab, egal ob der Ton eingeschaltet ist oder nicht."
L["SAMPLE_EXAMPLE"] = "Beispiel"
L["SAMPLE_QUEST_LOADING"] = "Lade Quest-ID: %d"
L["DUNGEON_ANNOUNCE"] = "Dungeonquests ansagen"
L["DUNGEON_ANNOUNCE_DESCRIPTION"] = "Sagt deiner Gruppe beim Betreten eines Dungeons, welche Quests du darin hast."
L["DUNGEON_SHARE"] = "Dungeonquests teilen"
L["DUNGEON_SHARE_DESCRIPTION"] = "Teilt beim Betreten eines Dungeons dessen Quests mit deiner Gruppe."
-- TRANSLATORS: the heading line above the quest lines; %s is the dungeon
L["DUNGEON_MISSED_QUESTS"] = "Verpasste Quests für %s"
-- TRANSLATORS: one line per quest: the quest's link, who gives it, then the zone they stand in
L["DUNGEON_MISSED_QUEST"] = "%s erhältlich bei %s, in %s."
-- TRANSLATORS: as DUNGEON_MISSED_QUEST, when the zone isn't known
L["DUNGEON_MISSED_QUEST_NO_ZONE"] = "%s erhältlich bei %s."
-- TRANSLATORS: %s is the quest's line, DUNGEON_MISSED_QUEST or just the quest's link; used when the quest can be shared
L["DUNGEON_MISSED_SHARABLE"] = "%s (Teilbar)"
-- TRANSLATORS: a switch on the Group Questing page, and in the Quest Arrow menu's Plan sub-menu
L["PARTY_QUESTS"] = "Quests von Gruppenmitgliedern"
L["PARTY_QUESTS_DESCRIPTION"] = "Setzt Quests, die deine Gruppe hat und du nicht, auf deine Route."
L["GROUP_UP"] = "Zur Gruppe aufschließen"
L["GROUP_UP_DESCRIPTION"] =
	"Wenn jemand in deiner Zone nicht auf deiner Minikarte zu sehen ist, führt euch der Questpfeil zueinander."

--------------------------------------------------------------------------------
-- Options: Maps Panel
--------------------------------------------------------------------------------

L["TAB_WAYPOINT_MARKERS_DESCRIPTION"] =
	"Eine Markierung auf der Zonenkarte für jedes Questziel und jede Abgabe, anstelle eines Haufens von Questsymbolen."
L["ROUTES_NEED_QUESTIE"] =
	"Questie ist ausgeschaltet, daher gibt es keine Route zum Anzeigen. Aktiviere Questie in der AddOn-Liste."
-- TRANSLATORS: %s is QUEST_ROUTE
L["MAPS_ROUTE_OFF"] =
	"%s ist ausgeschaltet, daher werden diese Einstellungen nicht verwendet. Der Schalter ist auf der Seite Pretty Wide Quest Log."
L["SHOW_MINIMAP_MARKERS"] = "Wegpunkt-Markierungen auf der Minikarte zeigen"
L["SHOW_MINIMAP_MARKERS_DESCRIPTION"] =
	"Setzt für jeden Wegpunkt der Route eine kleine Markierung auf die Minikarte, neben Questies Symbole. Fahre mit der Maus über eine, um ihre Quests zu sehen."
L["FULL_SIZE_MAP"] = "Zonenkarte in voller Größe öffnen"
L["FULL_SIZE_MAP_DESCRIPTION"] = "Öffnet die Zonenkarte maximiert, damit die Route Platz hat."
L["HIDE_PLANNED_MARKERS"] = "Wegpunkte ausblenden, die noch nicht möglich sind"
L["HIDE_PLANNED_MARKERS_DESCRIPTION"] =
	"Blendet die Markierungen für Quests aus, die du noch nicht annehmen kannst, sowie für deren Ziele und Abgaben."
-- TRANSLATORS: a setting on the Maps page, and the Quest Arrow menu's row whose sub-menu picks the same thing
L["WAYPOINTS_SHOWN"] = "Auf der Zonenkarte zeigen"
L["WAYPOINTS_SHOWN_DESCRIPTION"] = "Wie viel der Route die Zonenkarte zeichnet."
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu; %d is how many waypoints, 5, 10 or 20
L["WAYPOINTS_SHOWN_NEXT"] = "Nächste %d Ziele"
L["WAYPOINTS_SHOWN_ALL"] = "Ganze Route"
L["SHOW_WIDE_MAP_MARKERS"] = "Wegpunkt-Markierungen auf Kontinent- und Weltkarten zeigen"
L["SHOW_WIDE_MAP_MARKERS_DESCRIPTION"] =
	"Setzt für jedes Ziel und jede Abgabe eine Markierung auf die Kontinent- und Weltkarten, anstelle von Questies Symbolen. Schalte es aus, um dort stattdessen Questies Symbole zu sehen."

--------------------------------------------------------------------------------
-- Options: Quests Panel
--------------------------------------------------------------------------------

-- TRANSLATORS: the %s are QUEST_ROUTE and QUEST_ARROW
L["QUESTS_ROUTE_OFF"] =
	"%s und %s sind ausgeschaltet, daher werden diese Einstellungen nicht verwendet. Die Schalter sind auf der Seite Pretty Wide Quest Log."
-- TRANSLATORS: as QUESTS_ROUTE_OFF, while Accept Quests (AUTO_ACCEPT) is on
L["QUESTS_ROUTE_OFF_ACCEPT"] =
	"%s und %s sind ausgeschaltet, daher verwendet nur Quests annehmen die Stufen und Arten hier. Die Schalter sind auf der Seite Pretty Wide Quest Log."
-- TRANSLATORS: a popup with an Okay button each time Plan Ahead (PLAN_AHEAD_ZONE) is chosen
L["PREDICTIVE_ROUTES_POPUP"] =
	"Achtung! Vorausplanen plant die ganze Zone im Voraus, deshalb kann deine Karte etwas verrückt aussehen. Aber der Wahnsinn hat Methode! Folge dem Questpfeil, dann läufst du weniger und sammelst mehr EP. (="
-- TRANSLATORS: a switch on the Quests page, and in the Quest Arrow menu's Plan sub-menu
L["SHOW_FLIGHT_PATHS"] = "Unentdeckte Flugrouten"
L["SHOW_FLIGHT_PATHS_DESCRIPTION"] = "Fügt der Route Flugmeister hinzu, mit denen du noch nicht gesprochen hast."
L["LOCAL_ESCORT_QUESTS"] = "Eskortquests"
L["LOCAL_ESCORT_QUESTS_DESCRIPTION"] = "Du beschützt unterwegs einen NSC. Das braucht Zeit und oft eine Gruppe."
L["LOCAL_OTHER_ZONE_QUESTS"] = "Ziele in einer anderen Zone"
L["LOCAL_OTHER_ZONE_QUESTS_DESCRIPTION"] =
	"Quests mit einem Ziel oder einer Abgabe außerhalb der Zone, in der du bist."
L["LOCAL_QUEST_LEVEL"] = "Niedrigste Queststufe"
L["LOCAL_QUEST_LEVEL_DESCRIPTION"] =
	"Quests, die mehr als so viele Stufen unter dir liegen, bleiben außen vor. Keine Grenze nimmt auch graue Quests mit, so viele Questie anzeigt."
L["LOCAL_HIGHEST_QUEST_LEVEL"] = "Höchste Queststufe"
L["LOCAL_HIGHEST_QUEST_LEVEL_DESCRIPTION"] =
	"Quests, die mehr als so viele Stufen über dir liegen, erscheinen grau auf der Karte, mit der Stufe, ab der sie auf die Route kommen, damit dich die Route nicht zu einer schickt, die noch zu schwer ist."
-- TRANSLATORS: %d is a number of levels, 3, 6 or 9, above or below the player's own
L["LOCAL_LEVELS_ABOVE"] = "%d Stufen über dir"
-- TRANSLATORS: Highest Quest Level's choice that leaves off every quest above the player's own level
L["LOCAL_LEVELS_YOUR_LEVEL"] = "Deine Stufe"
L["LOCAL_LEVELS_BELOW"] = "%d Stufen unter dir"
-- TRANSLATORS: Lowest Quest Level's choice that leaves no quest off for being too low, gray ones included
L["LOCAL_LEVELS_NO_LIMIT"] = "Keine Grenze"
L["WHAT_TO_ROUTE_DESCRIPTION"] =
	"Quests in deinem Questlog sind immer auf der Route; diese Einstellungen legen fest, zu welchen Quests sie dich zum Annehmen führt."
L["PLAN_AHEAD_HEADER"] = "Vorausplanen"
L["PLAN_AHEAD_DESCRIPTION"] = "Wie weit die Route nach Quests zum Annehmen vorausschaut."
-- TRANSLATORS: Plan Ahead's three choices, also the choices under ROUTES_MENU_ROUTE_HEADER on the Quest Arrow's menu
L["PLAN_AHEAD_YOURS"] = "Nur meine Quests"
L["PLAN_AHEAD_NEARBY"] = "Auch Quests in der Nähe"
-- TRANSLATORS: the choice that plans the whole zone ahead
L["PLAN_AHEAD_ZONE"] = "Alle Quests der Zone"
L["QUEST_TYPES_HEADER"] = "Questarten"
-- TRANSLATORS: added to the end of each Quest Types switch's tooltip, but Objectives in Another Zone's
L["QUEST_TYPES_UNCHECKED"] = "Nicht angehakt verschwinden sie auch von der Karte."
-- TRANSLATORS: added to the end of that one switch's tooltip
L["OTHER_ZONE_UNCHECKED"] = "Nicht angehakt erscheinen sie trotzdem grau auf der Karte, mit dem Grund."
-- TRANSLATORS: Era and Forever call quests with tag 1 Elite; TBC and later call them Group (PICK_UP_GROUP)
L["PICK_UP_ELITE"] = "Elitequests"
-- TRANSLATORS: the tooltip of PICK_UP_ELITE and PICK_UP_GROUP; One is a quest
L["PICK_UP_ELITE_DESCRIPTION"] =
	"Eine auf deiner Stufe schaffst du allein. Eine 4 Stufen höher braucht vielleicht ein, zwei Freunde."
L["PICK_UP_GROUP"] = "Gruppenquests"
L["PICK_UP_PVP"] = "PvP-Quests"
L["PICK_UP_PVP_DESCRIPTION"] = "Kämpfe gegen andere Spieler oder ein Schlachtfeld."
L["PICK_UP_DUNGEON"] = "Dungeonquests"
-- TRANSLATORS: PICK_UP_DUNGEON on games with heroic dungeons (TBC and later)
L["PICK_UP_DUNGEON_HEROIC"] = "Dungeon- und heroische Quests"
L["PICK_UP_RAID"] = "Schlachtzugsquests"
L["PICK_UP_INSTANCE_DESCRIPTION"] = "Zeigt, wo du sie annimmst. Die Ziele sind drinnen."

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Hilf Pretty Wide Quest Log beim Stufenaufstieg"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Dieses Add-on wurde von Spielern entwickelt, die dieses Spiel lieben und es für alle so unterhaltsam wie möglich machen wollen. Wir werden nie um Spenden bitten. Die eigentliche Belohnung ist das Wissen, dass unsere Arbeit das Spiel für dich ein bisschen besser macht. Wenn das so ist, würden wir uns freuen, davon zu hören!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Hier sind ein paar Möglichkeiten, wie du uns helfen kannst, mehr Spieler zu erreichen."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Feedback geben: Einen Fehler gefunden oder eine Idee? Sag uns auf Discord Bescheid. Dein Feedback hilft uns, das Add-on zu verbessern, und Pull Requests sind jederzeit willkommen."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Einem Freund erzählen: Kennst du jemanden, dem dieses Add-on gefallen könnte? Erzähl ihm davon. Mundpropaganda hilft mehr Spielern, großartige Add-ons zu entdecken."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Auf CurseForge favorisieren: Öffne unten den CurseForge-Link, melde dich an und klicke auf den Stern unter dem Download-Button. Favoriten helfen mehr Spielern, das Add-on zu entdecken."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Auf GitHub einen Star geben: Öffne unten den GitHub-Link, melde dich an und klicke oben rechts auf Star. Sterne helfen dem Projekt, sich für mehr kostenlose Entwicklerwerkzeuge zu qualifizieren."
L["OPTIONS_LEVEL_UP_THANKS"] = "Danke, dass du dich für Pretty Wide Quest Log entschieden hast!"
L["OPTIONS_FEEDBACK"] = "Feedback & Unterstützung"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Links für Feedback & Unterstützung"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Um einen Link zu kopieren, klicke in sein Feld und drücke dann Strg+A und Strg+C."
L["OPTIONS_VERSION"] = "Version %s"

--------------------------------------------------------------------------------
-- Quest Log Window
--------------------------------------------------------------------------------

-- TRANSLATORS: each QUEST_SUFFIX_* is one letter shown after a quest's level, as in [40D]
L["QUEST_SUFFIX_DUNGEON"] = "D"
L["QUEST_SUFFIX_RAID"] = "S"
L["QUEST_SUFFIX_PVP"] = "P"
L["QUEST_SUFFIX_GROUP"] = "G"
L["QUEST_SUFFIX_ELITE"] = "E"
L["QUEST_ID"] = "Quest-ID %d"
-- TRANSLATORS: a quest reward choice's tooltip line, under the item; it has the coin that marks the choice worth the most at a vendor
L["REWARD_SELLS_MOST"] = "Bringt beim Händler am meisten von diesen Belohnungen."
L["REWARD_HONOR"] = "Ehre:"
-- TRANSLATORS: over the items a later quest in a chain may reward; it isn't known whether they're all given or one is chosen
L["REWARD_POSSIBLE"] = "Mögliche Belohnungen:"
-- TRANSLATORS: the first %d is this quest's step in its chain and the second is how many steps the chain has
L["QUEST_CHAIN_PROGRESS"] = "Questreihe (%d von %d)"
-- TRANSLATORS: a quest in the chain's dropdown: %s is its name, the first %d its step and the second how many steps the chain has
L["QUEST_CHAIN_PART"] = "%s (%d von %d)"
-- TRANSLATORS: in the menu of a quest in the chain: a quest already handed in
L["QUEST_CHAIN_TURNED_IN"] = "Abgegeben"
-- TRANSLATORS: %s is the time left as the game writes it, such as "3 Hr 12 Min"
L["DAILY_RESET"] = "Tägliche Quests werden in %s zurückgesetzt."
-- TRANSLATORS: a row in the menu that opens on hovering a Quest ID; shows the quest's Wowhead address to copy
L["WOWHEAD_LINK_ACTION"] = "Wowhead-Link holen"
L["WOWHEAD_LINK_COPY"] = "Drücke Strg+C (Cmd+C auf dem Mac), um den Wowhead-Link zu kopieren."
-- TRANSLATORS: in the quest list's place while the search box over it matches no quest
L["QUEST_LOG_SEARCH_NONE"] = "Keine Quests passen."
L["HIDE_MAP"] = "Karte verbergen"
-- TRANSLATORS: a menu row on a quest giver on the quest log's map, and on a world map marker, with one quest to pick up; hides the quest from the maps and the route
L["HIDE_QUEST"] = "Quest verbergen"
-- TRANSLATORS: as HIDE_QUEST, a row for each quest when there are several to pick up; %s is a quest's name
L["HIDE_QUEST_NAMED"] = "%s verbergen"
-- TRANSLATORS: a row in the quest log map's zone menu and the world map button's menu; brings back the zone's quests hidden with HIDE_QUEST
L["RESTORE_HIDDEN_QUESTS"] = "Verborgene Quests wiederherstellen"
L["ZONE_INFO_QUESTS"] = "Quests zum Annehmen"
-- TRANSLATORS: Zone Info's Quests to Pick Up heading; %s is the zone the box shows, from the client
L["ZONE_INFO_QUESTS_OUTSIDE"] = "Quests zum Annehmen außerhalb von %s"
L["ZONE_INFO_ITEMS"] = "Mitzubringen"
-- TRANSLATORS: Zone Info's Things to Bring heading; %s is the zone the box shows, from the client
L["ZONE_INFO_ITEMS_TO"] = "Mitzubringen für %s"
L["ZONE_INFO_BACK"] = "Zurück zur Quest"
-- TRANSLATORS: the header of the menu that opens from the zone's name over the quest log's map
L["ZONE_INFO_MENU_TITLE"] = "Karte"
L["ZONE_INFO_ASK"] = "Nach Teilen fragen"
L["ZONE_INFO_ASK_DESCRIPTION"] =
	"Schreibt die Quests hier, die Spieler teilen können, in dein Chatfenster, in Kanal 4 (Suche nach Gruppe), wenn du darin bist. Gesendet wird erst, wenn du Enter drückst."
-- TRANSLATORS: %s is quest links, or names in brackets, joined by LIST_SEPARATOR; it's written into the chat box, never sent
L["ZONE_INFO_ASK_MESSAGE"] = "Kann jemand %s teilen?"
-- TRANSLATORS: %s is a quest giver's name
L["ZONE_INFO_GIVER"] = "Vergeben von %s"
-- TRANSLATORS: where a quest giver stands: map coordinates ("55,52"), then the zone
L["ZONE_INFO_GIVER_PLACE"] = "%s in %s"
L["ZONE_INFO_SHAREABLE"] = "Teilbar"
L["ZONE_INFO_NOT_SHAREABLE"] = "Nicht teilbar"
-- TRANSLATORS: a heading in an item's menu on Things to Bring; the quests that need the item are listed under it
L["ZONE_INFO_NEEDED_FOR"] = "Benötigt für"
L["ZONE_INFO_LINK_ITEM"] = "Im Chat verlinken"
L["ZONE_INFO_IN_BAGS"] = "In deinen Taschen"
L["ZONE_INFO_IN_BANK"] = "In deiner Bank"
L["ZONE_INFO_MENU_QUEST"] = "Diese Quest"
L["ZONE_INFO_MENU_HERE"] = "Wo du bist"
L["ZONE_INFO_MENU_LOG"] = "Deine Quests"
L["ZONE_INFO_MENU_AVAILABLE"] = "Die meisten Quests für dich"
L["ZONE_INFO_NO_QUESTS"] = "Keine Quests in anderen Zonen anzunehmen."
L["ZONE_INFO_NO_ITEMS"] = "Nichts zu kaufen oder mitzubringen."
L["ZONE_INFO_WORKING"] = "Quests werden gelesen..."
-- TRANSLATORS: %d is the item's ID, shown until the client has loaded the item's name
L["ZONE_INFO_ITEM_LOADING"] = "Lade Gegenstands-ID: %d"
L["ZONE_INFO_NEEDS_QUESTIE"] = "Aktiviere Questie, um zu sehen, was es hier gibt."
-- TRANSLATORS: %s is an amount of experience with its thousands separators, such as "12,345"
L["TURN_IN_XP"] = "%s EP"
-- TRANSLATORS: the Turn-In line's XP with its share of the player's current level; %s is the XP as in TURN_IN_XP, %d the whole percent, and %% a literal percent sign
L["TURN_IN_XP_LEVEL_SHARE"] = "%s EP (%d%% einer Stufe)"
L["TURN_IN_SEPARATOR"] = " / "
-- TRANSLATORS: %s is TURN_IN_XP and the money, joined by TURN_IN_SEPARATOR, such as "12,345 XP / 5g 12s"
L["TURN_IN_SUMMARY"] = "Abgabe: %s"
L["TURN_IN_TOOLTIP"] = "Bereit zur Abgabe"
-- TRANSLATORS: a row in the menu that opens on hovering the quest log's resize grip, beside ROUTES_CLICK_DRAG
L["RESIZE_ACTION"] = "Questlog-Größe ändern"
-- TRANSLATORS: on a zone name in the quest log; the first %d is how many of the zone's quests are ready to turn in, the second all its quests
L["ZONE_READY_COUNT"] = "%d / %d"

--------------------------------------------------------------------------------
-- Zone Sharing
--------------------------------------------------------------------------------

L["SHARE_QUESTS"] = "Quests teilen"
L["SHARE_ZONE_QUESTS_TOOLTIP"] =
	"Bietet deiner Gruppe die Quests dieser Zone an, die das Spiel dich teilen lässt und die noch jemandem fehlen, eine alle %d Sekunden."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_ONE"] = "Teile 1 Quest aus %s."
-- TRANSLATORS: %d is how many quests, %s is the zone, and the last %d is the seconds between shares
L["CHAT_SHARING_ZONE"] = "Teile %d Quests aus %s, eine alle %d Sekunden."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_NONE"] = "Keine deiner Quests aus %s kann geteilt werden."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_PARTY_HAS"] = "Deine Gruppe hat schon alle deine Quests aus der Zone %s."
-- TRANSLATORS: %s is the zone; printed when new party members are missing 1 of your quests there
L["CHAT_ZONE_SHARE_NOTICE_ONE"] = "Du hast 1 teilbare Quest in der Zone %s, die deine Gruppe brauchen könnte."
-- TRANSLATORS: %d is how many quests, %s is the zone; printed when new party members are missing them
L["CHAT_ZONE_SHARE_NOTICE"] = "Du hast %d teilbare Quests in der Zone %s, die deine Gruppe brauchen könnte."

--------------------------------------------------------------------------------
-- Waypoint Markers, Quest Route and the Quest Arrow
--------------------------------------------------------------------------------

L["ROUTES_ARRIVED"] = "Du bist da"
-- TRANSLATORS: where the Quest Arrow would be while its waypoint is on another continent
L["ROUTES_OTHER_MAP"] = "Wegpunkt auf einem anderen Kontinent"
L["ROUTES_OBJECTIVE_AREA"] = "Aktuelles Zielgebiet"
L["ROUTES_DUNGEON_OBJECTIVES"] = "Dungeonziele"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when an objective there can be done nowhere else on the route
L["ROUTES_AREA_FINISH"] = "Hier abschließen, bevor es weitergeht"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when the route passes more of these mobs or objects later
L["ROUTES_AREA_MORE"] = "Weitere davon entlang der Route"
-- TRANSLATORS: heads the one line under the Quest Arrow's list naming where the route goes after this area
L["ROUTES_NEXT_OBJECTIVE"] = "Nächstes Ziel"
-- TRANSLATORS: heads the dimmed objectives the player is passing through, planned for later on the route
L["ROUTES_WHILE_HERE"] = "Wenn du schon hier bist"
-- TRANSLATORS: heads the quests on a ticking clock under the Quest Arrow, a quest timer or an item that runs out
L["ROUTES_TIMED_QUESTS"] = "Zeitlich begrenzte Quests"
-- TRANSLATORS: printed to chat after "PWQL //" when a timed quest has 5 minutes left; %s is the quest's link
L["TIMER_WARNING_FIVE"] = "%s hat noch 5 Minuten."
-- TRANSLATORS: as TIMER_WARNING_FIVE, at 1 minute left
L["TIMER_WARNING_ONE"] = "%s hat noch 1 Minute."
-- TRANSLATORS: %d is a distance in yards
L["ROUTES_YARDS"] = "%d Meter"
-- TRANSLATORS: ROUTES_YARDS for a distance of exactly 1
L["ROUTES_YARD"] = "%d Meter"
-- TRANSLATORS: %d is how many more quests the Quest Arrow has at this waypoint than it lists
L["ROUTES_MORE_TASKS"] = "+%d weitere hier"
L["ROUTES_TURN_IN"] = "Quest abgeben"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_TURN_IN_QUEST"] = "%s abgeben"
-- TRANSLATORS: as ROUTES_TURN_IN_QUEST, for a turn-in planned ahead on the route, one that can't be handed in yet
L["ROUTES_FUTURE_TURN_IN_QUEST"] = "%s abgeben, sobald erledigt"
L["ROUTES_PICK_UP"] = "Quest annehmen"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_PICK_UP_QUEST"] = "%s annehmen"
L["ROUTES_FLIGHT_PATH"] = "Flugroute holen"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_FLIGHT_PATH_FROM"] = "Flugroute bei %s holen"
-- TRANSLATORS: first %s is the flight master's name, such as "Omusa Thunderhorn"; second is where the flight lands, as the flight map names it, such as "Camp Taurajo"
L["ROUTES_FLY_FROM"] = "Sprich mit %s, um nach %s zu fliegen"
-- TRANSLATORS: %s is where a city's gate leads, the zone around it, the city itself or a zone past it, such as "Durotar", "Orgrimmar" or "The Barrens"
L["ROUTES_EXIT_TO"] = "Weiter nach %s"
-- TRANSLATORS: the waypoint at the way into a cave, mine, crypt or tunnel, and the one coming out of it again
L["ROUTES_CAVE_IN"] = "Geh zum Höhleneingang"
L["ROUTES_CAVE_OUT"] = "Verlass die Höhle"
-- TRANSLATORS: either of those waypoints, named in a menu and in "Ignoring %s until you reset the zone."
L["ROUTES_MENU_CAVE"] = "Höhleneingang"
-- TRANSLATORS: under a quest to pick up on the world map, why the route doesn't go there
L["ROUTES_OFF_ROUTE_ELSEWHERE"] = "Führt in eine andere Zone, nicht auf der Route"
L["ROUTES_OFF_ROUTE_LOG_FULL"] = "Questlog voll, nicht auf der Route"
L["ROUTES_OFF_ROUTE_FAR"] = "Zu weit weg, nicht auf der Route"
-- TRANSLATORS: %d is the player level at which the quest goes on the route
L["ROUTES_OFF_ROUTE_LEVEL"] = "Auf der Route ab Stufe %d"
L["ROUTES_OFF_ROUTE_XP"] = "Wenig EP für den Weg, nicht auf der Route"
-- TRANSLATORS: under a quest to pick up on the map of a zone you are not in; a right-click puts it on the route for when you get there
L["ROUTES_OFF_ROUTE_ZONE"] = "Andere Zone, noch nicht auf der Route"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"; over a quest's objectives planned before it's picked up
L["ROUTES_AFTER_PICK_UP"] = "Nachdem du %s angenommen hast"
-- TRANSLATORS: %s is the quest's title with its level; under a quest to pick up once another is turned in
L["ROUTES_AFTER_TURN_IN"] = "Nachdem du %s abgegeben hast"
-- TRANSLATORS: as ROUTES_AFTER_PICK_UP, for a party member's quest planned ahead, one you don't have
L["ROUTES_AFTER_PARTY_PICK_UP"] = "Nachdem deine Gruppe %s angenommen hat"
-- TRANSLATORS: as ROUTES_AFTER_TURN_IN, for a party member's quest
L["ROUTES_AFTER_PARTY_TURN_IN"] = "Nachdem deine Gruppe %s abgegeben hat"
L["ROUTES_CORPSE"] = "Lauf zurück zu deinem Leichnam"
-- TRANSLATORS: heads the list of NPCs, mobs and objects found at a route waypoint
L["ROUTES_LOOK_FOR"] = "Suche nach"
-- TRANSLATORS: the title of a map marker's menu when every quest at the waypoint is a pick-up, or every one a turn-in; Future is one that can't be done yet
L["ROUTES_GROUP_PICK_UP"] = "Quest annehmen"
L["ROUTES_GROUP_FUTURE_PICK_UP"] = "Spätere Quest annehmen"
L["ROUTES_GROUP_TURN_IN"] = "Quest abgeben"
L["ROUTES_GROUP_FUTURE_TURN_IN"] = "Spätere Quest abgeben"
-- TRANSLATORS: %s is who to find at the waypoint, such as "Captain Grayson"
L["ROUTES_LOOK_FOR_NAMED"] = "Suche nach %s"
-- TRANSLATORS: the title of the "…" marker's menu where the zone map stops drawing the route; in ROUTES_MORE_WAYPOINTS, %d is how many waypoints it hides
L["ROUTES_MORE_WAYPOINT"] = "1 weiterer Wegpunkt"
L["ROUTES_MORE_WAYPOINTS"] = "%d weitere Wegpunkte"
-- TRANSLATORS: Show on Zone Map is WAYPOINTS_SHOWN, and Maps is the page named TAB_MAPS
L["ROUTES_MORE_WAYPOINTS_DESCRIPTION"] =
	"Der Rest der Route, angezeigt, solange du darauf zeigst. Die Einstellung Auf der Zonenkarte zeigen unter Karten im Optionsmenü legt fest, wie viele die Karte zeichnet."
L["ROUTES_CLICK_DRAG"] = "Ziehen"
L["ROUTES_CLICK_RIGHT"] = "Rechtsklick"
L["ROUTES_CLICK_LEFT"] = "Linksklick"
L["ROUTES_CLICK_MIDDLE"] = "Mittelklick"
-- TRANSLATORS: two ways to use a quest item: the first %s is ROUTES_CLICK_LEFT, the second the key the player bound, such as "F"
L["ROUTES_CLICK_OR_KEY"] = "%s oder %s"
-- TRANSLATORS: beside ROUTES_CLICK_LEFT, or ROUTES_CLICK_OR_KEY with a key bound, on a Quest Arrow item button's tooltip
L["ROUTES_CLICK_USE_ITEM"] = "Gegenstand benutzen"
-- TRANSLATORS: the key binding's name in the game's Key Bindings list, under the add-on's name
L["BINDING_USE_QUEST_ITEM"] = "Questgegenstand benutzen"
L["ROUTES_DRAG_MOVE"] = "Questpfeil verschieben"
L["ROUTES_RIGHT_CLICK_IGNORE_WAYPOINT"] = "Diesen Wegpunkt ignorieren"
-- TRANSLATORS: right-clicking a map marker for one objective, which leaves it off the route or puts it back
L["ROUTES_RIGHT_CLICK_IGNORE"] = "Dieses Ziel ignorieren"
L["ROUTES_RIGHT_CLICK_UNIGNORE"] = "Auf die Route zurückholen"
-- TRANSLATORS: alone or beside ROUTES_CLICK_RIGHT, on Zone Info and on a map marker for a quest to pick up; puts the quest on the route
L["ROUTES_ADD_TO_ROUTE"] = "Zur Route hinzufügen"
-- TRANSLATORS: as ROUTES_ADD_TO_ROUTE, for a quest to pick up already put on the route; takes it back off. Also on the quest list's right-click menu, for a quest on the route
L["ROUTES_TAKE_OFF_ROUTE"] = "Von der Route nehmen"
-- TRANSLATORS: beside ROUTES_CLICK_MIDDLE, on a world map marker's menu and the Quest Arrow's
L["ROUTES_MIDDLE_CLICK_RESET_ZONE"] = "Diese Zone zurücksetzen"
-- TRANSLATORS: a row in the "…" marker's menu; the whole route shows until the map closes
L["ROUTES_CLICK_SHOW_ROUTE"] = "Ganze Route zeigen"
-- TRANSLATORS: the rows of a zone's list on the continent and world maps, each with how many quests to pick up there have that level color (as WoW colors quests by level) on the right
L["ROUTES_ZONE_AVAILABLE_RED"] = "Verfügbare rote Quests"
L["ROUTES_ZONE_AVAILABLE_ORANGE"] = "Verfügbare orange Quests"
L["ROUTES_ZONE_AVAILABLE_YELLOW"] = "Verfügbare gelbe Quests"
L["ROUTES_ZONE_AVAILABLE_GREEN"] = "Verfügbare grüne Quests"
L["ROUTES_ZONE_AVAILABLE_GRAY"] = "Verfügbare graue Quests"
-- TRANSLATORS: the zone menu's row counting the group, dungeon and raid quests to pick up, on the continent and world maps
L["ROUTES_ZONE_AVAILABLE_GROUP"] = "Verfügbare Gruppen-, Dungeon- und Schlachtzugsquests"
-- TRANSLATORS: the heading over the player's objectives in a zone, on the continent and world maps
L["ROUTES_ZONE_OBJECTIVES"] = "Aktuelle Ziele"
-- TRANSLATORS: under a zone's objectives, past the first few; %d is how many more it holds
L["ROUTES_ZONE_MORE"] = "+%d weitere"
-- TRANSLATORS: %s is one or more quest links or waypoint names, joined by LIST_SEPARATOR
L["ROUTES_SKIPPED"] = "Die Route ignoriert %s, bis du die Zone zurücksetzt."
-- TRANSLATORS: the heading line when several are ignored at once; each follows on its own line
L["ROUTES_SKIPPED_LIST"] = "Die Route ignoriert Folgendes, bis du die Zone zurücksetzt."
-- TRANSLATORS: on the world map while the route is planned again after clicks on its markers
L["ROUTES_REROUTING"] = "Route wird neu berechnet..."
-- TRANSLATORS: the note under the switch in the menu of the world map's round button, which hides or shows the route and its objectives
L["ROUTES_MAP_TOGGLE_NOTE"] = "Sind sie ausgeblendet, erscheinen stattdessen Questies eigene Symbole."
-- TRANSLATORS: a switch in the menu of the world map's route button, on a zone's map; ROUTES_MENU_ON or ROUTES_MENU_OFF beside it
L["ROUTES_MAP_ZONE_MAPS"] = "Zonenkarten"
-- TRANSLATORS: the same switch on a continent's or the world's map
L["ROUTES_MAP_WORLD_MAPS"] = "Kontinent- und Weltkarten"
L["ROUTES_ZONE_RESET"] = "Zone zurückgesetzt. Hier ignorierte Ziele sind wieder auf der Route."
L["ROUTES_GROUP_LEFT_CLEARED"] =
	"Du hast die Gruppe verlassen. Ignorierte Gruppenziele und Gruppenmitglieder sind wieder auf der Route."
-- TRANSLATORS: %s is a party member's name, or a list of them
L["ROUTES_MEMBER_LEFT_CLEARED"] = "%s hat die Gruppe verlassen. Die dafür ignorierten Ziele sind wieder auf der Route."
-- TRANSLATORS: rows on the Quest Arrow's menu that each open a sub-menu of its switches
L["ROUTES_MENU_SECTION_ROUTE"] = "Planen"
L["ROUTES_MENU_SECTION_SHOW"] = "Pfeil"
-- TRANSLATORS: the label over the switches under the Plan Ahead choices, in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_SECTION_ALSO_ROUTE"] = "Auch einbeziehen"
-- TRANSLATORS: the Quest Arrow menu's row that opens its ignore list, with how many are ignored once any are
L["ROUTES_MENU_IGNORED"] = "Ignorieren"
-- TRANSLATORS: the label over the Plan Ahead choices in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_ROUTE_HEADER"] = "Route"
-- TRANSLATORS: a switch in the Quest Arrow menu's Arrow sub-menu: the dimmed Next Objective line under the arrow
L["ROUTES_MENU_SHOWN_NEXT"] = "Nächste Ziele"
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu (no markers on the zone map), and the gray row in the Ignore sub-menu while nothing is ignored
L["ROUTES_MENU_NONE"] = "Keine"
-- TRANSLATORS: the Quest Arrow menu's row naming what a right-click on the arrow does
L["ROUTES_MENU_IGNORE_CURRENT"] = "Aktuelle Ziele ignorieren"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_TURN_IN"] = "Abgabe von %s"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_PICK_UP"] = "Annahme von %s"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_MENU_FLIGHT_PATH"] = "Flugroute bei %s"
-- TRANSLATORS: %s is where the flight lands, such as "Camp Taurajo"
L["ROUTES_MENU_FLY"] = "Flug nach %s"
-- TRANSLATORS: %s is where a city's gate leads, such as "Durotar"
L["ROUTES_MENU_EXIT"] = "Weg nach %s"
L["ROUTES_MENU_ON"] = "An"
L["ROUTES_MENU_OFF"] = "Aus"
-- TRANSLATORS: beside Arrow on the Quest Arrow's menu, how many of its switches are on; %d is the count
L["ROUTES_MENU_COUNT_ON"] = "%d an"
-- TRANSLATORS: the same, for the switches that are off
L["ROUTES_MENU_COUNT_OFF"] = "%d aus"
L["ROUTES_MENU_OUT_OF_ZONE"] = "Außerhalb der Zone"
L["ROUTES_MENU_NO_QUESTIE"] = "Kein Questie"
L["ROUTES_MENU_OFFLINE"] = "Offline"
L["ROUTES_MENU_SHOWN_DISTANCE"] = "Entfernung zum nächsten Ziel"
L["ROUTES_MENU_SHOWN_QUESTS"] = "Quests & Ziele"
L["ROUTES_MENU_SHOWN_ITEM_BUTTONS"] = "Questgegenstand-Knöpfe"
L["ROUTES_MENU_OPTIONS"] = "Optionen anzeigen"
-- TRANSLATORS: printed after "PWQL //" when nothing is left on the route in a zone; %s is the zone
L["ROUTES_ZONE_DONE"] = "%s ist erledigt. Nimm mehr Quests an, damit die Route weitergeht."
-- TRANSLATORS: under the Quest Arrow when only turn-ins are left, all in the town the Hearthstone goes to; %s is that town
L["ROUTES_HEARTH_TO"] = "Ruhestein nach %s"
-- TRANSLATORS: %s is a party member's name; On or Off shows beside it
L["ROUTES_MENU_MEMBER_OBJECTIVES"] = "Ziele von %s"
-- TRANSLATORS: the first %s is an objective or ROUTES_MENU_TURN_IN, the second a quest link
L["ROUTES_IGNORED"] = "Die Route ignoriert %s für %s, bis du die Zone zurücksetzt."
-- TRANSLATORS: as ROUTES_IGNORED, for a party member's objective, a quest the player doesn't have
L["ROUTES_IGNORED_PARTY"] =
	"Die Route ignoriert %s für %s, bis die Gruppenmitglieder mit dieser Quest die Gruppe verlassen."
-- TRANSLATORS: %s is an objective or ROUTES_MENU_TURN_IN
L["ROUTES_UNIGNORED"] = "%s ist wieder auf der Route."
-- TRANSLATORS: %s is a quest link
L["ROUTES_ADDED"] = "%s ist auf der Route, bis du die Zone zurücksetzt."
-- TRANSLATORS: %s is a quest link
L["ROUTES_REMOVED"] = "%s ist nicht mehr auf der Route."
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_IGNORED"] = "Die Ziele von %s werden von der Route ausgenommen."
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_INCLUDED"] = "Die Ziele von %s sind wieder auf der Route."
-- TRANSLATORS: on the Quest Arrow and the world map's marker, while it points to where to join up with your party
L["ROUTES_GROUP_UP"] = "Zur Gruppe aufschließen"
-- TRANSLATORS: under ROUTES_GROUP_UP in the menu of its marker on the world map
L["ROUTES_GROUP_UP_DESC"] = "Hier trifft sich eure Gruppe. Der Questpfeil führt hierher, bis ihr zusammen seid."

--------------------------------------------------------------------------------
-- Messages to Other Players
--------------------------------------------------------------------------------

--[[
	TRANSLATORS: every line in this section is sent to other players in chat, 255 bytes at most, with no closing period;
	each %s is a quest link or a list of them,
	and each %d is how many quests
]]
L["WHISPER_SHARE_FAILED"] =
	"Ich wollte %s mit dir teilen, aber es hat nicht geklappt. Wenn du die Quest möchtest, sag einfach Bescheid, sobald du bereit bist, dann teile ich sie noch mal"
L["WHISPER_SHARE_FAILED_AGAIN"] = "Das gilt auch für %s"
L["DUNGEON_QUESTS_ANNOUNCE"] = "Ich habe hier %d Quests zu erledigen. %s"
L["DUNGEON_QUESTS_ANNOUNCE_ONE"] = "Ich habe hier 1 Quest zu erledigen. %s"
L["DUNGEON_QUESTS_ANNOUNCE_CONTINUED"] = "Ich habe hier noch mehr Quests zu erledigen. %s"

--------------------------------------------------------------------------------
-- Questie Tracking
--------------------------------------------------------------------------------

-- TRANSLATORS: %s is a quest link, or the quest's name or ID when there's no link
L["QUESTIE_CANNOT_SHOW"] =
	"Der Tracker von Questie kann %s nicht anzeigen, weil die Quest in der Datenbank von Questie fehlt."
L["QUESTIE_CANNOT_TRACK"] = "Questie kann diese Quest noch nicht verfolgen."
