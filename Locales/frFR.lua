local L = LibStub("AceLocale-3.0"):NewLocale("Pretty-Wide-Quest-Log", "frFR")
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
L["WIDE_QUEST_LOG"] = "Journal de quêtes large"
L["FEATURE_WIDE_QUEST_LOG_DESCRIPTION"] =
	"Remplace le journal de quêtes de Blizzard par le journal large, avec la carte à côté. Prend effet après un rechargement."
L["SHOW_EXPAND_ALL"] = "Afficher le bouton pour tout développer ou réduire"
L["SHOW_EXPAND_ALL_DESCRIPTION"] =
	"Ajoute à côté du champ de recherche du journal de quêtes un bouton qui ouvre ou ferme toutes les zones à la fois."
-- TRANSLATORS: the button SHOW_EXPAND_ALL adds to the quest log; opens every zone in the quest list, or closes them all
L["QUEST_LOG_EXPAND_ALL"] = "Tout développer"
L["QUEST_LOG_COLLAPSE_ALL"] = "Tout réduire"
-- TRANSLATORS: a switch on the main page
L["QUEST_ROUTE"] = "Itinéraire de quête"
L["QUEST_ARROW"] = "Flèche de quête"
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["AUTOMATION"] = "Automatisation"
L["FEATURE_AUTOMATION_DESCRIPTION"] =
	"Accepte les quêtes, les rend et choisit les récompenses pour vous, selon les réglages d'Automatisation. Désactivé, chaque clic vous revient."
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["GROUP_QUESTING"] = "Quêtes en groupe"
L["FEATURE_GROUP_QUESTING_DESCRIPTION"] =
	"Partager, annoncer et faire des quêtes ensemble, selon les réglages de Quêtes en groupe."
-- TRANSLATORS: the page's name in the list of pages; TAB_QUESTS_TITLE is the title at its top
L["TAB_QUESTS"] = "Quêtes"
L["TAB_QUESTS_TITLE"] = "Quêtes à prendre"
L["QUEST_LEVELS_HEADER"] = "Niveaux des quêtes"
-- TRANSLATORS: the first %d is your level, then the lowest and the highest quest level that show
L["QUEST_LEVELS_RANGE"] = "Au niveau %d, cela donne les quêtes du niveau %d au niveau %d."
L["YOUR_ROUTE_HEADER"] = "Votre itinéraire"
L["TAB_MAPS"] = "Cartes"
L["ZONE_MAP_HEADER"] = "Carte de zone"
L["OTHER_MAPS_HEADER"] = "Autres cartes"
L["TAB_AUTOMATION_DESCRIPTION"] = "Ce sur quoi l'add-on clique pour vous."
L["ENABLE_AUTOMATION"] = "Activer l'Automatisation"
L["ENABLE_AUTOMATION_DESCRIPTION"] = "Désactivé, chaque clic vous revient. Vos choix en dessous sont conservés."
L["AUTOMATION_HOLD_SHIFT"] = "Maintenez Maj en parlant à un donneur de quêtes pour le faire vous-même."
L["TAB_GROUP_QUESTING_DESCRIPTION"] = "Faire des quêtes entre amis."
L["ENABLE_GROUP_QUESTING"] = "Activer les Quêtes en groupe"
L["ENABLE_GROUP_QUESTING_DESCRIPTION"] = "Active ou désactive tout ce qui se trouve sur cette page."
L["QUEST_TOOLTIPS"] = "Infobulles de quête"
L["FEATURE_QUEST_TOOLTIPS_DESCRIPTION"] =
	"Présente les lignes de quête que Questie ajoute aux infobulles des monstres, des objets interactifs, des objets et des icônes de carte, de la même façon que la Flèche de quête présente un point de passage, avec la progression de votre groupe sous chaque objectif. Désactivez cette option pour voir les lignes de Questie."
-- TRANSLATORS: Maps is the page named TAB_MAPS
L["FEATURE_QUEST_ROUTE_DESCRIPTION"] =
	"Un marqueur pour chaque objectif, reliés en un itinéraire dans l'ordre où les faire. L'endroit où il s'affiche se choisit dans Cartes."
L["FEATURE_QUEST_ARROW_DESCRIPTION"] =
	"Affiche à l'écran une flèche, la Flèche de quête, qui pointe vers le prochain point de passage de l'itinéraire, avec les quêtes et objectifs à y accomplir. Par défaut, elle se masque en groupe de raid et en instance. Tant qu'elle est activée, elle masque le suivi des quêtes de Blizzard."
