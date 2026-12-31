local L = LibStub("AceLocale-3.0"):NewLocale("Pretty-Wide-Quest-Log", "esMX")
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
	"Versión %s. La configuración (incluida la opción para desactivar este mensaje) está en Opciones > Accesorios > Pretty Wide Quest Log. ¿Te gusta este accesorio? Cuéntale a un amigo, márcalo como favorito en CurseForge o dale Star en GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "Por seguridad, la interfaz de opciones no se puede abrir durante el combate."
L["CHAT_KEY_BINDINGS_IN_COMBAT"] =
	"Por seguridad, la Asignación de teclas del juego no se puede abrir durante el combate."
-- TRANSLATORS: the first %s is the game menu's Options label, the second its Key Bindings label, both from the client
L["KEY_BINDINGS_LOCATION"] = "Abre el menú del juego, ve a %s y luego a %s, y busca la sección Pretty Wide Quest Log."
L["CHAT_QUESTIE_MISSING_FEATURES"] =
	"Sin Questie no hay ruta de misiones ni Flecha de misiones, el mapa de misiones muestra menos, y las cadenas de misiones y el total de Entrega quedan ocultos. Activa Questie en la lista de accesorios para verlos."
L["CHAT_PREDECESSOR_LOADED"] =
	"Wide Quest Log Plus también está activado y los dos se pelearán por el registro de misiones. Desactiva Wide Quest Log Plus en la lista de accesorios y después recarga."

--------------------------------------------------------------------------------
-- Options: General Panel
--------------------------------------------------------------------------------

L["OPTIONS_RESET"] = "Restablecer"
L["OPTIONS_DESCRIPTION"] =
	"Registro de misiones ancho y asistente de misiones para subir de nivel: una ruta por las misiones que elijas, una flecha hacia cada punto de ruta, niveles de misión, etiquetas, recompensas, cadenas de misiones, un mapa de misiones y misiones compartidas con el grupo. Funciona con Questie, Spoken, VoiceOver y ElvUI."
L["ENABLE_WELCOME_MESSAGE"] = "Activar mensaje de bienvenida"
L["ENABLE_WELCOME_MESSAGE_DESCRIPTION"] =
	"Muestra el mensaje de bienvenida de Pretty Wide Quest Log al iniciar sesión."
L["OPTIONS_FEATURES_HEADER"] = "Funciones"
L["WIDE_QUEST_LOG"] = "Registro de misiones ancho"
L["FEATURE_WIDE_QUEST_LOG_DESCRIPTION"] =
	"Cambia el registro de misiones de Blizzard por el ancho, con el mapa al lado. Se aplica después de recargar."
L["SHOW_EXPAND_ALL"] = "Mostrar botón para expandir y contraer todo"
L["SHOW_EXPAND_ALL_DESCRIPTION"] =
	"Agrega junto al cuadro de búsqueda del registro de misiones un botón que abre o cierra todas las zonas a la vez."
-- TRANSLATORS: the button SHOW_EXPAND_ALL adds to the quest log; opens every zone in the quest list, or closes them all
L["QUEST_LOG_EXPAND_ALL"] = "Expandir todo"
L["QUEST_LOG_COLLAPSE_ALL"] = "Contraer todo"
-- TRANSLATORS: a switch on the main page
L["QUEST_ROUTE"] = "Ruta de misiones"
L["QUEST_ARROW"] = "Flecha de misiones"
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["AUTOMATION"] = "Automatización"
L["FEATURE_AUTOMATION_DESCRIPTION"] =
	"Acepta misiones, las entrega y elige recompensas por ti, según lo configurado en Automatización. Si está desactivado, cada clic lo haces tú."
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["GROUP_QUESTING"] = "Misiones en grupo"
L["FEATURE_GROUP_QUESTING_DESCRIPTION"] =
	"Compartir, anunciar y hacer misiones juntos, según lo configurado en Misiones en grupo."
-- TRANSLATORS: the page's name in the list of pages; TAB_QUESTS_TITLE is the title at its top
L["TAB_QUESTS"] = "Misiones"
L["TAB_QUESTS_TITLE"] = "Misiones por recoger"
L["QUEST_LEVELS_HEADER"] = "Niveles de misión"
-- TRANSLATORS: the first %d is your level, then the lowest and the highest quest level that show
L["QUEST_LEVELS_RANGE"] = "En nivel %d, son las misiones de nivel %d a %d."
L["YOUR_ROUTE_HEADER"] = "Tu ruta"
L["TAB_MAPS"] = "Mapas"
L["ZONE_MAP_HEADER"] = "Mapa de zona"
L["OTHER_MAPS_HEADER"] = "Otros mapas"
L["TAB_AUTOMATION_DESCRIPTION"] = "En qué hace clic el accesorio por ti."
L["ENABLE_AUTOMATION"] = "Activar Automatización"
L["ENABLE_AUTOMATION_DESCRIPTION"] =
	"Si está desactivado, cada clic lo haces tú. Lo que hayas elegido debajo se conserva."
L["AUTOMATION_HOLD_SHIFT"] = "Mantén presionado Mayús mientras hablas con un PNJ de misiones para hacerlo tú."
L["TAB_GROUP_QUESTING_DESCRIPTION"] = "Hacer misiones con amigos."
L["ENABLE_GROUP_QUESTING"] = "Activar Misiones en grupo"
L["ENABLE_GROUP_QUESTING_DESCRIPTION"] = "Activa o desactiva todo lo que hay en esta página."
L["QUEST_TOOLTIPS"] = "Descripciones de misiones"
L["FEATURE_QUEST_TOOLTIPS_DESCRIPTION"] =
	"Ordena las líneas de misión que Questie agrega a las descripciones de enemigos, objetos interactivos, objetos e íconos del mapa igual que la Flecha de misiones muestra un punto de ruta, con el progreso de tu grupo debajo de cada objetivo. Desactívalo para ver las líneas propias de Questie."
