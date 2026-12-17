local L = LibStub("AceLocale-3.0"):NewLocale("Pretty-Wide-Quest-Log", "esMX")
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
L["ENABLE_WIDE_QUEST_LOG"] = "Activar registro de misiones ancho"
L["FEATURE_QUEST_LOG_DESCRIPTION"] =
	"Cambia el registro de misiones de Blizzard por el ancho, con el mapa al lado. Se aplica después de recargar."
L["ENABLE_QUALITY_OF_LIFE"] = "Activar compartir misiones en grupo"
L["FEATURE_QUALITY_OF_LIFE_SUMMARY"] =
	"Ayuda a tu grupo a obtener tus misiones. Comparte lo que aceptas, susurra cuando un envío no le llega a alguien, te dice qué necesitan los nuevos miembros del grupo, y anuncia y comparte las misiones de calabozo. El botón Compartir misiones de una zona en el registro de misiones también funciona con esto desactivado."
L["QUEST_TOOLTIPS"] = "Descripciones de misiones"
L["ENABLE_QUEST_TOOLTIPS"] = "Activar Descripciones de misiones"
L["FEATURE_QUEST_TOOLTIPS_DESCRIPTION"] =
	"Ordena las líneas de misión que Questie agrega a las descripciones de enemigos, objetos interactivos, objetos e íconos del mapa igual que la Flecha de misiones muestra un punto de ruta, con el progreso de tu grupo debajo de cada objetivo. Desactívalo para ver las líneas propias de Questie."
L["ENABLE_WAYPOINT_MARKERS"] = "Activar Mapas y objetivos"
L["FEATURE_WAYPOINT_MARKERS_DESCRIPTION"] =
	"Reúne los íconos de misión de cada objetivo en el mapa de zona en un solo marcador, un punto de ruta, donde están la mayoría de sus enemigos u objetos, y uno más por cada entrega. Pasa el mouse sobre un marcador para ver los íconos a los que sustituye."
L["ENABLE_QUEST_ROUTE"] = "Activar Ruta de misiones"
L["FEATURE_QUEST_ROUTE_DESCRIPTION"] =
	"Dibuja en el mapa de zona una ruta por tus marcadores de puntos de ruta, en el orden en que conviene hacerlos, con puntos en marcha desde ti hasta cada marcador, uno tras otro. Necesita Mapas y objetivos."
L["ENABLE_QUEST_ARROW"] = "Activar Flecha de misiones"
L["FEATURE_QUEST_ARROW_DESCRIPTION"] =
	"Muestra en pantalla una flecha, la Flecha de misiones, que apunta al siguiente punto de ruta, con las misiones y objetivos que hacer ahí. De forma predeterminada se oculta en grupos de banda y en instancias."
L["FEATURE_QUEST_LOG_RELOAD_PENDING"] =
	"Activar registro de misiones ancho se aplica después de recargar, algo que se te ofrecerá al cerrar la interfaz de opciones."
L["RELOAD_PROMPT"] = "Pretty Wide Quest Log cambia de registro de misiones después de recargar. ¿Recargar ahora?"
L["OPTIONS_KEY_BINDINGS_HEADER"] = "Asignación de teclas"
L["OPTIONS_KEY_SET"] = "Asignar tecla"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Abre la Asignación de teclas del juego, donde Pretty Wide Quest Log tiene su propia sección."
L["OPTIONS_KEY_BINDING_USE_QUEST_ITEM_DESCRIPTION"] =
	"Usa el objeto del primer botón Usar objeto de la Flecha de misiones, igual que al hacer clic en él, también en combate."
L["OPTIONS_COMMANDS_HEADER"] = "/Comandos"
L["OPTIONS_COMMAND"] = "/pwql"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Abre la interfaz de opciones de este accesorio."

--------------------------------------------------------------------------------
-- Options: Wide Quest Log Panels
--------------------------------------------------------------------------------

L["TAB_WIDE_QUEST_LOG"] = "Registro de misiones ancho"
L["TAB_QUEST_LOG_DESCRIPTION"] =
	"Reemplaza el registro de misiones de Blizzard por uno ancho. Tus misiones aparecen agrupadas por zona, con los detalles de la misión seleccionada y su mapa al lado."
L["QUEST_LOG_SORTING_HEADER"] = "Orden"
L["QUEST_LOG_SORTING_DESCRIPTION"] = "Elige el orden de tus zonas y de las misiones que hay debajo."
L["QUEST_LOG_ROWS_HEADER"] = "Filas de misiones"
L["QUEST_LOG_ROWS_DESCRIPTION"] = "Elige qué muestra cada fila."
L["TAB_WINDOW_MAP"] = "Ventana y mapa"
L["QUEST_LOG_WINDOW_MAP_DESCRIPTION"] =
	"Ajusta el tamaño de la ventana y del mapa a tu pantalla, y elige cómo se comportan."
L["ZONE_ORDER"] = "Orden de zonas"
L["ZONE_ORDER_DESCRIPTION"] = "Cambia el orden de las zonas en la lista de misiones."
L["SORT_AVERAGE_LEVEL_HIGHEST_DEFAULT"] = "Nivel promedio, el más alto primero (predeterminado)"
L["SORT_AVERAGE_LEVEL_LOWEST"] = "Nivel promedio, el más bajo primero"
L["SORT_ALPHABETICAL"] = "Alfabético"
L["CURRENT_ZONE_FIRST"] = "Mostrar primero la zona actual"
L["CURRENT_ZONE_FIRST_DESCRIPTION"] =
	"Coloca la zona en la que estás al principio de la lista, sin importar el orden de zonas."
L["ZONE_GAP"] = "Agregar espacio sobre los nombres de zona"
L["ZONE_GAP_DESCRIPTION"] =
	"Agrega un poco de espacio sobre cada nombre de zona. Útil si tus misiones están repartidas en muchas zonas."
