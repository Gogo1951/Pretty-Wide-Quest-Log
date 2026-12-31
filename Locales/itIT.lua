local L = LibStub("AceLocale-3.0"):NewLocale("Pretty-Wide-Quest-Log", "itIT")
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
	"Versione %s. Le impostazioni (inclusa l'opzione per disattivare questo messaggio) si trovano in Opzioni > AddOn > Pretty Wide Quest Log. Ti piace questo add-on? Parlane a un amico, aggiungilo ai preferiti su CurseForge o mettigli una Star su GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] =
	"Per precauzione, l'interfaccia delle opzioni non può essere aperta durante il combattimento."
L["CHAT_KEY_BINDINGS_IN_COMBAT"] =
	"Per precauzione, la finestra Assegnazione tasti del gioco non può essere aperta durante il combattimento."
-- TRANSLATORS: the first %s is the game menu's Options label, the second its Key Bindings label, both from the client
L["KEY_BINDINGS_LOCATION"] = "Apri il menu di gioco, poi %s, poi %s, e cerca la sezione Pretty Wide Quest Log."
L["CHAT_QUESTIE_MISSING_FEATURES"] =
	"Senza Questie non ci sono né il percorso delle missioni né la Freccia delle missioni, la mappa delle missioni mostra meno cose, e le catene di missioni e il totale di Consegna restano nascosti. Attiva Questie nell'elenco degli AddOn per vederli."
L["CHAT_PREDECESSOR_LOADED"] =
	"Anche Wide Quest Log Plus è attivo e i due si contenderanno il registro delle missioni. Disattiva Wide Quest Log Plus nell'elenco degli AddOn, poi ricarica."

--------------------------------------------------------------------------------
-- Options: General Panel
--------------------------------------------------------------------------------

L["OPTIONS_RESET"] = "Ripristina"
L["OPTIONS_DESCRIPTION"] =
	"Registro delle missioni largo e assistente per le missioni per salire di livello: un percorso tra le missioni che scegli, una freccia verso ogni punto di passaggio, livelli delle missioni, etichette, ricompense, catene di missioni, una mappa delle missioni e condivisione delle missioni con il gruppo. Funziona con Questie, Spoken, VoiceOver ed ElvUI."
L["ENABLE_WELCOME_MESSAGE"] = "Attiva messaggio di benvenuto"
L["ENABLE_WELCOME_MESSAGE_DESCRIPTION"] = "Mostra il messaggio di benvenuto di Pretty Wide Quest Log quando accedi."
L["OPTIONS_FEATURES_HEADER"] = "Funzioni"
L["WIDE_QUEST_LOG"] = "Registro delle missioni largo"
L["FEATURE_WIDE_QUEST_LOG_DESCRIPTION"] =
	"Sostituisce il registro delle missioni di Blizzard con quello largo, con la mappa accanto. Ha effetto dopo un ricaricamento."
L["SHOW_EXPAND_ALL"] = "Mostra il pulsante per espandere e comprimere tutto"
L["SHOW_EXPAND_ALL_DESCRIPTION"] =
	"Aggiunge accanto alla casella di ricerca del registro delle missioni un pulsante che apre o chiude tutte le zone insieme."
-- TRANSLATORS: the button SHOW_EXPAND_ALL adds to the quest log; opens every zone in the quest list, or closes them all
L["QUEST_LOG_EXPAND_ALL"] = "Espandi tutto"
L["QUEST_LOG_COLLAPSE_ALL"] = "Comprimi tutto"
-- TRANSLATORS: a switch on the main page
L["QUEST_ROUTE"] = "Percorso delle missioni"
L["QUEST_ARROW"] = "Freccia delle missioni"
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["AUTOMATION"] = "Automazione"
L["FEATURE_AUTOMATION_DESCRIPTION"] =
	"Accetta le missioni, le consegna e sceglie le ricompense per te, come impostato in Automazione. Se è disattivata, ogni clic spetta a te."
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["GROUP_QUESTING"] = "Missioni in gruppo"
L["FEATURE_GROUP_QUESTING_DESCRIPTION"] =
	"Condividere, annunciare e fare missioni insieme, come impostato in Missioni in gruppo."
-- TRANSLATORS: the page's name in the list of pages; TAB_QUESTS_TITLE is the title at its top
L["TAB_QUESTS"] = "Missioni"
L["TAB_QUESTS_TITLE"] = "Missioni da prendere"
L["QUEST_LEVELS_HEADER"] = "Livelli delle missioni"
-- TRANSLATORS: the first %d is your level, then the lowest and the highest quest level that show
L["QUEST_LEVELS_RANGE"] = "Al livello %d, sono le missioni dal livello %d al livello %d."
L["YOUR_ROUTE_HEADER"] = "Il tuo percorso"
L["TAB_MAPS"] = "Mappe"
L["ZONE_MAP_HEADER"] = "Mappa della zona"
L["OTHER_MAPS_HEADER"] = "Altre mappe"
L["TAB_AUTOMATION_DESCRIPTION"] = "Cosa clicca l'add-on per te."
L["ENABLE_AUTOMATION"] = "Attiva Automazione"
L["ENABLE_AUTOMATION_DESCRIPTION"] =
	"Se è disattivata, ogni clic spetta a te. Le tue scelte sotto di essa vengono mantenute."
L["AUTOMATION_HOLD_SHIFT"] = "Tieni premuto Maiusc mentre parli con un datore di missioni per farlo da te."
L["TAB_GROUP_QUESTING_DESCRIPTION"] = "Fare missioni con gli amici."
L["ENABLE_GROUP_QUESTING"] = "Attiva Missioni in gruppo"
L["ENABLE_GROUP_QUESTING_DESCRIPTION"] = "Attiva o disattiva tutto ciò che c'è in questa pagina."
L["QUEST_TOOLTIPS"] = "Descrizioni delle missioni"
L["FEATURE_QUEST_TOOLTIPS_DESCRIPTION"] =
	"Dispone le righe di missione che Questie aggiunge alle descrizioni di nemici, oggetti interattivi, oggetti e icone della mappa nello stesso modo in cui la Freccia delle missioni elenca un punto di passaggio, con i progressi del tuo gruppo sotto ogni obiettivo. Disattivalo per vedere le righe di Questie."
