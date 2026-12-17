local L = LibStub("AceLocale-3.0"):NewLocale("Pretty-Wide-Quest-Log", "deDE")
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
L["ENABLE_WIDE_QUEST_LOG"] = "Breites Questlog aktivieren"
L["FEATURE_QUEST_LOG_DESCRIPTION"] =
	"Ersetzt Blizzards Questlog durch das breite, mit der Karte daneben. Wird nach einem Neuladen wirksam."
L["ENABLE_QUALITY_OF_LIFE"] = "Quest-Teilen in der Gruppe aktivieren"
L["FEATURE_QUALITY_OF_LIFE_SUMMARY"] =
	"Hilft deiner Gruppe, deine Quests zu bekommen. Teilt, was du annimmst, flüstert, wenn eine geteilte Quest bei jemandem nicht ankommt, sagt dir, was neue Gruppenmitglieder brauchen, und sagt Dungeonquests an und teilt sie. Die Schaltfläche Quests teilen an einer Zone im Questlog funktioniert auch, wenn dies ausgeschaltet ist."
L["QUEST_TOOLTIPS"] = "Quest-Tooltips"
L["ENABLE_QUEST_TOOLTIPS"] = "Quest-Tooltips aktivieren"
L["FEATURE_QUEST_TOOLTIPS_DESCRIPTION"] =
	"Ordnet die Questzeilen, die Questie den Tooltips von Gegnern, Objekten, Gegenständen und Kartensymbolen hinzufügt, so an, wie der Questpfeil einen Wegpunkt auflistet, mit dem Fortschritt deiner Gruppe unter jedem Ziel. Schalte es aus, um Questies eigene Zeilen zu sehen."
L["ENABLE_WAYPOINT_MARKERS"] = "Karten & Ziele aktivieren"
L["FEATURE_WAYPOINT_MARKERS_DESCRIPTION"] =
	"Fasst die Questsymbole jedes Questziels auf der Zonenkarte zu einer Markierung zusammen, einem Wegpunkt, dort, wo die meisten seiner Gegner oder Objekte sind, dazu eine für jede Abgabe. Fahre mit der Maus über eine Markierung, um die Symbole zu sehen, für die sie steht."
L["ENABLE_QUEST_ROUTE"] = "Questroute aktivieren"
L["FEATURE_QUEST_ROUTE_DESCRIPTION"] =
	"Zeichnet auf der Zonenkarte eine Route durch deine Wegpunkt-Markierungen, in der Reihenfolge, in der du sie erledigst, als wandernde Punkte von dir zu jeder Markierung, eine nach der anderen. Benötigt Karten & Ziele."
L["ENABLE_QUEST_ARROW"] = "Questpfeil aktivieren"
L["FEATURE_QUEST_ARROW_DESCRIPTION"] =
	"Zeigt einen Pfeil auf dem Bildschirm, den Questpfeil, der zum nächsten Wegpunkt der Route zeigt, mit den Quests und Zielen, die dort zu erledigen sind. Standardmäßig wird er in Schlachtzugsgruppen und Instanzen ausgeblendet."
L["FEATURE_QUEST_LOG_RELOAD_PENDING"] =
	"Breites Questlog aktivieren wird nach einem Neuladen wirksam, das dir beim Schließen des Optionsmenüs angeboten wird."
L["RELOAD_PROMPT"] = "Pretty Wide Quest Log wechselt das Questlog erst nach einem Neuladen. Jetzt neu laden?"
L["OPTIONS_KEY_BINDINGS_HEADER"] = "Tastaturbelegung"
L["OPTIONS_KEY_SET"] = "Taste festlegen"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Öffnet die Tastaturbelegung des Spiels, in der Pretty Wide Quest Log einen eigenen Abschnitt hat."
L["OPTIONS_KEY_BINDING_USE_QUEST_ITEM_DESCRIPTION"] =
	"Benutzt den Gegenstand auf der ersten Schaltfläche Gegenstand benutzen des Questpfeils, genau wie ein Klick darauf, auch im Kampf."
L["OPTIONS_COMMANDS_HEADER"] = "/Befehle"
L["OPTIONS_COMMAND"] = "/pwql"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Öffnet das Optionsmenü für dieses Add-on."

--------------------------------------------------------------------------------
-- Options: Wide Quest Log Panels
--------------------------------------------------------------------------------

L["TAB_WIDE_QUEST_LOG"] = "Breites Questlog"
L["TAB_QUEST_LOG_DESCRIPTION"] =
	"Ersetzt Blizzards Questlog durch ein breites. Deine Quests sind nach Zone sortiert, daneben stehen die Details der gewählten Quest und ihre Karte."
L["QUEST_LOG_SORTING_HEADER"] = "Sortierung"
L["QUEST_LOG_SORTING_DESCRIPTION"] = "Wähle die Reihenfolge deiner Zonen und der Quests darunter."
L["QUEST_LOG_ROWS_HEADER"] = "Questzeilen"
L["QUEST_LOG_ROWS_DESCRIPTION"] = "Wähle, was jede Zeile zeigt."
L["TAB_WINDOW_MAP"] = "Fenster & Karte"
L["QUEST_LOG_WINDOW_MAP_DESCRIPTION"] =
	"Passe Fenster und Karte an deinen Bildschirm an und wähle, wie sie sich verhalten."
L["ZONE_ORDER"] = "Reihenfolge der Zonen"
L["ZONE_ORDER_DESCRIPTION"] = "Ändert die Reihenfolge der Zonen in der Questliste."
L["SORT_AVERAGE_LEVEL_HIGHEST_DEFAULT"] = "Durchschnittsstufe, höchste zuerst (Standard)"
L["SORT_AVERAGE_LEVEL_LOWEST"] = "Durchschnittsstufe, niedrigste zuerst"
L["SORT_ALPHABETICAL"] = "Alphabetisch"
L["CURRENT_ZONE_FIRST"] = "Aktuelle Zone zuerst zeigen"
L["CURRENT_ZONE_FIRST_DESCRIPTION"] =
	"Setzt die Zone, in der du dich befindest, an den Anfang der Liste, egal welche Reihenfolge der Zonen gewählt ist."
L["ZONE_GAP"] = "Abstand über Zonennamen einfügen"
L["ZONE_GAP_DESCRIPTION"] =
	"Fügt über jedem Zonennamen etwas Abstand ein. Praktisch, wenn deine Quests über viele Zonen verteilt sind."