L["QUEST_ORDER"] = "Orden de misiones"
L["QUEST_ORDER_DESCRIPTION"] = "Cambia el orden de las misiones dentro de cada zona."
L["SORT_LEVEL_HIGHEST_DEFAULT"] = "Nivel, el más alto primero (predeterminado)"
L["SORT_LEVEL_LOWEST"] = "Nivel, el más bajo primero"
L["COMPLETED_FIRST"] = "Mostrar primero las misiones completadas"
L["COMPLETED_FIRST_DESCRIPTION"] = "Sube al principio de su zona las misiones que ya puedes entregar."
L["SHOW_QUEST_LEVELS"] = "Mostrar niveles de misión"
-- TRANSLATORS: %s is the level tag for a level 40 dungeon quest, such as [40D], built from QUEST_SUFFIX_DUNGEON
L["SHOW_QUEST_LEVELS_DESCRIPTION"] =
	"Pone el nivel y el tipo de cada misión antes de su nombre en la lista, como %s para una misión de calabozo de nivel 40."
L["MARK_UNTRACKED"] = "Marcar misiones sin seguir"
-- TRANSLATORS: each %s is an icon that follows the word it pictures
L["MARK_UNTRACKED_DESCRIPTION"] =
	"Las misiones seguidas pierden su marca de verificación %s y las misiones sin seguir llevan un ojo %s en su lugar. Útil si sigues casi todo."
L["CLOSE_IN_COMBAT"] = "Cerrar al entrar en combate"
L["CLOSE_IN_COMBAT_DESCRIPTION"] =
	"Cierra el registro de misiones cuando empieza un combate, para que nunca tape la acción."
L["SLEEK_BORDERS"] = "Bordes negros finos"
L["SLEEK_BORDERS_DESCRIPTION"] =
	"Da al registro de misiones bordes negros finos y un fondo oscuro liso, a juego con una interfaz con el estilo de Leatrix o similar."
L["SHOW_OBJECTIVE_AREAS"] = "Mostrar áreas de objetivos"
L["SHOW_OBJECTIVE_AREAS_DESCRIPTION"] =
	"Sombrea en el mapa junto al registro de misiones dónde se encuentran los enemigos y objetos de cada objetivo, con un ícono en cada área en vez de uno en cada punto de aparición."
L["NEEDS_QUESTIE_HINT"] = "Activa Questie para usar esto."
L["SHOW_ZONE_INFO"] = "Mostrar info de la zona"
L["SHOW_ZONE_INFO_DESCRIPTION"] =
	"Enumera bajo el mapa las misiones de otras zonas que puedes recoger para la zona que muestra, y los objetos que piden las misiones de esa zona."
L["WINDOW_SCALE"] = "Escala del registro de misiones"
L["WINDOW_SCALE_DESCRIPTION"] =
	"Hace el registro de misiones más grande o más pequeño. El mapa de al lado crece y se encoge con él."
L["MAP_SCALE"] = "Escala del mapa"
L["MAP_SCALE_DESCRIPTION"] =
	"Hace el mapa junto al registro de misiones más grande o más pequeño, además de la escala del registro de misiones."
L["RESET_WINDOW"] = "Restablecer ventana"
L["RESET_WINDOW_MOVE_DESCRIPTION"] =
	"Regresa la altura y la escala del registro de misiones, y la escala del mapa, a sus valores predeterminados, y regresa la ventana a su lugar inicial."
L["RESET_WINDOW_MOVE_CONFIRM"] =
	"¿Restablecer la altura y la escala del registro de misiones, la escala del mapa y el lugar de la ventana en la pantalla?"
L["HANDY_CLICKS_HEADER"] = "Clics útiles"
L["HANDY_CLICK_TRACK"] = "Mayús + clic izquierdo en una misión"
L["HANDY_CLICK_TRACK_DESCRIPTION"] = "Síguela o deja de seguirla."
L["HANDY_CLICK_MENU"] = "Clic derecho en una misión"
L["HANDY_CLICK_MENU_DESCRIPTION"] = "Síguela, compártela o abandónala."
L["HANDY_CLICK_ID"] = "Clic izquierdo en un ID de misión"
L["HANDY_CLICK_ID_DESCRIPTION"] = "Obtén su enlace de Wowhead."
L["QUEST_LOG_SUB_PANELS_DESCRIPTION"] =
	"Su configuración está en las páginas que hay debajo de esta. Busca Lista de misiones, Detalles de la misión, Ventana y mapa, y Diálogo con PNJ."
L["NEEDS_WIDE_QUEST_LOG"] =
	"Registro de misiones ancho está desactivado, así que esta configuración no se usa. Su interruptor está en la página Registro de misiones ancho."
L["TAB_QUEST_LIST"] = "Lista de misiones"
L["TAB_QUEST_LIST_DESCRIPTION"] =
	"Tus misiones, agrupadas por zona a lo largo del lado izquierdo del registro de misiones."
L["TAB_QUEST_DETAILS"] = "Detalles de la misión"
L["TAB_QUEST_DETAILS_DESCRIPTION"] =
	"Los detalles de la misión seleccionada, en el pergamino junto a la lista de misiones."

--------------------------------------------------------------------------------
-- Options: NPC Dialogue Panel
--------------------------------------------------------------------------------

L["TAB_NPC_DIALOGUE"] = "Diálogo con PNJ"
L["TAB_NPC_DIALOGUE_DESCRIPTION"] =
	"La ventana de misiones y la ventana de diálogo que abre un PNJ cuando hablas con él. Esta configuración funciona con o sin el registro de misiones ancho."
L["QUEST_GIVERS_HEADER"] = "PNJ de misiones"
L["QUEST_GIVERS_DESCRIPTION"] = "La ventana que abre un PNJ de misiones, donde aceptas y entregas misiones."
L["GIVER_CLEANUP"] = "Ventana de misiones del PNJ ordenada"
L["GIVER_CLEANUP_DESCRIPTION"] =
	"Da al texto de la ventana de misiones del PNJ el mismo formato que el del registro de misiones, con los mismos títulos e interlineado, y muestra debajo de la misión su ID, enlazado a Wowhead."
-- TRANSLATORS: %s is a level tag such as [40D], as in SHOW_QUEST_LEVELS_DESCRIPTION
L["GIVER_LEVELS_DESCRIPTION"] =
	"Agrega las etiquetas de nivel del registro de misiones, como %s, a la lista de misiones de un PNJ."
L["PICK_BEST_REWARD"] = "Elegir la mejor recompensa"
L["PICK_BEST_REWARD_DESCRIPTION"] =
	"Al entregar una misión con varias recompensas a elegir, elige una antes de que hagas clic. Toma la primera que Pawn considere una mejora o, si no, la que se vende por más. Haz clic en otra para quedarte con ella."
