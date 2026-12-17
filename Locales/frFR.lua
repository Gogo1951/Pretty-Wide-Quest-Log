local L = LibStub("AceLocale-3.0"):NewLocale("Pretty-Wide-Quest-Log", "frFR")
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
	"Version %s. Les paramètres (y compris l'option pour désactiver ce message) se trouvent dans Options > AddOns > Pretty Wide Quest Log. Cet add-on vous plaît ? Parlez-en à un ami, ajoutez-le à vos favoris sur CurseForge ou mettez-lui une Star sur GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "Par mesure de sécurité, l'interface des options ne peut pas être ouverte en combat."
L["CHAT_KEY_BINDINGS_IN_COMBAT"] =
	"Par mesure de sécurité, les Raccourcis du jeu ne peuvent pas être ouverts en combat."
-- TRANSLATORS: the first %s is the game menu's Options label, the second its Key Bindings label, both from the client
L["KEY_BINDINGS_LOCATION"] = "Ouvrez le menu du jeu, puis %s, puis %s, et cherchez la section Pretty Wide Quest Log."
L["CHAT_QUESTIE_MISSING_FEATURES"] =
	"Sans Questie, il n'y a ni itinéraire de quête ni Flèche de quête, la carte de quêtes en montre moins, et les suites de quêtes ainsi que le total À rendre restent masqués. Activez Questie dans la liste des AddOns pour les voir."
L["CHAT_PREDECESSOR_LOADED"] =
	"Wide Quest Log Plus est aussi activé, et les deux vont se disputer le journal de quêtes. Désactivez Wide Quest Log Plus dans la liste des AddOns, puis rechargez."

--------------------------------------------------------------------------------
-- Options: General Panel
--------------------------------------------------------------------------------

L["OPTIONS_RESET"] = "Réinitialiser"
L["OPTIONS_DESCRIPTION"] =
	"Journal de quêtes large et assistant de quêtes pour monter de niveau : un itinéraire à travers les quêtes que vous choisissez, une flèche vers chaque point de passage, niveau des quêtes, repères, récompenses, suites de quêtes, carte de quête et partage de quêtes avec le groupe. Compatible avec Questie, Spoken, VoiceOver et ElvUI."
L["ENABLE_WELCOME_MESSAGE"] = "Activer le message de bienvenue"
L["ENABLE_WELCOME_MESSAGE_DESCRIPTION"] = "Affiche le message de bienvenue de Pretty Wide Quest Log à la connexion."
L["OPTIONS_FEATURES_HEADER"] = "Fonctionnalités"
L["ENABLE_WIDE_QUEST_LOG"] = "Activer le journal de quêtes large"
L["FEATURE_QUEST_LOG_DESCRIPTION"] =
	"Remplace le journal de quêtes de Blizzard par le journal large, avec la carte à côté. Prend effet après un rechargement."
L["ENABLE_QUALITY_OF_LIFE"] = "Activer le partage de quêtes en groupe"
L["FEATURE_QUALITY_OF_LIFE_SUMMARY"] =
	"Aide votre groupe à prendre vos quêtes. Partage ce que vous prenez, chuchote quand un partage rate quelqu'un, vous dit ce dont les nouveaux membres du groupe ont besoin, et annonce et partage les quêtes de donjon. Le bouton Partager les quêtes d'une zone dans le journal de quêtes fonctionne aussi quand cette option est désactivée."
L["QUEST_TOOLTIPS"] = "Infobulles de quête"
L["ENABLE_QUEST_TOOLTIPS"] = "Activer les Infobulles de quête"
L["FEATURE_QUEST_TOOLTIPS_DESCRIPTION"] =
	"Présente les lignes de quête que Questie ajoute aux infobulles des monstres, des objets interactifs, des objets et des icônes de carte, de la même façon que la Flèche de quête présente un point de passage, avec la progression de votre groupe sous chaque objectif. Désactivez cette option pour voir les lignes de Questie."
L["ENABLE_WAYPOINT_MARKERS"] = "Activer Cartes et objectifs"
L["FEATURE_WAYPOINT_MARKERS_DESCRIPTION"] =
	"Regroupe les icônes de quête de chaque objectif sur la carte de zone en un seul marqueur, un point de passage, là où se trouvent la plupart de ses monstres ou objets, avec un marqueur pour chaque remise de quête. Survolez un marqueur pour voir les icônes qu'il remplace."
L["ENABLE_QUEST_ROUTE"] = "Activer l'Itinéraire de quête"
L["FEATURE_QUEST_ROUTE_DESCRIPTION"] =
	"Trace sur la carte de zone un itinéraire passant par vos marqueurs de points de passage, dans l'ordre où les faire, sous forme de points qui défilent de vous jusqu'à chaque marqueur, tour à tour. Nécessite Cartes et objectifs."
L["ENABLE_QUEST_ARROW"] = "Activer la Flèche de quête"
L["FEATURE_QUEST_ARROW_DESCRIPTION"] =
	"Affiche à l'écran une flèche, la Flèche de quête, qui pointe vers le prochain point de passage de l'itinéraire, avec les quêtes et objectifs à y accomplir. Par défaut, elle se masque en groupe de raid et en instance."
L["FEATURE_QUEST_LOG_RELOAD_PENDING"] =
	"Activer le journal de quêtes large prend effet après un rechargement, proposé à la fermeture de l'interface des options."
L["RELOAD_PROMPT"] = "Pretty Wide Quest Log change de journal de quêtes après un rechargement. Recharger maintenant ?"
L["OPTIONS_KEY_BINDINGS_HEADER"] = "Raccourcis"
L["OPTIONS_KEY_SET"] = "Attribuer une touche"
L["OPTIONS_KEY_SET_DESCRIPTION"] = "Ouvre les Raccourcis du jeu, où Pretty Wide Quest Log a sa propre section."
L["OPTIONS_KEY_BINDING_USE_QUEST_ITEM_DESCRIPTION"] =
	"Utilise l'objet du premier bouton Utiliser l'objet de la Flèche de quête, comme si vous cliquiez dessus, même en combat."
L["OPTIONS_COMMANDS_HEADER"] = "/Commandes"
L["OPTIONS_COMMAND"] = "/pwql"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Ouvre l'interface des options de cet add-on."

--------------------------------------------------------------------------------
-- Options: Wide Quest Log Panels
--------------------------------------------------------------------------------

L["TAB_WIDE_QUEST_LOG"] = "Journal de quêtes large"
L["TAB_QUEST_LOG_DESCRIPTION"] =
	"Remplace le journal de quêtes de Blizzard par un journal large. Vos quêtes y sont classées par zone, avec à côté les détails de la quête sélectionnée et sa carte."
L["QUEST_LOG_SORTING_HEADER"] = "Tri"
L["QUEST_LOG_SORTING_DESCRIPTION"] = "Choisissez l'ordre de vos zones et des quêtes en dessous."
L["QUEST_LOG_ROWS_HEADER"] = "Lignes de quêtes"
L["QUEST_LOG_ROWS_DESCRIPTION"] = "Choisissez ce qu'affiche chaque ligne."
L["TAB_WINDOW_MAP"] = "Fenêtre et carte"
L["QUEST_LOG_WINDOW_MAP_DESCRIPTION"] =
	"Adaptez la taille de la fenêtre et de la carte à votre écran, et choisissez leur comportement."
L["ZONE_ORDER"] = "Ordre des zones"
L["ZONE_ORDER_DESCRIPTION"] = "Change l'ordre des zones dans la liste des quêtes."
L["SORT_AVERAGE_LEVEL_HIGHEST_DEFAULT"] = "Niveau moyen, le plus haut d'abord (par défaut)"
L["SORT_AVERAGE_LEVEL_LOWEST"] = "Niveau moyen, le plus bas d'abord"
L["SORT_ALPHABETICAL"] = "Alphabétique"
L["CURRENT_ZONE_FIRST"] = "Afficher la zone actuelle en premier"
L["CURRENT_ZONE_FIRST_DESCRIPTION"] =
	"Place la zone où vous vous trouvez en haut de la liste, quel que soit l'ordre des zones."
L["ZONE_GAP"] = "Ajouter de l'espace au-dessus des noms de zone"
L["ZONE_GAP_DESCRIPTION"] =
	"Ajoute un peu d'espace au-dessus de chaque nom de zone. Pratique si vos quêtes sont réparties sur de nombreuses zones."
L["QUEST_ORDER"] = "Ordre des quêtes"
L["QUEST_ORDER_DESCRIPTION"] = "Change l'ordre des quêtes sous chaque zone."
L["SORT_LEVEL_HIGHEST_DEFAULT"] = "Niveau, le plus haut d'abord (par défaut)"
L["SORT_LEVEL_LOWEST"] = "Niveau, le plus bas d'abord"
L["COMPLETED_FIRST"] = "Afficher les quêtes terminées en premier"
L["COMPLETED_FIRST_DESCRIPTION"] = "Place en haut de leur zone les quêtes prêtes à être rendues."
L["SHOW_QUEST_LEVELS"] = "Afficher le niveau des quêtes"
-- TRANSLATORS: %s is the level tag for a level 40 dungeon quest, such as [40D], built from QUEST_SUFFIX_DUNGEON
L["SHOW_QUEST_LEVELS_DESCRIPTION"] =
	"Place le niveau et le type de chaque quête devant son nom dans la liste, comme %s pour une quête de donjon de niveau 40."
L["MARK_UNTRACKED"] = "Marquer les quêtes non suivies"
-- TRANSLATORS: each %s is an icon that follows the word it pictures
L["MARK_UNTRACKED_DESCRIPTION"] =
	"Les quêtes suivies perdent leur coche %s, et les quêtes non suivies ont un œil %s à la place. Pratique si vous suivez presque tout."