L["QUEST_ORDER"] = "Reihenfolge der Quests"
L["QUEST_ORDER_DESCRIPTION"] = "Ändert die Reihenfolge der Quests unter jeder Zone."
L["SORT_LEVEL_HIGHEST_DEFAULT"] = "Stufe, höchste zuerst (Standard)"
L["SORT_LEVEL_LOWEST"] = "Stufe, niedrigste zuerst"
L["COMPLETED_FIRST"] = "Abgeschlossene Quests zuerst zeigen"
L["COMPLETED_FIRST_DESCRIPTION"] = "Verschiebt Quests, die abgegeben werden können, an den Anfang ihrer Zone."
L["SHOW_QUEST_LEVELS"] = "Queststufen anzeigen"
-- TRANSLATORS: %s is the level tag for a level 40 dungeon quest, such as [40D], built from QUEST_SUFFIX_DUNGEON
L["SHOW_QUEST_LEVELS_DESCRIPTION"] =
	"Setzt die Stufe und Art jeder Quest vor ihren Namen in der Liste, etwa %s für eine Dungeonquest der Stufe 40."
L["MARK_UNTRACKED"] = "Nicht verfolgte Quests markieren"
-- TRANSLATORS: each %s is an icon that follows the word it pictures
L["MARK_UNTRACKED_DESCRIPTION"] =
	"Verfolgte Quests verlieren ihr Häkchen %s, und nicht verfolgte Quests bekommen stattdessen ein Auge %s. Praktisch, wenn du fast alles verfolgst."
L["CLOSE_IN_COMBAT"] = "Bei Kampfbeginn schließen"
L["CLOSE_IN_COMBAT_DESCRIPTION"] =
	"Schließt das Questlog, sobald ein Kampf beginnt, damit es nie das Geschehen verdeckt."
L["SLEEK_BORDERS"] = "Schlanke schwarze Ränder"
L["SLEEK_BORDERS_DESCRIPTION"] =
	"Gibt dem Questlog dünne schwarze Ränder und eine flache dunkle Füllung, passend zu einer mit Leatrix oder Ähnlichem gestalteten Oberfläche."
L["SHOW_OBJECTIVE_AREAS"] = "Zielgebiete anzeigen"
L["SHOW_OBJECTIVE_AREAS_DESCRIPTION"] =
	"Schattiert auf der Karte neben dem Questlog, wo die Gegner und Objekte jedes Ziels zu finden sind, mit einem Symbol pro Gebiet statt einem auf jedem Spawnpunkt."
L["NEEDS_QUESTIE_HINT"] = "Aktiviere Questie, um dies zu nutzen."
L["SHOW_ZONE_INFO"] = "Zoneninfo anzeigen"
L["SHOW_ZONE_INFO_DESCRIPTION"] =
	"Listet unter der Karte die Quests aus anderen Zonen auf, die du für die gezeigte Zone annehmen kannst, und die Gegenstände, die die Quests dieser Zone verlangen."
L["WINDOW_SCALE"] = "Skalierung des Questlogs"
L["WINDOW_SCALE_DESCRIPTION"] = "Macht das Questlog größer oder kleiner. Die Karte daneben wächst und schrumpft mit."
L["MAP_SCALE"] = "Skalierung der Karte"
L["MAP_SCALE_DESCRIPTION"] =
	"Macht die Karte neben dem Questlog größer oder kleiner, zusätzlich zur Skalierung des Questlogs."
L["RESET_WINDOW"] = "Fenster zurücksetzen"
L["RESET_WINDOW_MOVE_DESCRIPTION"] =
	"Setzt Höhe und Skalierung des Questlogs sowie die Skalierung der Karte auf ihre Standardwerte zurück und bringt das Fenster an seine Ausgangsposition."
L["RESET_WINDOW_MOVE_CONFIRM"] =
	"Höhe und Skalierung des Questlogs, die Skalierung der Karte und die Position des Fensters auf dem Bildschirm zurücksetzen?"
L["HANDY_CLICKS_HEADER"] = "Praktische Klicks"
L["HANDY_CLICK_TRACK"] = "Umschalt + Linksklick auf Quest"
L["HANDY_CLICK_TRACK_DESCRIPTION"] = "Verfolge sie oder beende die Verfolgung."
L["HANDY_CLICK_MENU"] = "Rechtsklick auf Quest"
L["HANDY_CLICK_MENU_DESCRIPTION"] = "Verfolge sie, teile sie oder brich sie ab."
L["HANDY_CLICK_ID"] = "Linksklick auf Quest-ID"
L["HANDY_CLICK_ID_DESCRIPTION"] = "Hol dir ihren Wowhead-Link."
L["QUEST_LOG_SUB_PANELS_DESCRIPTION"] =
	"Seine Einstellungen findest du auf den Seiten darunter. Sieh unter Questliste, Questdetails, Fenster & Karte und NSC-Dialog nach."
L["NEEDS_WIDE_QUEST_LOG"] =
	"Breites Questlog ist ausgeschaltet, daher werden diese Einstellungen nicht genutzt. Der Schalter dafür ist auf der Seite Breites Questlog."
L["TAB_QUEST_LIST"] = "Questliste"
L["TAB_QUEST_LIST_DESCRIPTION"] = "Deine Quests, nach Zone aufgelistet, auf der linken Seite des Questlogs."
L["TAB_QUEST_DETAILS"] = "Questdetails"
L["TAB_QUEST_DETAILS_DESCRIPTION"] = "Die Details der gewählten Quest, auf dem Pergament neben der Questliste."

--------------------------------------------------------------------------------
-- Options: NPC Dialogue Panel
--------------------------------------------------------------------------------

L["TAB_NPC_DIALOGUE"] = "NSC-Dialog"
L["TAB_NPC_DIALOGUE_DESCRIPTION"] =
	"Das Questgeber- und das Gesprächsfenster, die ein NSC öffnet, wenn du mit ihm sprichst. Diese Einstellungen funktionieren mit und ohne das breite Questlog."
L["QUEST_GIVERS_HEADER"] = "Questgeber"
L["QUEST_GIVERS_DESCRIPTION"] = "Das Fenster, das ein Questgeber öffnet, in dem du Quests annimmst und abgibst."
L["GIVER_CLEANUP"] = "Aufgeräumtes Questgeberfenster"
L["GIVER_CLEANUP_DESCRIPTION"] =
	"Gestaltet den Text des Questgeberfensters wie den des Questlogs, mit denselben Überschriften und Zeilenabständen, und zeigt unter der Quest die Quest-ID mit einem Link zu Wowhead."
-- TRANSLATORS: %s is a level tag such as [40D], as in SHOW_QUEST_LEVELS_DESCRIPTION
L["GIVER_LEVELS_DESCRIPTION"] = "Ergänzt die Questliste eines Questgebers um die Stufenkürzel des Questlogs, etwa %s."
L["PICK_BEST_REWARD"] = "Beste Belohnung auswählen"
L["PICK_BEST_REWARD_DESCRIPTION"] =
	"Wählt beim Abgeben einer Quest mit Belohnungsauswahl schon vor deinem Klick eine aus. Es nimmt die erste, die Pawn als Verbesserung einstuft, sonst die, die beim Händler am meisten bringt. Klicke eine andere an, um sie stattdessen zu nehmen."
