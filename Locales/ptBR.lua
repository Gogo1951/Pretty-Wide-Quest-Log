local L = LibStub("AceLocale-3.0"):NewLocale("Pretty-Wide-Quest-Log", "ptBR")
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
	"Versão %s. As configurações (incluindo a opção de desativar esta mensagem) ficam em Opções > AddOns > Pretty Wide Quest Log. Está gostando deste add-on? Conte para um amigo, favorite-o no CurseForge ou dê uma Star no GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "Por precaução, a interface de opções não pode ser aberta durante o combate."
L["CHAT_KEY_BINDINGS_IN_COMBAT"] =
	"Por precaução, as Teclas de Atalho do jogo não podem ser abertas durante o combate."
-- TRANSLATORS: the first %s is the game menu's Options label, the second its Key Bindings label, both from the client
L["KEY_BINDINGS_LOCATION"] = "Abra o menu do jogo, depois %s, depois %s, e procure a seção Pretty Wide Quest Log."
L["CHAT_QUESTIE_MISSING_FEATURES"] =
	"Sem o Questie não há rota de missões nem Seta de missões, o mapa de missões mostra menos, e as sequências de missões e o total de Entrega ficam ocultos. Ative o Questie na lista de AddOns para vê-los."
L["CHAT_PREDECESSOR_LOADED"] =
	"O Wide Quest Log Plus também está ativado, e os dois vão brigar pelo registro de missões. Desative o Wide Quest Log Plus na lista de AddOns e recarregue."

--------------------------------------------------------------------------------
-- Options: General Panel
--------------------------------------------------------------------------------

L["OPTIONS_RESET"] = "Redefinir"
L["OPTIONS_DESCRIPTION"] =
	"Registro de missões largo e assistente de missões para subir de nível: uma rota pelas missões que você escolhe, uma seta para cada ponto de passagem, níveis das missões, marcadores, recompensas, sequências de missões, um mapa de missões e compartilhamento de missões com o grupo. Funciona com Questie, Spoken, VoiceOver e ElvUI."
L["ENABLE_WELCOME_MESSAGE"] = "Ativar mensagem de boas-vindas"
L["ENABLE_WELCOME_MESSAGE_DESCRIPTION"] = "Mostra a mensagem de boas-vindas do Pretty Wide Quest Log ao entrar no jogo."
L["OPTIONS_FEATURES_HEADER"] = "Recursos"
L["WIDE_QUEST_LOG"] = "Registro de missões largo"
L["FEATURE_WIDE_QUEST_LOG_DESCRIPTION"] =
	"Troca o registro de missões da Blizzard pelo largo, com o mapa ao lado. Entra em vigor após recarregar."
L["SHOW_EXPAND_ALL"] = "Mostrar botão para expandir e recolher tudo"
L["SHOW_EXPAND_ALL_DESCRIPTION"] =
	"Adiciona ao lado da caixa de busca do registro de missões um botão que abre ou fecha todas as zonas de uma vez."
-- TRANSLATORS: the button SHOW_EXPAND_ALL adds to the quest log; opens every zone in the quest list, or closes them all
L["QUEST_LOG_EXPAND_ALL"] = "Expandir tudo"
L["QUEST_LOG_COLLAPSE_ALL"] = "Recolher tudo"
-- TRANSLATORS: a switch on the main page
L["QUEST_ROUTE"] = "Rota de missões"
L["QUEST_ARROW"] = "Seta de missões"
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["AUTOMATION"] = "Automação"
L["FEATURE_AUTOMATION_DESCRIPTION"] =
	"Aceita missões, faz as entregas e escolhe recompensas por você, conforme definido em Automação. Desligado, cada clique é seu."
-- TRANSLATORS: a switch on the main page, and the name of its own page
L["GROUP_QUESTING"] = "Jogo em grupo"
L["FEATURE_GROUP_QUESTING_DESCRIPTION"] =
	"Compartilhar, anunciar e fazer missões juntos, conforme definido em Jogo em grupo."
-- TRANSLATORS: the page's name in the list of pages; TAB_QUESTS_TITLE is the title at its top
L["TAB_QUESTS"] = "Missões"
L["TAB_QUESTS_TITLE"] = "Missões para pegar"
L["QUEST_LEVELS_HEADER"] = "Níveis das missões"
-- TRANSLATORS: the first %d is your level, then the lowest and the highest quest level that show
L["QUEST_LEVELS_RANGE"] = "No nível %d, são as missões do nível %d ao %d."
L["YOUR_ROUTE_HEADER"] = "Sua rota"
L["TAB_MAPS"] = "Mapas"
L["ZONE_MAP_HEADER"] = "Mapa da zona"
L["OTHER_MAPS_HEADER"] = "Outros mapas"
L["TAB_AUTOMATION_DESCRIPTION"] = "O que o add-on clica por você."
L["ENABLE_AUTOMATION"] = "Ativar Automação"
L["ENABLE_AUTOMATION_DESCRIPTION"] = "Desligado, cada clique é seu. Suas escolhas abaixo são mantidas."
L["AUTOMATION_HOLD_SHIFT"] = "Segure Shift enquanto fala com um PNJ de missões para fazer você mesmo."
L["TAB_GROUP_QUESTING_DESCRIPTION"] = "Fazer missões com amigos."
L["ENABLE_GROUP_QUESTING"] = "Ativar Jogo em grupo"
L["ENABLE_GROUP_QUESTING_DESCRIPTION"] = "Liga ou desliga tudo nesta página."
L["QUEST_TOOLTIPS"] = "Dicas de missões"
L["FEATURE_QUEST_TOOLTIPS_DESCRIPTION"] =
	"Organiza as linhas de missão que o Questie adiciona às dicas de inimigos, objetos, itens e ícones do mapa como a Seta de missões lista um ponto de passagem, com o progresso do seu grupo sob cada objetivo. Desative para ver as linhas do próprio Questie."
-- TRANSLATORS: Maps is the page named TAB_MAPS
L["FEATURE_QUEST_ROUTE_DESCRIPTION"] =
	"Um marcador para cada objetivo, ligados em uma rota na ordem em que fazê-los. Onde ela aparece é definido em Mapas."