-- TRANSLATORS: Maps is the page named TAB_MAPS
L["FEATURE_QUEST_ROUTE_DESCRIPTION"] =
	"Un marcador por cada objetivo, unidos en una ruta en el orden en que hacerlos. Dónde se muestra se elige en Mapas."
L["FEATURE_QUEST_ARROW_DESCRIPTION"] =
	"Muestra en pantalla una flecha, la Flecha de misiones, que apunta al siguiente punto de ruta, con las misiones y objetivos que hacer ahí. De forma predeterminada se oculta en grupos de banda y en instancias. Mientras está activada, oculta el rastreador de misiones de Blizzard."
L["RELOAD_PROMPT"] = "Pretty Wide Quest Log cambia de registro de misiones después de recargar. ¿Recargar ahora?"
L["OPTIONS_KEY_BINDINGS_HEADER"] = "Asignación de teclas"
L["OPTIONS_KEY_SET"] = "Asignar tecla"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Abre la Asignación de teclas del juego, donde Pretty Wide Quest Log tiene su propia sección."

--------------------------------------------------------------------------------
-- Options: Automation Panel
--------------------------------------------------------------------------------

L["PICK_BEST_REWARD"] = "Elegir la mejor recompensa"
L["PICK_BEST_REWARD_DESCRIPTION"] =
	"Elige la mejora de Pawn si usas Pawn o, si no, la recompensa que se vende por más. Haz clic en otra para quedarte con ella."
L["AUTO_ACCEPT"] = "Aceptar misiones"
-- TRANSLATORS: Quests is the page named TAB_QUESTS
L["AUTO_ACCEPT_DESCRIPTION"] =
	"Acepta las misiones de los niveles y tipos que elegiste en Misiones. Las demás te esperan."
L["AUTO_TURN_IN"] = "Entregar misiones"
L["AUTO_TURN_IN_DESCRIPTION"] =
	"Entrega tus misiones completadas. Las que tienen varias recompensas a elegir, o las que cuestan oro o materiales de artesanía, te esperan."

--------------------------------------------------------------------------------
-- Options: Group Questing Panel
--------------------------------------------------------------------------------

L["SHARE_ON_PICK_UP"] = "Compartir las misiones que aceptes"
L["SHARE_ON_PICK_UP_DESCRIPTION"] = "En un grupo, comparte la misión que aceptes con los miembros que no la tienen."
-- TRANSLATORS: the first %s is the quest's name, the second the party members' names, joined by LIST_SEPARATOR
L["SHARE_ON_PICK_UP_PRINT"] = "%s compartida con %s."
L["ZONE_SHARE_OFFERS"] = "Decirme qué necesitan los nuevos miembros del grupo"
L["ZONE_SHARE_OFFERS_DESCRIPTION"] = "Cuando alguien se une, te dice cuántas de tus misiones de aquí le servirían."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Reproduce este sonido ahora, esté activado el sonido o no."
L["SAMPLE_EXAMPLE"] = "Ejemplo"
L["SAMPLE_QUEST_LOADING"] = "Cargando ID de misión: %d"
L["DUNGEON_ANNOUNCE"] = "Anunciar misiones de calabozo"
L["DUNGEON_ANNOUNCE_DESCRIPTION"] = "Al entrar a un calabozo, le dice a tu grupo qué misiones tienes ahí."
L["DUNGEON_SHARE"] = "Compartir misiones de calabozo"
L["DUNGEON_SHARE_DESCRIPTION"] = "Al entrar a un calabozo, comparte sus misiones con tu grupo."
-- TRANSLATORS: the heading line above the quest lines; %s is the dungeon
L["DUNGEON_MISSED_QUESTS"] = "Misiones perdidas de %s"
-- TRANSLATORS: one line per quest: the quest's link, who gives it, then the zone they stand in
L["DUNGEON_MISSED_QUEST"] = "%s disponible de %s, en %s."
-- TRANSLATORS: as DUNGEON_MISSED_QUEST, when the zone isn't known
L["DUNGEON_MISSED_QUEST_NO_ZONE"] = "%s disponible de %s."
-- TRANSLATORS: %s is the quest's line, DUNGEON_MISSED_QUEST or just the quest's link; used when the quest can be shared
L["DUNGEON_MISSED_SHARABLE"] = "%s (Compartible)"
-- TRANSLATORS: a switch on the Group Questing page, and in the Quest Arrow menu's Plan sub-menu
L["PARTY_QUESTS"] = "Misiones de los miembros del grupo"
L["PARTY_QUESTS_DESCRIPTION"] = "Pone en tu ruta las misiones que tiene tu grupo y tú no."
L["GROUP_UP"] = "Reunirse con el grupo"
L["GROUP_UP_DESCRIPTION"] =
	"Cuando alguien de tu zona está fuera de tu minimapa, la Flecha de misiones los guía al uno hacia el otro."

--------------------------------------------------------------------------------
-- Options: Maps Panel
--------------------------------------------------------------------------------

L["TAB_WAYPOINT_MARKERS_DESCRIPTION"] =
	"Un marcador en el mapa de zona por cada objetivo y entrega, en lugar de un montón de íconos de misión."
L["ROUTES_NEED_QUESTIE"] =
	"Questie está desactivado, así que no hay ruta que mostrar. Activa Questie en la lista de accesorios."
-- TRANSLATORS: %s is QUEST_ROUTE
L["MAPS_ROUTE_OFF"] =
	"%s está desactivada, así que esta configuración no se usa. Su interruptor está en la página Pretty Wide Quest Log."
L["SHOW_MINIMAP_MARKERS"] = "Mostrar marcadores de puntos de ruta en el minimapa"
L["SHOW_MINIMAP_MARKERS_DESCRIPTION"] =
	"Pone un marcador pequeño en el minimapa por cada punto de ruta, junto a los íconos de Questie. Pasa el mouse sobre uno para ver sus misiones."
L["FULL_SIZE_MAP"] = "Abrir el mapa de zona a tamaño completo"
L["FULL_SIZE_MAP_DESCRIPTION"] = "Abre el mapa de zona maximizado, para que la ruta tenga espacio."
L["HIDE_PLANNED_MARKERS"] = "Ocultar los puntos de ruta que aún no puedes hacer"
L["HIDE_PLANNED_MARKERS_DESCRIPTION"] =
	"Oculta los marcadores de las misiones que aún no puedes aceptar, y los de sus objetivos y entregas."