L["RELOAD_PROMPT"] = "Pretty Wide Quest Log change de journal de quêtes après un rechargement. Recharger maintenant ?"
L["OPTIONS_KEY_BINDINGS_HEADER"] = "Raccourcis"
L["OPTIONS_KEY_SET"] = "Attribuer une touche"
L["OPTIONS_KEY_SET_DESCRIPTION"] = "Ouvre les Raccourcis du jeu, où Pretty Wide Quest Log a sa propre section."

--------------------------------------------------------------------------------
-- Options: Automation Panel
--------------------------------------------------------------------------------

L["PICK_BEST_REWARD"] = "Choisir la meilleure récompense"
L["PICK_BEST_REWARD_DESCRIPTION"] =
	"Choisit l'amélioration de Pawn si vous utilisez Pawn, sinon la récompense qui se vend le plus cher. Cliquez sur une autre pour la prendre à la place."
L["AUTO_ACCEPT"] = "Accepter les quêtes"
-- TRANSLATORS: Quests is the page named TAB_QUESTS
L["AUTO_ACCEPT_DESCRIPTION"] =
	"Accepte les quêtes des niveaux et des types choisis sur la page Quêtes. Les autres vous attendent."
L["AUTO_TURN_IN"] = "Rendre les quêtes"
L["AUTO_TURN_IN_DESCRIPTION"] =
	"Rend vos quêtes terminées. Celles avec un choix de récompenses, ou qui coûtent de l'or ou des matériaux d'artisanat, vous attendent."

--------------------------------------------------------------------------------
-- Options: Group Questing Panel
--------------------------------------------------------------------------------

L["SHARE_ON_PICK_UP"] = "Partager les quêtes acceptées"
L["SHARE_ON_PICK_UP_DESCRIPTION"] = "En groupe, partage une quête que vous acceptez avec les membres qui ne l'ont pas."
-- TRANSLATORS: the first %s is the quest's name, the second the party members' names, joined by LIST_SEPARATOR
L["SHARE_ON_PICK_UP_PRINT"] = "%s partagée avec %s."
L["ZONE_SHARE_OFFERS"] = "Me dire ce qu'il manque aux nouveaux membres du groupe"
L["ZONE_SHARE_OFFERS_DESCRIPTION"] =
	"Quand quelqu'un rejoint le groupe, vous dit combien de vos quêtes d'ici pourraient lui servir."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Joue ce son maintenant, que le son soit activé ou non."
L["SAMPLE_EXAMPLE"] = "Exemple"
L["SAMPLE_QUEST_LOADING"] = "Chargement de l'ID de quête : %d"
L["DUNGEON_ANNOUNCE"] = "Annoncer les quêtes de donjon"
L["DUNGEON_ANNOUNCE_DESCRIPTION"] =
	"Indique à votre groupe quelles quêtes vous avez dans un donjon quand vous y entrez."
L["DUNGEON_SHARE"] = "Partager les quêtes de donjon"
L["DUNGEON_SHARE_DESCRIPTION"] = "Partage les quêtes d'un donjon avec votre groupe quand vous y entrez."
-- TRANSLATORS: the heading line above the quest lines; %s is the dungeon
L["DUNGEON_MISSED_QUESTS"] = "Quêtes manquées pour %s"
-- TRANSLATORS: one line per quest: the quest's link, who gives it, then the zone they stand in
L["DUNGEON_MISSED_QUEST"] = "%s disponible auprès de %s (%s)."
-- TRANSLATORS: as DUNGEON_MISSED_QUEST, when the zone isn't known
L["DUNGEON_MISSED_QUEST_NO_ZONE"] = "%s disponible auprès de %s."
-- TRANSLATORS: %s is the quest's line, DUNGEON_MISSED_QUEST or just the quest's link; used when the quest can be shared
L["DUNGEON_MISSED_SHARABLE"] = "%s (Partageable)"
-- TRANSLATORS: a switch on the Group Questing page, and in the Quest Arrow menu's Plan sub-menu
L["PARTY_QUESTS"] = "Quêtes des membres du groupe"
L["PARTY_QUESTS_DESCRIPTION"] = "Ajoute à votre itinéraire les quêtes que votre groupe a et pas vous."
L["GROUP_UP"] = "Se regrouper"
L["GROUP_UP_DESCRIPTION"] =
	"Quand quelqu'un de votre zone n'est plus sur votre mini-carte, la Flèche de quête vous guide l'un vers l'autre."