L["CLOSE_IN_COMBAT"] = "Fermer en début de combat"
L["CLOSE_IN_COMBAT_DESCRIPTION"] =
	"Ferme le journal de quêtes quand un combat commence, pour qu'il ne cache jamais l'action."
L["SLEEK_BORDERS"] = "Bordures noires épurées"
L["SLEEK_BORDERS_DESCRIPTION"] =
	"Donne au journal de quêtes de fines bordures noires et un fond sombre uni, assorti à une interface stylisée avec Leatrix ou similaire."
L["SHOW_OBJECTIVE_AREAS"] = "Afficher les zones d'objectifs"
L["SHOW_OBJECTIVE_AREAS_DESCRIPTION"] =
	"Colore sur la carte à côté du journal de quêtes les endroits où se trouvent les monstres et les objets de chaque objectif, avec une seule icône par zone au lieu d'une sur chaque point d'apparition."
L["NEEDS_QUESTIE_HINT"] = "Activez Questie pour utiliser cette option."
L["SHOW_ZONE_INFO"] = "Afficher les infos de zone"
L["SHOW_ZONE_INFO_DESCRIPTION"] =
	"Liste sous la carte les quêtes d'autres zones que vous pouvez prendre pour la zone affichée, et les objets que demandent les quêtes de cette zone."
L["WINDOW_SCALE"] = "Échelle du journal de quêtes"
L["WINDOW_SCALE_DESCRIPTION"] =
	"Agrandit ou réduit le journal de quêtes. La carte à côté grandit et rétrécit avec lui."
L["MAP_SCALE"] = "Échelle de la carte"
L["MAP_SCALE_DESCRIPTION"] =
	"Agrandit ou réduit la carte à côté du journal de quêtes, en plus de l'échelle du journal de quêtes."
L["RESET_WINDOW"] = "Réinitialiser la fenêtre"
L["RESET_WINDOW_MOVE_DESCRIPTION"] =
	"Remet la hauteur et l'échelle du journal de quêtes, ainsi que l'échelle de la carte, à leurs valeurs par défaut, et ramène la fenêtre à son emplacement de départ."
L["RESET_WINDOW_MOVE_CONFIRM"] =
	"Réinitialiser la hauteur et l'échelle du journal de quêtes, l'échelle de la carte et l'emplacement de la fenêtre à l'écran ?"
L["HANDY_CLICKS_HEADER"] = "Clics pratiques"
L["HANDY_CLICK_TRACK"] = "Maj + clic gauche sur une quête"
L["HANDY_CLICK_TRACK_DESCRIPTION"] = "Suivez-la ou arrêtez de la suivre."
L["HANDY_CLICK_MENU"] = "Clic droit sur une quête"
L["HANDY_CLICK_MENU_DESCRIPTION"] = "Suivez-la, partagez-la ou abandonnez-la."
L["HANDY_CLICK_ID"] = "Clic gauche sur un ID de quête"
L["HANDY_CLICK_ID_DESCRIPTION"] = "Obtenez son lien Wowhead."
L["QUEST_LOG_SUB_PANELS_DESCRIPTION"] =
	"Ses paramètres se trouvent sur les pages sous celle-ci. Cherchez Liste des quêtes, Détails de la quête, Fenêtre et carte, et Dialogue des PNJ."
L["NEEDS_WIDE_QUEST_LOG"] =
	"Journal de quêtes large est désactivé, ces paramètres ne servent donc pas. Son interrupteur se trouve sur la page Journal de quêtes large."
L["TAB_QUEST_LIST"] = "Liste des quêtes"
L["TAB_QUEST_LIST_DESCRIPTION"] = "Vos quêtes, classées par zone sur le côté gauche du journal de quêtes."
L["TAB_QUEST_DETAILS"] = "Détails de la quête"
L["TAB_QUEST_DETAILS_DESCRIPTION"] =
	"Les détails de la quête sélectionnée, sur le parchemin à côté de la liste des quêtes."

--------------------------------------------------------------------------------
-- Options: NPC Dialogue Panel
--------------------------------------------------------------------------------

L["TAB_NPC_DIALOGUE"] = "Dialogue des PNJ"
L["TAB_NPC_DIALOGUE_DESCRIPTION"] =
	"Les fenêtres de donneur de quêtes et de dialogue qu'ouvre un PNJ quand vous lui parlez. Ces paramètres fonctionnent avec ou sans le journal de quêtes large."
L["QUEST_GIVERS_HEADER"] = "Donneurs de quêtes"
L["QUEST_GIVERS_DESCRIPTION"] = "La fenêtre qu'ouvre un donneur de quêtes, où vous acceptez et rendez des quêtes."
L["GIVER_CLEANUP"] = "Fenêtre de donneur de quêtes épurée"
L["GIVER_CLEANUP_DESCRIPTION"] =
	"Met en page le texte de la fenêtre de donneur de quêtes comme celui du journal de quêtes, avec les mêmes titres et le même interligne, et affiche sous la quête son ID, lié à Wowhead."
-- TRANSLATORS: %s is a level tag such as [40D], as in SHOW_QUEST_LEVELS_DESCRIPTION
L["GIVER_LEVELS_DESCRIPTION"] =
	"Ajoute les repères de niveau du journal de quêtes, comme %s, à la liste de quêtes d'un donneur de quêtes."
L["PICK_BEST_REWARD"] = "Choisir la meilleure récompense"
L["PICK_BEST_REWARD_DESCRIPTION"] =
	"Quand vous rendez une quête avec un choix de récompenses, en choisit une avant votre clic. Il prend la première que Pawn considère comme une amélioration, sinon celle qui se vend le plus cher. Cliquez sur une autre pour la prendre à la place."
L["MARK_BEST_REWARD"] = "Marquer la récompense la plus précieuse"
L["MARK_BEST_REWARD_DESCRIPTION"] =
	"Place une pièce d'or sur la récompense qui se vend le plus cher, chez le donneur de quêtes et dans le journal de quêtes."
L["AUTO_ACCEPT"] = "Accepter les quêtes automatiquement"
L["AUTO_ACCEPT_DESCRIPTION"] =
	"Accepte les quêtes que vos paramètres d'Itinéraire de quête vous enverraient prendre. Les quêtes d'escorte, de donjon et les autres que ces paramètres laissent de côté vous attendent toujours. Maintenez Maj en parlant à un donneur de quêtes pour le faire vous-même."
L["AUTO_TURN_IN"] = "Rendre les quêtes automatiquement"
L["AUTO_TURN_IN_DESCRIPTION"] =
	"Rend vos quêtes terminées. Un rendu avec un choix de récompenses attend que vous en choisissiez une. Un rendu qui coûte de l'or vous attend aussi. Maintenez Maj en parlant à un donneur de quêtes pour le faire vous-même."
L["FONT_DIALOGUE_NEEDS_CLEANUP"] =
	"La police fait partie de Fenêtre de donneur de quêtes épurée, qui doit donc être activée."

--------------------------------------------------------------------------------
-- Options: Font Sections
--------------------------------------------------------------------------------

L["FONT_HEADER"] = "Police"
L["FONT_LIST_DESCRIPTION"] = "La police des noms de zone et des quêtes dans la liste des quêtes."
L["FONT_DETAILS_DESCRIPTION"] =
	"La police des détails de la quête, pour le titre, les intertitres et le texte de la quête."
L["FONT_DIALOGUE_DESCRIPTION"] =
	"La police des fenêtres de donneur de quêtes et de dialogue, pour le titre, les intertitres et le texte de la quête."
L["FONT_WINDOW_DESCRIPTION"] = "La police du titre de la fenêtre, du nombre de quêtes et de la ligne À rendre."
L["FONT_FACE"] = "Style de caractères"
L["FONT_FACE_DESCRIPTION"] =
	"Le style des caractères. Par défaut du jeu suit la police du jeu, et tout add-on qui la modifie. Les polices ajoutées via SharedMedia sont aussi proposées."
-- TRANSLATORS: the first choice of both the Typeface (FONT_FACE) and Outline (FONT_OUTLINE) dropdowns
L["FONT_GAME_DEFAULT"] = "Par défaut du jeu"
L["FONT_GAME_STANDARD"] = "Texte standard"
L["FONT_GAME_NAMES"] = "Noms des personnages"
L["FONT_GAME_DAMAGE"] = "Chiffres de dégâts"
L["FONT_SIZE"] = "Taille"
L["FONT_SIZE_DESCRIPTION"] =
	"Agrandit ou réduit le texte, en points par rapport à la taille du jeu. 0 conserve la taille du jeu."
L["FONT_OUTLINE"] = "Contour"
L["FONT_OUTLINE_DESCRIPTION"] =
	"Un contour noir autour de chaque lettre. Par défaut du jeu garde le contour qu'a la police du jeu, quel qu'il soit, et Aucun le retire."
L["FONT_OUTLINE_NONE"] = "Aucun"
L["FONT_OUTLINE_THIN"] = "Fin"
L["FONT_OUTLINE_THICK"] = "Épais"
L["FONT_SHADOW"] = "Ombre du texte"
L["FONT_SHADOW_DESCRIPTION"] =
	"Garde l'ombre portée que la police du jeu a derrière le texte. Désactivez cette option pour retirer l'ombre, ce qui aide une police qui paraît floue ou baveuse."