-- TRANSLATORS: a setting on the Maps page, and the Quest Arrow menu's row whose sub-menu picks the same thing
L["WAYPOINTS_SHOWN"] = "Mostrar en el mapa de zona"
L["WAYPOINTS_SHOWN_DESCRIPTION"] = "Cuánta ruta dibuja el mapa de zona."
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu; %d is how many waypoints, 5, 10 or 20
L["WAYPOINTS_SHOWN_NEXT"] = "Siguientes %d objetivos"
L["WAYPOINTS_SHOWN_ALL"] = "Ruta completa"
L["SHOW_WIDE_MAP_MARKERS"] = "Mostrar marcadores de puntos de ruta en los mapas de continente y del mundo"
L["SHOW_WIDE_MAP_MARKERS_DESCRIPTION"] =
	"Pone un marcador en los mapas de continente y del mundo por cada objetivo y entrega, en lugar de los íconos de Questie. Desactívalo para ver ahí los íconos de Questie."

--------------------------------------------------------------------------------
-- Options: Quests Panel
--------------------------------------------------------------------------------

-- TRANSLATORS: the %s are QUEST_ROUTE and QUEST_ARROW
L["QUESTS_ROUTE_OFF"] =
	"%s y %s están desactivadas, así que esta configuración no se usa. Sus interruptores están en la página Pretty Wide Quest Log."
-- TRANSLATORS: as QUESTS_ROUTE_OFF, while Accept Quests (AUTO_ACCEPT) is on
L["QUESTS_ROUTE_OFF_ACCEPT"] =
	"%s y %s están desactivadas, así que solo Aceptar misiones usa los niveles y tipos de aquí. Sus interruptores están en la página Pretty Wide Quest Log."
-- TRANSLATORS: a popup with an Okay button each time Plan Ahead (PLAN_AHEAD_ZONE) is chosen
L["PREDICTIVE_ROUTES_POPUP"] =
	"¡Aviso! Planificar con antelación organiza toda la zona por adelantado, así que tu mapa puede parecer un poco caótico. ¡Pero hay método en esta locura! Sigue la Flecha de misiones para pasar menos tiempo corriendo y más tiempo ganando experiencia. (="
-- TRANSLATORS: a switch on the Quests page, and in the Quest Arrow menu's Plan sub-menu
L["SHOW_FLIGHT_PATHS"] = "Rutas de vuelo sin descubrir"
L["SHOW_FLIGHT_PATHS_DESCRIPTION"] = "Agrega a la ruta los maestros de vuelo con los que aún no has hablado."
L["LOCAL_ESCORT_QUESTS"] = "Misiones de escolta"
L["LOCAL_ESCORT_QUESTS_DESCRIPTION"] =
	"Proteger a un PNJ en el camino, lo que toma tiempo y a menudo requiere un grupo."
L["LOCAL_OTHER_ZONE_QUESTS"] = "Objetivos en otra zona"
L["LOCAL_OTHER_ZONE_QUESTS_DESCRIPTION"] = "Misiones con un objetivo o una entrega fuera de la zona en la que estás."
L["LOCAL_QUEST_LEVEL"] = "Nivel mínimo de misión"
L["LOCAL_QUEST_LEVEL_DESCRIPTION"] =
	"Las misiones de más de estos niveles por debajo de ti se dejan fuera. Sin límite incluye también las grises, tantas como muestre Questie."
L["LOCAL_HIGHEST_QUEST_LEVEL"] = "Nivel máximo de misión"
L["LOCAL_HIGHEST_QUEST_LEVEL_DESCRIPTION"] =
	"Las misiones de más de estos niveles por encima de ti aparecen en gris en el mapa, con el nivel en que entran en la ruta, para que la ruta no te mande a una que aún es demasiado difícil."
-- TRANSLATORS: %d is a number of levels, 3, 6 or 9, above or below the player's own
L["LOCAL_LEVELS_ABOVE"] = "%d niveles por encima de ti"
-- TRANSLATORS: Highest Quest Level's choice that leaves off every quest above the player's own level
L["LOCAL_LEVELS_YOUR_LEVEL"] = "Tu nivel"
L["LOCAL_LEVELS_BELOW"] = "%d niveles por debajo de ti"
-- TRANSLATORS: Lowest Quest Level's choice that leaves no quest off for being too low, gray ones included
L["LOCAL_LEVELS_NO_LIMIT"] = "Sin límite"
L["WHAT_TO_ROUTE_DESCRIPTION"] =
	"Las misiones de tu registro siempre están en la ruta; estos ajustes eligen qué misiones te guía a aceptar."
L["PLAN_AHEAD_HEADER"] = "Planificar con antelación"
L["PLAN_AHEAD_DESCRIPTION"] = "Hasta dónde busca la ruta misiones para aceptar."
-- TRANSLATORS: Plan Ahead's three choices, also the choices under ROUTES_MENU_ROUTE_HEADER on the Quest Arrow's menu
L["PLAN_AHEAD_YOURS"] = "Solo mis misiones"
L["PLAN_AHEAD_NEARBY"] = "También las cercanas por tomar"
-- TRANSLATORS: the choice that plans the whole zone ahead
L["PLAN_AHEAD_ZONE"] = "Todas las misiones de la zona"
L["QUEST_TYPES_HEADER"] = "Tipos de misión"
-- TRANSLATORS: added to the end of each Quest Types switch's tooltip, but Objectives in Another Zone's
L["QUEST_TYPES_UNCHECKED"] = "Sin marcar, también desaparecen del mapa."
-- TRANSLATORS: added to the end of that one switch's tooltip
L["OTHER_ZONE_UNCHECKED"] = "Sin marcar, siguen apareciendo en el mapa en gris, con el motivo."
-- TRANSLATORS: Era and Forever call quests with tag 1 Elite; TBC and later call them Group (PICK_UP_GROUP)
L["PICK_UP_ELITE"] = "Misiones de élite"
-- TRANSLATORS: the tooltip of PICK_UP_ELITE and PICK_UP_GROUP; One is a quest
L["PICK_UP_ELITE_DESCRIPTION"] =
	"Una de tu nivel se puede hacer en solitario. Una 4 niveles más alta puede necesitar uno o dos amigos."