--------------------------------------------------------------------------------
-- Options: Maps Panel
--------------------------------------------------------------------------------

L["TAB_WAYPOINT_MARKERS_DESCRIPTION"] =
	"Un marqueur sur la carte de zone pour chaque objectif et chaque remise de quête, à la place d'un amas d'icônes de quête."
L["ROUTES_NEED_QUESTIE"] =
	"Questie est désactivé, il n'y a donc aucun itinéraire à afficher. Activez Questie dans la liste des AddOns."
-- TRANSLATORS: %s is QUEST_ROUTE
L["MAPS_ROUTE_OFF"] =
	"%s est désactivé, ces réglages ne sont donc pas utilisés. Son interrupteur se trouve sur la page Pretty Wide Quest Log."
L["SHOW_MINIMAP_MARKERS"] = "Afficher les marqueurs de points de passage sur la mini-carte"
L["SHOW_MINIMAP_MARKERS_DESCRIPTION"] =
	"Place un petit marqueur sur la mini-carte pour chaque point de passage de l'itinéraire, à côté des icônes de Questie. Survolez-en un pour voir ses quêtes."
L["FULL_SIZE_MAP"] = "Ouvrir la carte de zone en grand"
L["FULL_SIZE_MAP_DESCRIPTION"] = "Ouvre la carte de zone agrandie, pour laisser de la place à l'itinéraire."
L["HIDE_PLANNED_MARKERS"] = "Masquer les points de passage pas encore faisables"
L["HIDE_PLANNED_MARKERS_DESCRIPTION"] =
	"Masque les marqueurs des quêtes que vous ne pouvez pas encore prendre, ainsi que ceux de leurs objectifs et de leurs remises."
-- TRANSLATORS: a setting on the Maps page, and the Quest Arrow menu's row whose sub-menu picks the same thing
L["WAYPOINTS_SHOWN"] = "Afficher sur la carte de zone"
L["WAYPOINTS_SHOWN_DESCRIPTION"] = "La part de l'itinéraire que la carte de zone dessine."
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu; %d is how many waypoints, 5, 10 or 20
L["WAYPOINTS_SHOWN_NEXT"] = "%d prochains objectifs"
L["WAYPOINTS_SHOWN_ALL"] = "Itinéraire complet"
L["SHOW_WIDE_MAP_MARKERS"] = "Afficher les marqueurs de points de passage sur les cartes du continent et du monde"
L["SHOW_WIDE_MAP_MARKERS_DESCRIPTION"] =
	"Place un marqueur sur les cartes du continent et du monde pour chaque objectif et chaque remise de quête, à la place des icônes de Questie. Désactivez cette option pour y voir plutôt les icônes de Questie."

--------------------------------------------------------------------------------
-- Options: Quests Panel
--------------------------------------------------------------------------------

-- TRANSLATORS: the %s are QUEST_ROUTE and QUEST_ARROW
L["QUESTS_ROUTE_OFF"] =
	"%s et %s sont désactivés, ces réglages ne sont donc pas utilisés. Leurs interrupteurs se trouvent sur la page Pretty Wide Quest Log."
-- TRANSLATORS: as QUESTS_ROUTE_OFF, while Accept Quests (AUTO_ACCEPT) is on
L["QUESTS_ROUTE_OFF_ACCEPT"] =
	"%s et %s sont désactivés, donc seul Accepter les quêtes utilise les niveaux et les types choisis ici. Leurs interrupteurs se trouvent sur la page Pretty Wide Quest Log."
-- TRANSLATORS: a popup with an Okay button each time Plan Ahead (PLAN_AHEAD_ZONE) is chosen
L["PREDICTIVE_ROUTES_POPUP"] =
	"Attention ! Anticiper planifie toute la zone à l'avance, donc votre carte peut sembler un peu folle. Mais il y a de la méthode dans cette folie ! Suivez la Flèche de quête pour passer moins de temps à courir et plus de temps à gagner de l'expérience. (="