L["MARK_BEST_REWARD"] = "Marcar la recompensa más valiosa"
L["MARK_BEST_REWARD_DESCRIPTION"] =
	"Pone una moneda de oro sobre la recompensa que se vende por más, en el PNJ y en el registro de misiones."
L["AUTO_ACCEPT"] = "Aceptar misiones automáticamente"
L["AUTO_ACCEPT_DESCRIPTION"] =
	"Acepta las misiones que tu configuración de Ruta de misiones te mandaría a tomar. Las de escolta, de calabozo y otras que esa configuración deja fuera siguen esperándote. Mantén presionado Mayús mientras hablas con un PNJ de misiones para hacerlo tú."
L["AUTO_TURN_IN"] = "Entregar misiones automáticamente"
L["AUTO_TURN_IN_DESCRIPTION"] =
	"Entrega tus misiones completadas. Una entrega con varias recompensas a elegir espera a que elijas una. Una entrega que cuesta oro también te espera. Mantén presionado Mayús mientras hablas con un PNJ de misiones para hacerlo tú."
L["FONT_DIALOGUE_NEEDS_CLEANUP"] =
	"La fuente es parte de Ventana de misiones del PNJ ordenada, así que necesita que esté activada."

--------------------------------------------------------------------------------
-- Options: Font Sections
--------------------------------------------------------------------------------

L["FONT_HEADER"] = "Fuente"
L["FONT_LIST_DESCRIPTION"] = "La fuente de los nombres de zona y de las misiones en la lista de misiones."
L["FONT_DETAILS_DESCRIPTION"] =
	"La fuente de los detalles de la misión, para el título, los encabezados y el texto de la misión."
L["FONT_DIALOGUE_DESCRIPTION"] =
	"La fuente de la ventana de misiones del PNJ y de la ventana de diálogo, para el título, los encabezados y el texto de la misión."
L["FONT_WINDOW_DESCRIPTION"] = "La fuente del título de la ventana, el número de misiones y la línea de Entrega."
L["FONT_FACE"] = "Tipo de letra"
L["FONT_FACE_DESCRIPTION"] =
	"El tipo de letra. Predeterminado del juego sigue la fuente del juego y cualquier accesorio que la cambie. También aparecen las fuentes agregadas con SharedMedia."
-- TRANSLATORS: the first choice of both the Typeface (FONT_FACE) and Outline (FONT_OUTLINE) dropdowns
L["FONT_GAME_DEFAULT"] = "Predeterminado del juego"
L["FONT_GAME_STANDARD"] = "Texto estándar"
L["FONT_GAME_NAMES"] = "Nombres de personajes"
L["FONT_GAME_DAMAGE"] = "Números de daño"
L["FONT_SIZE"] = "Tamaño"
L["FONT_SIZE_DESCRIPTION"] =
	"Hace el texto más grande o más pequeño, en puntos respecto al tamaño del juego. 0 mantiene el tamaño del juego."
L["FONT_OUTLINE"] = "Contorno"
L["FONT_OUTLINE_DESCRIPTION"] =
	"Un contorno negro alrededor de cada letra. Predeterminado del juego mantiene el contorno que tenga la fuente del juego, y Ninguno lo quita."
L["FONT_OUTLINE_NONE"] = "Ninguno"
L["FONT_OUTLINE_THIN"] = "Delgado"
L["FONT_OUTLINE_THICK"] = "Grueso"
L["FONT_SHADOW"] = "Sombra del texto"
L["FONT_SHADOW_DESCRIPTION"] =
	"Mantiene la sombra que la fuente del juego proyecta detrás del texto. Desactívala para quitar la sombra, lo que ayuda con una fuente que se ve borrosa o corrida."
L["FONT_SLUG"] = "Texto más nítido (Slug)"
L["FONT_SLUG_DESCRIPTION"] =
	"Dibuja el texto con Slug, el renderizador más reciente de Blizzard, para letras más nítidas en cualquier tamaño. Slug no puede dibujar un contorno grueso ni una sombra, así que el texto con cualquiera de los dos se dibuja de la forma habitual."
L["FONT_RESET"] = "Restablecer fuente"
L["FONT_RESET_CONFIRM"] =
	"¿Regresar el tipo de letra, el tamaño, el contorno, la sombra y Slug de esta fuente a sus valores predeterminados?"
L["FONT_RESET_DESCRIPTION"] = "Regresa la configuración de esta fuente a sus valores predeterminados."

--------------------------------------------------------------------------------
-- Options: Party Quest Sharing Panel
--------------------------------------------------------------------------------

L["TAB_QUALITY_OF_LIFE"] = "Compartir misiones en grupo"
L["TAB_QUALITY_OF_LIFE_DESCRIPTION"] =
	"Ayuda a tu grupo a obtener tus misiones, tanto por el mundo como en los calabozos."
L["QUEST_SHARING_HEADER"] = "Compartir misiones"
L["QUEST_SHARING_INTRO"] =
	"Compartir misiones, en el nombre de una zona del registro de misiones, le ofrece a tu grupo sus misiones, una tras otra."
L["ZONE_SHARE_NEEDS_WIDE_LOG"] =
	"El botón Compartir misiones del nombre de una zona requiere Registro de misiones ancho. El envío de misiones de calabozo funciona sin esta opción."
L["SHARE_INTERVAL"] = "Segundos entre envíos"
L["SHARE_INTERVAL_DESCRIPTION"] =
	"Cuánto esperar entre una misión compartida y la siguiente, cuando compartes las misiones de una zona o de un calabozo. Entre más largo, más tiempo tiene tu grupo para aceptar cada una."
L["SHARE_WHISPERS"] = "Susurrar cuando falle un envío"
L["SHARE_WHISPERS_DESCRIPTION"] =
	"Cuando un miembro del grupo está ocupado, demasiado lejos o tiene el registro de misiones lleno, le susurra qué misión intentaste compartir y le pide que te lo recuerde. No se envía nada si no cumple los requisitos de la misión, ya la tiene o ya la completó."
L["SHARE_ON_PICK_UP"] = "Compartir las misiones que aceptes"
L["SHARE_ON_PICK_UP_DESCRIPTION"] =
	"En un grupo, una misión que aceptes se comparte con los miembros que aún no la tienen, y una línea de chat dice quién la recibió."