L["PICK_UP_GROUP"] = "Misiones de grupo"
L["PICK_UP_PVP"] = "Misiones JcJ"
L["PICK_UP_PVP_DESCRIPTION"] = "Luchar contra otros jugadores, o un campo de batalla."
L["PICK_UP_DUNGEON"] = "Misiones de calabozo"
-- TRANSLATORS: PICK_UP_DUNGEON on games with heroic dungeons (TBC and later)
L["PICK_UP_DUNGEON_HEROIC"] = "Misiones de calabozo y heroicas"
L["PICK_UP_RAID"] = "Misiones de banda"
L["PICK_UP_INSTANCE_DESCRIPTION"] = "Muestra dónde tomarlas. Los objetivos están adentro."

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Ayuda a Pretty Wide Quest Log a subir de nivel"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Este accesorio lo crearon jugadores que aman este juego y quieren que sea lo más divertido posible para todos. Nunca pediremos donaciones. La verdadera satisfacción es saber que nuestro trabajo hace el juego un poco mejor para ti. Si es así, ¡nos encantaría saberlo!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Estas son algunas formas en que puedes ayudarnos a llegar a más jugadores."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Comparte tus comentarios: ¿Encontraste un error o tienes una idea? Avísanos en Discord. Tus comentarios nos ayudan a mejorar el accesorio, y los pull requests siempre son bienvenidos."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Cuéntale a un amigo: ¿Conoces a alguien a quien le podría gustar este accesorio? Platícale de él. Las recomendaciones de boca en boca ayudan a más jugadores a descubrir buenos accesorios."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Márcalo como favorito en CurseForge: Abre el enlace de CurseForge de abajo, inicia sesión y haz clic en la estrella debajo del botón de descarga. Los favoritos ayudan a más jugadores a descubrir el accesorio."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Dale Star en GitHub: Abre el enlace de GitHub de abajo, inicia sesión y haz clic en Star, arriba a la derecha. Las estrellas ayudan al proyecto a calificar para más herramientas gratuitas para desarrolladores."
L["OPTIONS_LEVEL_UP_THANKS"] = "¡Gracias por elegir Pretty Wide Quest Log!"
L["OPTIONS_FEEDBACK"] = "Comentarios y soporte"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Enlaces de comentarios y soporte"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Para copiar un enlace, haz clic en su casilla y luego presiona Ctrl+A y Ctrl+C."
L["OPTIONS_VERSION"] = "Versión %s"

--------------------------------------------------------------------------------
-- Quest Log Window
--------------------------------------------------------------------------------

-- TRANSLATORS: each QUEST_SUFFIX_* is one letter shown after a quest's level, as in [40D]
L["QUEST_SUFFIX_DUNGEON"] = "C"
L["QUEST_SUFFIX_RAID"] = "B"
L["QUEST_SUFFIX_PVP"] = "J"
L["QUEST_SUFFIX_GROUP"] = "G"
L["QUEST_SUFFIX_ELITE"] = "E"
L["QUEST_ID"] = "ID de misión %d"
-- TRANSLATORS: a quest reward choice's tooltip line, under the item; it has the coin that marks the choice worth the most at a vendor
L["REWARD_SELLS_MOST"] = "Se vende por más que el resto de estas recompensas."
L["REWARD_HONOR"] = "Honor:"
-- TRANSLATORS: over the items a later quest in a chain may reward; it isn't known whether they're all given or one is chosen
L["REWARD_POSSIBLE"] = "Recompensas posibles:"
-- TRANSLATORS: the first %d is this quest's step in its chain and the second is how many steps the chain has
L["QUEST_CHAIN_PROGRESS"] = "Cadena de misiones (%d de %d)"
-- TRANSLATORS: a quest in the chain's dropdown: %s is its name, the first %d its step and the second how many steps the chain has
L["QUEST_CHAIN_PART"] = "%s (%d de %d)"
-- TRANSLATORS: in the menu of a quest in the chain: a quest already handed in
L["QUEST_CHAIN_TURNED_IN"] = "Entregada"
-- TRANSLATORS: %s is the time left as the game writes it, such as "3 Hr 12 Min"
L["DAILY_RESET"] = "Las misiones diarias se reinician en %s."
-- TRANSLATORS: a row in the menu that opens on hovering a Quest ID; shows the quest's Wowhead address to copy
L["WOWHEAD_LINK_ACTION"] = "Obtener enlace de Wowhead"
L["WOWHEAD_LINK_COPY"] = "Presiona Ctrl+C (Cmd+C en una Mac) para copiar el enlace de Wowhead."
-- TRANSLATORS: in the quest list's place while the search box over it matches no quest
L["QUEST_LOG_SEARCH_NONE"] = "Ninguna misión coincide."
L["HIDE_MAP"] = "Ocultar mapa"
-- TRANSLATORS: a menu row on a quest giver on the quest log's map, and on a world map marker, with one quest to pick up; hides the quest from the maps and the route
L["HIDE_QUEST"] = "Ocultar misión"
-- TRANSLATORS: as HIDE_QUEST, a row for each quest when there are several to pick up; %s is a quest's name
L["HIDE_QUEST_NAMED"] = "Ocultar %s"
-- TRANSLATORS: a row in the quest log map's zone menu and the world map button's menu; brings back the zone's quests hidden with HIDE_QUEST
L["RESTORE_HIDDEN_QUESTS"] = "Restaurar misiones ocultas"
L["ZONE_INFO_QUESTS"] = "Misiones por recoger"
-- TRANSLATORS: Zone Info's Quests to Pick Up heading; %s is the zone the box shows, from the client
L["ZONE_INFO_QUESTS_OUTSIDE"] = "Misiones por recoger fuera de %s"
L["ZONE_INFO_ITEMS"] = "Cosas que llevar"
-- TRANSLATORS: Zone Info's Things to Bring heading; %s is the zone the box shows, from the client
L["ZONE_INFO_ITEMS_TO"] = "Cosas que llevar a %s"
L["ZONE_INFO_BACK"] = "Volver a la misión"
-- TRANSLATORS: the header of the menu that opens from the zone's name over the quest log's map
L["ZONE_INFO_MENU_TITLE"] = "Mapa"
L["ZONE_INFO_ASK"] = "Pedir que compartan"
L["ZONE_INFO_ASK_DESCRIPTION"] =
	"Escribe en tu chat las misiones de aquí que se pueden compartir, en el canal 4 (Buscar grupo) si estás en él. No se envía nada hasta que presiones Enter."