-- TRANSLATORS: a switch on the Quests page, and in the Quest Arrow menu's Plan sub-menu
L["SHOW_FLIGHT_PATHS"] = "Trajets aériens non découverts"
L["SHOW_FLIGHT_PATHS_DESCRIPTION"] = "Ajoute à l'itinéraire les maîtres de vol à qui vous n'avez pas encore parlé."
L["LOCAL_ESCORT_QUESTS"] = "Quêtes d'escorte"
L["LOCAL_ESCORT_QUESTS_DESCRIPTION"] = "Protéger un PNJ en chemin, ce qui demande du temps et souvent un groupe."
L["LOCAL_OTHER_ZONE_QUESTS"] = "Objectifs dans une autre zone"
L["LOCAL_OTHER_ZONE_QUESTS_DESCRIPTION"] =
	"Des quêtes dont un objectif ou la remise se trouve hors de la zone où vous êtes."
L["LOCAL_QUEST_LEVEL"] = "Niveau de quête minimum"
L["LOCAL_QUEST_LEVEL_DESCRIPTION"] =
	"Les quêtes de plus de ce nombre de niveaux en dessous de vous sont écartées. Aucune limite prend aussi les quêtes grises, autant que Questie en affiche."
L["LOCAL_HIGHEST_QUEST_LEVEL"] = "Niveau de quête maximum"
L["LOCAL_HIGHEST_QUEST_LEVEL_DESCRIPTION"] =
	"Les quêtes de plus de ce nombre de niveaux au-dessus de vous apparaissent en gris sur la carte, avec le niveau auquel elles rejoignent l'itinéraire, pour qu'il ne vous envoie pas vers une quête encore trop difficile."
-- TRANSLATORS: %d is a number of levels, 3, 6 or 9, above or below the player's own
L["LOCAL_LEVELS_ABOVE"] = "%d niveaux au-dessus de vous"
-- TRANSLATORS: Highest Quest Level's choice that leaves off every quest above the player's own level
L["LOCAL_LEVELS_YOUR_LEVEL"] = "Votre niveau"
L["LOCAL_LEVELS_BELOW"] = "%d niveaux en dessous de vous"
-- TRANSLATORS: Lowest Quest Level's choice that leaves no quest off for being too low, gray ones included
L["LOCAL_LEVELS_NO_LIMIT"] = "Aucune limite"
L["WHAT_TO_ROUTE_DESCRIPTION"] =
	"Les quêtes de votre journal sont toujours sur l'itinéraire ; ces réglages choisissent les quêtes à prendre vers lesquelles il vous guide."
L["PLAN_AHEAD_HEADER"] = "Anticiper"
L["PLAN_AHEAD_DESCRIPTION"] = "Jusqu'où l'itinéraire cherche des quêtes à prendre."
-- TRANSLATORS: Plan Ahead's three choices, also the choices under ROUTES_MENU_ROUTE_HEADER on the Quest Arrow's menu
L["PLAN_AHEAD_YOURS"] = "Mes quêtes seulement"
L["PLAN_AHEAD_NEARBY"] = "Aussi les quêtes à prendre à proximité"
-- TRANSLATORS: the choice that plans the whole zone ahead
L["PLAN_AHEAD_ZONE"] = "Toutes les quêtes de la zone"
L["QUEST_TYPES_HEADER"] = "Types de quêtes"
-- TRANSLATORS: added to the end of each Quest Types switch's tooltip, but Objectives in Another Zone's
L["QUEST_TYPES_UNCHECKED"] = "Non cochées, elles disparaissent aussi de la carte."
-- TRANSLATORS: added to the end of that one switch's tooltip
L["OTHER_ZONE_UNCHECKED"] = "Non cochées, elles apparaissent quand même sur la carte en gris, avec la raison."
-- TRANSLATORS: Era and Forever call quests with tag 1 Elite; TBC and later call them Group (PICK_UP_GROUP)
L["PICK_UP_ELITE"] = "Quêtes élites"
-- TRANSLATORS: the tooltip of PICK_UP_ELITE and PICK_UP_GROUP; One is a quest
L["PICK_UP_ELITE_DESCRIPTION"] =
	"Une de votre niveau se fait seul. Une de 4 niveaux au-dessus peut demander un ou deux amis."