-- TRANSLATORS: Maps is the page named TAB_MAPS
L["FEATURE_QUEST_ROUTE_DESCRIPTION"] =
	"Un indicatore per ogni obiettivo, uniti in un percorso nell'ordine in cui farli. Dove appare si sceglie in Mappe."
L["FEATURE_QUEST_ARROW_DESCRIPTION"] =
	"Mostra sullo schermo una freccia, la Freccia delle missioni, che punta al prossimo punto di passaggio del percorso, con le missioni e gli obiettivi da completare lì. Per impostazione predefinita si nasconde nei gruppi da incursione e nelle istanze. Finché è attiva, nasconde il tracker delle missioni di Blizzard."
L["RELOAD_PROMPT"] = "Pretty Wide Quest Log cambia registro delle missioni dopo un ricaricamento. Ricaricare ora?"
L["OPTIONS_KEY_BINDINGS_HEADER"] = "Assegnazione tasti"
L["OPTIONS_KEY_SET"] = "Assegna tasto"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Apre l'Assegnazione tasti del gioco, dove Pretty Wide Quest Log ha una sezione tutta sua."

--------------------------------------------------------------------------------
-- Options: Automation Panel
--------------------------------------------------------------------------------

L["PICK_BEST_REWARD"] = "Scegli la ricompensa migliore"
L["PICK_BEST_REWARD_DESCRIPTION"] =
	"Sceglie il miglioramento di Pawn se usi Pawn, altrimenti la ricompensa che si vende al prezzo più alto. Fai clic su un'altra per prendere quella."
L["AUTO_ACCEPT"] = "Accetta le missioni"
-- TRANSLATORS: Quests is the page named TAB_QUESTS
L["AUTO_ACCEPT_DESCRIPTION"] =
	"Accetta le missioni dei livelli e dei tipi che hai scelto nella pagina Missioni. Le altre ti aspettano."
L["AUTO_TURN_IN"] = "Consegna le missioni"
L["AUTO_TURN_IN_DESCRIPTION"] =
	"Consegna le tue missioni completate. Quelle con più ricompense a scelta, o che costano oro o materiali di artigianato, ti aspettano."

--------------------------------------------------------------------------------
-- Options: Group Questing Panel
--------------------------------------------------------------------------------

L["SHARE_ON_PICK_UP"] = "Condividi le missioni accettate"
L["SHARE_ON_PICK_UP_DESCRIPTION"] = "In gruppo, condivide una missione che accetti con i membri che non ce l'hanno."
-- TRANSLATORS: the first %s is the quest's name, the second the party members' names, joined by LIST_SEPARATOR
L["SHARE_ON_PICK_UP_PRINT"] = "%s condivisa con %s."
L["ZONE_SHARE_OFFERS"] = "Dimmi cosa serve ai nuovi membri del gruppo"
L["ZONE_SHARE_OFFERS_DESCRIPTION"] =
	"Quando qualcuno si unisce, ti dice quante delle tue missioni di qui potrebbero servirgli."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Riproduce subito questo suono, che il suono sia attivo o no."
L["SAMPLE_EXAMPLE"] = "Esempio"
L["SAMPLE_QUEST_LOADING"] = "Caricamento ID missione: %d"
L["DUNGEON_ANNOUNCE"] = "Annuncia le missioni delle spedizioni"
L["DUNGEON_ANNOUNCE_DESCRIPTION"] = "Dice al tuo gruppo quali missioni hai in una spedizione quando ci entri."
L["DUNGEON_SHARE"] = "Condividi le missioni delle spedizioni"
L["DUNGEON_SHARE_DESCRIPTION"] = "Condivide le missioni di una spedizione con il tuo gruppo quando ci entri."
-- TRANSLATORS: the heading line above the quest lines; %s is the dungeon
L["DUNGEON_MISSED_QUESTS"] = "Missioni perse per %s"
-- TRANSLATORS: one line per quest: the quest's link, who gives it, then the zone they stand in
L["DUNGEON_MISSED_QUEST"] = "%s disponibile da %s, in %s."
-- TRANSLATORS: as DUNGEON_MISSED_QUEST, when the zone isn't known
L["DUNGEON_MISSED_QUEST_NO_ZONE"] = "%s disponibile da %s."
-- TRANSLATORS: %s is the quest's line, DUNGEON_MISSED_QUEST or just the quest's link; used when the quest can be shared
L["DUNGEON_MISSED_SHARABLE"] = "%s (Condivisibile)"
-- TRANSLATORS: a switch on the Group Questing page, and in the Quest Arrow menu's Plan sub-menu
L["PARTY_QUESTS"] = "Missioni dei membri del gruppo"
L["PARTY_QUESTS_DESCRIPTION"] = "Mette sul tuo percorso le missioni che il tuo gruppo ha e tu no."
L["GROUP_UP"] = "Ricongiungiti al gruppo"
L["GROUP_UP_DESCRIPTION"] =
	"Quando qualcuno nella tua zona è fuori dalla tua minimappa, la Freccia delle missioni vi guida l'uno verso l'altro."

--------------------------------------------------------------------------------
-- Options: Maps Panel
--------------------------------------------------------------------------------

L["TAB_WAYPOINT_MARKERS_DESCRIPTION"] =
	"Un indicatore sulla mappa della zona per ogni obiettivo e consegna, al posto di un mucchio di icone delle missioni."
L["ROUTES_NEED_QUESTIE"] =
	"Questie è disattivato, quindi non c'è nessun percorso da mostrare. Attiva Questie nell'elenco degli AddOn."
-- TRANSLATORS: %s is QUEST_ROUTE
L["MAPS_ROUTE_OFF"] =
	"%s è disattivato, quindi queste impostazioni non vengono usate. Il suo interruttore è nella pagina Pretty Wide Quest Log."
L["SHOW_MINIMAP_MARKERS"] = "Mostra gli indicatori dei punti di passaggio sulla minimappa"
L["SHOW_MINIMAP_MARKERS_DESCRIPTION"] =
	"Mette un piccolo indicatore sulla minimappa per ogni punto di passaggio del percorso, accanto alle icone di Questie. Passa il mouse su uno per vederne le missioni."