L["FONT_SLUG"] = "Texte plus net (Slug)"
L["FONT_SLUG_DESCRIPTION"] =
	"Dessine le texte avec le nouveau moteur de rendu Slug de Blizzard, pour des lettres plus nettes à toutes les tailles. Slug ne peut pas dessiner de contour épais ni d'ombre, donc le texte qui a l'un ou l'autre est dessiné comme d'habitude."
L["FONT_RESET"] = "Réinitialiser la police"
L["FONT_RESET_CONFIRM"] =
	"Remettre la police, la taille, le contour, l'ombre et Slug de ce texte à leurs valeurs par défaut ?"
L["FONT_RESET_DESCRIPTION"] = "Remet les paramètres de cette police à leurs valeurs par défaut."

--------------------------------------------------------------------------------
-- Options: Party Quest Sharing Panel
--------------------------------------------------------------------------------

L["TAB_QUALITY_OF_LIFE"] = "Partage de quêtes en groupe"
L["TAB_QUALITY_OF_LIFE_DESCRIPTION"] = "Aide votre groupe à prendre vos quêtes, dans le monde comme dans les donjons."
L["QUEST_SHARING_HEADER"] = "Partage de quêtes"
L["QUEST_SHARING_INTRO"] =
	"Partager les quêtes, sur le nom d'une zone du journal de quêtes, propose ses quêtes à votre groupe, l'une après l'autre."
L["ZONE_SHARE_NEEDS_WIDE_LOG"] =
	"Le bouton Partager les quêtes sur un nom de zone nécessite Journal de quêtes large. Le partage des quêtes de donjon fonctionne sans."
L["SHARE_INTERVAL"] = "Secondes entre les partages"
L["SHARE_INTERVAL_DESCRIPTION"] =
	"Le temps d'attente entre une quête partagée et la suivante, quand vous partagez les quêtes d'une zone ou d'un donjon. Plus il est long, plus votre groupe a le temps d'accepter chacune."
L["SHARE_WHISPERS"] = "Chuchoter quand un partage échoue"
L["SHARE_WHISPERS_DESCRIPTION"] =
	"Quand un membre du groupe est occupé, trop loin ou a un journal de quêtes plein, lui chuchote la quête que vous avez essayé de partager et lui demande de vous la rappeler. Rien n'est envoyé s'il ne remplit pas les conditions de la quête, l'a déjà ou l'a déjà terminée."
L["SHARE_ON_PICK_UP"] = "Partager les quêtes acceptées"
L["SHARE_ON_PICK_UP_DESCRIPTION"] =
	"En groupe, une quête que vous acceptez est partagée avec les membres qui ne l'ont pas encore, et une ligne de discussion indique qui l'a reçue."
-- TRANSLATORS: the first %s is the quest's name, the second the party members' names, joined by LIST_SEPARATOR
L["SHARE_ON_PICK_UP_PRINT"] = "%s partagée avec %s."
L["ZONE_SHARE_OFFERS"] = "Me dire ce qu'il manque aux nouveaux membres du groupe"
L["ZONE_SHARE_OFFERS_DESCRIPTION"] =
	"Quand quelqu'un rejoint votre groupe, vous indique dans le chat combien de vos quêtes de cette zone il n'a pas et que vous pouvez partager, pour que vous puissiez cliquer sur Partager les quêtes. Rien n'est envoyé à personne. Pas dans les donjons ni dans les groupes de raid."
L["ZONE_SHARE_OFFERS_SOUND"] = "Jouer un son"
L["ZONE_SHARE_OFFERS_SOUND_DESCRIPTION"] =
	"Joue une alerte en même temps que le message, pour quand le chat est chargé."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Joue ce son maintenant, que le son soit activé ou non."
L["SAMPLE_EXAMPLE"] = "Exemple"
L["SAMPLE_QUEST_LOADING"] = "Chargement de l'ID de quête : %d"
L["DUNGEON_QUESTS_HEADER"] = "Quêtes de donjon"
L["DUNGEON_QUESTS_INTRO"] =
	"Quand vous entrez dans un donjon avec votre groupe, vos quêtes pour celui-ci sont annoncées et partagées, et la discussion liste celles qui vous manquent."
L["DUNGEON_ANNOUNCE"] = "Annonces automatiques des quêtes de donjon"
L["DUNGEON_ANNOUNCE_DESCRIPTION"] =
	"Indique à votre groupe quelles quêtes il vous reste à faire dans le donjon où vous venez d'entrer, pour que tout le monde sache quoi surveiller. Les quêtes prêtes à être rendues sont omises. Avec Questie, les quêtes dont les objectifs s'y trouvent comptent aussi, quêtes de classe comprises. Rien ne se passe dans un groupe de raid."
L["DUNGEON_SHARE"] = "Partage automatique des quêtes de donjon"
L["DUNGEON_SHARE_DESCRIPTION"] =
	"Partage chaque quête du donjon où vous venez d'entrer avec chaque membre du groupe qui ne l'a pas, au rythme réglé dans Partage de quêtes. Chaque membre les reçoit une fois par donjon, donc quelqu'un qui arrive en retard les reçoit aussi. Commence dès que tout le monde est à portée, immédiatement sur WoW Forever."
L["DUNGEON_MISSED"] = "Quêtes de donjon manquées"
L["DUNGEON_MISSED_DESCRIPTION"] =
	"En entrant dans un donjon, la discussion liste les quêtes pour celui-ci que vous auriez pu prendre mais que vous n'avez pas, une ligne chacune, avec qui la donne, où, et si elle peut être partagée."
-- TRANSLATORS: the heading line above the quest lines; %s is the dungeon
L["DUNGEON_MISSED_QUESTS"] = "Quêtes manquées pour %s"
-- TRANSLATORS: one line per quest: the quest's link, who gives it, then the zone they stand in
L["DUNGEON_MISSED_QUEST"] = "%s disponible auprès de %s (%s)."
-- TRANSLATORS: as DUNGEON_MISSED_QUEST, when the zone isn't known
L["DUNGEON_MISSED_QUEST_NO_ZONE"] = "%s disponible auprès de %s."
-- TRANSLATORS: %s is the quest's line, DUNGEON_MISSED_QUEST or just the quest's link; used when the quest can be shared
L["DUNGEON_MISSED_SHARABLE"] = "%s (Partageable)"

--------------------------------------------------------------------------------
-- Options: Maps & Objectives Panels
--------------------------------------------------------------------------------

L["TAB_MAPS_OBJECTIVES"] = "Cartes et objectifs"
L["TAB_WAYPOINT_MARKERS_DESCRIPTION"] =
	"Un marqueur sur la carte de zone pour chaque objectif et chaque remise de quête, à la place d'un amas d'icônes de quête."
L["MAPS_SUB_PANELS_DESCRIPTION"] =
	"Les paramètres de chaque carte se trouvent sur les pages sous celle-ci. Cherchez Mini-carte, Carte de zone, et Carte du continent et du monde."
L["ROUTES_NEED_QUESTIE"] =
	"Questie est désactivé, il n'y a donc aucun itinéraire à afficher. Activez Questie dans la liste des AddOns."
L["MAPS_NEED_MARKERS"] =
	"Cartes et objectifs est désactivé, ces paramètres ne servent donc pas. Son interrupteur se trouve sur la page Cartes et objectifs."
L["TAB_MINIMAP"] = "Mini-carte"
L["TAB_MINIMAP_DESCRIPTION"] =
	"Les marqueurs de points de passage de l'itinéraire peuvent s'afficher sur la mini-carte, à côté des icônes de Questie."
L["SHOW_MINIMAP_MARKERS"] = "Afficher les marqueurs de points de passage sur la mini-carte"
L["SHOW_MINIMAP_MARKERS_DESCRIPTION"] =
	"Place un petit marqueur sur la mini-carte pour chaque point de passage de l'itinéraire, à côté des icônes de Questie. Survolez-en un pour voir ses quêtes."
L["MINIMAP_MARKER_SIZE_DESCRIPTION"] = "La taille des marqueurs de l'itinéraire sur la mini-carte."
L["TAB_ZONE_MAP"] = "Carte de zone"
L["TAB_ZONE_MAP_DESCRIPTION"] = "La carte d'une zone, où l'itinéraire passe entre ses marqueurs de points de passage."
L["FULL_SIZE_MAP"] = "Ouvrir la carte de zone en grand"
L["FULL_SIZE_MAP_DESCRIPTION"] =
	"Ouvre la carte de zone agrandie, comme le fait son propre bouton d'agrandissement, pour laisser de la place à l'itinéraire. Si vous réduisez la carte, elle s'ouvre de nouveau en grand la fois suivante."
L["HIDE_QUESTIE_ICONS"] = "Masquer les icônes de quête sur l'itinéraire"
L["HIDE_QUESTIE_ICONS_DESCRIPTION"] =
	"Pour ce qui se trouve sur l'itinéraire, masque les icônes de carte de Questie, ainsi que les indicateurs de quête et les zones d'objectif de Blizzard, afin que les marqueurs de l'itinéraire les remplacent. Les icônes estompées de Questie pour les objectifs des membres du groupe sont aussi masquées. Survolez un marqueur pour voir les icônes de Questie."
L["HIDE_PLANNED_MARKERS"] = "Masquer les points de passage pas encore faisables"
L["HIDE_PLANNED_MARKERS_DESCRIPTION"] =
	'Masque les marqueurs des quêtes que vous ne pouvez pas encore prendre, ainsi que de leurs objectifs et rendus, ceux qui indiquent "Après avoir…". L\'itinéraire passe toujours par ces endroits, et chaque marqueur apparaît dès que vous pouvez prendre ou rendre sa quête.'