L["MARK_BEST_REWARD"] = "Wertvollste Belohnung markieren"
L["MARK_BEST_REWARD_DESCRIPTION"] =
	"Setzt eine Goldmünze auf die Belohnung, die beim Händler am meisten bringt, beim Questgeber und im Questlog."
L["AUTO_ACCEPT"] = "Quests automatisch annehmen"
L["AUTO_ACCEPT_DESCRIPTION"] =
	"Nimmt die Quests an, zu denen dich deine Questroute-Einstellungen schicken würden. Eskort-, Dungeon- und andere Quests, die diese Einstellungen auslassen, warten weiter auf dich. Halte Umschalt gedrückt, während du mit einem Questgeber sprichst, um es selbst zu tun."
L["AUTO_TURN_IN"] = "Quests automatisch abgeben"
L["AUTO_TURN_IN_DESCRIPTION"] =
	"Gibt deine fertigen Quests ab. Eine Abgabe mit Belohnungsauswahl wartet, bis du eine auswählst. Eine Abgabe, die Gold kostet, wartet ebenfalls auf dich. Halte Umschalt gedrückt, während du mit einem Questgeber sprichst, um es selbst zu tun."
L["FONT_DIALOGUE_NEEDS_CLEANUP"] =
	"Die Schrift gehört zu Aufgeräumtes Questgeberfenster, daher muss das eingeschaltet sein."

--------------------------------------------------------------------------------
-- Options: Font Sections
--------------------------------------------------------------------------------

L["FONT_HEADER"] = "Schrift"
L["FONT_LIST_DESCRIPTION"] = "Die Schrift der Zonennamen und Quests in der Questliste."
L["FONT_DETAILS_DESCRIPTION"] = "Die Schrift der Questdetails, für den Titel, die Überschriften und den Questtext."
L["FONT_DIALOGUE_DESCRIPTION"] =
	"Die Schrift des Questgeber- und des Gesprächsfensters, für den Titel, die Überschriften und den Questtext."
L["FONT_WINDOW_DESCRIPTION"] = "Die Schrift des Fenstertitels, der Questanzahl und der Abgabe-Zeile."
L["FONT_FACE"] = "Schriftart"
L["FONT_FACE_DESCRIPTION"] =
	"Die Schriftart. Spielstandard folgt der Schrift des Spiels und jedem Add-on, das sie ändert. Über SharedMedia hinzugefügte Schriftarten stehen ebenfalls zur Auswahl."
-- TRANSLATORS: the first choice of both the Typeface (FONT_FACE) and Outline (FONT_OUTLINE) dropdowns
L["FONT_GAME_DEFAULT"] = "Spielstandard"
L["FONT_GAME_STANDARD"] = "Standardtext"
L["FONT_GAME_NAMES"] = "Charakternamen"
L["FONT_GAME_DAMAGE"] = "Schadenszahlen"
L["FONT_SIZE"] = "Größe"
L["FONT_SIZE_DESCRIPTION"] =
	"Macht den Text größer oder kleiner, in Punkten gegenüber der Größe des Spiels. 0 behält die Größe des Spiels bei."
L["FONT_OUTLINE"] = "Kontur"
L["FONT_OUTLINE_DESCRIPTION"] =
	"Eine schwarze Kontur um jeden Buchstaben. Spielstandard behält die Kontur bei, die die Schrift des Spiels hat, und Keine entfernt sie."
L["FONT_OUTLINE_NONE"] = "Keine"
L["FONT_OUTLINE_THIN"] = "Dünn"
L["FONT_OUTLINE_THICK"] = "Dick"
L["FONT_SHADOW"] = "Textschatten"
L["FONT_SHADOW_DESCRIPTION"] =
	"Behält den Schlagschatten bei, den die Schrift des Spiels hinter dem Text hat. Schalte ihn aus, um den Schatten zu entfernen. Das hilft bei einer Schrift, die verschwommen oder verschmiert aussieht."
L["FONT_SLUG"] = "Schärferer Text (Slug)"
L["FONT_SLUG_DESCRIPTION"] =
	"Zeichnet den Text mit Blizzards neuerem Slug-Renderer, für schärfere Buchstaben in jeder Größe. Slug kann keine dicke Kontur und keinen Schatten zeichnen, daher wird Text mit einem von beiden wie gewohnt gezeichnet."
L["FONT_RESET"] = "Schrift zurücksetzen"
L["FONT_RESET_CONFIRM"] =
	"Schriftart, Größe, Kontur, Schatten und Slug dieser Schrift auf ihre Standardwerte zurücksetzen?"
L["FONT_RESET_DESCRIPTION"] = "Setzt die Einstellungen dieser Schrift auf ihre Standardwerte zurück."

--------------------------------------------------------------------------------
-- Options: Party Quest Sharing Panel
--------------------------------------------------------------------------------

L["TAB_QUALITY_OF_LIFE"] = "Quest-Teilen in der Gruppe"
L["TAB_QUALITY_OF_LIFE_DESCRIPTION"] =
	"Hilft deiner Gruppe, deine Quests zu bekommen, draußen in der Welt und in Dungeons."
L["QUEST_SHARING_HEADER"] = "Quests teilen"
L["QUEST_SHARING_INTRO"] =
	"Quests teilen an einem Zonennamen im Questlog bietet deiner Gruppe nacheinander die Quests dieser Zone an."
L["ZONE_SHARE_NEEDS_WIDE_LOG"] =
	"Die Schaltfläche Quests teilen an einem Zonennamen benötigt Breites Questlog. Das Teilen von Dungeonquests funktioniert auch ohne."
L["SHARE_INTERVAL"] = "Sekunden zwischen dem Teilen"
L["SHARE_INTERVAL_DESCRIPTION"] =
	"Wie lange zwischen einer geteilten Quest und der nächsten gewartet wird, wenn du die Quests einer Zone oder eines Dungeons teilst. Je länger, desto mehr Zeit hat deine Gruppe, jede einzelne anzunehmen."
L["SHARE_WHISPERS"] = "Bei fehlgeschlagenem Teilen anflüstern"
L["SHARE_WHISPERS_DESCRIPTION"] =
	"Ist ein Gruppenmitglied beschäftigt, zu weit weg oder hat ein volles Questlog, flüsterst du ihm, welche Quest du teilen wolltest, und bittest es, dich daran zu erinnern. Nichts wird gesendet, wenn es die Voraussetzungen für die Quest nicht erfüllt, sie schon hat oder sie bereits erledigt hat."