-- TRANSLATORS: the first %s is the quest's name, the second the party members' names, joined by LIST_SEPARATOR
L["SHARE_ON_PICK_UP_PRINT"] = "%s compartida con %s."
L["ZONE_SHARE_OFFERS"] = "Decirme qué necesitan los nuevos miembros del grupo"
L["ZONE_SHARE_OFFERS_DESCRIPTION"] =
	"Cuando alguien se une a tu grupo, te dice en el chat cuántas de tus misiones de esta zona no tiene y puedes compartir, para que puedas hacer clic en Compartir misiones. No se envía nada a nadie. No funciona en calabozos ni en grupos de banda."
L["ZONE_SHARE_OFFERS_SOUND"] = "Reproducir sonido"
L["ZONE_SHARE_OFFERS_SOUND_DESCRIPTION"] = "Reproduce un aviso junto al mensaje, para cuando el chat está muy movido."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Reproduce este sonido ahora, esté activado el sonido o no."
L["SAMPLE_EXAMPLE"] = "Ejemplo"
L["SAMPLE_QUEST_LOADING"] = "Cargando ID de misión: %d"
L["DUNGEON_QUESTS_HEADER"] = "Misiones de calabozo"
L["DUNGEON_QUESTS_INTRO"] =
	"Al entrar a un calabozo con tu grupo, tus misiones de ahí se anuncian y se comparten, y el chat indica las que te faltan."
L["DUNGEON_ANNOUNCE"] = "Anuncios automáticos de misiones de calabozo"
L["DUNGEON_ANNOUNCE_DESCRIPTION"] =
	"Le dice a tu grupo qué misiones te quedan por hacer en el calabozo al que acabas de entrar, para que todos sepan qué buscar. Se omiten las misiones listas para entregar. Con Questie también cuentan las misiones cuyos objetivos están adentro, incluidas las de clase. En un grupo de banda no se hace nada."
L["DUNGEON_SHARE"] = "Envío automático de misiones de calabozo"
L["DUNGEON_SHARE_DESCRIPTION"] =
	"Comparte cada misión del calabozo al que acabas de entrar con cada miembro del grupo que no la tenga, al ritmo fijado en Compartir misiones. Cada miembro las recibe una vez por calabozo, así que quien se une tarde también las recibe. Empieza en cuanto todos estén a tu alcance, de inmediato en WoW Forever."
L["DUNGEON_MISSED"] = "Misiones de calabozo perdidas"
L["DUNGEON_MISSED_DESCRIPTION"] =
	"Al entrar en un calabozo, el chat enumera las misiones para él que podrías haber aceptado pero no tienes, una línea cada una, con quién la da, dónde y si se puede compartir."
-- TRANSLATORS: the heading line above the quest lines; %s is the dungeon
L["DUNGEON_MISSED_QUESTS"] = "Misiones perdidas de %s"
-- TRANSLATORS: one line per quest: the quest's link, who gives it, then the zone they stand in
L["DUNGEON_MISSED_QUEST"] = "%s disponible de %s, en %s."
-- TRANSLATORS: as DUNGEON_MISSED_QUEST, when the zone isn't known
L["DUNGEON_MISSED_QUEST_NO_ZONE"] = "%s disponible de %s."
-- TRANSLATORS: %s is the quest's line, DUNGEON_MISSED_QUEST or just the quest's link; used when the quest can be shared
L["DUNGEON_MISSED_SHARABLE"] = "%s (Compartible)"

--------------------------------------------------------------------------------
-- Options: Maps & Objectives Panels
--------------------------------------------------------------------------------

L["TAB_MAPS_OBJECTIVES"] = "Mapas y objetivos"
L["TAB_WAYPOINT_MARKERS_DESCRIPTION"] =
	"Un marcador en el mapa de zona por cada objetivo y entrega, en lugar de un montón de íconos de misión."
L["MAPS_SUB_PANELS_DESCRIPTION"] =
	"La configuración de cada mapa está en las páginas que hay debajo de esta. Busca Minimapa, Mapa de zona, y Mapa de continente y del mundo."
L["ROUTES_NEED_QUESTIE"] =
	"Questie está desactivado, así que no hay ruta que mostrar. Activa Questie en la lista de accesorios."
L["MAPS_NEED_MARKERS"] =
	"Mapas y objetivos está desactivado, así que esta configuración no se usa. Su interruptor está en la página Mapas y objetivos."
L["TAB_MINIMAP"] = "Minimapa"
L["TAB_MINIMAP_DESCRIPTION"] =
	"Los marcadores de puntos de ruta pueden mostrarse en el minimapa, junto a los íconos de Questie."
L["SHOW_MINIMAP_MARKERS"] = "Mostrar marcadores de puntos de ruta en el minimapa"
L["SHOW_MINIMAP_MARKERS_DESCRIPTION"] =
	"Pone un marcador pequeño en el minimapa por cada punto de ruta, junto a los íconos de Questie. Pasa el mouse sobre uno para ver sus misiones."
L["MINIMAP_MARKER_SIZE_DESCRIPTION"] = "Lo grandes que son los marcadores de la ruta en el minimapa."
L["TAB_ZONE_MAP"] = "Mapa de zona"
L["TAB_ZONE_MAP_DESCRIPTION"] = "El mapa de una zona, donde la ruta va entre sus marcadores de puntos de ruta."
L["FULL_SIZE_MAP"] = "Abrir el mapa de zona a tamaño completo"
L["FULL_SIZE_MAP_DESCRIPTION"] =
	"Abre el mapa de zona maximizado, como hace su propio botón de maximizar, para que la ruta tenga espacio. Si reduces el mapa, la próxima vez se vuelve a abrir a tamaño completo."
L["HIDE_QUESTIE_ICONS"] = "Ocultar los íconos de misión en la ruta"
L["HIDE_QUESTIE_ICONS_DESCRIPTION"] =
	"Para lo que está en la ruta, oculta los íconos de mapa de Questie, y los indicadores de misión y las áreas de objetivo de Blizzard, para que los marcadores de la ruta ocupen su lugar. También oculta los íconos atenuados de Questie para los objetivos de los miembros del grupo. Pasa el mouse sobre un marcador para ver los íconos de Questie."