L["PICK_UP_GROUP"] = "Quêtes de groupe"
L["PICK_UP_PVP"] = "Quêtes JcJ"
L["PICK_UP_PVP_DESCRIPTION"] = "Affronter d'autres joueurs, ou un champ de bataille."
L["PICK_UP_DUNGEON"] = "Quêtes de donjon"
-- TRANSLATORS: PICK_UP_DUNGEON on games with heroic dungeons (TBC and later)
L["PICK_UP_DUNGEON_HEROIC"] = "Quêtes de donjon et héroïques"
L["PICK_UP_RAID"] = "Quêtes de raid"
L["PICK_UP_INSTANCE_DESCRIPTION"] = "Indique où les prendre. Les objectifs sont à l'intérieur."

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
L["QUEST_ID"] = "ID de quête %d"
-- TRANSLATORS: a quest reward choice's tooltip line, under the item; it has the coin that marks the choice worth the most at a vendor
L["REWARD_SELLS_MOST"] = "Se vend le plus cher parmi ces récompenses."
L["REWARD_HONOR"] = "Honneur :"
-- TRANSLATORS: over the items a later quest in a chain may reward; it isn't known whether they're all given or one is chosen
L["REWARD_POSSIBLE"] = "Récompenses possibles :"
-- TRANSLATORS: the first %d is this quest's step in its chain and the second is how many steps the chain has
L["QUEST_CHAIN_PROGRESS"] = "Suite de quêtes (%d sur %d)"
-- TRANSLATORS: a quest in the chain's dropdown: %s is its name, the first %d its step and the second how many steps the chain has
L["QUEST_CHAIN_PART"] = "%s (%d sur %d)"
-- TRANSLATORS: in the menu of a quest in the chain: a quest already handed in
L["QUEST_CHAIN_TURNED_IN"] = "Rendue"
-- TRANSLATORS: %s is the time left as the game writes it, such as "3 Hr 12 Min"
L["DAILY_RESET"] = "Les quêtes journalières se réinitialisent dans %s."
-- TRANSLATORS: a row in the menu that opens on hovering a Quest ID; shows the quest's Wowhead address to copy
L["WOWHEAD_LINK_ACTION"] = "Obtenir le lien Wowhead"
L["WOWHEAD_LINK_COPY"] = "Appuyez sur Ctrl+C (Cmd+C sur Mac) pour copier le lien Wowhead."
-- TRANSLATORS: in the quest list's place while the search box over it matches no quest
L["QUEST_LOG_SEARCH_NONE"] = "Aucune quête ne correspond."
L["HIDE_MAP"] = "Masquer la carte"
-- TRANSLATORS: a menu row on a quest giver on the quest log's map, and on a world map marker, with one quest to pick up; hides the quest from the maps and the route
L["HIDE_QUEST"] = "Masquer la quête"
-- TRANSLATORS: as HIDE_QUEST, a row for each quest when there are several to pick up; %s is a quest's name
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
-- TRANSLATORS: a heading in an item's menu on Things to Bring; the quests that need the item are listed under it
L["ZONE_INFO_NEEDED_FOR"] = "Requis pour"
L["ZONE_INFO_LINK_ITEM"] = "Lier dans la discussion"
L["ZONE_INFO_IN_BAGS"] = "Dans vos sacs"
L["ZONE_INFO_IN_BANK"] = "Dans votre banque"
L["ZONE_INFO_MENU_QUEST"] = "Cette quête"
L["ZONE_INFO_MENU_HERE"] = "Où vous êtes"
L["ZONE_INFO_MENU_LOG"] = "Vos quêtes"
L["ZONE_INFO_MENU_AVAILABLE"] = "Le plus de quêtes pour vous"
L["ZONE_INFO_NO_QUESTS"] = "Aucune quête à prendre dans d'autres zones."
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
-- TRANSLATORS: %s is where a city's gate leads, the zone around it, the city itself or a zone past it, such as "Durotar", "Orgrimmar" or "The Barrens"
L["ROUTES_EXIT_TO"] = "Allez vers %s"
-- TRANSLATORS: the waypoint at the way into a cave, mine, crypt or tunnel, and the one coming out of it again
L["ROUTES_CAVE_IN"] = "Allez à l'entrée de la grotte"
L["ROUTES_CAVE_OUT"] = "Sortez de la grotte"
-- TRANSLATORS: either of those waypoints, named in a menu and in "Ignoring %s until you reset the zone."
L["ROUTES_MENU_CAVE"] = "Entrée de la grotte"
-- TRANSLATORS: under a quest to pick up on the world map, why the route doesn't go there
L["ROUTES_OFF_ROUTE_ELSEWHERE"] = "Mène à une autre zone, hors de l'itinéraire"
L["ROUTES_OFF_ROUTE_LOG_FULL"] = "Journal de quêtes plein, hors de l'itinéraire"
L["ROUTES_OFF_ROUTE_FAR"] = "Trop loin, hors de l'itinéraire"
-- TRANSLATORS: %d is the player level at which the quest goes on the route
L["ROUTES_OFF_ROUTE_LEVEL"] = "Sur l'itinéraire au niveau %d"
L["ROUTES_OFF_ROUTE_XP"] = "Peu d'expérience pour la marche, hors de l'itinéraire"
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
-- TRANSLATORS: the title of the "…" marker's menu where the zone map stops drawing the route; in ROUTES_MORE_WAYPOINTS, %d is how many waypoints it hides
L["ROUTES_MORE_WAYPOINT"] = "1 point de passage de plus"
L["ROUTES_MORE_WAYPOINTS"] = "%d points de passage de plus"
-- TRANSLATORS: Show on Zone Map is WAYPOINTS_SHOWN, and Maps is the page named TAB_MAPS
L["ROUTES_MORE_WAYPOINTS_DESCRIPTION"] =
	"Le reste de l'itinéraire, affiché tant que vous survolez. Le réglage Afficher sur la carte de zone, sous Cartes dans l'interface des options, règle combien la carte en dessine."