L["FEATURE_QUEST_ARROW_DESCRIPTION"] =
	"Mostra uma seta na tela, a Seta de missões, apontando para o próximo ponto de passagem da rota, com as missões e objetivos a fazer lá. Por padrão, ela fica oculta em grupos de raide e instâncias. Enquanto está ativada, oculta o rastreador de missões da Blizzard."
L["RELOAD_PROMPT"] = "O Pretty Wide Quest Log troca de registro de missões após recarregar. Recarregar agora?"
L["OPTIONS_KEY_BINDINGS_HEADER"] = "Teclas de atalho"
L["OPTIONS_KEY_SET"] = "Definir tecla"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Abre as Teclas de Atalho do jogo, onde o Pretty Wide Quest Log tem uma seção própria."

--------------------------------------------------------------------------------
-- Options: Automation Panel
--------------------------------------------------------------------------------

L["PICK_BEST_REWARD"] = "Escolher a melhor recompensa"
L["PICK_BEST_REWARD_DESCRIPTION"] =
	"Escolhe a melhoria do Pawn, se você usa o Pawn, ou então a recompensa que vende pelo maior valor. Clique em outra para ficar com ela."
L["AUTO_ACCEPT"] = "Aceitar missões"
-- TRANSLATORS: Quests is the page named TAB_QUESTS
L["AUTO_ACCEPT_DESCRIPTION"] =
	"Aceita missões dos níveis e tipos que você escolheu na página Missões. As demais esperam por você."
L["AUTO_TURN_IN"] = "Entregar missões"
L["AUTO_TURN_IN_DESCRIPTION"] =
	"Entrega suas missões concluídas. Uma com recompensas à escolha, ou uma que custa ouro ou materiais de criação, espera por você."

--------------------------------------------------------------------------------
-- Options: Group Questing Panel
--------------------------------------------------------------------------------

L["SHARE_ON_PICK_UP"] = "Compartilhar missões aceitas"
L["SHARE_ON_PICK_UP_DESCRIPTION"] =
	"Em um grupo, compartilha uma missão que você aceitar com os membros que não a têm."
-- TRANSLATORS: the first %s is the quest's name, the second the party members' names, joined by LIST_SEPARATOR
L["SHARE_ON_PICK_UP_PRINT"] = "%s compartilhada com %s."
L["ZONE_SHARE_OFFERS"] = "Avisar do que os novos membros do grupo precisam"
L["ZONE_SHARE_OFFERS_DESCRIPTION"] =
	"Quando alguém entra, diz quantas das suas missões daqui podem ser úteis para essa pessoa."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Toca este som agora, esteja o som ligado ou não."
L["SAMPLE_EXAMPLE"] = "Exemplo"
L["SAMPLE_QUEST_LOADING"] = "Carregando ID da missão: %d"
L["DUNGEON_ANNOUNCE"] = "Anunciar missões de masmorra"
L["DUNGEON_ANNOUNCE_DESCRIPTION"] = "Diz ao seu grupo quais missões você tem em uma masmorra quando você entra nela."
L["DUNGEON_SHARE"] = "Compartilhar missões de masmorra"
L["DUNGEON_SHARE_DESCRIPTION"] = "Compartilha as missões de uma masmorra com o seu grupo quando você entra nela."
-- TRANSLATORS: the heading line above the quest lines; %s is the dungeon
L["DUNGEON_MISSED_QUESTS"] = "Missões perdidas em %s"
-- TRANSLATORS: one line per quest: the quest's link, who gives it, then the zone they stand in
L["DUNGEON_MISSED_QUEST"] = "%s disponível com %s, em %s."
-- TRANSLATORS: as DUNGEON_MISSED_QUEST, when the zone isn't known
L["DUNGEON_MISSED_QUEST_NO_ZONE"] = "%s disponível com %s."
-- TRANSLATORS: %s is the quest's line, DUNGEON_MISSED_QUEST or just the quest's link; used when the quest can be shared
L["DUNGEON_MISSED_SHARABLE"] = "%s (Compartilhável)"
-- TRANSLATORS: a switch on the Group Questing page, and in the Quest Arrow menu's Plan sub-menu
L["PARTY_QUESTS"] = "Missões dos membros do grupo"
L["PARTY_QUESTS_DESCRIPTION"] = "Coloca na sua rota as missões que o seu grupo tem e você não."
L["GROUP_UP"] = "Reagrupar"
L["GROUP_UP_DESCRIPTION"] =
	"Quando alguém na sua zona está fora do seu minimapa, a Seta de missões leva vocês um até o outro."

--------------------------------------------------------------------------------
-- Options: Maps Panel
--------------------------------------------------------------------------------

L["TAB_WAYPOINT_MARKERS_DESCRIPTION"] =
	"Um marcador no mapa da zona para cada objetivo e entrega, no lugar de um monte de ícones de missão."
L["ROUTES_NEED_QUESTIE"] =
	"O Questie está desligado, então não há rota para mostrar. Ative o Questie na lista de AddOns."
-- TRANSLATORS: %s is QUEST_ROUTE
L["MAPS_ROUTE_OFF"] =
	"%s está desligada, então estas configurações não estão em uso. O interruptor fica na página Pretty Wide Quest Log."
L["SHOW_MINIMAP_MARKERS"] = "Mostrar marcadores de pontos de passagem no minimapa"
L["SHOW_MINIMAP_MARKERS_DESCRIPTION"] =
	"Coloca um marcador pequeno no minimapa para cada ponto de passagem da rota, ao lado dos ícones do Questie. Passe o mouse sobre um para ver suas missões."
L["FULL_SIZE_MAP"] = "Abrir o mapa da zona em tamanho máximo"
L["FULL_SIZE_MAP_DESCRIPTION"] = "Abre o mapa da zona maximizado, para a rota ter espaço."
L["HIDE_PLANNED_MARKERS"] = "Ocultar pontos de passagem que você ainda não pode fazer"
L["HIDE_PLANNED_MARKERS_DESCRIPTION"] =
	"Oculta os marcadores das missões que você ainda não pode pegar, e os dos objetivos e entregas delas."