L["HIDE_PLANNED_MARKERS"] = "Ocultar los puntos de ruta que aún no puedes hacer"
L["HIDE_PLANNED_MARKERS_DESCRIPTION"] =
	'Oculta los marcadores de las misiones que aún no puedes aceptar, y de sus objetivos y entregas, los que dicen "Después de…". La ruta sigue pasando por esos puntos, y cada marcador aparece en cuanto puedes aceptar o entregar su misión.'
L["MARKER_SIZE"] = "Tamaño de los marcadores"
L["MARKER_SIZE_DESCRIPTION"] = "Lo grandes que son los marcadores de la ruta en el mapa de zona."
L["MARKER_SIZE_SMALL"] = "Pequeño"
L["MARKER_SIZE_MEDIUM"] = "Mediano"
L["MARKER_SIZE_LARGE"] = "Grande"
L["MARKER_SIZE_HUGE"] = "Enorme"
-- TRANSLATORS: a setting on the Zone Map page, and the Quest Arrow menu's row whose sub-menu picks the same thing
L["WAYPOINTS_SHOWN"] = "Mostrar en el mapa de zona"
L["WAYPOINTS_SHOWN_DESCRIPTION"] =
	"Cuánta ruta dibuja el mapa de zona. La ruta completa se sigue planificando. Tras estos puntos de ruta, un marcador … indica hacia dónde sigue, y al pasar el ratón por encima se ve el resto. Al hacer clic en él se muestra la ruta completa hasta que cierres el mapa."
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Zone Map page and the Quest Arrow's menu; %d is how many waypoints, 5, 10 or 20
L["WAYPOINTS_SHOWN_NEXT"] = "Siguientes %d objetivos"
L["WAYPOINTS_SHOWN_ALL"] = "Ruta completa"
L["TAB_WIDE_MAP"] = "Mapa de continente y del mundo"
L["TAB_WIDE_MAP_DESCRIPTION"] =
	"Mapas que abarcan muchas zonas a la vez, donde cada objetivo y cada entrega tiene un marcador más pequeño."
L["SHOW_WIDE_MAP_MARKERS"] = "Mostrar marcadores de puntos de ruta en los mapas de continente y del mundo"
L["SHOW_WIDE_MAP_MARKERS_DESCRIPTION"] =
	"Pone un marcador en los mapas de continente y del mundo por cada objetivo y entrega, en lugar de los íconos de Questie. Desactívalo para ver ahí los íconos de Questie."
L["WIDE_MAP_MARKER_SIZE_DESCRIPTION"] =
	"Lo grandes que son los marcadores de la ruta en los mapas de continente y del mundo. Cada tamaño es menor ahí que en el mapa de zona, ya que estos mapas abarcan muchas zonas."

--------------------------------------------------------------------------------
-- Options: Quest Route Panel
--------------------------------------------------------------------------------

L["TAB_QUEST_ROUTE"] = "Ruta de misiones"
L["TAB_QUEST_ROUTE_DESCRIPTION"] =
	"Una ruta por tus marcadores de puntos de ruta en el mapa de zona, en el orden en que hacerlos, desde donde estás."
L["FEATURE_QUEST_ROUTE_NEEDS_MARKERS"] =
	"La Ruta de misiones va entre los marcadores de puntos de ruta, así que solo se muestra mientras Mapas y objetivos está activado."
L["QUEST_ROUTE_OFF_STILL_ARROW"] =
	"La Ruta de misiones está desactivada, así que no se dibuja ninguna línea. Esta configuración sigue eligiendo los puntos de ruta de la Flecha de misiones."
L["ROUTES_LINE_HEADER"] = "Línea de ruta"
L["ROUTES_LINE_DESCRIPTION"] = "Los puntos en marcha que van desde ti hasta cada marcador."
L["LINE_SPEED"] = "Velocidad de la línea"
L["LINE_SPEED_DESCRIPTION"] = "Lo rápido que avanzan los puntos hacia el siguiente marcador."
L["LINE_SPEED_STILL"] = "Quieta"
L["LINE_SPEED_SLOW"] = "Lenta"
L["LINE_SPEED_NORMAL"] = "Normal"
L["LINE_SPEED_FAST"] = "Rápida"
L["LINE_OPACITY"] = "Opacidad de la línea"
L["LINE_OPACITY_DESCRIPTION"] =
	"Lo sólidos que son los puntos; cuanto más baja, más se ve el mapa a través de ellos."
-- TRANSLATORS: a popup with an Okay button each time Plan Ahead (PLAN_AHEAD_ZONE) is chosen
L["PREDICTIVE_ROUTES_POPUP"] =
	"¡Aviso! Planificar con antelación organiza toda la zona por adelantado, así que tu mapa puede parecer un poco caótico. ¡Pero hay método en esta locura! Sigue la flecha de misiones para pasar menos tiempo corriendo y más tiempo ganando experiencia. (="
-- TRANSLATORS: the same setting is a switch on the Quest Arrow's menu, labeled ROUTES_MENU_SHOWN_FLIGHTS
L["SHOW_FLIGHT_PATHS"] = "Mostrar rutas de vuelo sin descubrir como objetivos"
L["SHOW_FLIGHT_PATHS_DESCRIPTION"] =
	"Agrega a la ruta los maestros de vuelo de tu zona cuya ruta de vuelo aún no tienes, marcados con el ícono de maestro de vuelo. En un personaje que ya tenía rutas de vuelo, abre cualquier mapa de vuelo una vez para que la ruta sepa cuáles tienes; hasta entonces no se agrega ninguna."
L["LOCAL_QUEST_RANGE"] = "Radio de búsqueda"
L["LOCAL_QUEST_RANGE_DESCRIPTION"] =
	"A cuántos metros de ti puede estar quien da la misión para que cuente. Por debajo de 400, puedes pasar junto a quien da una misión antes de que la ruta lo detecte."
L["LOCAL_ESCORT_QUESTS"] = "Misiones de escolta"
L["LOCAL_ESCORT_QUESTS_DESCRIPTION"] =
	"Te guía a tomar misiones en las que proteges a un PNJ en el camino, que toman tiempo y a menudo un grupo."
L["LOCAL_OTHER_ZONE_QUESTS"] = "Misiones con objetivos en otra zona"
L["LOCAL_OTHER_ZONE_QUESTS_DESCRIPTION"] =
	"Te guía a tomar misiones con un objetivo, o la entrega, solo fuera de tu zona, como una que te manda al siguiente pueblo."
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
-- TRANSLATORS: a section of the Quest Route panel: which quests the route guides you to pick up
L["WHAT_TO_ROUTE_HEADER"] = "Qué incluir en la ruta"
L["WHAT_TO_ROUTE_DESCRIPTION"] =
	"Las misiones de tu registro siempre están en la ruta; estos ajustes eligen qué misiones te guía a aceptar."