L["SHARE_ON_PICK_UP"] = "Angenommene Quests teilen"
L["SHARE_ON_PICK_UP_DESCRIPTION"] =
	"In einer Gruppe wird eine angenommene Quest mit den Mitgliedern geteilt, die sie noch nicht haben, und eine Chatzeile nennt, wer sie bekommen hat."
-- TRANSLATORS: the first %s is the quest's name, the second the party members' names, joined by LIST_SEPARATOR
L["SHARE_ON_PICK_UP_PRINT"] = "%s geteilt mit %s."
L["ZONE_SHARE_OFFERS"] = "Mir sagen, was neue Gruppenmitglieder brauchen"
L["ZONE_SHARE_OFFERS_DESCRIPTION"] =
	"Wenn jemand deiner Gruppe beitritt, erfährst du im Chat, wie viele deiner Quests in dieser Zone ihm fehlen und du teilen kannst, damit du auf Quests teilen klicken kannst. An niemanden wird etwas gesendet. Nicht in Dungeons oder Schlachtzugsgruppen."
L["ZONE_SHARE_OFFERS_SOUND"] = "Ton abspielen"
L["ZONE_SHARE_OFFERS_SOUND_DESCRIPTION"] =
	"Spielt zusätzlich zum Hinweis einen Hinweiston ab, falls im Chat gerade viel los ist."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Spielt diesen Ton jetzt ab, egal ob der Ton eingeschaltet ist oder nicht."
L["SAMPLE_EXAMPLE"] = "Beispiel"
L["SAMPLE_QUEST_LOADING"] = "Lade Quest-ID: %d"
L["DUNGEON_QUESTS_HEADER"] = "Dungeonquests"
L["DUNGEON_QUESTS_INTRO"] =
	"Wenn du mit deiner Gruppe einen Dungeon betrittst, werden deine Quests dafür angesagt und geteilt, und der Chat listet die auf, die dir fehlen."
L["DUNGEON_ANNOUNCE"] = "Automatische Ansage von Dungeonquests"
L["DUNGEON_ANNOUNCE_DESCRIPTION"] =
	"Sagt deiner Gruppe, welche deiner Quests im eben betretenen Dungeon noch zu erledigen sind, damit alle wissen, worauf sie achten müssen. Quests, die bereit zur Abgabe sind, werden ausgelassen. Mit Questie zählen auch Quests, deren Ziele darin liegen, Klassenquests eingeschlossen. In einer Schlachtzugsgruppe passiert nichts."
L["DUNGEON_SHARE"] = "Automatisches Teilen von Dungeonquests"
L["DUNGEON_SHARE_DESCRIPTION"] =
	"Teilt jede Quest für den eben betretenen Dungeon mit jedem Gruppenmitglied, dem sie fehlt, in dem unter Quests teilen eingestellten Tempo. Jedes Mitglied erhält sie einmal pro Dungeon, also auch, wer später beitritt. Beginnt, sobald alle in Reichweite sind, auf WoW Forever sofort."
L["DUNGEON_MISSED"] = "Verpasste Dungeonquests"
L["DUNGEON_MISSED_DESCRIPTION"] =
	"Beim Betreten eines Dungeons listet der Chat die Quests dafür auf, die du hättest annehmen können, aber nicht hast, je eine Zeile, mit Questgeber, Ort und ob sie teilbar ist."
-- TRANSLATORS: the heading line above the quest lines; %s is the dungeon
L["DUNGEON_MISSED_QUESTS"] = "Verpasste Quests für %s"
-- TRANSLATORS: one line per quest: the quest's link, who gives it, then the zone they stand in
L["DUNGEON_MISSED_QUEST"] = "%s erhältlich bei %s, in %s."
-- TRANSLATORS: as DUNGEON_MISSED_QUEST, when the zone isn't known
L["DUNGEON_MISSED_QUEST_NO_ZONE"] = "%s erhältlich bei %s."
-- TRANSLATORS: %s is the quest's line, DUNGEON_MISSED_QUEST or just the quest's link; used when the quest can be shared
L["DUNGEON_MISSED_SHARABLE"] = "%s (Teilbar)"

--------------------------------------------------------------------------------
-- Options: Maps & Objectives Panels
--------------------------------------------------------------------------------

L["TAB_MAPS_OBJECTIVES"] = "Karten & Ziele"
L["TAB_WAYPOINT_MARKERS_DESCRIPTION"] =
	"Eine Markierung auf der Zonenkarte für jedes Questziel und jede Abgabe, anstelle eines Haufens von Questsymbolen."
L["MAPS_SUB_PANELS_DESCRIPTION"] =
	"Die Einstellungen jeder Karte findest du auf den Seiten darunter. Sieh unter Minikarte, Zonenkarte und Kontinent- & Weltkarte nach."
L["ROUTES_NEED_QUESTIE"] =
	"Questie ist ausgeschaltet, daher gibt es keine Route zum Anzeigen. Aktiviere Questie in der AddOn-Liste."
L["MAPS_NEED_MARKERS"] =
	"Karten & Ziele ist ausgeschaltet, daher werden diese Einstellungen nicht genutzt. Der Schalter dafür ist auf der Seite Karten & Ziele."
L["TAB_MINIMAP"] = "Minikarte"
L["TAB_MINIMAP_DESCRIPTION"] =
	"Die Wegpunkt-Markierungen der Route können auf der Minikarte neben Questies Symbolen erscheinen."
L["SHOW_MINIMAP_MARKERS"] = "Wegpunkt-Markierungen auf der Minikarte zeigen"
L["SHOW_MINIMAP_MARKERS_DESCRIPTION"] =
	"Setzt für jeden Wegpunkt der Route eine kleine Markierung auf die Minikarte, neben Questies Symbole. Fahre mit der Maus über eine, um ihre Quests zu sehen."
L["MINIMAP_MARKER_SIZE_DESCRIPTION"] = "Wie groß die Markierungen der Route auf der Minikarte sind."
L["TAB_ZONE_MAP"] = "Zonenkarte"
L["TAB_ZONE_MAP_DESCRIPTION"] =
	"Die Karte einer Zone, auf der die Route zwischen ihren Wegpunkt-Markierungen verläuft."
L["FULL_SIZE_MAP"] = "Zonenkarte in voller Größe öffnen"
L["FULL_SIZE_MAP_DESCRIPTION"] =
	"Öffnet die Zonenkarte maximiert, wie es ihr eigener Maximieren-Button tut, damit die Route Platz hat. Verkleinerst du die Karte, öffnet sie sich beim nächsten Mal wieder in voller Größe."