-- TRANSLATORS: %s is quest links, or names in brackets, joined by LIST_SEPARATOR; it's written into the chat box, never sent
L["ZONE_INFO_ASK_MESSAGE"] = "¿Alguien puede compartir %s?"
-- TRANSLATORS: %s is a quest giver's name
L["ZONE_INFO_GIVER"] = "La ofrece %s"
-- TRANSLATORS: where a quest giver stands: map coordinates ("55,52"), then the zone
L["ZONE_INFO_GIVER_PLACE"] = "%s en %s"
L["ZONE_INFO_SHAREABLE"] = "Compartible"
L["ZONE_INFO_NOT_SHAREABLE"] = "No compartible"
-- TRANSLATORS: a heading in an item's menu on Things to Bring; the quests that need the item are listed under it
L["ZONE_INFO_NEEDED_FOR"] = "Necesario para"
L["ZONE_INFO_LINK_ITEM"] = "Enlazar en el chat"
L["ZONE_INFO_IN_BAGS"] = "En tus bolsas"
L["ZONE_INFO_IN_BANK"] = "En tu banco"
L["ZONE_INFO_MENU_QUEST"] = "Esta misión"
L["ZONE_INFO_MENU_HERE"] = "Donde estás"
L["ZONE_INFO_MENU_LOG"] = "Tus misiones"
L["ZONE_INFO_MENU_AVAILABLE"] = "Más misiones para ti"
L["ZONE_INFO_NO_QUESTS"] = "No hay misiones que recoger en otras zonas."
L["ZONE_INFO_NO_ITEMS"] = "Nada que comprar ni llevar."
L["ZONE_INFO_WORKING"] = "Leyendo misiones..."
-- TRANSLATORS: %d is the item's ID, shown until the client has loaded the item's name
L["ZONE_INFO_ITEM_LOADING"] = "Cargando ID de objeto: %d"
L["ZONE_INFO_NEEDS_QUESTIE"] = "Activa Questie para ver qué hay aquí."
-- TRANSLATORS: %s is an amount of experience with its thousands separators, such as "12,345"
L["TURN_IN_XP"] = "%s EXP"
-- TRANSLATORS: the Turn-In line's XP with its share of the player's current level; %s is the XP as in TURN_IN_XP, %d the whole percent, and %% a literal percent sign
L["TURN_IN_XP_LEVEL_SHARE"] = "%s EXP (%d%% de un nivel)"
L["TURN_IN_SEPARATOR"] = " / "
-- TRANSLATORS: %s is TURN_IN_XP and the money, joined by TURN_IN_SEPARATOR, such as "12,345 XP / 5g 12s"
L["TURN_IN_SUMMARY"] = "Entrega: %s"
L["TURN_IN_TOOLTIP"] = "Lista para entregar"
-- TRANSLATORS: a row in the menu that opens on hovering the quest log's resize grip, beside ROUTES_CLICK_DRAG
L["RESIZE_ACTION"] = "Cambiar tamaño del registro de misiones"
-- TRANSLATORS: on a zone name in the quest log; the first %d is how many of the zone's quests are ready to turn in, the second all its quests
L["ZONE_READY_COUNT"] = "%d / %d"

--------------------------------------------------------------------------------
-- Zone Sharing
--------------------------------------------------------------------------------

L["SHARE_QUESTS"] = "Compartir misiones"
L["SHARE_ZONE_QUESTS_TOOLTIP"] =
	"Le ofrece a tu grupo las misiones de esta zona que el juego te deja compartir y que a alguien todavía le faltan, una cada %d segundos."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_ONE"] = "Compartiendo 1 misión de %s."
-- TRANSLATORS: %d is how many quests, %s is the zone, and the last %d is the seconds between shares
L["CHAT_SHARING_ZONE"] = "Compartiendo %d misiones de %s, una cada %d segundos."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_NONE"] = "No puedes compartir ninguna de tus misiones de %s."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_PARTY_HAS"] = "Tu grupo ya tiene todas tus misiones de %s."
-- TRANSLATORS: %s is the zone; printed when new party members are missing 1 of your quests there
L["CHAT_ZONE_SHARE_NOTICE_ONE"] = "Tienes 1 misión compartible en %s que tu grupo podría necesitar."
-- TRANSLATORS: %d is how many quests, %s is the zone; printed when new party members are missing them
L["CHAT_ZONE_SHARE_NOTICE"] = "Tienes %d misiones compartibles en %s que tu grupo podría necesitar."

--------------------------------------------------------------------------------
-- Waypoint Markers, Quest Route and the Quest Arrow
--------------------------------------------------------------------------------