L["MARKER_SIZE"] = "Taille des marqueurs"
L["MARKER_SIZE_DESCRIPTION"] = "La taille des marqueurs de l'itinéraire sur la carte de zone."
L["MARKER_SIZE_SMALL"] = "Petite"
L["MARKER_SIZE_MEDIUM"] = "Moyenne"
L["MARKER_SIZE_LARGE"] = "Grande"
L["MARKER_SIZE_HUGE"] = "Énorme"
-- TRANSLATORS: a setting on the Zone Map page, and the Quest Arrow menu's row whose sub-menu picks the same thing
L["WAYPOINTS_SHOWN"] = "Afficher sur la carte de zone"
L["WAYPOINTS_SHOWN_DESCRIPTION"] =
	"La part de l'itinéraire que la carte de zone dessine. L'itinéraire complet reste planifié. Après ces points de passage, un marqueur … indique où il continue, et le survoler montre le reste. Cliquer dessus affiche l'itinéraire complet jusqu'à ce que vous fermiez la carte."
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Zone Map page and the Quest Arrow's menu; %d is how many waypoints, 5, 10 or 20
L["WAYPOINTS_SHOWN_NEXT"] = "%d prochains objectifs"
L["WAYPOINTS_SHOWN_ALL"] = "Itinéraire complet"
L["TAB_WIDE_MAP"] = "Carte du continent et du monde"
L["TAB_WIDE_MAP_DESCRIPTION"] =
	"Les cartes qui regroupent de nombreuses zones à la fois, où chaque objectif et chaque remise de quête ont un marqueur plus petit."
L["SHOW_WIDE_MAP_MARKERS"] = "Afficher les marqueurs de points de passage sur les cartes du continent et du monde"
L["SHOW_WIDE_MAP_MARKERS_DESCRIPTION"] =
	"Place un marqueur sur les cartes du continent et du monde pour chaque objectif et chaque remise de quête, à la place des icônes de Questie. Désactivez cette option pour y voir plutôt les icônes de Questie."
L["WIDE_MAP_MARKER_SIZE_DESCRIPTION"] =
	"La taille des marqueurs de l'itinéraire sur les cartes du continent et du monde. Chaque taille y est plus petite que sur la carte de zone, car ces cartes regroupent de nombreuses zones."

--------------------------------------------------------------------------------
-- Options: Quest Route Panel
--------------------------------------------------------------------------------

L["TAB_QUEST_ROUTE"] = "Itinéraire de quête"
L["TAB_QUEST_ROUTE_DESCRIPTION"] =
	"Un itinéraire passant par vos marqueurs de points de passage sur la carte de zone, dans l'ordre où les faire, depuis l'endroit où vous êtes."
L["FEATURE_QUEST_ROUTE_NEEDS_MARKERS"] =
	"L'Itinéraire de quête passe entre les marqueurs de points de passage, il ne s'affiche donc que lorsque Cartes et objectifs est activé."
L["QUEST_ROUTE_OFF_STILL_ARROW"] =
	"L'Itinéraire de quête est désactivé, aucune ligne n'est donc tracée. Ces paramètres choisissent toujours les points de passage de la Flèche de quête."
L["ROUTES_LINE_HEADER"] = "Ligne d'itinéraire"
L["ROUTES_LINE_DESCRIPTION"] = "Les points qui défilent de vous jusqu'à chaque marqueur."
L["LINE_SPEED"] = "Vitesse de la ligne"
L["LINE_SPEED_DESCRIPTION"] = "La vitesse à laquelle les points défilent vers le prochain marqueur."
L["LINE_SPEED_STILL"] = "Immobile"
L["LINE_SPEED_SLOW"] = "Lente"
L["LINE_SPEED_NORMAL"] = "Normale"
L["LINE_SPEED_FAST"] = "Rapide"
L["LINE_OPACITY"] = "Opacité de la ligne"
L["LINE_OPACITY_DESCRIPTION"] = "L'opacité des points ; plus elle est basse, plus la carte transparaît."
-- TRANSLATORS: a popup with an Okay button each time Plan Ahead (PLAN_AHEAD_ZONE) is chosen
L["PREDICTIVE_ROUTES_POPUP"] =
	"Attention ! Anticiper planifie toute la zone à l'avance, donc votre carte peut sembler un peu folle. Mais il y a de la méthode dans cette folie ! Suivez la flèche de quête pour passer moins de temps à courir et plus de temps à gagner de l'expérience. (="
-- TRANSLATORS: the same setting is a switch on the Quest Arrow's menu, labeled ROUTES_MENU_SHOWN_FLIGHTS
L["SHOW_FLIGHT_PATHS"] = "Afficher les trajets aériens non découverts comme objectifs"
L["SHOW_FLIGHT_PATHS_DESCRIPTION"] =
	"Ajoute à l'itinéraire chaque maître de vol de votre zone dont vous n'avez pas encore le trajet aérien, marqué de l'icône de maître de vol. Sur un personnage qui avait déjà des trajets aériens, ouvrez une fois n'importe quelle carte de vol pour que l'itinéraire sache lesquels vous avez ; d'ici là, aucun n'est ajouté."
L["LOCAL_QUEST_RANGE"] = "Rayon de recherche"
L["LOCAL_QUEST_RANGE_DESCRIPTION"] =
	"À combien de mètres de vous un donneur de quête peut se trouver pour compter. En dessous de 400, vous pouvez passer devant un donneur de quête avant que la route ne le repère."
L["LOCAL_ESCORT_QUESTS"] = "Quêtes d'escorte"
L["LOCAL_ESCORT_QUESTS_DESCRIPTION"] =
	"Vous guide vers des quêtes où vous protégez un PNJ en chemin, qui prennent du temps et souvent un groupe."
L["LOCAL_OTHER_ZONE_QUESTS"] = "Quêtes avec des objectifs dans une autre zone"
L["LOCAL_OTHER_ZONE_QUESTS_DESCRIPTION"] =
	"Vous guide vers des quêtes dont un objectif, ou le rendu, se trouve uniquement hors de votre zone, comme une quête qui vous envoie à la ville suivante."
L["LOCAL_QUEST_LEVEL"] = "Niveau de quête minimum"
L["LOCAL_QUEST_LEVEL_DESCRIPTION"] =
	"Les quêtes de plus de ce nombre de niveaux en dessous de vous sont écartées. Aucune limite prend aussi les quêtes grises, autant que Questie en affiche."
L["LOCAL_HIGHEST_QUEST_LEVEL"] = "Niveau de quête maximum"
L["LOCAL_HIGHEST_QUEST_LEVEL_DESCRIPTION"] =
	"Les quêtes de plus de ce nombre de niveaux au-dessus de vous apparaissent en gris sur la carte, avec le niveau auquel elles passent sur la route, pour que la route ne vous envoie pas vers une quête encore trop difficile."
-- TRANSLATORS: %d is a number of levels, 3, 6 or 9, above or below the player's own
L["LOCAL_LEVELS_ABOVE"] = "%d niveaux au-dessus de vous"
-- TRANSLATORS: Highest Quest Level's choice that leaves off every quest above the player's own level
L["LOCAL_LEVELS_YOUR_LEVEL"] = "Votre niveau"
L["LOCAL_LEVELS_BELOW"] = "%d niveaux en dessous de vous"
-- TRANSLATORS: Lowest Quest Level's choice that leaves no quest off for being too low, gray ones included
L["LOCAL_LEVELS_NO_LIMIT"] = "Aucune limite"
-- TRANSLATORS: a section of the Quest Route panel: which quests the route guides you to pick up
L["WHAT_TO_ROUTE_HEADER"] = "Que mettre sur la route"
L["WHAT_TO_ROUTE_DESCRIPTION"] =
	"Les quêtes de votre journal sont toujours sur la route ; ces réglages choisissent les quêtes à prendre vers lesquelles elle vous guide."
L["PLAN_AHEAD_HEADER"] = "Anticiper"
L["PLAN_AHEAD_DESCRIPTION"] = "Jusqu'où la route cherche des quêtes à prendre."
-- TRANSLATORS: Plan Ahead's three choices, also the choices under ROUTES_MENU_ROUTE_HEADER on the Quest Arrow's menu
L["PLAN_AHEAD_YOURS"] = "Mes quêtes seulement"
L["PLAN_AHEAD_YOURS_DESCRIPTION"] = "Seulement les quêtes de votre journal, comme l'ancien add-on QuestHelper."
L["PLAN_AHEAD_NEARBY"] = "Mes quêtes + quêtes à prendre à proximité"
L["PLAN_AHEAD_NEARBY_DESCRIPTION"] = "Les donneurs de quêtes proches de vous, comme points de passage où les prendre."
-- TRANSLATORS: the choice that plans the whole zone ahead
L["PLAN_AHEAD_ZONE"] = "Toutes les quêtes de la zone"
L["PLAN_AHEAD_ZONE_DESCRIPTION"] =
	"Prises, objectifs et rendus dans toute la zone, avec les quêtes suivantes, pour que vous preniez tout pour une partie de la zone avant d'y aller. Les objectifs des quêtes pas encore prises ont un marqueur gris. Anticiper plus loin prend plus de temps à calculer."
L["QUEST_DIFFICULTY_HEADER"] = "Difficulté des quêtes"
L["QUEST_DIFFICULTY_DESCRIPTION"] = "Les niveaux des quêtes vers lesquelles la route vous guide."
L["QUEST_TYPES_HEADER"] = "Types de quêtes à prendre en chemin"
L["QUEST_TYPES_DESCRIPTION"] = "Les types de quêtes vers lesquelles la route vous guide."
-- TRANSLATORS: added to the end of each Quest Types switch's tooltip
L["QUEST_TYPES_UNCHECKED"] = "Non coché, il apparaît quand même sur la carte en gris, avec la raison."
-- TRANSLATORS: Era and Forever call quests with tag 1 Elite; TBC and later call them Group (PICK_UP_GROUP)
L["PICK_UP_ELITE"] = "Quêtes élites"
L["PICK_UP_ELITE_DESCRIPTION"] =
	"Vous guide vers les quêtes élites. Une de votre niveau se fait seul ; une de 4 niveaux au-dessus peut demander un ou deux amis."