L["HIDE_QUESTIE_ICONS"] = "Questsymbole auf der Route ausblenden"
L["HIDE_QUESTIE_ICONS_DESCRIPTION"] =
	"Blendet für alles auf der Route die Kartensymbole von Questie sowie Blizzards Questsymbole und Zielgebiete aus, damit die Markierungen der Route an ihre Stelle treten. Questies blasse Symbole für die Ziele von Gruppenmitgliedern werden ebenfalls ausgeblendet. Fahre mit der Maus über eine Markierung, um die Symbole von Questie zu sehen."
L["HIDE_PLANNED_MARKERS"] = "Wegpunkte ausblenden, die noch nicht möglich sind"
L["HIDE_PLANNED_MARKERS_DESCRIPTION"] =
	'Blendet die Markierungen für Quests aus, die du noch nicht annehmen kannst, samt ihren Zielen und Abgaben, also die mit "Nachdem du …". Die Route führt weiter durch diese Stellen, und jede Markierung erscheint, sobald du ihre Quest annehmen oder abgeben kannst.'
L["MARKER_SIZE"] = "Größe der Markierungen"
L["MARKER_SIZE_DESCRIPTION"] = "Wie groß die Markierungen der Route auf der Zonenkarte sind."
L["MARKER_SIZE_SMALL"] = "Klein"
L["MARKER_SIZE_MEDIUM"] = "Mittel"
L["MARKER_SIZE_LARGE"] = "Groß"
L["MARKER_SIZE_HUGE"] = "Riesig"
-- TRANSLATORS: a setting on the Zone Map page, and the Quest Arrow menu's row whose sub-menu picks the same thing
L["WAYPOINTS_SHOWN"] = "Auf der Zonenkarte zeigen"
L["WAYPOINTS_SHOWN_DESCRIPTION"] =
	"Wie viel der Route die Zonenkarte zeichnet. Die ganze Route wird weiterhin geplant. Nach diesen Wegpunkten zeigt eine …-Markierung, wohin es weitergeht, und wenn du darauf zeigst, siehst du den Rest. Ein Klick darauf zeigt die ganze Route, bis du die Karte schließt."
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Zone Map page and the Quest Arrow's menu; %d is how many waypoints, 5, 10 or 20
L["WAYPOINTS_SHOWN_NEXT"] = "Nächste %d Ziele"
L["WAYPOINTS_SHOWN_ALL"] = "Ganze Route"
L["TAB_WIDE_MAP"] = "Kontinent- & Weltkarte"
L["TAB_WIDE_MAP_DESCRIPTION"] =
	"Karten, die viele Zonen auf einmal zeigen und auf denen jedes Ziel und jede Abgabe eine einzelne, kleinere Markierung bekommt."
L["SHOW_WIDE_MAP_MARKERS"] = "Wegpunkt-Markierungen auf Kontinent- und Weltkarten zeigen"
L["SHOW_WIDE_MAP_MARKERS_DESCRIPTION"] =
	"Setzt für jedes Ziel und jede Abgabe eine Markierung auf die Kontinent- und Weltkarten, anstelle von Questies Symbolen. Schalte es aus, um dort stattdessen Questies Symbole zu sehen."
L["WIDE_MAP_MARKER_SIZE_DESCRIPTION"] =
	"Wie groß die Markierungen der Route auf den Kontinent- und Weltkarten sind. Jede Größe ist dort kleiner als auf der Zonenkarte, da diese Karten viele Zonen zeigen."

--------------------------------------------------------------------------------
-- Options: Quest Route Panel
--------------------------------------------------------------------------------

L["TAB_QUEST_ROUTE"] = "Questroute"
L["TAB_QUEST_ROUTE_DESCRIPTION"] =
	"Eine Route auf der Zonenkarte durch deine Wegpunkt-Markierungen, in der Reihenfolge, in der du sie erledigst, ausgehend von deinem Standort."
L["FEATURE_QUEST_ROUTE_NEEDS_MARKERS"] =
	"Die Questroute verläuft zwischen den Wegpunkt-Markierungen und erscheint daher nur, solange Karten & Ziele eingeschaltet ist."
L["QUEST_ROUTE_OFF_STILL_ARROW"] =
	"Die Questroute ist ausgeschaltet, daher wird keine Linie gezeichnet. Diese Einstellungen wählen trotzdem die Wegpunkte des Questpfeils."
L["ROUTES_LINE_HEADER"] = "Routenlinie"
L["ROUTES_LINE_DESCRIPTION"] = "Die wandernden Punkte, die von dir zu jeder Markierung führen."
L["LINE_SPEED"] = "Geschwindigkeit der Linie"
L["LINE_SPEED_DESCRIPTION"] = "Wie schnell die Punkte zur nächsten Markierung wandern."
L["LINE_SPEED_STILL"] = "Stillstehend"
L["LINE_SPEED_SLOW"] = "Langsam"
L["LINE_SPEED_NORMAL"] = "Normal"
L["LINE_SPEED_FAST"] = "Schnell"
L["LINE_OPACITY"] = "Deckkraft der Linie"
L["LINE_OPACITY_DESCRIPTION"] = "Wie deckend die Punkte sind; je niedriger, desto mehr von der Karte scheint durch."
-- TRANSLATORS: a popup with an Okay button each time Plan Ahead (PLAN_AHEAD_ZONE) is chosen
L["PREDICTIVE_ROUTES_POPUP"] =
	"Achtung! Vorausplanen plant die ganze Zone im Voraus, deshalb kann deine Karte etwas verrückt aussehen. Aber der Wahnsinn hat Methode! Folge dem Questpfeil, dann läufst du weniger und sammelst mehr EP. (="
-- TRANSLATORS: the same setting is a switch on the Quest Arrow's menu, labeled ROUTES_MENU_SHOWN_FLIGHTS
L["SHOW_FLIGHT_PATHS"] = "Unentdeckte Flugrouten als Ziele anzeigen"
L["SHOW_FLIGHT_PATHS_DESCRIPTION"] =
	"Fügt der Route jeden Flugmeister in deiner Zone hinzu, dessen Flugroute du noch nicht hast, markiert mit dem Flugmeister-Symbol. Hatte dein Charakter schon Flugrouten, öffne einmal irgendeine Flugkarte, damit die Route weiß, welche du hast; bis dahin werden keine hinzugefügt."
L["LOCAL_QUEST_RANGE"] = "Suchradius"
L["LOCAL_QUEST_RANGE_DESCRIPTION"] =
	"Wie viele Meter ein Questgeber von dir entfernt sein darf, um noch zu zählen. Unter 400 kannst du an einem Questgeber vorbeilaufen, bevor die Route ihn bemerkt."
L["LOCAL_ESCORT_QUESTS"] = "Eskortquests"
L["LOCAL_ESCORT_QUESTS_DESCRIPTION"] =
	"Führt dich zu Quests, bei denen du unterwegs einen NSC beschützt. Sie brauchen Zeit und oft eine Gruppe."