L["ROUTES_ARRIVED"] = "Llegaste"
-- TRANSLATORS: where the Quest Arrow would be while its waypoint is on another continent
L["ROUTES_OTHER_MAP"] = "Punto de ruta en otro continente"
L["ROUTES_OBJECTIVE_AREA"] = "Área de objetivo actual"
L["ROUTES_DUNGEON_OBJECTIVES"] = "Objetivos del calabozo"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when an objective there can be done nowhere else on the route
L["ROUTES_AREA_FINISH"] = "Termina aquí antes de seguir"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when the route passes more of these mobs or objects later
L["ROUTES_AREA_MORE"] = "Más de estos a lo largo de la ruta"
-- TRANSLATORS: heads the one line under the Quest Arrow's list naming where the route goes after this area
L["ROUTES_NEXT_OBJECTIVE"] = "Siguiente objetivo"
-- TRANSLATORS: heads the dimmed objectives the player is passing through, planned for later on the route
L["ROUTES_WHILE_HERE"] = "Ya que estás aquí"
-- TRANSLATORS: heads the quests on a ticking clock under the Quest Arrow, a quest timer or an item that runs out
L["ROUTES_TIMED_QUESTS"] = "Misiones con tiempo"
-- TRANSLATORS: printed to chat after "PWQL //" when a timed quest has 5 minutes left; %s is the quest's link
L["TIMER_WARNING_FIVE"] = "A %s le quedan 5 minutos."
-- TRANSLATORS: as TIMER_WARNING_FIVE, at 1 minute left
L["TIMER_WARNING_ONE"] = "A %s le queda 1 minuto."
-- TRANSLATORS: %d is a distance in yards
L["ROUTES_YARDS"] = "%d metros"
-- TRANSLATORS: ROUTES_YARDS for a distance of exactly 1
L["ROUTES_YARD"] = "%d metro"
-- TRANSLATORS: %d is how many more quests the Quest Arrow has at this waypoint than it lists
L["ROUTES_MORE_TASKS"] = "+%d más aquí"
L["ROUTES_TURN_IN"] = "Entregar misión"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_TURN_IN_QUEST"] = "Entregar %s"
-- TRANSLATORS: as ROUTES_TURN_IN_QUEST, for a turn-in planned ahead on the route, one that can't be handed in yet
L["ROUTES_FUTURE_TURN_IN_QUEST"] = "Entregar %s cuando esté completa"
L["ROUTES_PICK_UP"] = "Aceptar misión"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_PICK_UP_QUEST"] = "Aceptar %s"
L["ROUTES_FLIGHT_PATH"] = "Conseguir ruta de vuelo"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_FLIGHT_PATH_FROM"] = "Conseguir la ruta de vuelo de %s"
-- TRANSLATORS: first %s is the flight master's name, such as "Omusa Thunderhorn"; second is where the flight lands, as the flight map names it, such as "Camp Taurajo"
L["ROUTES_FLY_FROM"] = "Habla con %s para volar a %s"
-- TRANSLATORS: %s is where a city's gate leads, the zone around it, the city itself or a zone past it, such as "Durotar", "Orgrimmar" or "The Barrens"
L["ROUTES_EXIT_TO"] = "Dirígete a %s"
-- TRANSLATORS: the waypoint at the way into a cave, mine, crypt or tunnel, and the one coming out of it again
L["ROUTES_CAVE_IN"] = "Dirígete a la entrada de la cueva"
L["ROUTES_CAVE_OUT"] = "Sal de la cueva"
-- TRANSLATORS: either of those waypoints, named in a menu and in "Ignoring %s until you reset the zone."
L["ROUTES_MENU_CAVE"] = "Entrada de la cueva"
-- TRANSLATORS: under a quest to pick up on the world map, why the route doesn't go there
L["ROUTES_OFF_ROUTE_ELSEWHERE"] = "Lleva a otra zona, fuera de la ruta"
L["ROUTES_OFF_ROUTE_LOG_FULL"] = "Registro de misiones lleno, fuera de la ruta"
L["ROUTES_OFF_ROUTE_FAR"] = "Demasiado lejos, fuera de la ruta"
-- TRANSLATORS: %d is the player level at which the quest goes on the route
L["ROUTES_OFF_ROUTE_LEVEL"] = "En la ruta a nivel %d"
L["ROUTES_OFF_ROUTE_XP"] = "Poca experiencia para el camino, fuera de la ruta"
-- TRANSLATORS: under a quest to pick up on the map of a zone you are not in; a right-click puts it on the route for when you get there
L["ROUTES_OFF_ROUTE_ZONE"] = "Otra zona, aún fuera de la ruta"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"; over a quest's objectives planned before it's picked up
L["ROUTES_AFTER_PICK_UP"] = "Después de aceptar %s"
-- TRANSLATORS: %s is the quest's title with its level; under a quest to pick up once another is turned in
L["ROUTES_AFTER_TURN_IN"] = "Después de entregar %s"
-- TRANSLATORS: as ROUTES_AFTER_PICK_UP, for a party member's quest planned ahead, one you don't have
L["ROUTES_AFTER_PARTY_PICK_UP"] = "Después de que tu grupo acepte %s"
-- TRANSLATORS: as ROUTES_AFTER_TURN_IN, for a party member's quest
L["ROUTES_AFTER_PARTY_TURN_IN"] = "Después de que tu grupo entregue %s"
L["ROUTES_CORPSE"] = "Regresa corriendo a tu cadáver"
-- TRANSLATORS: heads the list of NPCs, mobs and objects found at a route waypoint
L["ROUTES_LOOK_FOR"] = "Busca"
-- TRANSLATORS: the title of a map marker's menu when every quest at the waypoint is a pick-up, or every one a turn-in; Future is one that can't be done yet
L["ROUTES_GROUP_PICK_UP"] = "Aceptar misión"
L["ROUTES_GROUP_FUTURE_PICK_UP"] = "Aceptar misión más adelante"
L["ROUTES_GROUP_TURN_IN"] = "Entregar misión"
L["ROUTES_GROUP_FUTURE_TURN_IN"] = "Entregar misión más adelante"
-- TRANSLATORS: %s is who to find at the waypoint, such as "Captain Grayson"
L["ROUTES_LOOK_FOR_NAMED"] = "Busca a %s"
-- TRANSLATORS: the title of the "…" marker's menu where the zone map stops drawing the route; in ROUTES_MORE_WAYPOINTS, %d is how many waypoints it hides
L["ROUTES_MORE_WAYPOINT"] = "1 punto de ruta más"
L["ROUTES_MORE_WAYPOINTS"] = "%d puntos de ruta más"
-- TRANSLATORS: Show on Zone Map is WAYPOINTS_SHOWN, and Maps is the page named TAB_MAPS
L["ROUTES_MORE_WAYPOINTS_DESCRIPTION"] =
	"El resto de la ruta, visible mientras pasas el ratón. La opción Mostrar en el mapa de zona, en Mapas de la interfaz de opciones, fija cuántos dibuja el mapa."