L["PLAN_AHEAD_HEADER"] = "Planificar con antelación"
L["PLAN_AHEAD_DESCRIPTION"] = "Hasta dónde busca la ruta misiones para aceptar."
-- TRANSLATORS: Plan Ahead's three choices, also the choices under ROUTES_MENU_ROUTE_HEADER on the Quest Arrow's menu
L["PLAN_AHEAD_YOURS"] = "Solo mis misiones"
L["PLAN_AHEAD_YOURS_DESCRIPTION"] = "Solo las misiones de tu registro, como el antiguo accesorio QuestHelper."
L["PLAN_AHEAD_NEARBY"] = "Mis misiones + misiones cercanas para tomar"
L["PLAN_AHEAD_NEARBY_DESCRIPTION"] = "Quienes dan misiones cerca de ti, como puntos de ruta para aceptarlas."
-- TRANSLATORS: the choice that plans the whole zone ahead
L["PLAN_AHEAD_ZONE"] = "Todas las misiones de la zona"
L["PLAN_AHEAD_ZONE_DESCRIPTION"] =
	"Recogidas, objetivos y entregas por toda la zona, con las misiones siguientes, para que aceptes todo lo de una parte de la zona antes de ir allí. Los objetivos de misiones que aún no has aceptado tienen un marcador gris. Planificar más allá tarda más en calcularse."
L["QUEST_DIFFICULTY_HEADER"] = "Dificultad de las misiones"
L["QUEST_DIFFICULTY_DESCRIPTION"] = "Los niveles de misión que la ruta te guía a aceptar."
L["QUEST_TYPES_HEADER"] = "Tipos de misión para aceptar por el camino"
L["QUEST_TYPES_DESCRIPTION"] = "Los tipos de misión que la ruta te guía a aceptar."
-- TRANSLATORS: added to the end of each Quest Types switch's tooltip
L["QUEST_TYPES_UNCHECKED"] = "Sin marcar, sigue apareciendo en el mapa en gris, con el motivo."
-- TRANSLATORS: Era and Forever call quests with tag 1 Elite; TBC and later call them Group (PICK_UP_GROUP)
L["PICK_UP_ELITE"] = "Misiones de élite"
L["PICK_UP_ELITE_DESCRIPTION"] =
	"Te guía a tomar misiones de élite. Una de tu nivel se puede hacer solo; una 4 niveles más alta puede necesitar uno o dos amigos."
L["PICK_UP_GROUP"] = "Misiones de grupo"
L["PICK_UP_GROUP_DESCRIPTION"] =
	"Te guía a tomar misiones pensadas para un grupo. Una de tu nivel a menudo se puede hacer solo; una unos niveles más alta puede necesitar uno o dos amigos."
L["PICK_UP_PVP"] = "Misiones JcJ"
L["PICK_UP_PVP_DESCRIPTION"] =
	"Te guía a tomar misiones en las que luchas contra otros jugadores o que te mandan a un campo de batalla."
L["PICK_UP_DUNGEON"] = "Misiones de calabozo"
-- TRANSLATORS: PICK_UP_DUNGEON on games with heroic dungeons (TBC and later)
L["PICK_UP_DUNGEON_HEROIC"] = "Misiones de calabozo y heroicas"
L["PICK_UP_RAID"] = "Misiones de banda"
L["PICK_UP_INSTANCE_DESCRIPTION"] = "Solo te guía hasta donde se acepta; los objetivos están dentro."
L["ROUTE_FOCUS_HEADER"] = "Enfoque de la ruta"
L["ROUTE_FOCUS_DESCRIPTION"] = "Cómo elige y ordena la ruta lo que aceptas."
L["ROUTE_FOCUS_FASTEST"] = "Completar más rápido"
L["ROUTE_FOCUS_FASTEST_DESCRIPTION"] = "Todas las misiones que permiten tus ajustes, caminando lo menos posible."
-- TRANSLATORS: Experimental: the option is new and may change
L["ROUTE_FOCUS_XP"] = "Más experiencia por hora (experimental)"
L["ROUTE_FOCUS_XP_DESCRIPTION"] =
	"Omite misiones que dan muy poco para lo que hay que caminar hasta ellas. Es nuevo, así que tus comentarios son bienvenidos."
L["ROUTES_PARTY_HEADER"] = "Grupo"
L["ROUTES_PARTY_DESCRIPTION"] = "Lo que tu grupo agrega a la ruta."
L["PARTY_QUESTS"] = "Incluir las misiones de los miembros del grupo"
L["PARTY_QUESTS_DESCRIPTION"] =
	"En grupo, la ruta y la Flecha de misiones también incluyen las misiones que tienen los miembros de tu grupo y tú no, mostradas igual que las tuyas. Se necesita Questie en ambos lados para compartirlas. Sus misiones de calabozo se dejan fuera, ya que sus objetivos están dentro del calabozo."
L["GROUP_UP"] = "Reunirse con el grupo"
L["GROUP_UP_DESCRIPTION"] =
	"En grupo, cuando alguien de tu zona está fuera de tu minimapa, la Flecha de misiones indica Reunirse con el grupo y apunta hacia él, o al punto medio entre todos, y el mapa del mundo marca el lugar, para que puedan hacer misiones juntos."

--------------------------------------------------------------------------------
-- Options: Quest Arrow Panel
--------------------------------------------------------------------------------

L["TAB_QUEST_ARROW"] = "Flecha de misiones"
L["TAB_QUEST_ARROW_DESCRIPTION"] =
	"Una flecha en pantalla que apunta al siguiente punto de ruta, con lo que hay que hacer ahí. Pasa el mouse por encima para ver su menú."