-- TRANSLATORS: a setting on the Maps page, and the Quest Arrow menu's row whose sub-menu picks the same thing
L["WAYPOINTS_SHOWN"] = "Mostrar no mapa da zona"
L["WAYPOINTS_SHOWN_DESCRIPTION"] = "Quanto da rota o mapa da zona desenha."
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu; %d is how many waypoints, 5, 10 or 20
L["WAYPOINTS_SHOWN_NEXT"] = "Próximos %d objetivos"
L["WAYPOINTS_SHOWN_ALL"] = "Rota inteira"
L["SHOW_WIDE_MAP_MARKERS"] = "Mostrar marcadores de pontos de passagem nos mapas do continente e do mundo"
L["SHOW_WIDE_MAP_MARKERS_DESCRIPTION"] =
	"Coloca um marcador nos mapas do continente e do mundo para cada objetivo e entrega, no lugar dos ícones do Questie. Desative para ver os ícones do Questie lá em vez disso."

--------------------------------------------------------------------------------
-- Options: Quests Panel
--------------------------------------------------------------------------------

-- TRANSLATORS: the %s are QUEST_ROUTE and QUEST_ARROW
L["QUESTS_ROUTE_OFF"] =
	"%s e %s estão desligadas, então estas configurações não estão em uso. Os interruptores ficam na página Pretty Wide Quest Log."
-- TRANSLATORS: as QUESTS_ROUTE_OFF, while Accept Quests (AUTO_ACCEPT) is on
L["QUESTS_ROUTE_OFF_ACCEPT"] =
	"%s e %s estão desligadas, então só Aceitar missões usa os níveis e tipos daqui. Os interruptores ficam na página Pretty Wide Quest Log."
-- TRANSLATORS: a popup with an Okay button each time Plan Ahead (PLAN_AHEAD_ZONE) is chosen
L["PREDICTIVE_ROUTES_POPUP"] =
	"Atenção! Planejar com antecedência organiza a zona inteira de antemão, então seu mapa pode parecer meio maluco. Mas há método nessa loucura! Siga a Seta de missões para passar menos tempo correndo e mais tempo ganhando experiência. (="
-- TRANSLATORS: a switch on the Quests page, and in the Quest Arrow menu's Plan sub-menu
L["SHOW_FLIGHT_PATHS"] = "Rotas de voo não descobertas"
L["SHOW_FLIGHT_PATHS_DESCRIPTION"] = "Adiciona à rota os mestres de voo com quem você ainda não falou."
L["LOCAL_ESCORT_QUESTS"] = "Missões de escolta"
L["LOCAL_ESCORT_QUESTS_DESCRIPTION"] = "Proteger um PNJ pelo caminho, o que leva tempo e muitas vezes exige um grupo."
L["LOCAL_OTHER_ZONE_QUESTS"] = "Objetivos em outra zona"
L["LOCAL_OTHER_ZONE_QUESTS_DESCRIPTION"] = "Missões com um objetivo ou uma entrega fora da zona onde você está."
L["LOCAL_QUEST_LEVEL"] = "Nível mínimo de missão"
L["LOCAL_QUEST_LEVEL_DESCRIPTION"] =
	"Missões com mais que esse número de níveis abaixo de você ficam de fora. Sem limite inclui também as cinzas, quantas o Questie mostrar."
L["LOCAL_HIGHEST_QUEST_LEVEL"] = "Nível máximo de missão"
L["LOCAL_HIGHEST_QUEST_LEVEL_DESCRIPTION"] =
	"Missões com mais que esse número de níveis acima de você aparecem em cinza no mapa, com o nível em que entram na rota, para a rota não mandar você a uma que ainda é difícil demais."
-- TRANSLATORS: %d is a number of levels, 3, 6 or 9, above or below the player's own
L["LOCAL_LEVELS_ABOVE"] = "%d níveis acima de você"
-- TRANSLATORS: Highest Quest Level's choice that leaves off every quest above the player's own level
L["LOCAL_LEVELS_YOUR_LEVEL"] = "Seu nível"
L["LOCAL_LEVELS_BELOW"] = "%d níveis abaixo de você"
-- TRANSLATORS: Lowest Quest Level's choice that leaves no quest off for being too low, gray ones included
L["LOCAL_LEVELS_NO_LIMIT"] = "Sem limite"
L["WHAT_TO_ROUTE_DESCRIPTION"] =
	"As missões no seu registro estão sempre na rota; estas configurações escolhem o que ela guia você a pegar."
L["PLAN_AHEAD_HEADER"] = "Planejar com antecedência"
L["PLAN_AHEAD_DESCRIPTION"] = "Até onde a rota procura missões para pegar."
-- TRANSLATORS: Plan Ahead's three choices, also the choices under ROUTES_MENU_ROUTE_HEADER on the Quest Arrow's menu
L["PLAN_AHEAD_YOURS"] = "Só as minhas missões"
L["PLAN_AHEAD_NEARBY"] = "Pegar missões próximas também"
-- TRANSLATORS: the choice that plans the whole zone ahead
L["PLAN_AHEAD_ZONE"] = "Todas as missões da zona"
L["QUEST_TYPES_HEADER"] = "Tipos de missão"
-- TRANSLATORS: added to the end of each Quest Types switch's tooltip, but Objectives in Another Zone's
L["QUEST_TYPES_UNCHECKED"] = "Desmarcadas, elas também somem do mapa."
-- TRANSLATORS: added to the end of that one switch's tooltip
L["OTHER_ZONE_UNCHECKED"] = "Desmarcadas, elas ainda aparecem no mapa em cinza, com o motivo."
-- TRANSLATORS: Era and Forever call quests with tag 1 Elite; TBC and later call them Group (PICK_UP_GROUP)
L["PICK_UP_ELITE"] = "Missões de elite"
-- TRANSLATORS: the tooltip of PICK_UP_ELITE and PICK_UP_GROUP; One is a quest
L["PICK_UP_ELITE_DESCRIPTION"] =
	"Uma do seu nível dá para fazer sozinho. Uma 4 níveis acima pode precisar de um ou dois amigos."