L["PICK_UP_GROUP"] = "Quêtes de groupe"
L["PICK_UP_GROUP_DESCRIPTION"] =
	"Vous guide vers des quêtes prévues pour un groupe. Une de votre niveau se fait souvent seul ; une de quelques niveaux au-dessus peut demander un ou deux amis."
L["PICK_UP_PVP"] = "Quêtes JcJ"
L["PICK_UP_PVP_DESCRIPTION"] =
	"Vous guide vers des quêtes où vous affrontez d'autres joueurs, ou qui vous envoient sur un champ de bataille."
L["PICK_UP_DUNGEON"] = "Quêtes de donjon"
-- TRANSLATORS: PICK_UP_DUNGEON on games with heroic dungeons (TBC and later)
L["PICK_UP_DUNGEON_HEROIC"] = "Quêtes de donjon et héroïques"
L["PICK_UP_RAID"] = "Quêtes de raid"
L["PICK_UP_INSTANCE_DESCRIPTION"] = "Vous guide seulement jusqu'à la prise ; les objectifs sont à l'intérieur."
L["ROUTE_FOCUS_HEADER"] = "Priorité de la route"
L["ROUTE_FOCUS_DESCRIPTION"] = "Comment la route choisit et ordonne ce que vous prenez."
L["ROUTE_FOCUS_FASTEST"] = "Le plus rapide"
L["ROUTE_FOCUS_FASTEST_DESCRIPTION"] = "Toutes les quêtes que vos réglages permettent, avec le moins de marche."
-- TRANSLATORS: Experimental: the option is new and may change
L["ROUTE_FOCUS_XP"] = "Le plus d'expérience par heure (expérimental)"
L["ROUTE_FOCUS_XP_DESCRIPTION"] =
	"Laisse de côté les quêtes qui rapportent trop peu pour la marche jusqu'à elles. C'est nouveau, vos retours sont donc les bienvenus."
L["ROUTES_PARTY_HEADER"] = "Groupe"
L["ROUTES_PARTY_DESCRIPTION"] = "Ce que votre groupe ajoute à l'itinéraire."
L["PARTY_QUESTS"] = "Inclure les quêtes des membres du groupe"
L["PARTY_QUESTS_DESCRIPTION"] =
	"En groupe, l'itinéraire et la Flèche de quête prennent aussi en compte les quêtes que les membres de votre groupe ont et pas vous, affichées comme les vôtres. Questie doit être installé des deux côtés pour les partager. Leurs quêtes de donjon sont exclues, car leurs objectifs se trouvent dans le donjon."
L["GROUP_UP"] = "Se regrouper"
L["GROUP_UP_DESCRIPTION"] =
	"En groupe, quand quelqu'un de votre zone n'est plus sur votre mini-carte, la Flèche de quête affiche Se regrouper et pointe vers lui, ou vers le milieu de tout le monde, et la carte du monde marque l'endroit, pour que vous puissiez faire vos quêtes ensemble."

--------------------------------------------------------------------------------
-- Options: Quest Arrow Panel
--------------------------------------------------------------------------------

L["TAB_QUEST_ARROW"] = "Flèche de quête"
L["TAB_QUEST_ARROW_DESCRIPTION"] =
	"Une flèche à l'écran qui pointe vers le prochain point de passage de l'itinéraire, avec ce qu'il y a à y faire. Survolez-la pour son menu."
L["QUEST_ARROW_HEADER"] = "Flèche"
L["QUEST_ARROW_DESCRIPTION"] = "Où se trouve la Flèche de quête et quelle est sa taille."
L["ARROW_SIZE"] = "Taille de la flèche"
L["ARROW_SIZE_DESCRIPTION"] = "La taille de la Flèche de quête, avec le texte en dessous."
L["LOCK_ARROW"] = "Verrouiller la Flèche de quête"
L["LOCK_ARROW_DESCRIPTION"] = "Garde la Flèche de quête à sa place, pour que la faire glisser n'ait aucun effet."
L["RESET_ARROW"] = "Réinitialiser la position de la flèche"
L["RESET_ARROW_DESCRIPTION"] = "Remet la Flèche de quête à sa place de départ, en haut au centre de l'écran."
L["QUEST_ARROW_TEXT_HEADER"] = "Sous la flèche"
L["QUEST_ARROW_TEXT_DESCRIPTION"] = "Ce que la Flèche de quête liste sous elle."
L["SHOW_DISTANCE"] = "Afficher la distance jusqu'au prochain objectif"
-- TRANSLATORS: the first %s is ROUTES_OBJECTIVE_AREA and the second is ROUTES_ARRIVED, as the Quest Arrow shows them
L["SHOW_DISTANCE_DESCRIPTION"] =
	'Indique à combien de mètres se trouve le prochain point de passage. "%s" et "%s" s\'affichent dans tous les cas.'
L["SHOW_ARROW_QUESTS"] = "Afficher les quêtes et objectifs"
L["SHOW_ARROW_QUESTS_DESCRIPTION"] =
	"Liste les quêtes du prochain point de passage, chacune avec ce qu'il reste à y faire."
L["QUESTS_LISTED"] = "Nombre maximal de quêtes listées"
-- TRANSLATORS: %s is ROUTES_MORE_TASKS for 2 quests, as the Quest Arrow shows it
L["QUESTS_LISTED_DESCRIPTION"] =
	'Le nombre maximal de quêtes que la Flèche de quête liste sous elle pour un point de passage. Les suivantes sont comptées sur une ligne à part, comme "%s".'
L["SHOW_ITEM_BUTTONS"] = "Afficher les boutons d'objets de quête"
L["SHOW_ITEM_BUTTONS_DESCRIPTION"] =
	"Place un bouton à côté de chaque quête listée par la Flèche de quête qui a un objet à utiliser, par exemple à lancer, à planter ou à utiliser sur une cible. Cliquez dessus pour utiliser l'objet, ou attribuez une touche à Utiliser l'objet de quête sous Raccourcis sur la page Pretty Wide Quest Log pour utiliser le premier. En combat, les boutons restent où ils sont jusqu'à la fin du combat."
-- TRANSLATORS: the same setting is a switch on the Quest Arrow's menu, labeled ROUTES_MENU_SHOWN_NEXT
L["SHOW_NEXT_OBJECTIVE"] = "Afficher les objectifs suivants"
-- TRANSLATORS: the first %s is ROUTES_OBJECTIVE_AREA and the second is ROUTES_NEXT_OBJECTIVE, as the Quest Arrow shows them
L["SHOW_NEXT_OBJECTIVE_DESCRIPTION"] =
	'Sous "%s", affiche "%s" estompé, avec une petite flèche vers le point de passage suivant et ce qu\'il y a à y faire.'
L["QUEST_ARROW_HIDING_HEADER"] = "Masquage"
L["QUEST_ARROW_HIDING_DESCRIPTION"] = "Quand la Flèche de quête s'écarte."
L["HIDE_IN_RAIDS"] = "Masquer en groupe de raid"
L["HIDE_IN_RAIDS_DESCRIPTION"] = "Masque la Flèche de quête quand vous êtes dans un groupe de raid."
L["HIDE_IN_INSTANCES"] = "Masquer en instance"
L["HIDE_IN_INSTANCES_DESCRIPTION"] =
	"Masque la Flèche de quête dans les donjons, les raids et les champs de bataille."

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Aidez Pretty Wide Quest Log à monter de niveau"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Cet add-on a été créé par des joueurs qui adorent ce jeu et veulent le rendre aussi amusant que possible pour tout le monde. Nous ne demanderons jamais de dons. Notre vraie satisfaction, c'est de savoir que notre travail rend le jeu un peu meilleur pour vous. Si c'est le cas, nous serions ravis de le savoir !"
L["OPTIONS_LEVEL_UP_WAYS"] = "Voici quelques façons de nous aider à toucher plus de joueurs."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Donnez votre avis : Vous avez trouvé un bug ou vous avez une idée ? Dites-le-nous sur Discord. Vos retours nous aident à améliorer l'add-on, et les pull requests sont toujours les bienvenues."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Parlez-en à un ami : Vous connaissez quelqu'un qui pourrait aimer cet add-on ? Parlez-lui-en. Le bouche-à-oreille aide plus de joueurs à découvrir de bons add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Ajoutez-le aux favoris sur CurseForge : Ouvrez le lien CurseForge ci-dessous, connectez-vous et cliquez sur l'étoile sous le bouton de téléchargement. Les favoris aident plus de joueurs à découvrir l'add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Mettez une Star sur GitHub : Ouvrez le lien GitHub ci-dessous, connectez-vous et cliquez sur Star en haut à droite. Les étoiles aident le projet à obtenir davantage d'outils de développement gratuits."
L["OPTIONS_LEVEL_UP_THANKS"] = "Merci d'avoir choisi Pretty Wide Quest Log !"
L["OPTIONS_FEEDBACK"] = "Commentaires et assistance"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Liens de commentaires et d'assistance"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Pour copier un lien, cliquez dans son champ, puis appuyez sur Ctrl+A et Ctrl+C."
L["OPTIONS_VERSION"] = "Version %s"

--------------------------------------------------------------------------------
-- Quest Log Window
--------------------------------------------------------------------------------