L["FULL_SIZE_MAP"] = "Apri la mappa della zona ingrandita"
L["FULL_SIZE_MAP_DESCRIPTION"] = "Apre la mappa della zona ingrandita, così il percorso ha spazio."
L["HIDE_PLANNED_MARKERS"] = "Nascondi i punti di passaggio non ancora fattibili"
L["HIDE_PLANNED_MARKERS_DESCRIPTION"] =
	"Nasconde gli indicatori delle missioni che non puoi ancora accettare e quelli dei loro obiettivi e delle loro consegne."
-- TRANSLATORS: a setting on the Maps page, and the Quest Arrow menu's row whose sub-menu picks the same thing
L["WAYPOINTS_SHOWN"] = "Mostra sulla mappa della zona"
L["WAYPOINTS_SHOWN_DESCRIPTION"] = "Quanta parte del percorso disegna la mappa della zona."
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu; %d is how many waypoints, 5, 10 or 20
L["WAYPOINTS_SHOWN_NEXT"] = "Prossimi %d obiettivi"
L["WAYPOINTS_SHOWN_ALL"] = "Percorso intero"
L["SHOW_WIDE_MAP_MARKERS"] = "Mostra gli indicatori dei punti di passaggio sulle mappe del continente e del mondo"
L["SHOW_WIDE_MAP_MARKERS_DESCRIPTION"] =
	"Mette un indicatore sulle mappe del continente e del mondo per ogni obiettivo e consegna, al posto delle icone di Questie. Disattivalo per vedere lì le icone di Questie al loro posto."

--------------------------------------------------------------------------------
-- Options: Quests Panel
--------------------------------------------------------------------------------

-- TRANSLATORS: the %s are QUEST_ROUTE and QUEST_ARROW
L["QUESTS_ROUTE_OFF"] =
	"%s e %s sono disattivati, quindi queste impostazioni non vengono usate. I loro interruttori sono nella pagina Pretty Wide Quest Log."
-- TRANSLATORS: as QUESTS_ROUTE_OFF, while Accept Quests (AUTO_ACCEPT) is on
L["QUESTS_ROUTE_OFF_ACCEPT"] =
	"%s e %s sono disattivati, quindi solo Accetta le missioni usa i livelli e i tipi scelti qui. I loro interruttori sono nella pagina Pretty Wide Quest Log."
-- TRANSLATORS: a popup with an Okay button each time Plan Ahead (PLAN_AHEAD_ZONE) is chosen
L["PREDICTIVE_ROUTES_POPUP"] =
	"Attenzione! Pianifica in anticipo organizza l'intera zona in anticipo, quindi la mappa può sembrare un po' folle. Ma c'è del metodo in questa follia! Segui la Freccia delle missioni per correre di meno e guadagnare più esperienza. (="
-- TRANSLATORS: a switch on the Quests page, and in the Quest Arrow menu's Plan sub-menu
L["SHOW_FLIGHT_PATHS"] = "Percorsi di volo non scoperti"
L["SHOW_FLIGHT_PATHS_DESCRIPTION"] = "Aggiunge al percorso i maestri di volo con cui non hai ancora parlato."
L["LOCAL_ESCORT_QUESTS"] = "Missioni di scorta"
L["LOCAL_ESCORT_QUESTS_DESCRIPTION"] = "Proteggere un PNG lungo la strada, il che richiede tempo e spesso un gruppo."
L["LOCAL_OTHER_ZONE_QUESTS"] = "Obiettivi in un'altra zona"
L["LOCAL_OTHER_ZONE_QUESTS_DESCRIPTION"] = "Missioni con un obiettivo o una consegna fuori dalla zona in cui ti trovi."
L["LOCAL_QUEST_LEVEL"] = "Livello minimo delle missioni"
L["LOCAL_QUEST_LEVEL_DESCRIPTION"] =
	"Le missioni più di questi livelli sotto di te vengono escluse. Nessun limite include anche quelle grigie, quante ne mostra Questie."
L["LOCAL_HIGHEST_QUEST_LEVEL"] = "Livello massimo delle missioni"
L["LOCAL_HIGHEST_QUEST_LEVEL_DESCRIPTION"] =
	"Le missioni più di questi livelli sopra di te appaiono in grigio sulla mappa, con il livello a cui entrano nel percorso, così il percorso non ti manda a una ancora troppo difficile."
-- TRANSLATORS: %d is a number of levels, 3, 6 or 9, above or below the player's own
L["LOCAL_LEVELS_ABOVE"] = "%d livelli sopra di te"
-- TRANSLATORS: Highest Quest Level's choice that leaves off every quest above the player's own level
L["LOCAL_LEVELS_YOUR_LEVEL"] = "Il tuo livello"
L["LOCAL_LEVELS_BELOW"] = "%d livelli sotto di te"
-- TRANSLATORS: Lowest Quest Level's choice that leaves no quest off for being too low, gray ones included
L["LOCAL_LEVELS_NO_LIMIT"] = "Nessun limite"
L["WHAT_TO_ROUTE_DESCRIPTION"] =
	"Le missioni nel tuo registro sono sempre nel percorso; queste impostazioni scelgono a quali missioni da accettare ti guida."
L["PLAN_AHEAD_HEADER"] = "Pianifica in anticipo"
L["PLAN_AHEAD_DESCRIPTION"] = "Quanto avanti il percorso cerca missioni da accettare."
-- TRANSLATORS: Plan Ahead's three choices, also the choices under ROUTES_MENU_ROUTE_HEADER on the Quest Arrow's menu
L["PLAN_AHEAD_YOURS"] = "Solo le mie missioni"
L["PLAN_AHEAD_NEARBY"] = "Anche le missioni vicine da accettare"
-- TRANSLATORS: the choice that plans the whole zone ahead
L["PLAN_AHEAD_ZONE"] = "Tutte le missioni della zona"
L["QUEST_TYPES_HEADER"] = "Tipi di missione"
-- TRANSLATORS: added to the end of each Quest Types switch's tooltip, but Objectives in Another Zone's
L["QUEST_TYPES_UNCHECKED"] = "Se non selezionate, spariscono anche dalla mappa."
-- TRANSLATORS: added to the end of that one switch's tooltip
L["OTHER_ZONE_UNCHECKED"] = "Se non selezionate, appaiono comunque sulla mappa in grigio, con il motivo."
-- TRANSLATORS: Era and Forever call quests with tag 1 Elite; TBC and later call them Group (PICK_UP_GROUP)
L["PICK_UP_ELITE"] = "Missioni élite"
-- TRANSLATORS: the tooltip of PICK_UP_ELITE and PICK_UP_GROUP; One is a quest
L["PICK_UP_ELITE_DESCRIPTION"] =
	"Una del tuo livello si fa da soli. Una di 4 livelli sopra potrebbe richiedere un amico o due."