L["PICK_UP_GROUP"] = "Missões de grupo"
L["PICK_UP_PVP"] = "Missões JxJ"
L["PICK_UP_PVP_DESCRIPTION"] = "Lutar contra outros jogadores, ou um campo de batalha."
L["PICK_UP_DUNGEON"] = "Missões de masmorra"
-- TRANSLATORS: PICK_UP_DUNGEON on games with heroic dungeons (TBC and later)
L["PICK_UP_DUNGEON_HEROIC"] = "Missões de masmorra e heroicas"
L["PICK_UP_RAID"] = "Missões de raide"
L["PICK_UP_INSTANCE_DESCRIPTION"] = "Mostra onde pegá-las. Os objetivos ficam lá dentro."

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Ajude o Pretty Wide Quest Log a subir de nível"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Este add-on foi feito por jogadores que amam este jogo e querem deixá-lo o mais divertido possível para todos. Nunca vamos pedir doações. A verdadeira satisfação é saber que nosso trabalho deixa o jogo um pouco melhor para você. Se for o caso, adoraríamos saber!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Aqui estão algumas formas de nos ajudar a alcançar mais jogadores."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Envie feedback: Encontrou um bug ou tem uma ideia? Conte para nós no Discord. Seu feedback nos ajuda a melhorar o add-on, e pull requests são sempre bem-vindos."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Conte para um amigo: Conhece alguém que pode gostar deste add-on? Fale dele para essa pessoa. O boca a boca ajuda mais jogadores a descobrir ótimos add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Favorite no CurseForge: Abra o link do CurseForge abaixo, entre na sua conta e clique na estrela abaixo do botão de download. Os favoritos ajudam mais jogadores a descobrir o add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Dê uma Star no GitHub: Abra o link do GitHub abaixo, entre na sua conta e clique em Star no canto superior direito. As estrelas ajudam o projeto a se qualificar para mais ferramentas gratuitas de desenvolvimento."
L["OPTIONS_LEVEL_UP_THANKS"] = "Obrigado por escolher o Pretty Wide Quest Log!"
L["OPTIONS_FEEDBACK"] = "Feedback e suporte"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Links de feedback e suporte"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Para copiar um link, clique na caixa dele e depois pressione Ctrl+A e Ctrl+C."
L["OPTIONS_VERSION"] = "Versão %s"

--------------------------------------------------------------------------------
-- Quest Log Window
--------------------------------------------------------------------------------

-- TRANSLATORS: each QUEST_SUFFIX_* is one letter shown after a quest's level, as in [40D]
L["QUEST_SUFFIX_DUNGEON"] = "M"
L["QUEST_SUFFIX_RAID"] = "R"
L["QUEST_SUFFIX_PVP"] = "J"
L["QUEST_SUFFIX_GROUP"] = "G"
L["QUEST_SUFFIX_ELITE"] = "E"
L["QUEST_ID"] = "ID da missão %d"
-- TRANSLATORS: a quest reward choice's tooltip line, under the item; it has the coin that marks the choice worth the most at a vendor
L["REWARD_SELLS_MOST"] = "Vende pelo maior valor entre estas recompensas."
L["REWARD_HONOR"] = "Honra:"
-- TRANSLATORS: over the items a later quest in a chain may reward; it isn't known whether they're all given or one is chosen
L["REWARD_POSSIBLE"] = "Recompensas possíveis:"
-- TRANSLATORS: the first %d is this quest's step in its chain and the second is how many steps the chain has
L["QUEST_CHAIN_PROGRESS"] = "Sequência de missões (%d de %d)"
-- TRANSLATORS: a quest in the chain's dropdown: %s is its name, the first %d its step and the second how many steps the chain has
L["QUEST_CHAIN_PART"] = "%s (%d de %d)"
-- TRANSLATORS: in the menu of a quest in the chain: a quest already handed in
L["QUEST_CHAIN_TURNED_IN"] = "Entregue"
-- TRANSLATORS: %s is the time left as the game writes it, such as "3 Hr 12 Min"
L["DAILY_RESET"] = "As missões diárias são renovadas em %s."
-- TRANSLATORS: a row in the menu that opens on hovering a Quest ID; shows the quest's Wowhead address to copy
L["WOWHEAD_LINK_ACTION"] = "Obter link do Wowhead"
L["WOWHEAD_LINK_COPY"] = "Pressione Ctrl+C (Cmd+C no Mac) para copiar o link do Wowhead."
-- TRANSLATORS: in the quest list's place while the search box over it matches no quest
L["QUEST_LOG_SEARCH_NONE"] = "Nenhuma missão corresponde."
L["HIDE_MAP"] = "Ocultar mapa"
-- TRANSLATORS: a menu row on a quest giver on the quest log's map, and on a world map marker, with one quest to pick up; hides the quest from the maps and the route
L["HIDE_QUEST"] = "Ocultar missão"
-- TRANSLATORS: as HIDE_QUEST, a row for each quest when there are several to pick up; %s is a quest's name
L["HIDE_QUEST_NAMED"] = "Ocultar %s"
-- TRANSLATORS: a row in the quest log map's zone menu and the world map button's menu; brings back the zone's quests hidden with HIDE_QUEST
L["RESTORE_HIDDEN_QUESTS"] = "Restaurar missões ocultas"
L["ZONE_INFO_QUESTS"] = "Missões para pegar"
-- TRANSLATORS: Zone Info's Quests to Pick Up heading; %s is the zone the box shows, from the client
L["ZONE_INFO_QUESTS_OUTSIDE"] = "Missões para pegar fora de %s"
L["ZONE_INFO_ITEMS"] = "Coisas para levar"
-- TRANSLATORS: Zone Info's Things to Bring heading; %s is the zone the box shows, from the client
L["ZONE_INFO_ITEMS_TO"] = "Coisas para levar para %s"
L["ZONE_INFO_BACK"] = "Voltar à missão"
-- TRANSLATORS: the header of the menu that opens from the zone's name over the quest log's map
L["ZONE_INFO_MENU_TITLE"] = "Mapa"
L["ZONE_INFO_ASK"] = "Pedir compartilhamento"
L["ZONE_INFO_ASK_DESCRIPTION"] =
	"Escreve no seu chat as missões daqui que os jogadores podem compartilhar, no canal 4 (Procurando Grupo) se você estiver nele. Nada é enviado até você apertar Enter."