-- TRANSLATORS: each QUEST_SUFFIX_* is one letter shown after a quest's level, as in [40D]
L["QUEST_SUFFIX_DUNGEON"] = "D"
L["QUEST_SUFFIX_RAID"] = "R"
L["QUEST_SUFFIX_PVP"] = "J"
L["QUEST_SUFFIX_GROUP"] = "G"
L["QUEST_SUFFIX_ELITE"] = "E"
-- TRANSLATORS: each QUEST_TYPE_* is what the matching QUEST_SUFFIX_* letter above stands for
L["QUEST_TYPE_DUNGEON"] = "donjon"
L["QUEST_TYPE_RAID"] = "raid"
L["QUEST_TYPE_GROUP"] = "groupe"
L["QUEST_TYPE_ELITE"] = "élite"
L["QUEST_TYPE_PVP"] = "JcJ"
-- TRANSLATORS: %s is the QUEST_LEVEL_LEGEND_ENTRY pairs, joined by LIST_SEPARATOR
L["QUEST_LEVEL_LEGEND"] = "Les lettres après le niveau indiquent le type de quête. %s."
-- TRANSLATORS: the first %s is a QUEST_SUFFIX_* letter and the second is its QUEST_TYPE_* word, as in "D dungeon"
L["QUEST_LEVEL_LEGEND_ENTRY"] = "%s %s"
L["QUEST_ID"] = "ID de quête %d"
-- TRANSLATORS: a quest reward choice's tooltip line, under the item; it has the coin that marks the choice worth the most at a vendor
L["REWARD_SELLS_MOST"] = "Se vend le plus cher parmi ces récompenses."
L["REWARD_HONOR"] = "Honneur :"
-- TRANSLATORS: the first %d is this quest's step in its chain and the second is how many steps the chain has
L["QUEST_CHAIN_PROGRESS"] = "Suite de quêtes (%d sur %d)"
-- TRANSLATORS: %s is the time left as the game writes it, such as "3 Hr 12 Min"
L["DAILY_RESET"] = "Les quêtes journalières se réinitialisent dans %s."
-- TRANSLATORS: a row in the menu that opens on hovering a Quest ID; shows the quest's Wowhead address to copy
L["WOWHEAD_LINK_ACTION"] = "Obtenir le lien Wowhead"
L["WOWHEAD_LINK_COPY"] = "Appuyez sur Ctrl+C (Cmd+C sur Mac) pour copier le lien Wowhead."
-- TRANSLATORS: in the quest list's place while the search box over it matches no quest
L["QUEST_LOG_SEARCH_NONE"] = "Aucune quête ne correspond."
L["QUEST_MENU_LEAVE_OFF_ROUTE"] = "Laisser hors de l'itinéraire"
L["HIDE_MAP"] = "Masquer la carte"
-- TRANSLATORS: a menu row, beside ROUTES_CLICK_LEFT on a quest giver on the quest log's map, and on a world map marker with one quest to pick up; hides the quest from the maps and the route
L["HIDE_QUEST"] = "Masquer la quête"
-- TRANSLATORS: a world map marker's menu row when the marker has several quests to pick up; %s is a quest's name
L["HIDE_QUEST_NAMED"] = "Masquer %s"
-- TRANSLATORS: a row in the quest log map's zone menu and the world map button's menu; brings back the zone's quests hidden with HIDE_QUEST
L["RESTORE_HIDDEN_QUESTS"] = "Restaurer les quêtes masquées"
L["ZONE_INFO_QUESTS"] = "Quêtes à prendre"
-- TRANSLATORS: Zone Info's Quests to Pick Up heading; %s is the zone the box shows, from the client
L["ZONE_INFO_QUESTS_OUTSIDE"] = "Quêtes à prendre hors de %s"
L["ZONE_INFO_ITEMS"] = "À apporter"
-- TRANSLATORS: Zone Info's Things to Bring heading; %s is the zone the box shows, from the client
L["ZONE_INFO_ITEMS_TO"] = "À apporter pour %s"
L["ZONE_INFO_BACK"] = "Retour à la quête"
-- TRANSLATORS: the header of the menu that opens from the zone's name over the quest log's map
L["ZONE_INFO_MENU_TITLE"] = "Carte"
L["ZONE_INFO_ASK"] = "Demander un partage"
L["ZONE_INFO_ASK_DESCRIPTION"] =
	"Écrit dans votre fenêtre de discussion les quêtes d'ici que les joueurs peuvent partager, sur le canal 4 (Recherche de groupe) si vous y êtes. Rien n'est envoyé avant que vous appuyiez sur Entrée."
-- TRANSLATORS: %s is quest links, or names in brackets, joined by LIST_SEPARATOR; it's written into the chat box, never sent
L["ZONE_INFO_ASK_MESSAGE"] = "Quelqu'un peut partager %s ?"
-- TRANSLATORS: %s is a quest giver's name
L["ZONE_INFO_GIVER"] = "Donnée par %s"
-- TRANSLATORS: where a quest giver stands: map coordinates ("55,52"), then the zone
L["ZONE_INFO_GIVER_PLACE"] = "%s (%s)"
L["ZONE_INFO_SHAREABLE"] = "Partageable"
L["ZONE_INFO_NOT_SHAREABLE"] = "Non partageable"
-- TRANSLATORS: an item tooltip's heading after "PWQL //"; the quests that need the item are listed under it
L["ZONE_INFO_NEEDED_FOR"] = "Requis pour"
L["ZONE_INFO_LINK_ITEM"] = "Lier dans la discussion"
L["ZONE_INFO_IN_BAGS"] = "Dans vos sacs"
L["ZONE_INFO_IN_BANK"] = "Dans votre banque"
L["ZONE_INFO_MENU_QUEST"] = "Cette quête"
L["ZONE_INFO_MENU_HERE"] = "Où vous êtes"
L["ZONE_INFO_MENU_LOG"] = "Vos quêtes"
L["ZONE_INFO_MENU_AVAILABLE"] = "Le plus de quêtes pour vous"
L["ZONE_INFO_NO_QUESTS"] = "Aucune quête d'une autre zone à prendre pour ici."
L["ZONE_INFO_NO_ITEMS"] = "Rien à acheter ni à apporter."
L["ZONE_INFO_WORKING"] = "Lecture des quêtes..."
-- TRANSLATORS: %d is the item's ID, shown until the client has loaded the item's name
L["ZONE_INFO_ITEM_LOADING"] = "Chargement de l'ID d'objet : %d"
L["ZONE_INFO_NEEDS_QUESTIE"] = "Activez Questie pour voir ce qu'il y a ici."
-- TRANSLATORS: %s is an amount of experience with its thousands separators, such as "12,345"
L["TURN_IN_XP"] = "%s XP"
-- TRANSLATORS: the Turn-In line's XP with its share of the player's current level; %s is the XP as in TURN_IN_XP, %d the whole percent, and %% a literal percent sign
L["TURN_IN_XP_LEVEL_SHARE"] = "%s XP (%d %% d'un niveau)"
L["TURN_IN_SEPARATOR"] = " / "
-- TRANSLATORS: %s is TURN_IN_XP and the money, joined by TURN_IN_SEPARATOR, such as "12,345 XP / 5g 12s"
L["TURN_IN_SUMMARY"] = "À rendre : %s"
L["TURN_IN_TOOLTIP"] = "Prête à être rendue"
-- TRANSLATORS: a row in the menu that opens on hovering the quest log's resize grip, beside ROUTES_CLICK_DRAG
L["RESIZE_ACTION"] = "Redimensionner le journal de quêtes"
-- TRANSLATORS: on a zone name in the quest log; the first %d is how many of the zone's quests are ready to turn in, the second all its quests
L["ZONE_READY_COUNT"] = "%d / %d"

--------------------------------------------------------------------------------
-- Zone Sharing
--------------------------------------------------------------------------------

L["SHARE_QUESTS"] = "Partager les quêtes"
L["SHARE_ZONE_QUESTS_TOOLTIP"] =
	"Propose à votre groupe les quêtes de cette zone que le jeu vous laisse partager et qu'il manque encore à quelqu'un, une toutes les %d secondes."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_ONE"] = "Partage de 1 quête de %s."
-- TRANSLATORS: %d is how many quests, %s is the zone, and the last %d is the seconds between shares
L["CHAT_SHARING_ZONE"] = "Partage de %d quêtes de %s, une toutes les %d secondes."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_NONE"] = "Aucune de vos quêtes de %s ne peut être partagée."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_PARTY_HAS"] = "Votre groupe a déjà toutes vos quêtes de %s."
-- TRANSLATORS: %s is the zone; printed when new party members are missing 1 of your quests there
L["CHAT_ZONE_SHARE_NOTICE_ONE"] = "Vous avez 1 quête partageable de %s dont votre groupe pourrait avoir besoin."
-- TRANSLATORS: %d is how many quests, %s is the zone; printed when new party members are missing them
L["CHAT_ZONE_SHARE_NOTICE"] = "Vous avez %d quêtes partageables de %s dont votre groupe pourrait avoir besoin."

--------------------------------------------------------------------------------
-- Waypoint Markers, Quest Route and the Quest Arrow
--------------------------------------------------------------------------------