L["LOCAL_OTHER_ZONE_QUESTS"] = "Quests mit Zielen in einer anderen Zone"
L["LOCAL_OTHER_ZONE_QUESTS_DESCRIPTION"] =
	"Führt dich zu Quests mit einem Ziel oder der Abgabe nur außerhalb deiner Zone, etwa einer, die dich in die nächste Stadt schickt."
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
-- TRANSLATORS: a section of the Quest Route panel: which quests the route guides you to pick up
L["WHAT_TO_ROUTE_HEADER"] = "Was auf die Route kommt"
L["WHAT_TO_ROUTE_DESCRIPTION"] =
	"Quests in deinem Questlog sind immer auf der Route; diese Einstellungen legen fest, zu welchen Quests sie dich zum Annehmen führt."
L["PLAN_AHEAD_HEADER"] = "Vorausplanen"
L["PLAN_AHEAD_DESCRIPTION"] = "Wie weit die Route nach Quests zum Annehmen vorausschaut."
-- TRANSLATORS: Plan Ahead's three choices, also the choices under ROUTES_MENU_ROUTE_HEADER on the Quest Arrow's menu
L["PLAN_AHEAD_YOURS"] = "Nur meine Quests"
L["PLAN_AHEAD_YOURS_DESCRIPTION"] = "Nur die Quests in deinem Questlog, wie beim alten Add-on QuestHelper."
L["PLAN_AHEAD_NEARBY"] = "Meine Quests + Quests in der Nähe"
L["PLAN_AHEAD_NEARBY_DESCRIPTION"] = "Questgeber in deiner Nähe, als Wegpunkte zum Annehmen."
-- TRANSLATORS: the choice that plans the whole zone ahead
L["PLAN_AHEAD_ZONE"] = "Alle Quests der Zone"
L["PLAN_AHEAD_ZONE_DESCRIPTION"] =
	"Annahmen, Ziele und Abgaben in der ganzen Zone, mit Folgequests, damit du alles für einen Teil der Zone annimmst, bevor du dorthin gehst. Ziele von Quests, die du noch nicht angenommen hast, haben eine graue Markierung. Weiter vorauszuplanen dauert länger."
L["QUEST_DIFFICULTY_HEADER"] = "Questschwierigkeit"
L["QUEST_DIFFICULTY_DESCRIPTION"] = "Die Queststufen, zu denen dich die Route zum Annehmen führt."
L["QUEST_TYPES_HEADER"] = "Questarten zum Annehmen unterwegs"
L["QUEST_TYPES_DESCRIPTION"] = "Die Arten von Quests, zu denen dich die Route zum Annehmen führt."
-- TRANSLATORS: added to the end of each Quest Types switch's tooltip
L["QUEST_TYPES_UNCHECKED"] = "Nicht angehakt erscheint sie trotzdem grau mit dem Grund auf der Karte."
-- TRANSLATORS: Era and Forever call quests with tag 1 Elite; TBC and later call them Group (PICK_UP_GROUP)
L["PICK_UP_ELITE"] = "Elitequests"
L["PICK_UP_ELITE_DESCRIPTION"] =
	"Führt dich zu Elitequests. Eine auf deiner Stufe schaffst du allein; eine 4 Stufen höher braucht vielleicht ein, zwei Freunde."
L["PICK_UP_GROUP"] = "Gruppenquests"
L["PICK_UP_GROUP_DESCRIPTION"] =
	"Führt dich zu Quests für eine Gruppe. Eine auf deiner Stufe schaffst du oft allein; eine ein paar Stufen höher braucht vielleicht ein, zwei Freunde."
L["PICK_UP_PVP"] = "PvP-Quests"
L["PICK_UP_PVP_DESCRIPTION"] =
	"Führt dich zu Quests, in denen du gegen andere Spieler kämpfst oder die dich in ein Schlachtfeld schicken."
L["PICK_UP_DUNGEON"] = "Dungeonquests"
-- TRANSLATORS: PICK_UP_DUNGEON on games with heroic dungeons (TBC and later)
L["PICK_UP_DUNGEON_HEROIC"] = "Dungeon- und heroische Quests"
L["PICK_UP_RAID"] = "Schlachtzugsquests"
L["PICK_UP_INSTANCE_DESCRIPTION"] = "Führt dich nur zur Annahme; die Ziele sind drinnen."
L["ROUTE_FOCUS_HEADER"] = "Routenschwerpunkt"
L["ROUTE_FOCUS_DESCRIPTION"] = "Wie die Route auswählt und ordnet, was du annimmst."
L["ROUTE_FOCUS_FASTEST"] = "Am schnellsten durch"
L["ROUTE_FOCUS_FASTEST_DESCRIPTION"] = "Jede Quest, die deine Einstellungen erlauben, mit dem kürzesten Laufweg."
-- TRANSLATORS: Experimental: the option is new and may change
L["ROUTE_FOCUS_XP"] = "Meiste EP pro Stunde (experimentell)"
L["ROUTE_FOCUS_XP_DESCRIPTION"] =
	"Lässt Quests aus, die für den Weg dorthin zu wenig einbringen. Das ist neu, also ist Feedback willkommen."
L["ROUTES_PARTY_HEADER"] = "Gruppe"
L["ROUTES_PARTY_DESCRIPTION"] = "Was deine Gruppe zur Route beiträgt."
L["PARTY_QUESTS"] = "Quests von Gruppenmitgliedern einbeziehen"
L["PARTY_QUESTS_DESCRIPTION"] =
	"In einer Gruppe beziehen die Route und der Questpfeil auch Quests ein, die deine Gruppenmitglieder haben und du nicht, und zeigen sie genau wie deine eigenen. Zum Teilen braucht es Questie auf beiden Seiten. Ihre Dungeonquests werden ausgelassen, da deren Ziele im Dungeon liegen."
L["GROUP_UP"] = "Zur Gruppe aufschließen"
L["GROUP_UP_DESCRIPTION"] =
	'Wenn in einer Gruppe jemand in deiner Zone nicht mehr auf deiner Minikarte zu sehen ist, zeigt der Questpfeil "Zur Gruppe aufschließen" an und weist auf diese Person oder auf die Mitte aller, und die Weltkarte markiert die Stelle, damit ihr zusammen questen könnt.'

--------------------------------------------------------------------------------
-- Options: Quest Arrow Panel
--------------------------------------------------------------------------------

L["TAB_QUEST_ARROW"] = "Questpfeil"
L["TAB_QUEST_ARROW_DESCRIPTION"] =
	"Ein Pfeil auf dem Bildschirm, der zum nächsten Wegpunkt der Route zeigt, mit dem, was dort zu tun ist. Fahre mit der Maus darüber für sein Menü."