L["PICK_UP_GROUP"] = "Missioni di gruppo"
L["PICK_UP_PVP"] = "Missioni PvP"
L["PICK_UP_PVP_DESCRIPTION"] = "Combattere altri giocatori, o un campo di battaglia."
L["PICK_UP_DUNGEON"] = "Missioni da spedizione"
-- TRANSLATORS: PICK_UP_DUNGEON on games with heroic dungeons (TBC and later)
L["PICK_UP_DUNGEON_HEROIC"] = "Missioni da spedizione ed eroiche"
L["PICK_UP_RAID"] = "Missioni da incursione"
L["PICK_UP_INSTANCE_DESCRIPTION"] = "Mostra dove prenderle. Gli obiettivi sono all'interno."

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Aiuta Pretty Wide Quest Log a salire di livello"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Questo add-on è stato creato da giocatori che amano questo gioco e vogliono renderlo il più divertente possibile per tutti. Non chiederemo mai donazioni. La vera soddisfazione è sapere che il nostro lavoro rende il gioco un po' migliore per te. Se è così, ci farebbe piacere saperlo!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Ecco alcuni modi in cui puoi aiutarci a raggiungere più giocatori."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Condividi un feedback: Hai trovato un bug o hai un'idea? Faccelo sapere su Discord. Il tuo feedback ci aiuta a migliorare l'add-on, e le pull request sono sempre benvenute."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Parlane a un amico: Conosci qualcuno a cui potrebbe piacere questo add-on? Parlagliene. Il passaparola aiuta più giocatori a scoprire ottimi add-on."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Aggiungi ai preferiti su CurseForge: Apri il link di CurseForge qui sotto, accedi e clicca sulla stella sotto il pulsante di download. I preferiti aiutano più giocatori a scoprire l'add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Metti una Star su GitHub: Apri il link di GitHub qui sotto, accedi e clicca su Star in alto a destra. Le stelle aiutano il progetto a ottenere più strumenti gratuiti per sviluppatori."
L["OPTIONS_LEVEL_UP_THANKS"] = "Grazie per aver scelto Pretty Wide Quest Log!"
L["OPTIONS_FEEDBACK"] = "Feedback e supporto"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Link per feedback e supporto"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Per copiare un link, clicca nel suo riquadro, poi premi Ctrl+A e Ctrl+C."
L["OPTIONS_VERSION"] = "Versione %s"

--------------------------------------------------------------------------------
-- Quest Log Window
--------------------------------------------------------------------------------

-- TRANSLATORS: each QUEST_SUFFIX_* is one letter shown after a quest's level, as in [40D]
L["QUEST_SUFFIX_DUNGEON"] = "S"
L["QUEST_SUFFIX_RAID"] = "I"
L["QUEST_SUFFIX_PVP"] = "P"
L["QUEST_SUFFIX_GROUP"] = "G"
L["QUEST_SUFFIX_ELITE"] = "E"
L["QUEST_ID"] = "ID missione %d"
-- TRANSLATORS: a quest reward choice's tooltip line, under the item; it has the coin that marks the choice worth the most at a vendor
L["REWARD_SELLS_MOST"] = "Si vende al prezzo più alto tra queste ricompense."
L["REWARD_HONOR"] = "Onore:"
-- TRANSLATORS: over the items a later quest in a chain may reward; it isn't known whether they're all given or one is chosen
L["REWARD_POSSIBLE"] = "Ricompense possibili:"
-- TRANSLATORS: the first %d is this quest's step in its chain and the second is how many steps the chain has
L["QUEST_CHAIN_PROGRESS"] = "Catena di missioni (%d di %d)"
-- TRANSLATORS: a quest in the chain's dropdown: %s is its name, the first %d its step and the second how many steps the chain has
L["QUEST_CHAIN_PART"] = "%s (%d di %d)"
-- TRANSLATORS: in the menu of a quest in the chain: a quest already handed in
L["QUEST_CHAIN_TURNED_IN"] = "Consegnata"
-- TRANSLATORS: %s is the time left as the game writes it, such as "3 Hr 12 Min"
L["DAILY_RESET"] = "Le missioni giornaliere si azzerano tra %s."
-- TRANSLATORS: a row in the menu that opens on hovering a Quest ID; shows the quest's Wowhead address to copy
L["WOWHEAD_LINK_ACTION"] = "Ottieni link a Wowhead"
L["WOWHEAD_LINK_COPY"] = "Premi Ctrl+C (Cmd+C su Mac) per copiare il link a Wowhead."
-- TRANSLATORS: in the quest list's place while the search box over it matches no quest
L["QUEST_LOG_SEARCH_NONE"] = "Nessuna missione corrisponde."
L["HIDE_MAP"] = "Nascondi mappa"
-- TRANSLATORS: a menu row on a quest giver on the quest log's map, and on a world map marker, with one quest to pick up; hides the quest from the maps and the route
L["HIDE_QUEST"] = "Nascondi missione"
-- TRANSLATORS: as HIDE_QUEST, a row for each quest when there are several to pick up; %s is a quest's name
L["HIDE_QUEST_NAMED"] = "Nascondi %s"
-- TRANSLATORS: a row in the quest log map's zone menu and the world map button's menu; brings back the zone's quests hidden with HIDE_QUEST
L["RESTORE_HIDDEN_QUESTS"] = "Ripristina missioni nascoste"
L["ZONE_INFO_QUESTS"] = "Missioni da prendere"
-- TRANSLATORS: Zone Info's Quests to Pick Up heading; %s is the zone the box shows, from the client
L["ZONE_INFO_QUESTS_OUTSIDE"] = "Missioni da prendere fuori da %s"
L["ZONE_INFO_ITEMS"] = "Cose da portare"
-- TRANSLATORS: Zone Info's Things to Bring heading; %s is the zone the box shows, from the client
L["ZONE_INFO_ITEMS_TO"] = "Cose da portare per %s"
L["ZONE_INFO_BACK"] = "Torna alla missione"
-- TRANSLATORS: the header of the menu that opens from the zone's name over the quest log's map
L["ZONE_INFO_MENU_TITLE"] = "Mappa"
L["ZONE_INFO_ASK"] = "Chiedi condivisioni"
L["ZONE_INFO_ASK_DESCRIPTION"] =
	"Scrive nella chat le missioni di qui che i giocatori possono condividere, nel canale 4 (Cerca gruppo) se ci sei. Non viene inviato nulla finché non premi Invio."