L["ROUTES_ARRIVED"] = "Vous y êtes"
-- TRANSLATORS: where the Quest Arrow would be while its waypoint is on another continent
L["ROUTES_OTHER_MAP"] = "Point de passage sur un autre continent"
L["ROUTES_OBJECTIVE_AREA"] = "Zone d'objectif actuelle"
L["ROUTES_DUNGEON_OBJECTIVES"] = "Objectifs du donjon"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when an objective there can be done nowhere else on the route
L["ROUTES_AREA_FINISH"] = "Terminez ici avant de continuer"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when the route passes more of these mobs or objects later
L["ROUTES_AREA_MORE"] = "D'autres comme ceux-ci plus loin sur l'itinéraire"
-- TRANSLATORS: heads the one line under the Quest Arrow's list naming where the route goes after this area
L["ROUTES_NEXT_OBJECTIVE"] = "Objectif suivant"
-- TRANSLATORS: heads the dimmed objectives the player is passing through, planned for later on the route
L["ROUTES_WHILE_HERE"] = "Tant que vous êtes là"
-- TRANSLATORS: heads the quests on a ticking clock under the Quest Arrow, a quest timer or an item that runs out
L["ROUTES_TIMED_QUESTS"] = "Quêtes chronométrées"
-- TRANSLATORS: printed to chat after "PWQL //" when a timed quest has 5 minutes left; %s is the quest's link
L["TIMER_WARNING_FIVE"] = "Il reste 5 minutes pour %s."
-- TRANSLATORS: as TIMER_WARNING_FIVE, at 1 minute left
L["TIMER_WARNING_ONE"] = "Il reste 1 minute pour %s."
-- TRANSLATORS: %d is a distance in yards
L["ROUTES_YARDS"] = "%d mètres"
-- TRANSLATORS: ROUTES_YARDS for a distance of exactly 1
L["ROUTES_YARD"] = "%d mètre"
-- TRANSLATORS: %d is how many more quests the Quest Arrow has at this waypoint than it lists
L["ROUTES_MORE_TASKS"] = "+%d de plus ici"
L["ROUTES_TURN_IN"] = "Rendre la quête"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_TURN_IN_QUEST"] = "Rendre %s"
-- TRANSLATORS: as ROUTES_TURN_IN_QUEST, for a turn-in planned ahead on the route, one that can't be handed in yet
L["ROUTES_FUTURE_TURN_IN_QUEST"] = "Rendre %s une fois terminée"
L["ROUTES_PICK_UP"] = "Prendre la quête"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_PICK_UP_QUEST"] = "Prendre %s"
L["ROUTES_FLIGHT_PATH"] = "Obtenir le trajet aérien"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_FLIGHT_PATH_FROM"] = "Obtenir le trajet aérien auprès de %s"
-- TRANSLATORS: first %s is the flight master's name, such as "Omusa Thunderhorn"; second is where the flight lands, as the flight map names it, such as "Camp Taurajo"
L["ROUTES_FLY_FROM"] = "Parlez à %s pour voler vers %s"
-- TRANSLATORS: %s is where a city's gate leads, the zone around it or the city itself, such as "Durotar" or "Orgrimmar"
L["ROUTES_EXIT_TO"] = "Allez vers %s"
-- TRANSLATORS: under a quest to pick up on the world map, why the route doesn't go there
L["ROUTES_OFF_ROUTE_ESCORT"] = "Quête d'escorte, hors de la route"
L["ROUTES_OFF_ROUTE_ELSEWHERE"] = "Mène à une autre zone, hors de la route"
L["ROUTES_OFF_ROUTE_DUNGEON"] = "Quête de donjon, hors de la route"
L["ROUTES_OFF_ROUTE_RAID"] = "Quête de raid, hors de la route"
L["ROUTES_OFF_ROUTE_LOG_FULL"] = "Journal de quêtes plein, hors de la route"
L["ROUTES_OFF_ROUTE_FAR"] = "Au-delà de la portée de recherche, hors de la route"
L["ROUTES_OFF_ROUTE_ELITE"] = "Quête élite, hors de la route"
L["ROUTES_OFF_ROUTE_GROUP"] = "Quête de groupe, hors de la route"
L["ROUTES_OFF_ROUTE_PVP"] = "Quête JcJ, hors de la route"
-- TRANSLATORS: %d is the player level at which the quest goes on the route
L["ROUTES_OFF_ROUTE_LEVEL"] = "Sur la route au niveau %d"
L["ROUTES_OFF_ROUTE_XP"] = "Peu d'expérience pour la marche, hors de la route"
-- TRANSLATORS: under a quest to pick up on the map of a zone you are not in; a right-click puts it on the route for when you get there
L["ROUTES_OFF_ROUTE_ZONE"] = "Autre zone, pas encore sur l'itinéraire"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"; over a quest's objectives planned before it's picked up
L["ROUTES_AFTER_PICK_UP"] = "Après avoir pris %s"
-- TRANSLATORS: %s is the quest's title with its level; under a quest to pick up once another is turned in
L["ROUTES_AFTER_TURN_IN"] = "Après avoir rendu %s"
-- TRANSLATORS: as ROUTES_AFTER_PICK_UP, for a party member's quest planned ahead, one you don't have
L["ROUTES_AFTER_PARTY_PICK_UP"] = "Après que votre groupe a pris %s"
-- TRANSLATORS: as ROUTES_AFTER_TURN_IN, for a party member's quest
L["ROUTES_AFTER_PARTY_TURN_IN"] = "Après que votre groupe a rendu %s"
L["ROUTES_CORPSE"] = "Retournez à votre cadavre"
-- TRANSLATORS: heads the list of NPCs, mobs and objects found at a route waypoint
L["ROUTES_LOOK_FOR"] = "Cherchez"
-- TRANSLATORS: the title of a map marker's menu when every quest at the waypoint is a pick-up, or every one a turn-in; Future is one that can't be done yet
L["ROUTES_GROUP_PICK_UP"] = "Quête à prendre"
L["ROUTES_GROUP_FUTURE_PICK_UP"] = "Quête à prendre plus tard"
L["ROUTES_GROUP_TURN_IN"] = "Quête à rendre"
L["ROUTES_GROUP_FUTURE_TURN_IN"] = "Quête à rendre plus tard"
-- TRANSLATORS: %s is who to find at the waypoint, such as "Captain Grayson"
L["ROUTES_LOOK_FOR_NAMED"] = "Cherchez %s"
-- TRANSLATORS: the title of the "…" marker's tooltip where the zone map stops drawing the route; in ROUTES_MORE_WAYPOINTS, %d is how many waypoints it hides
L["ROUTES_MORE_WAYPOINT"] = "1 point de passage de plus"
L["ROUTES_MORE_WAYPOINTS"] = "%d points de passage de plus"
L["ROUTES_MORE_WAYPOINTS_DESCRIPTION"] =
	"Le reste de l'itinéraire, affiché tant que vous survolez. Le réglage Afficher sur la carte de zone, sous Carte de zone dans l'interface des options, règle combien la carte en dessine."
L["ROUTES_CLICK_DRAG"] = "Glisser"
L["ROUTES_CLICK_RIGHT"] = "Clic droit"
L["ROUTES_CLICK_LEFT"] = "Clic gauche"
L["ROUTES_CLICK_MIDDLE"] = "Clic milieu"
L["ROUTES_CLICK"] = "Clic"
-- TRANSLATORS: beside ROUTES_CLICK, or the bound key, on a Quest Arrow item button's tooltip
L["ROUTES_CLICK_USE_ITEM"] = "Utiliser l'objet"
-- TRANSLATORS: the title of a Quest Arrow target button's tooltip; %s is the mob a click targets
L["ROUTES_TARGET_TIP"] = "Cibler %s"
-- TRANSLATORS: the key binding's name in the game's Key Bindings list, under the add-on's name
L["BINDING_USE_QUEST_ITEM"] = "Utiliser l'objet de quête"
L["ROUTES_DRAG_MOVE"] = "Déplacer la Flèche de quête"
L["ROUTES_RIGHT_CLICK_IGNORE_WAYPOINT"] = "Ignorer ce point de passage"
-- TRANSLATORS: right-clicking a map marker for one objective, which leaves it off the route or puts it back
L["ROUTES_RIGHT_CLICK_IGNORE"] = "Ignorer cet objectif"
L["ROUTES_RIGHT_CLICK_UNIGNORE"] = "Rétablir sur l'itinéraire"
-- TRANSLATORS: beside ROUTES_CLICK or ROUTES_CLICK_RIGHT, on Zone Info and on a map marker for a quest to pick up; puts the quest on the route
L["ROUTES_ADD_TO_ROUTE"] = "Ajouter à l'itinéraire"
-- TRANSLATORS: as ROUTES_ADD_TO_ROUTE, for a quest to pick up already put on the route; takes it back off
L["ROUTES_TAKE_OFF_ROUTE"] = "Retirer de l'itinéraire"
L["ROUTES_MIDDLE_CLICK_RESET_ZONE"] = "Réinitialiser cette zone"
-- TRANSLATORS: beside ROUTES_CLICK on the "…" marker's tooltip; the whole route shows until the map closes
L["ROUTES_CLICK_SHOW_ROUTE"] = "Afficher l'itinéraire complet"
-- TRANSLATORS: the rows of a zone's list on the continent and world maps, each with how many quests to pick up there have that level color (as WoW colors quests by level) on the right
L["ROUTES_ZONE_AVAILABLE_RED"] = "Quêtes rouges disponibles"
L["ROUTES_ZONE_AVAILABLE_ORANGE"] = "Quêtes orange disponibles"
L["ROUTES_ZONE_AVAILABLE_YELLOW"] = "Quêtes jaunes disponibles"
L["ROUTES_ZONE_AVAILABLE_GREEN"] = "Quêtes vertes disponibles"
L["ROUTES_ZONE_AVAILABLE_GRAY"] = "Quêtes grises disponibles"
-- TRANSLATORS: the zone menu's row counting the group, dungeon and raid quests to pick up, on the continent and world maps
L["ROUTES_ZONE_AVAILABLE_GROUP"] = "Quêtes de groupe, de donjon et de raid disponibles"
-- TRANSLATORS: the heading over the player's objectives in a zone, on the continent and world maps
L["ROUTES_ZONE_OBJECTIVES"] = "Objectifs actuels"
-- TRANSLATORS: under a zone's objectives, past the first few; %d is how many more it holds
L["ROUTES_ZONE_MORE"] = "+%d de plus"
-- TRANSLATORS: %s is one or more quest links or waypoint names, joined by LIST_SEPARATOR
L["ROUTES_SKIPPED"] = "L'itinéraire ignore %s jusqu'à ce que vous réinitialisiez la zone."
-- TRANSLATORS: the heading line when several are ignored at once; each follows on its own line
L["ROUTES_SKIPPED_LIST"] = "L'itinéraire ignore les éléments suivants jusqu'à ce que vous réinitialisiez la zone."
-- TRANSLATORS: on the world map while the route is planned again after clicks on its markers
L["ROUTES_REROUTING"] = "Recalcul de l'itinéraire..."
-- TRANSLATORS: the menu of the world map's round button that hides or shows the route: its title, and the note under its switch
L["ROUTES_MAP_TOGGLE"] = "Itinéraire et objectifs"
L["ROUTES_MAP_TOGGLE_NOTE"] = "Quand ils sont masqués, les icônes de Questie s'affichent à la place."
-- TRANSLATORS: a switch in the menu of the world map's route button, on a zone's map; ROUTES_MENU_ON or ROUTES_MENU_OFF beside it
L["ROUTES_MAP_ZONE_MAPS"] = "Cartes de zone"
-- TRANSLATORS: the same switch on a continent's or the world's map
L["ROUTES_MAP_WORLD_MAPS"] = "Cartes de continent et du monde"
L["ROUTES_ZONE_RESET"] = "Zone réinitialisée. Les objectifs ignorés ici sont de retour sur l'itinéraire."
L["ROUTES_GROUP_LEFT_CLEARED"] =
	"Vous avez quitté le groupe. Les objectifs de groupe et membres ignorés sont de retour sur l'itinéraire."