-- TRANSLATORS: %s is quest links, or names in brackets, joined by LIST_SEPARATOR; it's written into the chat box, never sent
L["ZONE_INFO_ASK_MESSAGE"] = "Alguém pode compartilhar %s?"
-- TRANSLATORS: %s is a quest giver's name
L["ZONE_INFO_GIVER"] = "Dada por %s"
-- TRANSLATORS: where a quest giver stands: map coordinates ("55,52"), then the zone
L["ZONE_INFO_GIVER_PLACE"] = "%s em %s"
L["ZONE_INFO_SHAREABLE"] = "Compartilhável"
L["ZONE_INFO_NOT_SHAREABLE"] = "Não compartilhável"
-- TRANSLATORS: a heading in an item's menu on Things to Bring; the quests that need the item are listed under it
L["ZONE_INFO_NEEDED_FOR"] = "Necessário para"
L["ZONE_INFO_LINK_ITEM"] = "Linkar no chat"
L["ZONE_INFO_IN_BAGS"] = "Nas suas bolsas"
L["ZONE_INFO_IN_BANK"] = "No seu banco"
L["ZONE_INFO_MENU_QUEST"] = "Esta missão"
L["ZONE_INFO_MENU_HERE"] = "Onde você está"
L["ZONE_INFO_MENU_LOG"] = "Suas missões"
L["ZONE_INFO_MENU_AVAILABLE"] = "Mais missões para você"
L["ZONE_INFO_NO_QUESTS"] = "Nenhuma missão para pegar em outras zonas."
L["ZONE_INFO_NO_ITEMS"] = "Nada para comprar ou levar."
L["ZONE_INFO_WORKING"] = "Lendo missões..."
-- TRANSLATORS: %d is the item's ID, shown until the client has loaded the item's name
L["ZONE_INFO_ITEM_LOADING"] = "Carregando ID do item: %d"
L["ZONE_INFO_NEEDS_QUESTIE"] = "Ative o Questie para ver o que há aqui."
-- TRANSLATORS: %s is an amount of experience with its thousands separators, such as "12,345"
L["TURN_IN_XP"] = "%s XP"
-- TRANSLATORS: the Turn-In line's XP with its share of the player's current level; %s is the XP as in TURN_IN_XP, %d the whole percent, and %% a literal percent sign
L["TURN_IN_XP_LEVEL_SHARE"] = "%s XP (%d%% de um nível)"
L["TURN_IN_SEPARATOR"] = " / "
-- TRANSLATORS: %s is TURN_IN_XP and the money, joined by TURN_IN_SEPARATOR, such as "12,345 XP / 5g 12s"
L["TURN_IN_SUMMARY"] = "Entrega: %s"
L["TURN_IN_TOOLTIP"] = "Pronta para entregar"
-- TRANSLATORS: a row in the menu that opens on hovering the quest log's resize grip, beside ROUTES_CLICK_DRAG
L["RESIZE_ACTION"] = "Redimensionar registro de missões"
-- TRANSLATORS: on a zone name in the quest log; the first %d is how many of the zone's quests are ready to turn in, the second all its quests
L["ZONE_READY_COUNT"] = "%d / %d"

--------------------------------------------------------------------------------
-- Zone Sharing
--------------------------------------------------------------------------------

L["SHARE_QUESTS"] = "Compartilhar missões"
L["SHARE_ZONE_QUESTS_TOOLTIP"] =
	"Oferece ao seu grupo as missões desta zona que o jogo deixa você compartilhar e que ainda faltam para alguém, uma a cada %d segundos."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_ONE"] = "Compartilhando 1 missão de %s."
-- TRANSLATORS: %d is how many quests, %s is the zone, and the last %d is the seconds between shares
L["CHAT_SHARING_ZONE"] = "Compartilhando %d missões de %s, uma a cada %d segundos."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_NONE"] = "Nenhuma das suas missões de %s pode ser compartilhada."
-- TRANSLATORS: %s is the zone
L["CHAT_SHARING_ZONE_PARTY_HAS"] = "Seu grupo já tem todas as suas missões de %s."
-- TRANSLATORS: %s is the zone; printed when new party members are missing 1 of your quests there
L["CHAT_ZONE_SHARE_NOTICE_ONE"] = "Você tem 1 missão compartilhável de %s de que seu grupo pode precisar."
-- TRANSLATORS: %d is how many quests, %s is the zone; printed when new party members are missing them
L["CHAT_ZONE_SHARE_NOTICE"] = "Você tem %d missões compartilháveis de %s de que seu grupo pode precisar."

--------------------------------------------------------------------------------
-- Waypoint Markers, Quest Route and the Quest Arrow
--------------------------------------------------------------------------------