-- TRANSLATORS: %s is quest links, or names in brackets, joined by LIST_SEPARATOR; it's written into the chat box, never sent
L["ZONE_INFO_ASK_MESSAGE"] = "Qualcuno può condividere %s?"
-- TRANSLATORS: %s is a quest giver's name
L["ZONE_INFO_GIVER"] = "Assegnata da %s"
-- TRANSLATORS: where a quest giver stands: map coordinates ("55,52"), then the zone
L["ZONE_INFO_GIVER_PLACE"] = "%s (%s)"
L["ZONE_INFO_SHAREABLE"] = "Condivisibile"
L["ZONE_INFO_NOT_SHAREABLE"] = "Non condivisibile"
-- TRANSLATORS: a heading in an item's menu on Things to Bring; the quests that need the item are listed under it
L["ZONE_INFO_NEEDED_FOR"] = "Serve per"
L["ZONE_INFO_LINK_ITEM"] = "Collega in chat"
L["ZONE_INFO_IN_BAGS"] = "Nelle tue borse"
L["ZONE_INFO_IN_BANK"] = "Nella tua banca"
L["ZONE_INFO_MENU_QUEST"] = "Questa missione"
L["ZONE_INFO_MENU_HERE"] = "Dove sei"
L["ZONE_INFO_MENU_LOG"] = "Le tue missioni"
L["ZONE_INFO_MENU_AVAILABLE"] = "Più missioni per te"
L["ZONE_INFO_NO_QUESTS"] = "Nessuna missione da prendere in altre zone."
L["ZONE_INFO_NO_ITEMS"] = "Niente da comprare o portare."
L["ZONE_INFO_WORKING"] = "Lettura delle missioni..."
-- TRANSLATORS: %d is the item's ID, shown until the client has loaded the item's name
L["ZONE_INFO_ITEM_LOADING"] = "Caricamento ID oggetto: %d"
L["ZONE_INFO_NEEDS_QUESTIE"] = "Attiva Questie per vedere cosa c'è qui."
-- TRANSLATORS: %s is an amount of experience with its thousands separators, such as "12,345"
L["TURN_IN_XP"] = "%s PE"
-- TRANSLATORS: the Turn-In line's XP with its share of the player's current level; %s is the XP as in TURN_IN_XP, %d the whole percent, and %% a literal percent sign
L["TURN_IN_XP_LEVEL_SHARE"] = "%s PE (%d%% di un livello)"
L["TURN_IN_SEPARATOR"] = " / "
-- TRANSLATORS: %s is TURN_IN_XP and the money, joined by TURN_IN_SEPARATOR, such as "12,345 XP / 5g 12s"
L["TURN_IN_SUMMARY"] = "Consegna: %s"
L["TURN_IN_TOOLTIP"] = "Pronta da consegnare"
-- TRANSLATORS: a row in the menu that opens on hovering the quest log's resize grip, beside ROUTES_CLICK_DRAG
L["RESIZE_ACTION"] = "Ridimensiona registro missioni"
-- TRANSLATORS: on a zone name in the quest log; the first %d is how many of the zone's quests are ready to turn in, the second all its quests
L["ZONE_READY_COUNT"] = "%d / %d"

--------------------------------------------------------------------------------
-- Zone Sharing
--------------------------------------------------------------------------------

L["SHARE_QUESTS"] = "Condividi missioni"
L["SHARE_ZONE_QUESTS_TOOLTIP"] =
	"Offre al tuo gruppo le missioni di questa zona che il gioco ti permette di condividere e che a qualcuno ancora mancano, una ogni %d secondi."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_ONE"] = "Condivisione di 1 missione da %s."
-- TRANSLATORS: %d is how many quests, %s is the zone, and the last %d is the seconds between shares
L["CHAT_SHARING_ZONE"] = "Condivisione di %d missioni da %s, una ogni %d secondi."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_NONE"] = "Nessuna delle tue missioni di %s può essere condivisa."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_PARTY_HAS"] = "Il tuo gruppo ha già tutte le tue missioni della zona %s."
-- TRANSLATORS: %s is the zone; printed when new party members are missing 1 of your quests there
L["CHAT_ZONE_SHARE_NOTICE_ONE"] = "Hai 1 missione condivisibile nella zona %s che potrebbe servire al tuo gruppo."
-- TRANSLATORS: %d is how many quests, %s is the zone; printed when new party members are missing them
L["CHAT_ZONE_SHARE_NOTICE"] = "Hai %d missioni condivisibili nella zona %s che potrebbero servire al tuo gruppo."

--------------------------------------------------------------------------------
-- Waypoint Markers, Quest Route and the Quest Arrow
--------------------------------------------------------------------------------