-- TRANSLATORS: %s is a party member's name, or a list of them
L["ROUTES_MEMBER_LEFT_CLEARED"] =
	"%s a quitté le groupe. Les objectifs ignorés correspondants sont de retour sur l'itinéraire."
-- TRANSLATORS: rows on the Quest Arrow's menu that each open a sub-menu of its switches
L["ROUTES_MENU_SECTION_ROUTE"] = "Planifier"
L["ROUTES_MENU_SECTION_SHOW"] = "Flèche"
-- TRANSLATORS: the label over the switches under the Plan Ahead choices, in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_SECTION_ALSO_ROUTE"] = "Inclure aussi"
-- TRANSLATORS: the Quest Arrow menu's row that opens its ignore list, with how many are ignored once any are
L["ROUTES_MENU_IGNORED"] = "Ignorer"
-- TRANSLATORS: the label over the Plan Ahead choices in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_ROUTE_HEADER"] = "Itinéraire"
-- TRANSLATORS: a switch in the Quest Arrow menu's Arrow sub-menu: the dimmed Next Objective line under the arrow
L["ROUTES_MENU_SHOWN_NEXT"] = "Objectifs suivants"
-- TRANSLATORS: a choice under WAYPOINTS_SHOWN on the Quest Arrow's menu (no markers on the zone map), and the gray row in the Ignore sub-menu while nothing is ignored
L["ROUTES_MENU_NONE"] = "Aucun"
-- TRANSLATORS: the Quest Arrow menu's row naming what a right-click on the arrow does
L["ROUTES_MENU_IGNORE_CURRENT"] = "Ignorer les objectifs actuels"
-- TRANSLATORS: the Quest Arrow menu's row naming what a middle-click on the arrow does
L["ROUTES_MENU_RESET_ZONE"] = "Réinitialiser la zone actuelle"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_TURN_IN"] = "Remise de %s"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_PICK_UP"] = "Prise de %s"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_MENU_FLIGHT_PATH"] = "Trajet aérien de %s"
-- TRANSLATORS: %s is where the flight lands, such as "Camp Taurajo"
L["ROUTES_MENU_FLY"] = "Vol vers %s"
-- TRANSLATORS: %s is where a city's gate leads, such as "Durotar"
L["ROUTES_MENU_EXIT"] = "Chemin vers %s"
L["ROUTES_MENU_SHOWN_FLIGHTS"] = "Trajets aériens"
L["ROUTES_MENU_SHOWN_PARTY"] = "Quêtes des membres du groupe"
L["ROUTES_MENU_ON"] = "Activé"
L["ROUTES_MENU_OFF"] = "Désactivé"
-- TRANSLATORS: beside Arrow on the Quest Arrow's menu, how many of its switches are on; %d is the count
L["ROUTES_MENU_COUNT_ON"] = "%d activés"
-- TRANSLATORS: the same, for the switches that are off
L["ROUTES_MENU_COUNT_OFF"] = "%d désactivés"
L["ROUTES_MENU_OUT_OF_ZONE"] = "Hors de la zone"
L["ROUTES_MENU_NO_QUESTIE"] = "Sans Questie"
L["ROUTES_MENU_OFFLINE"] = "Hors ligne"
L["ROUTES_MENU_SHOWN_DISTANCE"] = "Distance jusqu'au prochain objectif"
L["ROUTES_MENU_SHOWN_QUESTS"] = "Quêtes et objectifs"
L["ROUTES_MENU_SHOWN_ITEM_BUTTONS"] = "Boutons d'objets de quête"
-- TRANSLATORS: a switch in the Quest Arrow menu's Arrow sub-menu, beside Quest Item Buttons
L["ROUTES_MENU_SHOWN_TARGET_BUTTON"] = "Boutons de ciblage"
L["ROUTES_MENU_OPTIONS"] = "Afficher les options"
-- TRANSLATORS: printed after "PWQL //" when nothing is left on the route in a zone; %s is the zone
L["ROUTES_ZONE_DONE"] = "%s est terminée. Prenez d'autres quêtes pour que l'itinéraire continue."
-- TRANSLATORS: under the Quest Arrow when only turn-ins are left, all in the town the Hearthstone goes to; %s is that town
L["ROUTES_HEARTH_TO"] = "Pierre de foyer vers %s"
-- TRANSLATORS: %s is a party member's name; On or Off shows beside it
L["ROUTES_MENU_MEMBER_OBJECTIVES"] = "Objectifs de %s"
-- TRANSLATORS: the first %s is an objective or ROUTES_MENU_TURN_IN, the second a quest link
L["ROUTES_IGNORED"] = "L'itinéraire ignore %s pour %s jusqu'à ce que vous réinitialisiez la zone."
-- TRANSLATORS: as ROUTES_IGNORED, for a party member's objective, a quest the player doesn't have
L["ROUTES_IGNORED_PARTY"] =
	"L'itinéraire ignore %s pour %s jusqu'à ce que les membres du groupe qui l'ont quittent le groupe."
-- TRANSLATORS: %s is an objective or ROUTES_MENU_TURN_IN
L["ROUTES_UNIGNORED"] = "%s est de retour sur l'itinéraire."
-- TRANSLATORS: %s is a quest link
L["ROUTES_ADDED"] = "%s est sur l'itinéraire jusqu'à ce que vous réinitialisiez la zone."
-- TRANSLATORS: %s is a quest link
L["ROUTES_REMOVED"] = "%s n'est plus sur l'itinéraire."
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_IGNORED"] = "Les objectifs de %s sont retirés de l'itinéraire."
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_INCLUDED"] = "Les objectifs de %s sont de retour sur l'itinéraire."
-- TRANSLATORS: on the Quest Arrow and the world map's marker, while it points to where to join up with your party
L["ROUTES_GROUP_UP"] = "Se regrouper"
-- TRANSLATORS: under ROUTES_GROUP_UP in the menu of its marker on the world map
L["ROUTES_GROUP_UP_DESC"] =
	"Là où votre groupe se retrouve. La flèche de quête vous y mène jusqu'à ce que vous soyez réunis."

--------------------------------------------------------------------------------
-- Messages to Other Players
--------------------------------------------------------------------------------

--[[
	TRANSLATORS: every line in this section is sent to other players in chat, 255 bytes at most, with no closing period;
	each %s is a quest link or a list of them,
	and each %d is how many quests
]]
L["WHISPER_SHARE_FAILED"] =
	"J'ai essayé de partager %s avec toi, mais ça n'a pas marché. Si la quête t'intéresse, fais-moi signe quand tu peux et je te la repartage"
L["WHISPER_SHARE_FAILED_AGAIN"] = "Pareil pour %s"
L["DUNGEON_QUESTS_ANNOUNCE"] = "J'ai %d quêtes à faire ici. %s"
L["DUNGEON_QUESTS_ANNOUNCE_ONE"] = "J'ai 1 quête à faire ici. %s"
L["DUNGEON_QUESTS_ANNOUNCE_CONTINUED"] = "J'ai d'autres quêtes à faire ici. %s"

--------------------------------------------------------------------------------
-- Questie Tracking
--------------------------------------------------------------------------------

-- TRANSLATORS: %s is a quest link, or the quest's name or ID when there's no link
L["QUESTIE_CANNOT_SHOW"] =
	"Le suivi de Questie ne peut pas afficher %s, car la quête est absente de la base de données de Questie."
L["QUESTIE_CANNOT_TRACK"] = "Questie ne peut pas encore suivre cette quête."