L["ROUTES_CLICK_DRAG"] = "Arrastrar"
L["ROUTES_CLICK_RIGHT"] = "Clic derecho"
L["ROUTES_CLICK_LEFT"] = "Clic izquierdo"
L["ROUTES_CLICK_MIDDLE"] = "Clic central"
-- TRANSLATORS: two ways to use a quest item: the first %s is ROUTES_CLICK_LEFT, the second the key the player bound, such as "F"
L["ROUTES_CLICK_OR_KEY"] = "%s o %s"
-- TRANSLATORS: beside ROUTES_CLICK_LEFT, or ROUTES_CLICK_OR_KEY with a key bound, on a Quest Arrow item button's tooltip
L["ROUTES_CLICK_USE_ITEM"] = "Usar objeto"
-- TRANSLATORS: the key binding's name in the game's Key Bindings list, under the add-on's name
L["BINDING_USE_QUEST_ITEM"] = "Usar objeto de misión"
L["ROUTES_DRAG_MOVE"] = "Mover la Flecha de misiones"
L["ROUTES_RIGHT_CLICK_IGNORE_WAYPOINT"] = "Ignorar este punto de ruta"
-- TRANSLATORS: right-clicking a map marker for one objective, which leaves it off the route or puts it back
L["ROUTES_RIGHT_CLICK_IGNORE"] = "Ignorar este objetivo"
L["ROUTES_RIGHT_CLICK_UNIGNORE"] = "Restaurar en la ruta"
-- TRANSLATORS: alone or beside ROUTES_CLICK_RIGHT, on Zone Info and on a map marker for a quest to pick up; puts the quest on the route
L["ROUTES_ADD_TO_ROUTE"] = "Agregar a la ruta"
-- TRANSLATORS: as ROUTES_ADD_TO_ROUTE, for a quest to pick up already put on the route; takes it back off. Also on the quest list's right-click menu, for a quest on the route
L["ROUTES_TAKE_OFF_ROUTE"] = "Quitar de la ruta"
-- TRANSLATORS: beside ROUTES_CLICK_MIDDLE, on a world map marker's menu and the Quest Arrow's
L["ROUTES_MIDDLE_CLICK_RESET_ZONE"] = "Restablecer esta zona"
-- TRANSLATORS: a row in the "…" marker's menu; the whole route shows until the map closes
L["ROUTES_CLICK_SHOW_ROUTE"] = "Mostrar la ruta completa"
-- TRANSLATORS: the rows of a zone's list on the continent and world maps, each with how many quests to pick up there have that level color (as WoW colors quests by level) on the right
L["ROUTES_ZONE_AVAILABLE_RED"] = "Misiones rojas disponibles"
L["ROUTES_ZONE_AVAILABLE_ORANGE"] = "Misiones naranjas disponibles"
L["ROUTES_ZONE_AVAILABLE_YELLOW"] = "Misiones amarillas disponibles"
L["ROUTES_ZONE_AVAILABLE_GREEN"] = "Misiones verdes disponibles"
L["ROUTES_ZONE_AVAILABLE_GRAY"] = "Misiones grises disponibles"
-- TRANSLATORS: the zone menu's row counting the group, dungeon and raid quests to pick up, on the continent and world maps
L["ROUTES_ZONE_AVAILABLE_GROUP"] = "Misiones de grupo, calabozo y banda disponibles"
-- TRANSLATORS: the heading over the player's objectives in a zone, on the continent and world maps
L["ROUTES_ZONE_OBJECTIVES"] = "Objetivos actuales"
-- TRANSLATORS: under a zone's objectives, past the first few; %d is how many more it holds
L["ROUTES_ZONE_MORE"] = "+%d más"
-- TRANSLATORS: %s is one or more quest links or waypoint names, joined by LIST_SEPARATOR
L["ROUTES_SKIPPED"] = "Ignorando %s hasta que restablezcas la zona."
-- TRANSLATORS: the heading line when several are ignored at once; each follows on its own line
L["ROUTES_SKIPPED_LIST"] = "Ignorando lo siguiente hasta que restablezcas la zona."
-- TRANSLATORS: on the world map while the route is planned again after clicks on its markers
L["ROUTES_REROUTING"] = "Recalculando la ruta..."
-- TRANSLATORS: the note under the switch in the menu of the world map's round button, which hides or shows the route and its objectives
L["ROUTES_MAP_TOGGLE_NOTE"] = "Si se ocultan, se muestran en su lugar los íconos propios de Questie."
-- TRANSLATORS: a switch in the menu of the world map's route button, on a zone's map; ROUTES_MENU_ON or ROUTES_MENU_OFF beside it
L["ROUTES_MAP_ZONE_MAPS"] = "Mapas de zona"
-- TRANSLATORS: the same switch on a continent's or the world's map
L["ROUTES_MAP_WORLD_MAPS"] = "Mapas de continente y del mundo"
L["ROUTES_ZONE_RESET"] = "Zona restablecida. Los objetivos ignorados aquí vuelven a estar en la ruta."
L["ROUTES_GROUP_LEFT_CLEARED"] =
	"Dejaste el grupo. Los objetivos de grupo y los miembros ignorados vuelven a estar en la ruta."