L["QUEST_ARROW_HEADER"] = "Flecha"
L["QUEST_ARROW_DESCRIPTION"] = "Dónde se ubica la Flecha de misiones y qué tamaño tiene."
L["ARROW_SIZE"] = "Tamaño de la flecha"
L["ARROW_SIZE_DESCRIPTION"] = "Lo grande que es la Flecha de misiones, con el texto que lleva debajo."
L["LOCK_ARROW"] = "Bloquear la Flecha de misiones"
L["LOCK_ARROW_DESCRIPTION"] = "Deja la Flecha de misiones donde está, así que arrastrarla no hace nada."
L["RESET_ARROW"] = "Restablecer posición de la flecha"
L["RESET_ARROW_DESCRIPTION"] = "Regresa la Flecha de misiones a su lugar inicial, arriba en el centro de la pantalla."
L["QUEST_ARROW_TEXT_HEADER"] = "Bajo la flecha"
L["QUEST_ARROW_TEXT_DESCRIPTION"] = "Lo que la Flecha de misiones muestra debajo de ella."
L["SHOW_DISTANCE"] = "Mostrar distancia al siguiente objetivo"
-- TRANSLATORS: the first %s is ROUTES_OBJECTIVE_AREA and the second is ROUTES_ARRIVED, as the Quest Arrow shows them
L["SHOW_DISTANCE_DESCRIPTION"] =
	'Muestra a cuántos metros está el siguiente punto de ruta. "%s" y "%s" se muestran de todas formas.'
L["SHOW_ARROW_QUESTS"] = "Mostrar misiones y objetivos"
L["SHOW_ARROW_QUESTS_DESCRIPTION"] =
	"Enumera las misiones del siguiente punto de ruta, cada una con lo que falta hacer ahí."
L["QUESTS_LISTED"] = "Máximo de misiones mostradas"
-- TRANSLATORS: %s is ROUTES_MORE_TASKS for 2 quests, as the Quest Arrow shows it
L["QUESTS_LISTED_DESCRIPTION"] =
	'Cuántas misiones como máximo muestra la Flecha de misiones debajo de ella para un punto de ruta. Las demás se cuentan en una línea aparte, como "%s".'
L["SHOW_ITEM_BUTTONS"] = "Mostrar botones de objetos de misión"
L["SHOW_ITEM_BUTTONS_DESCRIPTION"] =
	"Pone un botón junto a cada misión de la lista de la Flecha de misiones que tenga un objeto para usar, como uno para lanzar, plantar o usar sobre un objetivo. Haz clic en él para usar el objeto, o asigna una tecla a Usar objeto de misión en Asignación de teclas, en la página Pretty Wide Quest Log, para usar el primero. En combate, los botones se quedan donde están hasta que termina."
-- TRANSLATORS: the same setting is a switch on the Quest Arrow's menu, labeled ROUTES_MENU_SHOWN_NEXT
L["SHOW_NEXT_OBJECTIVE"] = "Mostrar los siguientes objetivos"
-- TRANSLATORS: the first %s is ROUTES_OBJECTIVE_AREA and the second is ROUTES_NEXT_OBJECTIVE, as the Quest Arrow shows them
L["SHOW_NEXT_OBJECTIVE_DESCRIPTION"] =
	'En "%s", muestra "%s" debajo, atenuado, con una flechita hacia el punto de ruta siguiente y lo que hay que hacer ahí.'
L["QUEST_ARROW_HIDING_HEADER"] = "Ocultar"
L["QUEST_ARROW_HIDING_DESCRIPTION"] = "Cuándo se aparta la Flecha de misiones."
L["HIDE_IN_RAIDS"] = "Ocultar en grupos de banda"
L["HIDE_IN_RAIDS_DESCRIPTION"] = "Oculta la Flecha de misiones mientras estás en un grupo de banda."
L["HIDE_IN_INSTANCES"] = "Ocultar en instancias"
L["HIDE_IN_INSTANCES_DESCRIPTION"] = "Oculta la Flecha de misiones en calabozos, bandas y campos de batalla."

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
-- TRANSLATORS: each QUEST_TYPE_* is what the matching QUEST_SUFFIX_* letter above stands for
L["QUEST_TYPE_DUNGEON"] = "calabozo"
L["QUEST_TYPE_RAID"] = "banda"
L["QUEST_TYPE_GROUP"] = "grupo"
L["QUEST_TYPE_ELITE"] = "élite"
L["QUEST_TYPE_PVP"] = "JcJ"
-- TRANSLATORS: %s is the QUEST_LEVEL_LEGEND_ENTRY pairs, joined by LIST_SEPARATOR
L["QUEST_LEVEL_LEGEND"] = "Las letras después del nivel indican el tipo de misión. %s."
-- TRANSLATORS: the first %s is a QUEST_SUFFIX_* letter and the second is its QUEST_TYPE_* word, as in "D dungeon"
L["QUEST_LEVEL_LEGEND_ENTRY"] = "%s %s"
L["QUEST_ID"] = "ID de misión %d"
-- TRANSLATORS: a quest reward choice's tooltip line, under the item; it has the coin that marks the choice worth the most at a vendor
L["REWARD_SELLS_MOST"] = "Se vende por más que el resto de estas recompensas."
L["REWARD_HONOR"] = "Honor:"
-- TRANSLATORS: the first %d is this quest's step in its chain and the second is how many steps the chain has
L["QUEST_CHAIN_PROGRESS"] = "Cadena de misiones (%d de %d)"
-- TRANSLATORS: %s is the time left as the game writes it, such as "3 Hr 12 Min"
L["DAILY_RESET"] = "Las misiones diarias se reinician en %s."
-- TRANSLATORS: a row in the menu that opens on hovering a Quest ID; shows the quest's Wowhead address to copy
L["WOWHEAD_LINK_ACTION"] = "Obtener enlace de Wowhead"
L["WOWHEAD_LINK_COPY"] = "Presiona Ctrl+C (Cmd+C en una Mac) para copiar el enlace de Wowhead."
-- TRANSLATORS: in the quest list's place while the search box over it matches no quest
L["QUEST_LOG_SEARCH_NONE"] = "Ninguna misión coincide."
L["QUEST_MENU_LEAVE_OFF_ROUTE"] = "Dejar fuera de la ruta"
L["HIDE_MAP"] = "Ocultar mapa"
-- TRANSLATORS: a menu row, beside ROUTES_CLICK_LEFT on a quest giver on the quest log's map, and on a world map marker with one quest to pick up; hides the quest from the maps and the route
L["HIDE_QUEST"] = "Ocultar misión"
-- TRANSLATORS: a world map marker's menu row when the marker has several quests to pick up; %s is a quest's name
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
-- TRANSLATORS: an item tooltip's heading after "PWQL //"; the quests that need the item are listed under it
L["ZONE_INFO_NEEDED_FOR"] = "Necesario para"
L["ZONE_INFO_LINK_ITEM"] = "Enlazar en el chat"
L["ZONE_INFO_IN_BAGS"] = "En tus bolsas"
L["ZONE_INFO_IN_BANK"] = "En tu banco"
L["ZONE_INFO_MENU_QUEST"] = "Esta misión"
L["ZONE_INFO_MENU_HERE"] = "Donde estás"
L["ZONE_INFO_MENU_LOG"] = "Tus misiones"
L["ZONE_INFO_MENU_AVAILABLE"] = "Más misiones para ti"
L["ZONE_INFO_NO_QUESTS"] = "No hay misiones de otras zonas que recoger para aquí."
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
-- TRANSLATORS: %s is where a city's gate leads, the zone around it or the city itself, such as "Durotar" or "Orgrimmar"
L["ROUTES_EXIT_TO"] = "Dirígete a %s"
-- TRANSLATORS: under a quest to pick up on the world map, why the route doesn't go there
L["ROUTES_OFF_ROUTE_ESCORT"] = "Misión de escolta, fuera de la ruta"
L["ROUTES_OFF_ROUTE_ELSEWHERE"] = "Lleva a otra zona, fuera de la ruta"
L["ROUTES_OFF_ROUTE_DUNGEON"] = "Misión de calabozo, fuera de la ruta"
L["ROUTES_OFF_ROUTE_RAID"] = "Misión de banda, fuera de la ruta"
L["ROUTES_OFF_ROUTE_LOG_FULL"] = "Registro de misiones lleno, fuera de la ruta"
L["ROUTES_OFF_ROUTE_FAR"] = "Fuera del alcance de búsqueda, fuera de la ruta"
L["ROUTES_OFF_ROUTE_ELITE"] = "Misión de élite, fuera de la ruta"
L["ROUTES_OFF_ROUTE_GROUP"] = "Misión de grupo, fuera de la ruta"
L["ROUTES_OFF_ROUTE_PVP"] = "Misión JcJ, fuera de la ruta"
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
-- TRANSLATORS: the title of the "…" marker's tooltip where the zone map stops drawing the route; in ROUTES_MORE_WAYPOINTS, %d is how many waypoints it hides
L["ROUTES_MORE_WAYPOINT"] = "1 punto de ruta más"
L["ROUTES_MORE_WAYPOINTS"] = "%d puntos de ruta más"
L["ROUTES_MORE_WAYPOINTS_DESCRIPTION"] =
	"El resto de la ruta, visible mientras pasas el ratón. La opción Mostrar en el mapa de zona, en Mapa de zona de la interfaz de opciones, fija cuántos dibuja el mapa."