L["ROUTES_ARRIVED"] = "Você chegou"
-- TRANSLATORS: where the Quest Arrow would be while its waypoint is on another continent
L["ROUTES_OTHER_MAP"] = "Ponto de passagem em outro continente"
L["ROUTES_OBJECTIVE_AREA"] = "Área do objetivo atual"
L["ROUTES_DUNGEON_OBJECTIVES"] = "Objetivos da masmorra"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when an objective there can be done nowhere else on the route
L["ROUTES_AREA_FINISH"] = "Termine aqui antes de seguir"
-- TRANSLATORS: under ROUTES_OBJECTIVE_AREA, when the route passes more of these mobs or objects later
L["ROUTES_AREA_MORE"] = "Mais destes ao longo da rota"
-- TRANSLATORS: heads the one line under the Quest Arrow's list naming where the route goes after this area
L["ROUTES_NEXT_OBJECTIVE"] = "Próximo objetivo"
-- TRANSLATORS: heads the dimmed objectives the player is passing through, planned for later on the route
L["ROUTES_WHILE_HERE"] = "Já que você está aqui"
-- TRANSLATORS: heads the quests on a ticking clock under the Quest Arrow, a quest timer or an item that runs out
L["ROUTES_TIMED_QUESTS"] = "Missões com tempo"
-- TRANSLATORS: printed to chat after "PWQL //" when a timed quest has 5 minutes left; %s is the quest's link
L["TIMER_WARNING_FIVE"] = "%s tem 5 minutos restantes."
-- TRANSLATORS: as TIMER_WARNING_FIVE, at 1 minute left
L["TIMER_WARNING_ONE"] = "%s tem 1 minuto restante."
-- TRANSLATORS: %d is a distance in yards
L["ROUTES_YARDS"] = "%d metros"
-- TRANSLATORS: ROUTES_YARDS for a distance of exactly 1
L["ROUTES_YARD"] = "%d metro"
-- TRANSLATORS: %d is how many more quests the Quest Arrow has at this waypoint than it lists
L["ROUTES_MORE_TASKS"] = "+%d a mais aqui"
L["ROUTES_TURN_IN"] = "Entregar missão"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_TURN_IN_QUEST"] = "Entregar %s"
-- TRANSLATORS: as ROUTES_TURN_IN_QUEST, for a turn-in planned ahead on the route, one that can't be handed in yet
L["ROUTES_FUTURE_TURN_IN_QUEST"] = "Entregar %s quando concluída"
L["ROUTES_PICK_UP"] = "Pegar missão"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"
L["ROUTES_PICK_UP_QUEST"] = "Pegar %s"
L["ROUTES_FLIGHT_PATH"] = "Obter rota de voo"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_FLIGHT_PATH_FROM"] = "Obter a rota de voo com %s"
-- TRANSLATORS: first %s is the flight master's name, such as "Omusa Thunderhorn"; second is where the flight lands, as the flight map names it, such as "Camp Taurajo"
L["ROUTES_FLY_FROM"] = "Fale com %s para voar até %s"
-- TRANSLATORS: %s is where a city's gate leads, the zone around it, the city itself or a zone past it, such as "Durotar", "Orgrimmar" or "The Barrens"
L["ROUTES_EXIT_TO"] = "Siga para %s"
-- TRANSLATORS: the waypoint at the way into a cave, mine, crypt or tunnel, and the one coming out of it again
L["ROUTES_CAVE_IN"] = "Siga para a entrada da caverna"
L["ROUTES_CAVE_OUT"] = "Saia da caverna"
-- TRANSLATORS: either of those waypoints, named in a menu and in "Ignoring %s until you reset the zone."
L["ROUTES_MENU_CAVE"] = "Entrada da caverna"
-- TRANSLATORS: under a quest to pick up on the world map, why the route doesn't go there
L["ROUTES_OFF_ROUTE_ELSEWHERE"] = "Leva a outra zona, fora da rota"
L["ROUTES_OFF_ROUTE_LOG_FULL"] = "Registro de missões cheio, fora da rota"
L["ROUTES_OFF_ROUTE_FAR"] = "Longe demais, fora da rota"
-- TRANSLATORS: %d is the player level at which the quest goes on the route
L["ROUTES_OFF_ROUTE_LEVEL"] = "Na rota no nível %d"
L["ROUTES_OFF_ROUTE_XP"] = "Pouca experiência para a caminhada, fora da rota"
-- TRANSLATORS: under a quest to pick up on the map of a zone you are not in; a right-click puts it on the route for when you get there
L["ROUTES_OFF_ROUTE_ZONE"] = "Outra zona, ainda fora da rota"
-- TRANSLATORS: %s is the quest's title with its level, such as "[2] Wayward Weapons"; over a quest's objectives planned before it's picked up
L["ROUTES_AFTER_PICK_UP"] = "Depois de pegar %s"
-- TRANSLATORS: %s is the quest's title with its level; under a quest to pick up once another is turned in
L["ROUTES_AFTER_TURN_IN"] = "Depois de entregar %s"
-- TRANSLATORS: as ROUTES_AFTER_PICK_UP, for a party member's quest planned ahead, one you don't have
L["ROUTES_AFTER_PARTY_PICK_UP"] = "Depois que seu grupo pegar %s"
-- TRANSLATORS: as ROUTES_AFTER_TURN_IN, for a party member's quest
L["ROUTES_AFTER_PARTY_TURN_IN"] = "Depois que seu grupo entregar %s"
L["ROUTES_CORPSE"] = "Volte até o seu corpo"
-- TRANSLATORS: heads the list of NPCs, mobs and objects found at a route waypoint
L["ROUTES_LOOK_FOR"] = "Procure"
-- TRANSLATORS: the title of a map marker's menu when every quest at the waypoint is a pick-up, or every one a turn-in; Future is one that can't be done yet
L["ROUTES_GROUP_PICK_UP"] = "Pegar missão"
L["ROUTES_GROUP_FUTURE_PICK_UP"] = "Pegar missão depois"
L["ROUTES_GROUP_TURN_IN"] = "Entregar missão"
L["ROUTES_GROUP_FUTURE_TURN_IN"] = "Entregar missão depois"
-- TRANSLATORS: %s is who to find at the waypoint, such as "Captain Grayson"
L["ROUTES_LOOK_FOR_NAMED"] = "Procure %s"
-- TRANSLATORS: the title of the "…" marker's menu where the zone map stops drawing the route; in ROUTES_MORE_WAYPOINTS, %d is how many waypoints it hides
L["ROUTES_MORE_WAYPOINT"] = "Mais 1 ponto de passagem"
L["ROUTES_MORE_WAYPOINTS"] = "Mais %d pontos de passagem"
-- TRANSLATORS: Show on Zone Map is WAYPOINTS_SHOWN, and Maps is the page named TAB_MAPS
L["ROUTES_MORE_WAYPOINTS_DESCRIPTION"] =
	"O resto da rota, exibido enquanto você passa o mouse. A opção Mostrar no mapa da zona, em Mapas na interface de opções, define quantos o mapa desenha."