L["ROUTES_ARRIVED"] = "Ci sei"
-- TRANSLATORS: where the Quest Arrow would be while its waypoint is on another continent
L["ROUTES_OTHER_MAP"] = "Punto di passaggio su un altro continente"
L["ROUTES_OBJECTIVE_AREA"] = "Area dell'obiettivo attuale"
L["ROUTES_DUNGEON_OBJECTIVES"] = "Obiettivi della spedizione"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when an objective there can be done nowhere else on the route
L["ROUTES_AREA_FINISH"] = "Completa qui prima di proseguire"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when the route passes more of these mobs or objects later
L["ROUTES_AREA_MORE"] = "Altri di questi lungo il percorso"
-- TRANSLATORS: heads the one line under the Quest Arrow's list naming where the route goes after this area
L["ROUTES_NEXT_OBJECTIVE"] = "Prossimo obiettivo"
-- TRANSLATORS: heads the dimmed objectives the player is passing through, planned for later on the route
L["ROUTES_WHILE_HERE"] = "Già che sei qui"
-- TRANSLATORS: heads the quests on a ticking clock under the Quest Arrow, a quest timer or an item that runs out
L["ROUTES_TIMED_QUESTS"] = "Missioni a tempo"
-- TRANSLATORS: printed to chat after "PWQL //" when a timed quest has 5 minutes left; %s is the quest's link
L["TIMER_WARNING_FIVE"] = "%s ha ancora 5 minuti."
-- TRANSLATORS: as TIMER_WARNING_FIVE, at 1 minute left
L["TIMER_WARNING_ONE"] = "%s ha ancora 1 minuto."
-- TRANSLATORS: %d is a distance in yards
L["ROUTES_YARDS"] = "%d metri"
-- TRANSLATORS: ROUTES_YARDS for a distance of exactly 1
L["ROUTES_YARD"] = "%d metro"
-- TRANSLATORS: %d is how many more quests the Quest Arrow has at this waypoint than it lists
L["ROUTES_MORE_TASKS"] = "+%d in più qui"
L["ROUTES_TURN_IN"] = "Consegna la missione"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_TURN_IN_QUEST"] = "Consegna %s"
-- TRANSLATORS: as ROUTES_TURN_IN_QUEST, for a turn-in planned ahead on the route, one that can't be handed in yet
L["ROUTES_FUTURE_TURN_IN_QUEST"] = "Consegna %s una volta completata"
L["ROUTES_PICK_UP"] = "Accetta la missione"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_PICK_UP_QUEST"] = "Accetta %s"
L["ROUTES_FLIGHT_PATH"] = "Ottieni il percorso di volo"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_FLIGHT_PATH_FROM"] = "Ottieni il percorso di volo da %s"
-- TRANSLATORS: first %s is the flight master's name, such as "Omusa Thunderhorn"; second is where the flight lands, as the flight map names it, such as "Camp Taurajo"
L["ROUTES_FLY_FROM"] = "Parla con %s per volare a %s"
-- TRANSLATORS: %s is where a city's gate leads, the zone around it, the city itself or a zone past it, such as "Durotar", "Orgrimmar" or "The Barrens"
L["ROUTES_EXIT_TO"] = "Vai verso %s"
-- TRANSLATORS: the waypoint at the way into a cave, mine, crypt or tunnel, and the one coming out of it again
L["ROUTES_CAVE_IN"] = "Vai all'ingresso della grotta"
L["ROUTES_CAVE_OUT"] = "Esci dalla grotta"
-- TRANSLATORS: either of those waypoints, named in a menu and in "Ignoring %s until you reset the zone."
L["ROUTES_MENU_CAVE"] = "Ingresso della grotta"
-- TRANSLATORS: under a quest to pick up on the world map, why the route doesn't go there
L["ROUTES_OFF_ROUTE_ELSEWHERE"] = "Porta in un'altra zona, fuori dal percorso"
L["ROUTES_OFF_ROUTE_LOG_FULL"] = "Registro missioni pieno, fuori dal percorso"
L["ROUTES_OFF_ROUTE_FAR"] = "Troppo lontana, fuori dal percorso"
-- TRANSLATORS: %d is the player level at which the quest goes on the route
L["ROUTES_OFF_ROUTE_LEVEL"] = "Nel percorso al livello %d"
L["ROUTES_OFF_ROUTE_XP"] = "Poca esperienza per la strada, fuori dal percorso"
-- TRANSLATORS: under a quest to pick up on the map of a zone you are not in; a right-click puts it on the route for when you get there
L["ROUTES_OFF_ROUTE_ZONE"] = "Altra zona, non ancora sul percorso"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"; over a quest's objectives planned before it's picked up
L["ROUTES_AFTER_PICK_UP"] = "Dopo aver accettato %s"
-- TRANSLATORS: %s is the quest's title with its level; under a quest to pick up once another is turned in
L["ROUTES_AFTER_TURN_IN"] = "Dopo aver consegnato %s"
-- TRANSLATORS: as ROUTES_AFTER_PICK_UP, for a party member's quest planned ahead, one you don't have
L["ROUTES_AFTER_PARTY_PICK_UP"] = "Dopo che il tuo gruppo ha accettato %s"
-- TRANSLATORS: as ROUTES_AFTER_TURN_IN, for a party member's quest
L["ROUTES_AFTER_PARTY_TURN_IN"] = "Dopo che il tuo gruppo ha consegnato %s"
L["ROUTES_CORPSE"] = "Torna di corsa al tuo cadavere"
-- TRANSLATORS: heads the list of NPCs, mobs and objects found at a route waypoint
L["ROUTES_LOOK_FOR"] = "Cerca"
-- TRANSLATORS: the title of a map marker's menu when every quest at the waypoint is a pick-up, or every one a turn-in; Future is one that can't be done yet
L["ROUTES_GROUP_PICK_UP"] = "Accetta missione"
L["ROUTES_GROUP_FUTURE_PICK_UP"] = "Accetta missione più avanti"
L["ROUTES_GROUP_TURN_IN"] = "Consegna missione"
L["ROUTES_GROUP_FUTURE_TURN_IN"] = "Consegna missione più avanti"
-- TRANSLATORS: %s is who to find at the waypoint, such as "Captain Grayson"
L["ROUTES_LOOK_FOR_NAMED"] = "Cerca %s"
-- TRANSLATORS: the title of the "…" marker's menu where the zone map stops drawing the route; in ROUTES_MORE_WAYPOINTS, %d is how many waypoints it hides
L["ROUTES_MORE_WAYPOINT"] = "1 punto di passaggio in più"
L["ROUTES_MORE_WAYPOINTS"] = "%d punti di passaggio in più"
-- TRANSLATORS: Show on Zone Map is WAYPOINTS_SHOWN, and Maps is the page named TAB_MAPS
L["ROUTES_MORE_WAYPOINTS_DESCRIPTION"] =
	"Il resto del percorso, mostrato finché ci passi sopra. L'opzione Mostra sulla mappa della zona, in Mappe nell'interfaccia delle opzioni, decide quanti ne disegna la mappa."