L["ROUTES_CLICK_DRAG"] = "Glisser"
L["ROUTES_CLICK_RIGHT"] = "Clic droit"
L["ROUTES_CLICK_LEFT"] = "Clic gauche"
L["ROUTES_CLICK_MIDDLE"] = "Clic milieu"
-- TRANSLATORS: two ways to use a quest item: the first %s is ROUTES_CLICK_LEFT, the second the key the player bound, such as "F"
L["ROUTES_CLICK_OR_KEY"] = "%s ou %s"
-- TRANSLATORS: beside ROUTES_CLICK_LEFT, or ROUTES_CLICK_OR_KEY with a key bound, on a Quest Arrow item button's tooltip
L["ROUTES_CLICK_USE_ITEM"] = "Utiliser l'objet"
-- TRANSLATORS: the key binding's name in the game's Key Bindings list, under the add-on's name
L["BINDING_USE_QUEST_ITEM"] = "Utiliser l'objet de quête"
L["ROUTES_DRAG_MOVE"] = "Déplacer la Flèche de quête"
L["ROUTES_RIGHT_CLICK_IGNORE_WAYPOINT"] = "Ignorer ce point de passage"
-- TRANSLATORS: right-clicking a map marker for one objective, which leaves it off the route or puts it back
L["ROUTES_RIGHT_CLICK_IGNORE"] = "Ignorer cet objectif"
L["ROUTES_RIGHT_CLICK_UNIGNORE"] = "Rétablir sur l'itinéraire"
-- TRANSLATORS: alone or beside ROUTES_CLICK_RIGHT, on Zone Info and on a map marker for a quest to pick up; puts the quest on the route
L["ROUTES_ADD_TO_ROUTE"] = "Ajouter à l'itinéraire"
-- TRANSLATORS: as ROUTES_ADD_TO_ROUTE, for a quest to pick up already put on the route; takes it back off. Also on the quest list's right-click menu, for a quest on the route
L["ROUTES_TAKE_OFF_ROUTE"] = "Retirer de l'itinéraire"
-- TRANSLATORS: beside ROUTES_CLICK_MIDDLE, on a world map marker's menu and the Quest Arrow's
L["ROUTES_MIDDLE_CLICK_RESET_ZONE"] = "Réinitialiser cette zone"
-- TRANSLATORS: a row in the "…" marker's menu; the whole route shows until the map closes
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
-- TRANSLATORS: the note under the switch in the menu of the world map's round button, which hides or shows the route and its objectives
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
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu (no markers on the zone map), and the gray row in the Ignore sub-menu while nothing is ignored
L["ROUTES_MENU_NONE"] = "Aucun"
-- TRANSLATORS: the Quest Arrow menu's row naming what a right-click on the arrow does
L["ROUTES_MENU_IGNORE_CURRENT"] = "Ignorer les objectifs actuels"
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
	"Là où votre groupe se retrouve. La Flèche de quête vous y mène jusqu'à ce que vous soyez réunis."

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