-- TRANSLATORS: %s is a party member's name, or a list of them
L["ROUTES_MEMBER_LEFT_CLEARED"] = "%s dejó el grupo. Sus objetivos ignorados vuelven a estar en la ruta."
-- TRANSLATORS: rows on the Quest Arrow's menu that each open a sub-menu of its switches
L["ROUTES_MENU_SECTION_ROUTE"] = "Planificar"
L["ROUTES_MENU_SECTION_SHOW"] = "Flecha"
-- TRANSLATORS: the label over the switches under the Plan Ahead choices, in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_SECTION_ALSO_ROUTE"] = "Incluir también"
-- TRANSLATORS: the Quest Arrow menu's row that opens its ignore list, with how many are ignored once any are
L["ROUTES_MENU_IGNORED"] = "Ignorar"
-- TRANSLATORS: the label over the Plan Ahead choices in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_ROUTE_HEADER"] = "Ruta"
-- TRANSLATORS: a switch in the Quest Arrow menu's Arrow sub-menu: the dimmed Next Objective line under the arrow
L["ROUTES_MENU_SHOWN_NEXT"] = "Siguientes objetivos"
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu (no markers on the zone map), and the gray row in the Ignore sub-menu while nothing is ignored
L["ROUTES_MENU_NONE"] = "Ninguno"
-- TRANSLATORS: the Quest Arrow menu's row naming what a right-click on the arrow does
L["ROUTES_MENU_IGNORE_CURRENT"] = "Ignorar objetivos actuales"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_TURN_IN"] = "Entrega de %s"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_PICK_UP"] = "Aceptación de %s"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_MENU_FLIGHT_PATH"] = "Ruta de vuelo de %s"
-- TRANSLATORS: %s is where the flight lands, such as "Camp Taurajo"
L["ROUTES_MENU_FLY"] = "Vuelo a %s"
-- TRANSLATORS: %s is where a city's gate leads, such as "Durotar"
L["ROUTES_MENU_EXIT"] = "Camino a %s"
L["ROUTES_MENU_ON"] = "Activado"
L["ROUTES_MENU_OFF"] = "Desactivado"
-- TRANSLATORS: beside Arrow on the Quest Arrow's menu, how many of its switches are on; %d is the count
L["ROUTES_MENU_COUNT_ON"] = "%d activados"
-- TRANSLATORS: the same, for the switches that are off
L["ROUTES_MENU_COUNT_OFF"] = "%d desactivados"
L["ROUTES_MENU_OUT_OF_ZONE"] = "Fuera de la zona"
L["ROUTES_MENU_NO_QUESTIE"] = "Sin Questie"
L["ROUTES_MENU_OFFLINE"] = "Desconectado"
L["ROUTES_MENU_SHOWN_DISTANCE"] = "Distancia al siguiente objetivo"
L["ROUTES_MENU_SHOWN_QUESTS"] = "Misiones y objetivos"
L["ROUTES_MENU_SHOWN_ITEM_BUTTONS"] = "Botones de objetos de misión"
L["ROUTES_MENU_OPTIONS"] = "Mostrar opciones"
-- TRANSLATORS: printed after "PWQL //" when nothing is left on the route in a zone; %s is the zone
L["ROUTES_ZONE_DONE"] = "%s está terminada. Toma más misiones para que la ruta continúe."
-- TRANSLATORS: under the Quest Arrow when only turn-ins are left, all in the town the Hearthstone goes to; %s is that town
L["ROUTES_HEARTH_TO"] = "Piedra de hogar a %s"
-- TRANSLATORS: %s is a party member's name; On or Off shows beside it
L["ROUTES_MENU_MEMBER_OBJECTIVES"] = "Objetivos de %s"
-- TRANSLATORS: the first %s is an objective or ROUTES_MENU_TURN_IN, the second a quest link
L["ROUTES_IGNORED"] = "Ignorando %s de %s hasta que restablezcas la zona."
-- TRANSLATORS: as ROUTES_IGNORED, for a party member's objective, a quest the player doesn't have
L["ROUTES_IGNORED_PARTY"] = "Ignorando %s de %s hasta que los miembros del grupo que la tienen dejen el grupo."
-- TRANSLATORS: %s is an objective or ROUTES_MENU_TURN_IN
L["ROUTES_UNIGNORED"] = "%s vuelve a estar en la ruta."
-- TRANSLATORS: %s is a quest link
L["ROUTES_ADDED"] = "%s está en la ruta hasta que restablezcas la zona."
-- TRANSLATORS: %s is a quest link
L["ROUTES_REMOVED"] = "%s ya no está en la ruta."
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_IGNORED"] = "Los objetivos de %s quedan fuera de la ruta."
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_INCLUDED"] = "Los objetivos de %s vuelven a estar en la ruta."
-- TRANSLATORS: on the Quest Arrow and the world map's marker, while it points to where to join up with your party
L["ROUTES_GROUP_UP"] = "Reunirse con el grupo"
-- TRANSLATORS: under ROUTES_GROUP_UP in the menu of its marker on the world map
L["ROUTES_GROUP_UP_DESC"] = "Donde se reúne tu grupo. La Flecha de misiones te trae aquí hasta que estén juntos."

--------------------------------------------------------------------------------
-- Messages to Other Players
--------------------------------------------------------------------------------

--[[
	TRANSLATORS: every line in this section is sent to other players in chat, 255 bytes at most, with no closing period;
	each %s is a quest link or a list of them,
	and each %d is how many quests
]]
L["WHISPER_SHARE_FAILED"] =
	"Intenté compartir %s contigo, pero no funcionó. Si quieres la misión, avísame cuando puedas y te la vuelvo a compartir"
L["WHISPER_SHARE_FAILED_AGAIN"] = "Lo mismo con %s"
L["DUNGEON_QUESTS_ANNOUNCE"] = "Tengo %d misiones por hacer aquí. %s"
L["DUNGEON_QUESTS_ANNOUNCE_ONE"] = "Tengo 1 misión por hacer aquí. %s"
L["DUNGEON_QUESTS_ANNOUNCE_CONTINUED"] = "Tengo más misiones por hacer aquí. %s"

--------------------------------------------------------------------------------
-- Questie Tracking
--------------------------------------------------------------------------------

-- TRANSLATORS: %s is a quest link, or the quest's name or ID when there's no link
L["QUESTIE_CANNOT_SHOW"] =
	"El seguimiento de Questie no puede mostrar %s porque la misión no está en la base de datos de Questie."
L["QUESTIE_CANNOT_TRACK"] = "Questie todavía no puede seguir esta misión."