L["ROUTES_CLICK_DRAG"] = "Arrastar"
L["ROUTES_CLICK_RIGHT"] = "Clique direito"
L["ROUTES_CLICK_LEFT"] = "Clique esquerdo"
L["ROUTES_CLICK_MIDDLE"] = "Clique do meio"
-- TRANSLATORS: two ways to use a quest item: the first %s is ROUTES_CLICK_LEFT, the second the key the player bound, such as "F"
L["ROUTES_CLICK_OR_KEY"] = "%s ou %s"
-- TRANSLATORS: beside ROUTES_CLICK_LEFT, or ROUTES_CLICK_OR_KEY with a key bound, on a Quest Arrow item button's tooltip
L["ROUTES_CLICK_USE_ITEM"] = "Usar item"
-- TRANSLATORS: the key binding's name in the game's Key Bindings list, under the add-on's name
L["BINDING_USE_QUEST_ITEM"] = "Usar item de missão"
L["ROUTES_DRAG_MOVE"] = "Mover a Seta de missões"
L["ROUTES_RIGHT_CLICK_IGNORE_WAYPOINT"] = "Ignorar este ponto de passagem"
-- TRANSLATORS: right-clicking a map marker for one objective, which leaves it off the route or puts it back
L["ROUTES_RIGHT_CLICK_IGNORE"] = "Ignorar este objetivo"
L["ROUTES_RIGHT_CLICK_UNIGNORE"] = "Restaurar na rota"
-- TRANSLATORS: alone or beside ROUTES_CLICK_RIGHT, on Zone Info and on a map marker for a quest to pick up; puts the quest on the route
L["ROUTES_ADD_TO_ROUTE"] = "Adicionar à rota"
-- TRANSLATORS: as ROUTES_ADD_TO_ROUTE, for a quest to pick up already put on the route; takes it back off. Also on the quest list's right-click menu, for a quest on the route
L["ROUTES_TAKE_OFF_ROUTE"] = "Tirar da rota"
-- TRANSLATORS: beside ROUTES_CLICK_MIDDLE, on a world map marker's menu and the Quest Arrow's
L["ROUTES_MIDDLE_CLICK_RESET_ZONE"] = "Redefinir esta zona"
-- TRANSLATORS: a row in the "…" marker's menu; the whole route shows until the map closes
L["ROUTES_CLICK_SHOW_ROUTE"] = "Mostrar a rota inteira"
-- TRANSLATORS: the rows of a zone's list on the continent and world maps, each with how many quests to pick up there have that level color (as WoW colors quests by level) on the right
L["ROUTES_ZONE_AVAILABLE_RED"] = "Missões vermelhas disponíveis"
L["ROUTES_ZONE_AVAILABLE_ORANGE"] = "Missões laranja disponíveis"
L["ROUTES_ZONE_AVAILABLE_YELLOW"] = "Missões amarelas disponíveis"
L["ROUTES_ZONE_AVAILABLE_GREEN"] = "Missões verdes disponíveis"
L["ROUTES_ZONE_AVAILABLE_GRAY"] = "Missões cinza disponíveis"
-- TRANSLATORS: the zone menu's row counting the group, dungeon and raid quests to pick up, on the continent and world maps
L["ROUTES_ZONE_AVAILABLE_GROUP"] = "Missões de grupo, masmorra e raide disponíveis"
-- TRANSLATORS: the heading over the player's objectives in a zone, on the continent and world maps
L["ROUTES_ZONE_OBJECTIVES"] = "Objetivos atuais"
-- TRANSLATORS: under a zone's objectives, past the first few; %d is how many more it holds
L["ROUTES_ZONE_MORE"] = "+%d a mais"
-- TRANSLATORS: %s is one or more quest links or waypoint names, joined by LIST_SEPARATOR
L["ROUTES_SKIPPED"] = "Ignorando %s até você redefinir a zona."
-- TRANSLATORS: the heading line when several are ignored at once; each follows on its own line
L["ROUTES_SKIPPED_LIST"] = "Ignorando o seguinte até você redefinir a zona."
-- TRANSLATORS: on the world map while the route is planned again after clicks on its markers
L["ROUTES_REROUTING"] = "Recalculando a rota..."
-- TRANSLATORS: the note under the switch in the menu of the world map's round button, which hides or shows the route and its objectives
L["ROUTES_MAP_TOGGLE_NOTE"] = "Quando ocultos, os ícones do próprio Questie aparecem no lugar."
-- TRANSLATORS: a switch in the menu of the world map's route button, on a zone's map; ROUTES_MENU_ON or ROUTES_MENU_OFF beside it
L["ROUTES_MAP_ZONE_MAPS"] = "Mapas de zona"
-- TRANSLATORS: the same switch on a continent's or the world's map
L["ROUTES_MAP_WORLD_MAPS"] = "Mapas de continente e do mundo"
L["ROUTES_ZONE_RESET"] = "Zona redefinida. Os objetivos ignorados aqui voltaram para a rota."
L["ROUTES_GROUP_LEFT_CLEARED"] = "Você saiu do grupo. Os objetivos de grupo e membros ignorados voltaram para a rota."
-- TRANSLATORS: %s is a party member's name, or a list of them
L["ROUTES_MEMBER_LEFT_CLEARED"] = "%s saiu do grupo. Os objetivos ignorados correspondentes voltaram para a rota."
-- TRANSLATORS: rows on the Quest Arrow's menu that each open a sub-menu of its switches
L["ROUTES_MENU_SECTION_ROUTE"] = "Planejar"
L["ROUTES_MENU_SECTION_SHOW"] = "Seta"
-- TRANSLATORS: the label over the switches under the Plan Ahead choices, in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_SECTION_ALSO_ROUTE"] = "Incluir também"
-- TRANSLATORS: the Quest Arrow menu's row that opens its ignore list, with how many are ignored once any are
L["ROUTES_MENU_IGNORED"] = "Ignorar"
-- TRANSLATORS: the label over the Plan Ahead choices in the Quest Arrow menu's Plan sub-menu
L["ROUTES_MENU_ROUTE_HEADER"] = "Rota"
-- TRANSLATORS: a switch in the Quest Arrow menu's Arrow sub-menu: the dimmed Next Objective line under the arrow
L["ROUTES_MENU_SHOWN_NEXT"] = "Próximos objetivos"
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Maps page and the Quest Arrow's menu (no markers on the zone map), and the gray row in the Ignore sub-menu while nothing is ignored
L["ROUTES_MENU_NONE"] = "Nenhum"
-- TRANSLATORS: the Quest Arrow menu's row naming what a right-click on the arrow does
L["ROUTES_MENU_IGNORE_CURRENT"] = "Ignorar objetivos atuais"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_TURN_IN"] = "Entrega de %s"
-- TRANSLATORS: %s is a quest's name, such as "Wayward Weapons"
L["ROUTES_MENU_PICK_UP"] = "Coleta de %s"
-- TRANSLATORS: %s is the flight master's name, such as "Devrak"
L["ROUTES_MENU_FLIGHT_PATH"] = "Rota de voo de %s"
-- TRANSLATORS: %s is where the flight lands, such as "Camp Taurajo"
L["ROUTES_MENU_FLY"] = "Voo para %s"
-- TRANSLATORS: %s is where a city's gate leads, such as "Durotar"
L["ROUTES_MENU_EXIT"] = "Caminho para %s"
L["ROUTES_MENU_ON"] = "Ligado"
L["ROUTES_MENU_OFF"] = "Desligado"
-- TRANSLATORS: beside Arrow on the Quest Arrow's menu, how many of its switches are on; %d is the count
L["ROUTES_MENU_COUNT_ON"] = "%d ligados"
-- TRANSLATORS: the same, for the switches that are off
L["ROUTES_MENU_COUNT_OFF"] = "%d desligados"
L["ROUTES_MENU_OUT_OF_ZONE"] = "Fora da zona"
L["ROUTES_MENU_NO_QUESTIE"] = "Sem Questie"
L["ROUTES_MENU_OFFLINE"] = "Desconectado"
L["ROUTES_MENU_SHOWN_DISTANCE"] = "Distância até o próximo objetivo"
L["ROUTES_MENU_SHOWN_QUESTS"] = "Missões e objetivos"
L["ROUTES_MENU_SHOWN_ITEM_BUTTONS"] = "Botões de itens de missão"
L["ROUTES_MENU_OPTIONS"] = "Mostrar opções"
-- TRANSLATORS: printed after "PWQL //" when nothing is left on the route in a zone; %s is the zone
L["ROUTES_ZONE_DONE"] = "%s está concluída. Pegue mais missões para continuar a rota."
-- TRANSLATORS: under the Quest Arrow when only turn-ins are left, all in the town the Hearthstone goes to; %s is that town
L["ROUTES_HEARTH_TO"] = "Pedra de regresso para %s"
-- TRANSLATORS: %s is a party member's name; On or Off shows beside it
L["ROUTES_MENU_MEMBER_OBJECTIVES"] = "Objetivos de %s"
-- TRANSLATORS: the first %s is an objective or ROUTES_MENU_TURN_IN, the second a quest link
L["ROUTES_IGNORED"] = "Ignorando %s de %s até você redefinir a zona."
-- TRANSLATORS: as ROUTES_IGNORED, for a party member's objective, a quest the player doesn't have
L["ROUTES_IGNORED_PARTY"] = "Ignorando %s de %s até os membros do grupo com essa missão saírem do grupo."
-- TRANSLATORS: %s is an objective or ROUTES_MENU_TURN_IN
L["ROUTES_UNIGNORED"] = "%s voltou para a rota."
-- TRANSLATORS: %s is a quest link
L["ROUTES_ADDED"] = "%s está na rota até você redefinir a zona."
-- TRANSLATORS: %s is a quest link
L["ROUTES_REMOVED"] = "%s saiu da rota."
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_IGNORED"] = "Os objetivos de %s ficam fora da rota."
-- TRANSLATORS: %s is a party member's name
L["ROUTES_MEMBER_INCLUDED"] = "Os objetivos de %s voltaram para a rota."
-- TRANSLATORS: on the Quest Arrow and the world map's marker, while it points to where to join up with your party
L["ROUTES_GROUP_UP"] = "Reagrupar"
-- TRANSLATORS: under ROUTES_GROUP_UP in the menu of its marker on the world map
L["ROUTES_GROUP_UP_DESC"] = "Onde seu grupo se reúne. A Seta de missões leva você até aqui até que estejam juntos."