L["QUEST_ARROW_HEADER"] = "Pfeil"
L["QUEST_ARROW_DESCRIPTION"] = "Wo der Questpfeil sitzt und wie groß er ist."
L["ARROW_SIZE"] = "Größe des Pfeils"
L["ARROW_SIZE_DESCRIPTION"] = "Wie groß der Questpfeil ist, samt dem Text darunter."
L["LOCK_ARROW"] = "Questpfeil sperren"
L["LOCK_ARROW_DESCRIPTION"] = "Hält den Questpfeil an seinem Platz, sodass Ziehen nichts bewirkt."
L["RESET_ARROW"] = "Pfeilposition zurücksetzen"
L["RESET_ARROW_DESCRIPTION"] =
	"Bringt den Questpfeil an seine Ausgangsposition oben in der Mitte des Bildschirms zurück."
L["QUEST_ARROW_TEXT_HEADER"] = "Unter dem Pfeil"
L["QUEST_ARROW_TEXT_DESCRIPTION"] = "Was der Questpfeil unter sich auflistet."
L["SHOW_DISTANCE"] = "Entfernung zum nächsten Ziel anzeigen"
-- TRANSLATORS: the first %s is ROUTES_OBJECTIVE_AREA and the second is ROUTES_ARRIVED, as the Quest Arrow shows them
L["SHOW_DISTANCE_DESCRIPTION"] =
	'Zeigt, wie viele Meter der nächste Wegpunkt entfernt ist. "%s" und "%s" werden so oder so angezeigt.'
L["SHOW_ARROW_QUESTS"] = "Quests und Ziele anzeigen"
L["SHOW_ARROW_QUESTS_DESCRIPTION"] =
	"Listet die Quests am nächsten Wegpunkt auf, jede mit dem, was dort noch zu tun ist."
L["QUESTS_LISTED"] = "Höchstens aufgelistete Quests"
-- TRANSLATORS: %s is ROUTES_MORE_TASKS for 2 quests, as the Quest Arrow shows it
L["QUESTS_LISTED_DESCRIPTION"] =
	'So viele Quests listet der Questpfeil für einen Wegpunkt höchstens unter sich auf. Weitere werden in einer eigenen Zeile gezählt, etwa "%s".'
L["SHOW_ITEM_BUTTONS"] = "Schaltflächen für Questgegenstände anzeigen"
L["SHOW_ITEM_BUTTONS_DESCRIPTION"] =
	"Setzt eine Schaltfläche neben jede Quest, die der Questpfeil auflistet und für die es einen Gegenstand zu benutzen gibt, etwa einen zum Werfen, zum Pflanzen oder zum Benutzen an einem Ziel. Klicke darauf, um den Gegenstand zu benutzen, oder lege unter Tastaturbelegung auf der Seite Pretty Wide Quest Log eine Taste für Questgegenstand benutzen fest, um den ersten zu benutzen. Im Kampf bleiben die Schaltflächen, wo sie sind, bis er endet."
-- TRANSLATORS: the same setting is a switch on the Quest Arrow's menu, labeled ROUTES_MENU_SHOWN_NEXT
L["SHOW_NEXT_OBJECTIVE"] = "Nächste Ziele anzeigen"
-- TRANSLATORS: the first %s is ROUTES_OBJECTIVE_AREA and the second is ROUTES_NEXT_OBJECTIVE, as the Quest Arrow shows them
L["SHOW_NEXT_OBJECTIVE_DESCRIPTION"] =
	'Zeigt bei "%s" gedimmt "%s" darunter an, mit einem kleinen Pfeil zum darauffolgenden Wegpunkt und dem, was dort zu tun ist.'