L["ROUTES_CLICK_DRAG"] = "Trascina"
L["ROUTES_CLICK_RIGHT"] = "Clic destro"
L["ROUTES_CLICK_LEFT"] = "Clic sinistro"
L["ROUTES_CLICK_MIDDLE"] = "Clic centrale"
-- TRANSLATORS: two ways to use a quest item: the first %s is ROUTES_CLICK_LEFT, the second the key the player bound, such as "F"
L["ROUTES_CLICK_OR_KEY"] = "%s o %s"
-- TRANSLATORS: beside ROUTES_CLICK_LEFT, or ROUTES_CLICK_OR_KEY with a key bound, on a Quest Arrow item button's tooltip
L["ROUTES_CLICK_USE_ITEM"] = "Usa l'oggetto"
-- TRANSLATORS: the key binding's name in the game's Key Bindings list, under the add-on's name
L["BINDING_USE_QUEST_ITEM"] = "Usa l'oggetto della missione"
L["ROUTES_DRAG_MOVE"] = "Sposta la Freccia delle missioni"
L["ROUTES_RIGHT_CLICK_IGNORE_WAYPOINT"] = "Ignora questo punto di passaggio"
-- TRANSLATORS: right-clicking a map marker for one objective, which leaves it off the route or puts it back
L["ROUTES_RIGHT_CLICK_IGNORE"] = "Ignora questo obiettivo"
L["ROUTES_RIGHT_CLICK_UNIGNORE"] = "Ripristina nel percorso"
-- TRANSLATORS: alone or beside ROUTES_CLICK_RIGHT, on Zone Info and on a map marker for a quest to pick up; puts the quest on the route
L["ROUTES_ADD_TO_ROUTE"] = "Aggiungi al percorso"
-- TRANSLATORS: as ROUTES_ADD_TO_ROUTE, for a quest to pick up already put on the route; takes it back off. Also on the quest list's right-click menu, for a quest on the route
L["ROUTES_TAKE_OFF_ROUTE"] = "Togli dal percorso"
-- TRANSLATORS: beside ROUTES_CLICK_MIDDLE, on a world map marker's menu and the Quest Arrow's
L["ROUTES_MIDDLE_CLICK_RESET_ZONE"] = "Reimposta questa zona"
-- TRANSLATORS: a row in the "…" marker's menu; the whole route shows until the map closes
L["ROUTES_CLICK_SHOW_ROUTE"] = "Mostra il percorso intero"
-- TRANSLATORS: the rows of a zone's list on the continent and world maps, each with how many quests to pick up there have that level color (as WoW colors quests by level) on the right
L["ROUTES_ZONE_AVAILABLE_RED"] = "Missioni rosse disponibili"
L["ROUTES_ZONE_AVAILABLE_ORANGE"] = "Missioni arancioni disponibili"
L["ROUTES_ZONE_AVAILABLE_YELLOW"] = "Missioni gialle disponibili"
L["ROUTES_ZONE_AVAILABLE_GREEN"] = "Missioni verdi disponibili"
L["ROUTES_ZONE_AVAILABLE_GRAY"] = "Missioni grigie disponibili"
-- TRANSLATORS: the zone menu's row counting the group, dungeon and raid quests to pick up, on the continent and world maps
L["ROUTES_ZONE_AVAILABLE_GROUP"] = "Missioni di gruppo, spedizione e incursione disponibili"
-- TRANSLATORS: the heading over the player's objectives in a zone, on the continent and world maps
L["ROUTES_ZONE_OBJECTIVES"] = "Obiettivi attuali"
-- TRANSLATORS: under a zone's objectives, past the first few; %d is how many more it holds
L["ROUTES_ZONE_MORE"] = "+%d in più"
-- TRANSLATORS: %s is one or more quest links or waypoint names, joined by LIST_SEPARATOR
L["ROUTES_SKIPPED"] = "Il percorso ignora %s finché non reimposti la zona."
-- TRANSLATORS: the heading line when several are ignored at once; each follows on its own line
L["ROUTES_SKIPPED_LIST"] = "Il percorso ignora quanto segue finché non reimposti la zona."
-- TRANSLATORS: on the world map while the route is planned again after clicks on its markers
L["ROUTES_REROUTING"] = "Ricalcolo del percorso..."
-- TRANSLATORS: the note under the switch in the menu of the world map's round button, which hides or shows the route and its objectives
L["ROUTES_MAP_TOGGLE_NOTE"] = "Quando sono nascosti, al loro posto compaiono le icone di Questie."
-- TRANSLATORS: a switch in the menu of the world map's route button, on a zone's map; ROUTES_MENU_ON or ROUTES_MENU_OFF beside it
L["ROUTES_MAP_ZONE_MAPS"] = "Mappe di zona"
-- TRANSLATORS: the same switch on a continent's or the world's map
L["ROUTES_MAP_WORLD_MAPS"] = "Mappe del continente e del mondo"
L["ROUTES_ZONE_RESET"] = "Zona reimpostata. Gli obiettivi ignorati qui sono di nuovo sul percorso."
L["ROUTES_GROUP_LEFT_CLEARED"] =
	"Hai lasciato il gruppo. Gli obiettivi di gruppo e i membri ignorati sono di nuovo sul percorso."
-- TRANSLATORS: %s is a party member's name, or a list of them
L["ROUTES_MEMBER_LEFT_CLEARED"] =
	"%s ha lasciato il gruppo. Gli obiettivi ignorati corrispondenti sono di nuovo sul percorso."