--------------------------------------------------------------------------------
-- Messages to Other Players
--------------------------------------------------------------------------------

--[[
	TRANSLATORS: every line in this section is sent to other players in chat, 255 bytes at most, with no closing period;
	each %s is a quest link or a list of them,
	and each %d is how many quests
]]
L["WHISPER_SHARE_FAILED"] =
	"Tentei compartilhar %s com você, mas não deu certo. Se quiser a missão, me chama quando puder que eu compartilho de novo"
L["WHISPER_SHARE_FAILED_AGAIN"] = "O mesmo vale para %s"
L["DUNGEON_QUESTS_ANNOUNCE"] = "Tenho %d missões para fazer aqui. %s"
L["DUNGEON_QUESTS_ANNOUNCE_ONE"] = "Tenho 1 missão para fazer aqui. %s"
L["DUNGEON_QUESTS_ANNOUNCE_CONTINUED"] = "Tenho mais missões para fazer aqui. %s"

--------------------------------------------------------------------------------
-- Questie Tracking
--------------------------------------------------------------------------------

-- TRANSLATORS: %s is a quest link, or the quest's name or ID when there's no link
L["QUESTIE_CANNOT_SHOW"] =
	"O rastreador do Questie não consegue mostrar %s porque a missão não está no banco de dados do Questie."
L["QUESTIE_CANNOT_TRACK"] = "O Questie ainda não consegue acompanhar esta missão."