L["ROUTES_CLICK_DRAG"] = "Arrastrar"
L["ROUTES_CLICK_RIGHT"] = "Clic derecho"
L["ROUTES_CLICK_LEFT"] = "Clic izquierdo"
L["ROUTES_CLICK_MIDDLE"] = "Clic central"
L["ROUTES_CLICK"] = "Clic"
-- TRANSLATORS: beside ROUTES_CLICK, or the bound key, on a Quest Arrow item button's tooltip
L["ROUTES_CLICK_USE_ITEM"] = "Usar objeto"
-- TRANSLATORS: the title of a Quest Arrow target button's tooltip; %s is the mob a click targets
L["ROUTES_TARGET_TIP"] = "Seleccionar a %s"
-- TRANSLATORS: the key binding's name in the game's Key Bindings list, under the add-on's name
L["BINDING_USE_QUEST_ITEM"] = "Usar objeto de misión"
L["ROUTES_DRAG_MOVE"] = "Mover la Flecha de misiones"
L["ROUTES_RIGHT_CLICK_IGNORE_WAYPOINT"] = "Ignorar este punto de ruta"
-- TRANSLATORS: right-clicking a map marker for one objective, which leaves it off the route or puts it back
L["ROUTES_RIGHT_CLICK_IGNORE"] = "Ignorar este objetivo"
L["ROUTES_RIGHT_CLICK_UNIGNORE"] = "Restaurar en la ruta"
-- TRANSLATORS: beside ROUTES_CLICK or ROUTES_CLICK_RIGHT, on Zone Info and on a map marker for a quest to pick up; puts the quest on the route
L["ROUTES_ADD_TO_ROUTE"] = "Agregar a la ruta"
-- TRANSLATORS: as ROUTES_ADD_TO_ROUTE, for a quest to pick up already put on the route; takes it back off
L["ROUTES_TAKE_OFF_ROUTE"] = "Quitar de la ruta"
L["ROUTES_MIDDLE_CLICK_RESET_ZONE"] = "Restablecer esta zona"
-- TRANSLATORS: beside ROUTES_CLICK on the "…" marker's tooltip; the whole route shows until the map closes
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
-- TRANSLATORS: the menu of the world map's round button that hides or shows the route: its title, and the note under its switch
L["ROUTES_MAP_TOGGLE"] = "Ruta y objetivos"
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
-- TRANSLATORS: a choice under WAYPOINTS_SHOWN on the Quest Arrow's menu (no markers on the zone map), and the gray row in the Ignore sub-menu while nothing is ignored
L["ROUTES_MENU_NONE"] = "Ninguno"
-- TRANSLATORS: the Quest Arrow menu's row naming what a right-click on the arrow does
L["ROUTES_MENU_IGNORE_CURRENT"] = "Ignorar objetivos actuales"
-- TRANSLATORS: the Quest Arrow menu's row naming what a middle-click on the arrow does
L["ROUTES_MENU_RESET_ZONE"] = "Restablecer zona actual"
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
L["ROUTES_MENU_SHOWN_FLIGHTS"] = "Rutas de vuelo"
L["ROUTES_MENU_SHOWN_PARTY"] = "Misiones de los miembros del grupo"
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
-- TRANSLATORS: a switch in the Quest Arrow menu's Arrow sub-menu, beside Quest Item Buttons
L["ROUTES_MENU_SHOWN_TARGET_BUTTON"] = "Botones de objetivo"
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
L["ROUTES_GROUP_UP_DESC"] =
	"Donde se reúne tu grupo. La flecha de misión te guía hasta aquí hasta que estén juntos."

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