-- TRANSLATORS: rows on the Quest Arrow's menu that each open a sub-menu of its switches
L["ROUTES_MENU_SECTION_ROUTE"] = "Pianifica"
L["ROUTES_MENU_SECTION_SHOW"] = "Freccia"
-- TRANSLATORS: the label over the switches under the Plan Ahead choices, in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_SECTION_ALSO_ROUTE"] = "Includi anche"
-- TRANSLATORS: the Quest Arrow menu's row that opens its ignore list, with how many are ignored once any are
L["ROUTES_MENU_IGNORED"] = "Ignora"
-- TRANSLATORS: the label over the Plan Ahead choices in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_ROUTE_HEADER"] = "Percorso"
-- TRANSLATORS: a switch in the Quest Arrow menu's Arrow sub-menu: the dimmed Next Objective line under the arrow
L["ROUTES_MENU_SHOWN_NEXT"] = "Prossimi obiettivi"
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu (no markers on the zone map), and the gray row in the Ignore sub-menu while nothing is ignored
L["ROUTES_MENU_NONE"] = "Nessuno"
-- TRANSLATORS: the Quest Arrow menu's row naming what a right-click on the arrow does
L["ROUTES_MENU_IGNORE_CURRENT"] = "Ignora gli obiettivi attuali"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_TURN_IN"] = "Consegna di %s"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_PICK_UP"] = "Accettazione di %s"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_MENU_FLIGHT_PATH"] = "Percorso di volo di %s"
-- TRANSLATORS: %s is where the flight lands, such as "Camp Taurajo"
L["ROUTES_MENU_FLY"] = "Volo per %s"
-- TRANSLATORS: %s is where a city's gate leads, such as "Durotar"
L["ROUTES_MENU_EXIT"] = "Strada per %s"
L["ROUTES_MENU_ON"] = "Attivo"
L["ROUTES_MENU_OFF"] = "Disattivo"
-- TRANSLATORS: beside Arrow on the Quest Arrow's menu, how many of its switches are on; %d is the count
L["ROUTES_MENU_COUNT_ON"] = "%d attivi"
-- TRANSLATORS: the same, for the switches that are off
L["ROUTES_MENU_COUNT_OFF"] = "%d disattivi"
L["ROUTES_MENU_OUT_OF_ZONE"] = "Fuori zona"
L["ROUTES_MENU_NO_QUESTIE"] = "Senza Questie"
L["ROUTES_MENU_OFFLINE"] = "Non in linea"
L["ROUTES_MENU_SHOWN_DISTANCE"] = "Distanza dal prossimo obiettivo"
L["ROUTES_MENU_SHOWN_QUESTS"] = "Missioni e obiettivi"
L["ROUTES_MENU_SHOWN_ITEM_BUTTONS"] = "Pulsanti oggetti missione"
L["ROUTES_MENU_OPTIONS"] = "Mostra opzioni"
-- TRANSLATORS: printed after "PWQL //" when nothing is left on the route in a zone; %s is the zone
L["ROUTES_ZONE_DONE"] = "%s è completata. Prendi altre missioni per continuare il percorso."
-- TRANSLATORS: under the Quest Arrow when only turn-ins are left, all in the town the Hearthstone goes to; %s is that town
L["ROUTES_HEARTH_TO"] = "Pietra del ritorno a %s"
-- TRANSLATORS: %s is a party member's name; On or Off shows beside it
L["ROUTES_MENU_MEMBER_OBJECTIVES"] = "Obiettivi di %s"
-- TRANSLATORS: the first %s is an objective or ROUTES_MENU_TURN_IN, the second a quest link
L["ROUTES_IGNORED"] = "Il percorso ignora %s per %s finché non reimposti la zona."
-- TRANSLATORS: as ROUTES_IGNORED, for a party member's objective, a quest the player doesn't have
L["ROUTES_IGNORED_PARTY"] =
	"Il percorso ignora %s per %s finché i membri del gruppo che ce l'hanno non lasciano il gruppo."
-- TRANSLATORS: %s is an objective or ROUTES_MENU_TURN_IN
L["ROUTES_UNIGNORED"] = "%s è di nuovo sul percorso."
-- TRANSLATORS: %s is a quest link
L["ROUTES_ADDED"] = "%s è sul percorso finché non reimposti la zona."
-- TRANSLATORS: %s is a quest link
L["ROUTES_REMOVED"] = "%s non è più sul percorso."
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_IGNORED"] = "Gli obiettivi di %s restano fuori dal percorso."
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_INCLUDED"] = "Gli obiettivi di %s sono di nuovo sul percorso."
-- TRANSLATORS: on the Quest Arrow and the world map's marker, while it points to where to join up with your party
L["ROUTES_GROUP_UP"] = "Ricongiungiti al gruppo"
-- TRANSLATORS: under ROUTES_GROUP_UP in the menu of its marker on the world map
L["ROUTES_GROUP_UP_DESC"] =
	"Dove il gruppo si riunisce. La Freccia delle missioni ti guida qui finché non siete insieme."

--------------------------------------------------------------------------------
-- Messages to Other Players
--------------------------------------------------------------------------------

--[[
	TRANSLATORS: every line in this section is sent to other players in chat, 255 bytes at most, with no closing period;
	each %s is a quest link or a list of them,
	and each %d is how many quests
]]
L["WHISPER_SHARE_FAILED"] =
	"Ho provato a condividere %s con te, ma non è andata. Se ti interessa la missione, fammi un fischio quando puoi e te la ricondivido"
L["WHISPER_SHARE_FAILED_AGAIN"] = "Lo stesso vale per %s"
L["DUNGEON_QUESTS_ANNOUNCE"] = "Ho %d missioni da fare qui. %s"
L["DUNGEON_QUESTS_ANNOUNCE_ONE"] = "Ho 1 missione da fare qui. %s"
L["DUNGEON_QUESTS_ANNOUNCE_CONTINUED"] = "Ho altre missioni da fare qui. %s"

--------------------------------------------------------------------------------
-- Questie Tracking
--------------------------------------------------------------------------------

-- TRANSLATORS: %s is a quest link, or the quest's name or ID when there's no link
L["QUESTIE_CANNOT_SHOW"] =
	"Il tracker di Questie non può mostrare %s perché la missione manca dal database di Questie."
L["QUESTIE_CANNOT_TRACK"] = "Questie non può ancora seguire questa missione."