L["QUEST_ARROW_HIDING_HEADER"] = "Ausblenden"
L["QUEST_ARROW_HIDING_DESCRIPTION"] = "Wann der Questpfeil aus dem Weg geht."
L["HIDE_IN_RAIDS"] = "In Schlachtzugsgruppen ausblenden"
L["HIDE_IN_RAIDS_DESCRIPTION"] = "Blendet den Questpfeil aus, solange du in einer Schlachtzugsgruppe bist."
L["HIDE_IN_INSTANCES"] = "In Instanzen ausblenden"
L["HIDE_IN_INSTANCES_DESCRIPTION"] = "Blendet den Questpfeil in Dungeons, Schlachtzügen und auf Schlachtfeldern aus."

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
-- TRANSLATORS: each QUEST_TYPE_* is what the matching QUEST_SUFFIX_* letter above stands for
L["QUEST_TYPE_DUNGEON"] = "Dungeon"
L["QUEST_TYPE_RAID"] = "Schlachtzug"
L["QUEST_TYPE_GROUP"] = "Gruppe"
L["QUEST_TYPE_ELITE"] = "Elite"
L["QUEST_TYPE_PVP"] = "PvP"
-- TRANSLATORS: %s is the QUEST_LEVEL_LEGEND_ENTRY pairs, joined by LIST_SEPARATOR
L["QUEST_LEVEL_LEGEND"] = "Buchstaben nach der Stufe zeigen die Questart. %s."
-- TRANSLATORS: the first %s is a QUEST_SUFFIX_* letter and the second is its QUEST_TYPE_* word, as in "D dungeon"
L["QUEST_LEVEL_LEGEND_ENTRY"] = "%s %s"
L["QUEST_ID"] = "Quest-ID %d"
-- TRANSLATORS: a quest reward choice's tooltip line, under the item; it has the coin that marks the choice worth the most at a vendor
L["REWARD_SELLS_MOST"] = "Bringt beim Händler am meisten von diesen Belohnungen."
L["REWARD_HONOR"] = "Ehre:"
-- TRANSLATORS: the first %d is this quest's step in its chain and the second is how many steps the chain has
L["QUEST_CHAIN_PROGRESS"] = "Questreihe (%d von %d)"
-- TRANSLATORS: %s is the time left as the game writes it, such as "3 Hr 12 Min"
L["DAILY_RESET"] = "Tägliche Quests werden in %s zurückgesetzt."
-- TRANSLATORS: a row in the menu that opens on hovering a Quest ID; shows the quest's Wowhead address to copy
L["WOWHEAD_LINK_ACTION"] = "Wowhead-Link holen"
L["WOWHEAD_LINK_COPY"] = "Drücke Strg+C (Cmd+C auf dem Mac), um den Wowhead-Link zu kopieren."
-- TRANSLATORS: in the quest list's place while the search box over it matches no quest
L["QUEST_LOG_SEARCH_NONE"] = "Keine Quests passen."
L["QUEST_MENU_LEAVE_OFF_ROUTE"] = "Von der Route nehmen"
L["HIDE_MAP"] = "Karte verbergen"
-- TRANSLATORS: a menu row, beside ROUTES_CLICK_LEFT on a quest giver on the quest log's map, and on a world map marker with one quest to pick up; hides the quest from the maps and the route
L["HIDE_QUEST"] = "Quest verbergen"
-- TRANSLATORS: a world map marker's menu row when the marker has several quests to pick up; %s is a quest's name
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
-- TRANSLATORS: an item tooltip's heading after "PWQL //"; the quests that need the item are listed under it
L["ZONE_INFO_NEEDED_FOR"] = "Benötigt für"
L["ZONE_INFO_LINK_ITEM"] = "Im Chat verlinken"
L["ZONE_INFO_IN_BAGS"] = "In deinen Taschen"
L["ZONE_INFO_IN_BANK"] = "In deiner Bank"
L["ZONE_INFO_MENU_QUEST"] = "Diese Quest"
L["ZONE_INFO_MENU_HERE"] = "Wo du bist"
L["ZONE_INFO_MENU_LOG"] = "Deine Quests"
L["ZONE_INFO_MENU_AVAILABLE"] = "Die meisten Quests für dich"
L["ZONE_INFO_NO_QUESTS"] = "Keine Quests aus anderen Zonen für hier."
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
-- TRANSLATORS: %s is where a city's gate leads, the zone around it or the city itself, such as "Durotar" or "Orgrimmar"
L["ROUTES_EXIT_TO"] = "Weiter nach %s"
-- TRANSLATORS: under a quest to pick up on the world map, why the route doesn't go there
L["ROUTES_OFF_ROUTE_ESCORT"] = "Eskortquest, nicht auf der Route"
L["ROUTES_OFF_ROUTE_ELSEWHERE"] = "Führt in eine andere Zone, nicht auf der Route"
L["ROUTES_OFF_ROUTE_DUNGEON"] = "Dungeonquest, nicht auf der Route"
L["ROUTES_OFF_ROUTE_RAID"] = "Schlachtzugsquest, nicht auf der Route"
L["ROUTES_OFF_ROUTE_LOG_FULL"] = "Questlog voll, nicht auf der Route"
L["ROUTES_OFF_ROUTE_FAR"] = "Außerhalb der Suchreichweite, nicht auf der Route"
L["ROUTES_OFF_ROUTE_ELITE"] = "Elitequest, nicht auf der Route"
L["ROUTES_OFF_ROUTE_GROUP"] = "Gruppenquest, nicht auf der Route"
L["ROUTES_OFF_ROUTE_PVP"] = "PvP-Quest, nicht auf der Route"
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
-- TRANSLATORS: the title of the "…" marker's tooltip where the zone map stops drawing the route; in ROUTES_MORE_WAYPOINTS, %d is how many waypoints it hides
L["ROUTES_MORE_WAYPOINT"] = "1 weiterer Wegpunkt"
L["ROUTES_MORE_WAYPOINTS"] = "%d weitere Wegpunkte"
L["ROUTES_MORE_WAYPOINTS_DESCRIPTION"] =
	"Der Rest der Route, angezeigt, solange du darauf zeigst. Die Einstellung Auf der Zonenkarte zeigen unter Zonenkarte im Optionsmenü legt fest, wie viele die Karte zeichnet."
L["ROUTES_CLICK_DRAG"] = "Ziehen"
L["ROUTES_CLICK_RIGHT"] = "Rechtsklick"
L["ROUTES_CLICK_LEFT"] = "Linksklick"
L["ROUTES_CLICK_MIDDLE"] = "Mittelklick"
L["ROUTES_CLICK"] = "Klick"
-- TRANSLATORS: beside ROUTES_CLICK, or the bound key, on a Quest Arrow item button's tooltip
L["ROUTES_CLICK_USE_ITEM"] = "Gegenstand benutzen"
-- TRANSLATORS: the title of a Quest Arrow target button's tooltip; %s is the mob a click targets
L["ROUTES_TARGET_TIP"] = "%s anvisieren"
-- TRANSLATORS: the key binding's name in the game's Key Bindings list, under the add-on's name
L["BINDING_USE_QUEST_ITEM"] = "Questgegenstand benutzen"
L["ROUTES_DRAG_MOVE"] = "Questpfeil verschieben"
L["ROUTES_RIGHT_CLICK_IGNORE_WAYPOINT"] = "Diesen Wegpunkt ignorieren"
-- TRANSLATORS: right-clicking a map marker for one objective, which leaves it off the route or puts it back
L["ROUTES_RIGHT_CLICK_IGNORE"] = "Dieses Ziel ignorieren"
L["ROUTES_RIGHT_CLICK_UNIGNORE"] = "Auf die Route zurückholen"
-- TRANSLATORS: beside ROUTES_CLICK or ROUTES_CLICK_RIGHT, on Zone Info and on a map marker for a quest to pick up; puts the quest on the route
L["ROUTES_ADD_TO_ROUTE"] = "Zur Route hinzufügen"
-- TRANSLATORS: as ROUTES_ADD_TO_ROUTE, for a quest to pick up already put on the route; takes it back off
L["ROUTES_TAKE_OFF_ROUTE"] = "Von der Route nehmen"
L["ROUTES_MIDDLE_CLICK_RESET_ZONE"] = "Diese Zone zurücksetzen"
-- TRANSLATORS: beside ROUTES_CLICK on the "…" marker's tooltip; the whole route shows until the map closes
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
-- TRANSLATORS: the menu of the world map's round button that hides or shows the route: its title, and the note under its switch
L["ROUTES_MAP_TOGGLE"] = "Route und Ziele"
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
-- TRANSLATORS: a choice under WAYPOINTS_SHOWN on the Quest Arrow's menu (no markers on the zone map), and the gray row in the Ignore sub-menu while nothing is ignored
L["ROUTES_MENU_NONE"] = "Keine"
-- TRANSLATORS: the Quest Arrow menu's row naming what a right-click on the arrow does
L["ROUTES_MENU_IGNORE_CURRENT"] = "Aktuelle Ziele ignorieren"
-- TRANSLATORS: the Quest Arrow menu's row naming what a middle-click on the arrow does
L["ROUTES_MENU_RESET_ZONE"] = "Aktuelle Zone zurücksetzen"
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
L["ROUTES_MENU_SHOWN_FLIGHTS"] = "Flugrouten"
L["ROUTES_MENU_SHOWN_PARTY"] = "Quests von Gruppenmitgliedern"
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
-- TRANSLATORS: a switch in the Quest Arrow menu's Arrow sub-menu, beside Quest Item Buttons
L["ROUTES_MENU_SHOWN_TARGET_BUTTON"] = "Ziel-Knöpfe"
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
