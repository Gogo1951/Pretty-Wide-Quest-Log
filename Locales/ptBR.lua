local L = LibStub("AceLocale-3.0"):NewLocale("Pretty-Wide-Quest-Log", "ptBR")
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
	"Registro de missões largo e assistente de missões para subir de nível: uma rota pelas missões que você escolhe, uma seta para cada ponto de passagem, níveis das missões, marcadores, recompensas, cadeias de missões, um mapa de missões e compartilhamento de missões com o grupo. Funciona com Questie, Spoken, VoiceOver e ElvUI."
L["ENABLE_WELCOME_MESSAGE"] = "Ativar mensagem de boas-vindas"
L["ENABLE_WELCOME_MESSAGE_DESCRIPTION"] = "Mostra a mensagem de boas-vindas do Pretty Wide Quest Log ao entrar no jogo."
L["OPTIONS_FEATURES_HEADER"] = "Recursos"
L["ENABLE_WIDE_QUEST_LOG"] = "Ativar registro de missões largo"
L["FEATURE_QUEST_LOG_DESCRIPTION"] =
	"Troca o registro de missões da Blizzard pelo largo, com o mapa ao lado. Entra em vigor após recarregar."
L["ENABLE_QUALITY_OF_LIFE"] = "Ativar compartilhamento de missões em grupo"
L["FEATURE_QUALITY_OF_LIFE_SUMMARY"] =
	"Ajuda seu grupo a pegar suas missões. Compartilha o que você pega, sussurra quando um compartilhamento não chega a alguém, diz do que os novos membros do grupo precisam, e anuncia e compartilha missões de masmorra. O botão Compartilhar missões de uma zona no registro de missões também funciona com isto desativado."
L["QUEST_TOOLTIPS"] = "Dicas de missões"
L["ENABLE_QUEST_TOOLTIPS"] = "Ativar Dicas de missões"
L["FEATURE_QUEST_TOOLTIPS_DESCRIPTION"] =
	"Organiza as linhas de missão que o Questie adiciona às dicas de inimigos, objetos, itens e ícones do mapa como a Seta de missões lista um ponto de passagem, com o progresso do seu grupo sob cada objetivo. Desative para ver as linhas do próprio Questie."
L["ENABLE_WAYPOINT_MARKERS"] = "Ativar Mapas e objetivos"
L["FEATURE_WAYPOINT_MARKERS_DESCRIPTION"] =
	"Junta os ícones de missão de cada objetivo no mapa da zona em um só marcador, um ponto de passagem, onde está a maioria dos seus inimigos ou objetos, mais um para cada entrega. Passe o mouse sobre um marcador para ver os ícones que ele substitui."
L["ENABLE_QUEST_ROUTE"] = "Ativar Rota de missões"
L["FEATURE_QUEST_ROUTE_DESCRIPTION"] =
	"Desenha no mapa da zona uma rota pelos seus marcadores de pontos de passagem, na ordem em que fazê-los, com pontos em marcha de você até cada marcador, um de cada vez. Precisa de Mapas e objetivos."
L["ENABLE_QUEST_ARROW"] = "Ativar Seta de missões"
L["FEATURE_QUEST_ARROW_DESCRIPTION"] =
	"Mostra uma seta na tela, a Seta de missões, apontando para o próximo ponto de passagem da rota, com as missões e objetivos a fazer lá. Por padrão, ela fica oculta em grupos de raide e instâncias."
L["FEATURE_QUEST_LOG_RELOAD_PENDING"] =
	"Ativar registro de missões largo entra em vigor após recarregar, o que será oferecido quando você fechar a interface de opções."
L["RELOAD_PROMPT"] = "O Pretty Wide Quest Log troca de registro de missões após recarregar. Recarregar agora?"
L["OPTIONS_KEY_BINDINGS_HEADER"] = "Teclas de atalho"
L["OPTIONS_KEY_SET"] = "Definir tecla"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Abre as Teclas de Atalho do jogo, onde o Pretty Wide Quest Log tem uma seção própria."
L["OPTIONS_KEY_BINDING_USE_QUEST_ITEM_DESCRIPTION"] =
	"Usa o item do primeiro botão Usar item da Seta de missões, como se você clicasse nele, inclusive em combate."
L["OPTIONS_COMMANDS_HEADER"] = "/Comandos"
L["OPTIONS_COMMAND"] = "/pwql"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Abre a interface de opções deste add-on."

--------------------------------------------------------------------------------
-- Options: Wide Quest Log Panels
--------------------------------------------------------------------------------

L["TAB_WIDE_QUEST_LOG"] = "Registro de missões largo"
L["TAB_QUEST_LOG_DESCRIPTION"] =
	"Substitui o registro de missões da Blizzard por um largo. Suas missões ficam listadas por zona, com os detalhes da missão selecionada e o mapa dela ao lado."
L["QUEST_LOG_SORTING_HEADER"] = "Ordenação"
L["QUEST_LOG_SORTING_DESCRIPTION"] = "Escolha a ordem das suas zonas e das missões dentro delas."
L["QUEST_LOG_ROWS_HEADER"] = "Linhas de missões"
L["QUEST_LOG_ROWS_DESCRIPTION"] = "Escolha o que cada linha mostra."
L["TAB_WINDOW_MAP"] = "Janela e mapa"
L["QUEST_LOG_WINDOW_MAP_DESCRIPTION"] =
	"Ajuste o tamanho da janela e do mapa à sua tela e escolha como eles se comportam."
L["ZONE_ORDER"] = "Ordem das zonas"
L["ZONE_ORDER_DESCRIPTION"] = "Muda a ordem das zonas na lista de missões."
L["SORT_AVERAGE_LEVEL_HIGHEST_DEFAULT"] = "Nível médio, maior primeiro (padrão)"
L["SORT_AVERAGE_LEVEL_LOWEST"] = "Nível médio, menor primeiro"
L["SORT_ALPHABETICAL"] = "Alfabética"
L["CURRENT_ZONE_FIRST"] = "Mostrar a zona atual primeiro"
L["CURRENT_ZONE_FIRST_DESCRIPTION"] =
	"Coloca a zona onde você está no topo da lista, seja qual for a ordem das zonas."
L["ZONE_GAP"] = "Adicionar espaço acima dos nomes de zona"
L["ZONE_GAP_DESCRIPTION"] =
	"Adiciona um pouco de espaço acima de cada nome de zona. Útil se suas missões estão espalhadas por muitas zonas."
L["QUEST_ORDER"] = "Ordem das missões"
L["QUEST_ORDER_DESCRIPTION"] = "Muda a ordem das missões dentro de cada zona."
L["SORT_LEVEL_HIGHEST_DEFAULT"] = "Nível, maior primeiro (padrão)"
L["SORT_LEVEL_LOWEST"] = "Nível, menor primeiro"
L["COMPLETED_FIRST"] = "Mostrar as missões concluídas primeiro"
L["COMPLETED_FIRST_DESCRIPTION"] = "Leva para o topo da zona as missões prontas para entregar."
L["SHOW_QUEST_LEVELS"] = "Mostrar níveis das missões"
-- TRANSLATORS: %s is the level tag for a level 40 dungeon quest, such as [40D], built from QUEST_SUFFIX_DUNGEON
L["SHOW_QUEST_LEVELS_DESCRIPTION"] =
	"Coloca o nível e o tipo de cada missão antes do nome dela na lista, como %s para uma missão de masmorra de nível 40."
L["MARK_UNTRACKED"] = "Marcar missões não acompanhadas"
-- TRANSLATORS: each %s is an icon that follows the word it pictures
L["MARK_UNTRACKED_DESCRIPTION"] =
	"Missões acompanhadas perdem a marca de seleção %s, e missões não acompanhadas ganham um olho %s no lugar. Útil se você acompanha quase tudo."
L["CLOSE_IN_COMBAT"] = "Fechar ao entrar em combate"
L["CLOSE_IN_COMBAT_DESCRIPTION"] =
	"Fecha o registro de missões quando uma luta começa, para que ele nunca cubra a ação."
L["SLEEK_BORDERS"] = "Bordas pretas elegantes"
L["SLEEK_BORDERS_DESCRIPTION"] =
	"Dá ao registro de missões bordas pretas finas e um fundo escuro liso, combinando com uma interface estilizada com Leatrix ou similar."
L["SHOW_OBJECTIVE_AREAS"] = "Mostrar áreas dos objetivos"
L["SHOW_OBJECTIVE_AREAS_DESCRIPTION"] =
	"Sombreia no mapa ao lado do registro de missões onde ficam os inimigos e objetos de cada objetivo, com um ícone em cada área em vez de um em cada ponto de surgimento."
L["NEEDS_QUESTIE_HINT"] = "Ative o Questie para usar isto."
L["SHOW_ZONE_INFO"] = "Mostrar info da zona"
L["SHOW_ZONE_INFO_DESCRIPTION"] =
	"Lista abaixo do mapa as missões de outras zonas que você pode pegar para a zona mostrada, e os itens que as missões dessa zona pedem."
L["WINDOW_SCALE"] = "Escala do registro de missões"
L["WINDOW_SCALE_DESCRIPTION"] =
	"Deixa o registro de missões maior ou menor. O mapa ao lado cresce e encolhe junto com ele."
L["MAP_SCALE"] = "Escala do mapa"
L["MAP_SCALE_DESCRIPTION"] =
	"Deixa o mapa ao lado do registro de missões maior ou menor, além da escala do registro de missões."
L["RESET_WINDOW"] = "Redefinir janela"
L["RESET_WINDOW_MOVE_DESCRIPTION"] =
	"Volta a altura e a escala do registro de missões, e a escala do mapa, aos valores padrão, e leva a janela de volta ao lugar inicial."
L["RESET_WINDOW_MOVE_CONFIRM"] =
	"Redefinir a altura e a escala do registro de missões, a escala do mapa e o lugar da janela na tela?"
L["HANDY_CLICKS_HEADER"] = "Cliques úteis"
L["HANDY_CLICK_TRACK"] = "Shift + clique esquerdo em uma missão"
L["HANDY_CLICK_TRACK_DESCRIPTION"] = "Acompanhe a missão ou deixe de acompanhá-la."
L["HANDY_CLICK_MENU"] = "Clique direito em uma missão"
L["HANDY_CLICK_MENU_DESCRIPTION"] = "Acompanhe, compartilhe ou abandone a missão."
L["HANDY_CLICK_ID"] = "Clique esquerdo em um ID de missão"
L["HANDY_CLICK_ID_DESCRIPTION"] = "Obtenha o link dela no Wowhead."
L["QUEST_LOG_SUB_PANELS_DESCRIPTION"] =
	"As configurações dele ficam nas páginas abaixo desta. Procure Lista de missões, Detalhes da missão, Janela e mapa, e Diálogo com PNJ."
L["NEEDS_WIDE_QUEST_LOG"] =
	"Registro de missões largo está desligado, então estas configurações não estão sendo usadas. O interruptor fica na página Registro de missões largo."
L["TAB_QUEST_LIST"] = "Lista de missões"
L["TAB_QUEST_LIST_DESCRIPTION"] = "Suas missões, listadas por zona no lado esquerdo do registro de missões."
L["TAB_QUEST_DETAILS"] = "Detalhes da missão"
L["TAB_QUEST_DETAILS_DESCRIPTION"] = "Os detalhes da missão selecionada, no pergaminho ao lado da lista de missões."

--------------------------------------------------------------------------------
-- Options: NPC Dialogue Panel
--------------------------------------------------------------------------------

L["TAB_NPC_DIALOGUE"] = "Diálogo com PNJ"
L["TAB_NPC_DIALOGUE_DESCRIPTION"] =
	"As janelas de missões e de diálogo que um PNJ abre quando você fala com ele. Estas configurações funcionam com ou sem o registro de missões largo."
L["QUEST_GIVERS_HEADER"] = "PNJs de missões"
L["QUEST_GIVERS_DESCRIPTION"] = "A janela que um PNJ de missões abre, onde você aceita e entrega missões."
L["GIVER_CLEANUP"] = "Janela de missões do PNJ organizada"
L["GIVER_CLEANUP_DESCRIPTION"] =
	"Formata o texto da janela de missões do PNJ como o do registro de missões, com os mesmos títulos e espaçamento entre linhas, e mostra abaixo da missão o ID dela, com link para o Wowhead."
-- TRANSLATORS: %s is a level tag such as [40D], as in SHOW_QUEST_LEVELS_DESCRIPTION
L["GIVER_LEVELS_DESCRIPTION"] =
	"Adiciona as marcações de nível do registro de missões, como %s, à lista de missões de um PNJ."
L["PICK_BEST_REWARD"] = "Escolher a melhor recompensa"
L["PICK_BEST_REWARD_DESCRIPTION"] =
	"Ao entregar uma missão com recompensas à escolha, escolhe uma antes do seu clique. Fica com a primeira que o Pawn considera uma melhoria ou, se não houver, a que vende pelo maior valor. Clique em outra para ficar com ela."
L["MARK_BEST_REWARD"] = "Marcar a recompensa mais valiosa"
L["MARK_BEST_REWARD_DESCRIPTION"] =
	"Coloca uma moeda de ouro na recompensa que vende pelo maior valor, no PNJ e no registro de missões."
L["AUTO_ACCEPT"] = "Aceitar missões automaticamente"
L["AUTO_ACCEPT_DESCRIPTION"] =
	"Aceita as missões que as configurações da Rota de missões mandariam você pegar. Missões de escolta, de masmorra e outras que essas configurações deixam de fora continuam esperando por você. Segure Shift enquanto fala com um PNJ de missões para fazer você mesmo."
L["AUTO_TURN_IN"] = "Entregar missões automaticamente"
L["AUTO_TURN_IN_DESCRIPTION"] =
	"Entrega suas missões concluídas. Uma entrega com recompensas à escolha espera você escolher uma. Uma entrega que custa ouro também espera por você. Segure Shift enquanto fala com um PNJ de missões para fazer você mesmo."
L["FONT_DIALOGUE_NEEDS_CLEANUP"] =
	"A fonte faz parte de Janela de missões do PNJ organizada, então essa opção precisa estar ativada."

--------------------------------------------------------------------------------
-- Options: Font Sections
--------------------------------------------------------------------------------

L["FONT_HEADER"] = "Fonte"
L["FONT_LIST_DESCRIPTION"] = "A fonte dos nomes das zonas e das missões na lista de missões."
L["FONT_DETAILS_DESCRIPTION"] = "A fonte dos detalhes da missão, para o título, os cabeçalhos e o texto da missão."
L["FONT_DIALOGUE_DESCRIPTION"] =
	"A fonte das janelas de missões do PNJ e de diálogo, para o título, os cabeçalhos e o texto da missão."
L["FONT_WINDOW_DESCRIPTION"] = "A fonte do título da janela, da contagem de missões e da linha de Entrega."
L["FONT_FACE"] = "Tipo de letra"
L["FONT_FACE_DESCRIPTION"] =
	"O tipo de letra. Padrão do jogo segue a fonte do jogo e qualquer add-on que a mude. Fontes adicionadas pelo SharedMedia também aparecem na lista."
-- TRANSLATORS: the first choice of both the Typeface (FONT_FACE) and Outline (FONT_OUTLINE) dropdowns
L["FONT_GAME_DEFAULT"] = "Padrão do jogo"
L["FONT_GAME_STANDARD"] = "Texto padrão"
L["FONT_GAME_NAMES"] = "Nomes de personagens"
L["FONT_GAME_DAMAGE"] = "Números de dano"
L["FONT_SIZE"] = "Tamanho"
L["FONT_SIZE_DESCRIPTION"] =
	"Deixa o texto maior ou menor, em pontos a partir do tamanho do jogo. 0 mantém o tamanho do jogo."
L["FONT_OUTLINE"] = "Contorno"
L["FONT_OUTLINE_DESCRIPTION"] =
	"Um contorno preto em volta de cada letra. Padrão do jogo mantém o contorno que a fonte do jogo tiver, e Nenhum o remove."
L["FONT_OUTLINE_NONE"] = "Nenhum"
L["FONT_OUTLINE_THIN"] = "Fino"
L["FONT_OUTLINE_THICK"] = "Grosso"
L["FONT_SHADOW"] = "Sombra do texto"
L["FONT_SHADOW_DESCRIPTION"] =
	"Mantém a sombra projetada que a fonte do jogo tem atrás do texto. Desative para remover a sombra, o que ajuda quando uma fonte parece borrada ou manchada."
L["FONT_SLUG"] = "Texto mais nítido (Slug)"
L["FONT_SLUG_DESCRIPTION"] =
	"Desenha o texto com o novo renderizador Slug da Blizzard, para letras mais nítidas em qualquer tamanho. O Slug não consegue desenhar contorno grosso nem sombra, então o texto com qualquer um dos dois é desenhado do jeito normal."
L["FONT_RESET"] = "Redefinir fonte"
L["FONT_RESET_CONFIRM"] =
	"Voltar o tipo de letra, o tamanho, o contorno, a sombra e o Slug desta fonte aos valores padrão?"
L["FONT_RESET_DESCRIPTION"] = "Volta as configurações desta fonte aos valores padrão."

--------------------------------------------------------------------------------
-- Options: Party Quest Sharing Panel
--------------------------------------------------------------------------------

L["TAB_QUALITY_OF_LIFE"] = "Compartilhamento de missões em grupo"
L["TAB_QUALITY_OF_LIFE_DESCRIPTION"] = "Ajuda seu grupo a pegar suas missões, pelo mundo e nas masmorras."
L["QUEST_SHARING_HEADER"] = "Compartilhamento de missões"
L["QUEST_SHARING_INTRO"] =
	"Compartilhar missões, no nome de uma zona do registro de missões, oferece ao seu grupo as missões dela, uma após a outra."
L["ZONE_SHARE_NEEDS_WIDE_LOG"] =
	"O botão Compartilhar missões no nome de uma zona requer Registro de missões largo. O compartilhamento de missões de masmorra funciona sem ele."
L["SHARE_INTERVAL"] = "Segundos entre compartilhamentos"
L["SHARE_INTERVAL_DESCRIPTION"] =
	"Quanto tempo esperar entre uma missão compartilhada e a próxima, ao compartilhar as missões de uma zona ou de uma masmorra. Quanto maior, mais tempo o seu grupo tem para aceitar cada uma."
L["SHARE_WHISPERS"] = "Sussurrar quando um compartilhamento falhar"
L["SHARE_WHISPERS_DESCRIPTION"] =
	"Quando um membro do grupo está ocupado, longe demais ou com o registro de missões cheio, sussurra para ele qual missão você tentou compartilhar e pede que ele te lembre. Nada é enviado quando ele não atende aos requisitos da missão, já está com ela ou já a concluiu."
L["SHARE_ON_PICK_UP"] = "Compartilhar missões aceitas"
L["SHARE_ON_PICK_UP_DESCRIPTION"] =
	"Em um grupo, uma missão que você aceitar é compartilhada com os membros que ainda não a têm, e uma linha no chat diz quem a recebeu."
-- TRANSLATORS: the first %s is the quest's name, the second the party members' names, joined by LIST_SEPARATOR
L["SHARE_ON_PICK_UP_PRINT"] = "%s compartilhada com %s."
L["ZONE_SHARE_OFFERS"] = "Avisar do que os novos membros do grupo precisam"
L["ZONE_SHARE_OFFERS_DESCRIPTION"] =
	"Quando alguém entra no seu grupo, diz no chat quantas das suas missões desta zona a pessoa não tem e você pode compartilhar, para você clicar em Compartilhar missões. Nada é enviado a ninguém. Não funciona em masmorras nem em grupos de raide."
L["ZONE_SHARE_OFFERS_SOUND"] = "Tocar som"
L["ZONE_SHARE_OFFERS_SOUND_DESCRIPTION"] = "Toca um alerta junto com o aviso, para quando o chat está agitado."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Toca este som agora, esteja o som ligado ou não."
L["SAMPLE_EXAMPLE"] = "Exemplo"
L["SAMPLE_QUEST_LOADING"] = "Carregando ID da missão: %d"
L["DUNGEON_QUESTS_HEADER"] = "Missões de masmorra"
L["DUNGEON_QUESTS_INTRO"] =
	"Quando você entra em uma masmorra com o seu grupo, suas missões de lá são anunciadas e compartilhadas, e o chat lista as que você perdeu."
L["DUNGEON_ANNOUNCE"] = "Anúncio automático de missões de masmorra"
L["DUNGEON_ANNOUNCE_DESCRIPTION"] =
	"Diz ao seu grupo quais das suas missões ainda faltam fazer na masmorra em que você acabou de entrar, para todo mundo saber o que procurar. Missões prontas para entregar ficam de fora. Com o Questie, as missões com objetivos lá dentro também contam, incluindo as de classe. Nada acontece em um grupo de raide."
L["DUNGEON_SHARE"] = "Compartilhamento automático de missões de masmorra"
L["DUNGEON_SHARE_DESCRIPTION"] =
	"Compartilha cada missão da masmorra em que você acabou de entrar com cada membro do grupo que não a tem, no ritmo definido em Compartilhamento de missões. Cada membro recebe as missões uma vez por masmorra, então quem entra atrasado também recebe. Começa assim que todos estiverem ao alcance, na hora no WoW Forever."
L["DUNGEON_MISSED"] = "Missões de masmorra perdidas"
L["DUNGEON_MISSED_DESCRIPTION"] =
	"Ao entrar em uma masmorra, o chat lista as missões dela que você poderia ter aceitado mas não tem, uma linha cada, com quem dá, onde e se pode ser compartilhada."
-- TRANSLATORS: the heading line above the quest lines; %s is the dungeon
L["DUNGEON_MISSED_QUESTS"] = "Missões perdidas em %s"
-- TRANSLATORS: one line per quest: the quest's link, who gives it, then the zone they stand in
L["DUNGEON_MISSED_QUEST"] = "%s disponível com %s, em %s."
-- TRANSLATORS: as DUNGEON_MISSED_QUEST, when the zone isn't known
L["DUNGEON_MISSED_QUEST_NO_ZONE"] = "%s disponível com %s."
-- TRANSLATORS: %s is the quest's line, DUNGEON_MISSED_QUEST or just the quest's link; used when the quest can be shared
L["DUNGEON_MISSED_SHARABLE"] = "%s (Compartilhável)"

--------------------------------------------------------------------------------
-- Options: Maps & Objectives Panels
--------------------------------------------------------------------------------

L["TAB_MAPS_OBJECTIVES"] = "Mapas e objetivos"
L["TAB_WAYPOINT_MARKERS_DESCRIPTION"] =
	"Um marcador no mapa da zona para cada objetivo e entrega, no lugar de um monte de ícones de missão."
L["MAPS_SUB_PANELS_DESCRIPTION"] =
	"As configurações de cada mapa ficam nas páginas abaixo desta. Procure Minimapa, Mapa da zona, e Mapa do continente e do mundo."
L["ROUTES_NEED_QUESTIE"] =
	"O Questie está desligado, então não há rota para mostrar. Ative o Questie na lista de AddOns."
L["MAPS_NEED_MARKERS"] =
	"Mapas e objetivos está desligado, então estas configurações não estão sendo usadas. O interruptor fica na página Mapas e objetivos."
L["TAB_MINIMAP"] = "Minimapa"
L["TAB_MINIMAP_DESCRIPTION"] =
	"Os marcadores de pontos de passagem da rota podem aparecer no minimapa, ao lado dos ícones do Questie."
L["SHOW_MINIMAP_MARKERS"] = "Mostrar marcadores de pontos de passagem no minimapa"
L["SHOW_MINIMAP_MARKERS_DESCRIPTION"] =
	"Coloca um marcador pequeno no minimapa para cada ponto de passagem da rota, ao lado dos ícones do Questie. Passe o mouse sobre um para ver suas missões."
L["MINIMAP_MARKER_SIZE_DESCRIPTION"] = "O tamanho dos marcadores da rota no minimapa."
L["TAB_ZONE_MAP"] = "Mapa da zona"
L["TAB_ZONE_MAP_DESCRIPTION"] = "O mapa de uma zona, onde a rota passa entre os marcadores de pontos de passagem dela."
L["FULL_SIZE_MAP"] = "Abrir o mapa da zona em tamanho máximo"
L["FULL_SIZE_MAP_DESCRIPTION"] =
	"Abre o mapa da zona maximizado, como faz o próprio botão de maximizar dele, para a rota ter espaço. Se você diminuir o mapa, ele abre em tamanho máximo de novo na próxima vez."
L["HIDE_QUESTIE_ICONS"] = "Ocultar os ícones de missão na rota"
L["HIDE_QUESTIE_ICONS_DESCRIPTION"] =
	"Para o que está na rota, oculta os ícones de mapa do Questie, e os indicadores de missão e as áreas de objetivo da Blizzard, para que os marcadores da rota fiquem no lugar deles. Também oculta os ícones esmaecidos do Questie para os objetivos dos membros do grupo. Passe o mouse sobre um marcador para ver os ícones do Questie."
L["HIDE_PLANNED_MARKERS"] = "Ocultar pontos de passagem que você ainda não pode fazer"
L["HIDE_PLANNED_MARKERS_DESCRIPTION"] =
	'Oculta os marcadores das missões que você ainda não pode pegar, e dos objetivos e entregas delas, os que dizem "Depois de…". A rota continua passando por esses pontos, e cada marcador aparece assim que você pode pegar ou entregar a missão.'
L["MARKER_SIZE"] = "Tamanho dos marcadores"
L["MARKER_SIZE_DESCRIPTION"] = "O tamanho dos marcadores da rota no mapa da zona."
L["MARKER_SIZE_SMALL"] = "Pequeno"
L["MARKER_SIZE_MEDIUM"] = "Médio"
L["MARKER_SIZE_LARGE"] = "Grande"
L["MARKER_SIZE_HUGE"] = "Enorme"
-- TRANSLATORS: a setting on the Zone Map page, and the Quest Arrow menu's row whose sub-menu picks the same thing
L["WAYPOINTS_SHOWN"] = "Mostrar no mapa da zona"
L["WAYPOINTS_SHOWN_DESCRIPTION"] =
	"Quanto da rota o mapa da zona desenha. A rota inteira continua planejada. Depois desses pontos de passagem, um marcador … indica para onde ela segue, e passar o mouse sobre ele mostra o resto. Clicar nele mostra a rota inteira até você fechar o mapa."
-- TRANSLATORS: a choice of WAYPOINTS_SHOWN, on the Zone Map page and the Quest Arrow's menu; %d is how many waypoints, 5, 10 or 20
L["WAYPOINTS_SHOWN_NEXT"] = "Próximos %d objetivos"
L["WAYPOINTS_SHOWN_ALL"] = "Rota inteira"
L["TAB_WIDE_MAP"] = "Mapa do continente e do mundo"
L["TAB_WIDE_MAP_DESCRIPTION"] =
	"Mapas que mostram muitas zonas de uma vez, onde cada objetivo e cada entrega ganha um marcador menor."
L["SHOW_WIDE_MAP_MARKERS"] = "Mostrar marcadores de pontos de passagem nos mapas do continente e do mundo"
L["SHOW_WIDE_MAP_MARKERS_DESCRIPTION"] =
	"Coloca um marcador nos mapas do continente e do mundo para cada objetivo e entrega, no lugar dos ícones do Questie. Desative para ver os ícones do Questie lá em vez disso."
L["WIDE_MAP_MARKER_SIZE_DESCRIPTION"] =
	"O tamanho dos marcadores da rota nos mapas do continente e do mundo. Cada tamanho é menor lá do que no mapa da zona, já que esses mapas mostram muitas zonas."

--------------------------------------------------------------------------------
-- Options: Quest Route Panel
--------------------------------------------------------------------------------

L["TAB_QUEST_ROUTE"] = "Rota de missões"
L["TAB_QUEST_ROUTE_DESCRIPTION"] =
	"Uma rota pelos seus marcadores de pontos de passagem no mapa da zona, na ordem em que fazê-los, a partir de onde você está."
L["FEATURE_QUEST_ROUTE_NEEDS_MARKERS"] =
	"A Rota de missões passa entre os marcadores de pontos de passagem, então só aparece enquanto Mapas e objetivos está ligado."
L["QUEST_ROUTE_OFF_STILL_ARROW"] =
	"A Rota de missões está desligada, então nenhuma linha é desenhada. Estas configurações continuam escolhendo os pontos de passagem da Seta de missões."
L["ROUTES_LINE_HEADER"] = "Linha da rota"
L["ROUTES_LINE_DESCRIPTION"] = "Os pontos em marcha que vão de você até cada marcador."
L["LINE_SPEED"] = "Velocidade da linha"
L["LINE_SPEED_DESCRIPTION"] = "A rapidez com que os pontos avançam até o próximo marcador."
L["LINE_SPEED_STILL"] = "Parada"
L["LINE_SPEED_SLOW"] = "Lenta"
L["LINE_SPEED_NORMAL"] = "Normal"
L["LINE_SPEED_FAST"] = "Rápida"
L["LINE_OPACITY"] = "Opacidade da linha"
L["LINE_OPACITY_DESCRIPTION"] =
	"O quanto os pontos são sólidos; quanto mais baixa, mais o mapa aparece através deles."
-- TRANSLATORS: a popup with an Okay button each time Plan Ahead (PLAN_AHEAD_ZONE) is chosen
L["PREDICTIVE_ROUTES_POPUP"] =
	"Atenção! Planejar com antecedência organiza a zona inteira de antemão, então seu mapa pode parecer meio maluco. Mas há método nessa loucura! Siga a seta de missões para passar menos tempo correndo e mais tempo ganhando experiência. (="
-- TRANSLATORS: the same setting is a switch on the Quest Arrow's menu, labeled ROUTES_MENU_SHOWN_FLIGHTS
L["SHOW_FLIGHT_PATHS"] = "Mostrar rotas de voo não descobertas como objetivos"
L["SHOW_FLIGHT_PATHS_DESCRIPTION"] =
	"Coloca na rota cada mestre de voo da sua zona cuja rota de voo você ainda não tem, marcado com o ícone de mestre de voo. Em um personagem que já tinha rotas de voo, abra qualquer mapa de voo uma vez para a rota saber quais você tem; até lá, nenhum é adicionado."
L["LOCAL_QUEST_RANGE"] = "Raio de busca"
L["LOCAL_QUEST_RANGE_DESCRIPTION"] =
	"A quantos metros de você quem dá a missão pode estar e ainda contar. Abaixo de 400, você pode passar por quem dá uma missão antes que a rota o perceba."
L["LOCAL_ESCORT_QUESTS"] = "Missões de escolta"
L["LOCAL_ESCORT_QUESTS_DESCRIPTION"] =
	"Guia você a pegar missões em que você protege um PNJ pelo caminho, que levam tempo e muitas vezes um grupo."
L["LOCAL_OTHER_ZONE_QUESTS"] = "Missões com objetivos em outra zona"
L["LOCAL_OTHER_ZONE_QUESTS_DESCRIPTION"] =
	"Guia você a pegar missões com um objetivo, ou a entrega, só fora da sua zona, como uma que manda você para a próxima cidade."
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
-- TRANSLATORS: a section of the Quest Route panel: which quests the route guides you to pick up
L["WHAT_TO_ROUTE_HEADER"] = "O que entra na rota"
L["WHAT_TO_ROUTE_DESCRIPTION"] =
	"As missões no seu registro estão sempre na rota; estas configurações escolhem o que ela guia você a pegar."
L["PLAN_AHEAD_HEADER"] = "Planejar com antecedência"
L["PLAN_AHEAD_DESCRIPTION"] = "Até onde a rota procura missões para pegar."
-- TRANSLATORS: Plan Ahead's three choices, also the choices under ROUTES_MENU_ROUTE_HEADER on the Quest Arrow's menu
L["PLAN_AHEAD_YOURS"] = "Só as minhas missões"
L["PLAN_AHEAD_YOURS_DESCRIPTION"] = "Só as missões do seu registro, como o antigo addon QuestHelper."
L["PLAN_AHEAD_NEARBY"] = "Minhas missões + missões próximas para pegar"
L["PLAN_AHEAD_NEARBY_DESCRIPTION"] = "Quem dá missões perto de você, como pontos de passagem para pegar."
-- TRANSLATORS: the choice that plans the whole zone ahead
L["PLAN_AHEAD_ZONE"] = "Todas as missões da zona"
L["PLAN_AHEAD_ZONE_DESCRIPTION"] =
	"Pegar, objetivos e entregas pela zona inteira, com as missões seguintes, para você pegar tudo de uma parte da zona antes de ir até lá. Objetivos de missões que você ainda não pegou têm um marcador cinza. Planejar mais à frente leva mais tempo para calcular."
L["QUEST_DIFFICULTY_HEADER"] = "Dificuldade das missões"
L["QUEST_DIFFICULTY_DESCRIPTION"] = "Os níveis de missão que a rota guia você a pegar."
L["QUEST_TYPES_HEADER"] = "Tipos de missão para pegar pelo caminho"
L["QUEST_TYPES_DESCRIPTION"] = "Os tipos de missão que a rota guia você a pegar."
-- TRANSLATORS: added to the end of each Quest Types switch's tooltip
L["QUEST_TYPES_UNCHECKED"] = "Desmarcado, ainda aparece no mapa em cinza, com o motivo."
-- TRANSLATORS: Era and Forever call quests with tag 1 Elite; TBC and later call them Group (PICK_UP_GROUP)
L["PICK_UP_ELITE"] = "Missões de elite"
L["PICK_UP_ELITE_DESCRIPTION"] =
	"Guia você a pegar missões de elite. Uma do seu nível dá para fazer sozinho; uma 4 níveis acima pode precisar de um ou dois amigos."
L["PICK_UP_GROUP"] = "Missões de grupo"
L["PICK_UP_GROUP_DESCRIPTION"] =
	"Guia você a pegar missões feitas para grupo. Uma do seu nível muitas vezes dá para fazer sozinho; uma alguns níveis acima pode precisar de um ou dois amigos."
L["PICK_UP_PVP"] = "Missões JxJ"
L["PICK_UP_PVP_DESCRIPTION"] =
	"Guia você a pegar missões em que você luta contra outros jogadores, ou que mandam você a um campo de batalha."
L["PICK_UP_DUNGEON"] = "Missões de masmorra"
-- TRANSLATORS: PICK_UP_DUNGEON on games with heroic dungeons (TBC and later)
L["PICK_UP_DUNGEON_HEROIC"] = "Missões de masmorra e heroicas"
L["PICK_UP_RAID"] = "Missões de raide"
L["PICK_UP_INSTANCE_DESCRIPTION"] = "Guia você só até onde pegar; os objetivos ficam lá dentro."
L["ROUTE_FOCUS_HEADER"] = "Foco da rota"
L["ROUTE_FOCUS_DESCRIPTION"] = "Como a rota escolhe e ordena o que você pega."
L["ROUTE_FOCUS_FASTEST"] = "Conclusão mais rápida"
L["ROUTE_FOCUS_FASTEST_DESCRIPTION"] = "Todas as missões que suas configurações permitem, com a menor caminhada."
-- TRANSLATORS: Experimental: the option is new and may change
L["ROUTE_FOCUS_XP"] = "Mais experiência por hora (experimental)"
L["ROUTE_FOCUS_XP_DESCRIPTION"] =
	"Pula missões que pagam pouco demais pela caminhada até elas. Isto é novo, então seu feedback é bem-vindo."
L["ROUTES_PARTY_HEADER"] = "Grupo"
L["ROUTES_PARTY_DESCRIPTION"] = "O que o seu grupo acrescenta à rota."
L["PARTY_QUESTS"] = "Incluir missões dos membros do grupo"
L["PARTY_QUESTS_DESCRIPTION"] =
	"Em grupo, a rota e a Seta de missões também incluem missões que os membros do seu grupo têm e você não, mostradas como as suas. É preciso ter o Questie dos dois lados para compartilhá-las. As missões de masmorra deles ficam de fora, pois os objetivos ficam dentro da masmorra."
L["GROUP_UP"] = "Reagrupar"
L["GROUP_UP_DESCRIPTION"] =
	"Em grupo, quando alguém na sua zona sai do seu minimapa, a Seta de missões mostra Reagrupar e aponta para essa pessoa, ou para o meio de todos, e o mapa-múndi marca o local, para vocês fazerem missões juntos."

--------------------------------------------------------------------------------
-- Options: Quest Arrow Panel
--------------------------------------------------------------------------------

L["TAB_QUEST_ARROW"] = "Seta de missões"
L["TAB_QUEST_ARROW_DESCRIPTION"] =
	"Uma seta na tela apontando para o próximo ponto de passagem da rota, com o que fazer lá. Passe o mouse sobre ela para ver o menu."
L["QUEST_ARROW_HEADER"] = "Seta"
L["QUEST_ARROW_DESCRIPTION"] = "Onde a Seta de missões fica e qual é o tamanho dela."
L["ARROW_SIZE"] = "Tamanho da seta"
L["ARROW_SIZE_DESCRIPTION"] = "O tamanho da Seta de missões, com o texto embaixo dela."
L["LOCK_ARROW"] = "Travar a Seta de missões"
L["LOCK_ARROW_DESCRIPTION"] = "Mantém a Seta de missões onde está, então arrastá-la não faz nada."
L["RESET_ARROW"] = "Redefinir posição da seta"
L["RESET_ARROW_DESCRIPTION"] = "Coloca a Seta de missões de volta onde ela começa, no alto, no meio da tela."
L["QUEST_ARROW_TEXT_HEADER"] = "Embaixo da seta"
L["QUEST_ARROW_TEXT_DESCRIPTION"] = "O que a Seta de missões lista embaixo dela."
L["SHOW_DISTANCE"] = "Mostrar distância até o próximo objetivo"
-- TRANSLATORS: the first %s is ROUTES_OBJECTIVE_AREA and the second is ROUTES_ARRIVED, as the Quest Arrow shows them
L["SHOW_DISTANCE_DESCRIPTION"] =
	'Mostra a quantos metros fica o próximo ponto de passagem. "%s" e "%s" aparecem de qualquer forma.'
L["SHOW_ARROW_QUESTS"] = "Mostrar missões e objetivos"
L["SHOW_ARROW_QUESTS_DESCRIPTION"] =
	"Lista as missões do próximo ponto de passagem, cada uma com o que falta fazer lá."
L["QUESTS_LISTED"] = "Máximo de missões listadas"
-- TRANSLATORS: %s is ROUTES_MORE_TASKS for 2 quests, as the Quest Arrow shows it
L["QUESTS_LISTED_DESCRIPTION"] =
	'O máximo de missões que a Seta de missões lista embaixo dela para um ponto de passagem. As demais são contadas em uma linha própria, como "%s".'
L["SHOW_ITEM_BUTTONS"] = "Mostrar botões de itens de missão"
L["SHOW_ITEM_BUTTONS_DESCRIPTION"] =
	"Coloca um botão ao lado de cada missão listada pela Seta de missões que tenha um item para usar, como um para arremessar, plantar ou usar em um alvo. Clique nele para usar o item, ou defina uma tecla para Usar item de missão em Teclas de atalho na página Pretty Wide Quest Log para usar o primeiro. Em combate, os botões ficam onde estão até ele terminar."
-- TRANSLATORS: the same setting is a switch on the Quest Arrow's menu, labeled ROUTES_MENU_SHOWN_NEXT
L["SHOW_NEXT_OBJECTIVE"] = "Mostrar próximos objetivos"
-- TRANSLATORS: the first %s is ROUTES_OBJECTIVE_AREA and the second is ROUTES_NEXT_OBJECTIVE, as the Quest Arrow shows them
L["SHOW_NEXT_OBJECTIVE_DESCRIPTION"] =
	'Em "%s", lista "%s" embaixo, esmaecido, com uma setinha até o ponto de passagem seguinte e o que há para fazer lá.'
L["QUEST_ARROW_HIDING_HEADER"] = "Ocultar"
L["QUEST_ARROW_HIDING_DESCRIPTION"] = "Quando a Seta de missões sai do caminho."
L["HIDE_IN_RAIDS"] = "Ocultar em grupos de raide"
L["HIDE_IN_RAIDS_DESCRIPTION"] = "Oculta a Seta de missões enquanto você está em um grupo de raide."
L["HIDE_IN_INSTANCES"] = "Ocultar em instâncias"
L["HIDE_IN_INSTANCES_DESCRIPTION"] = "Oculta a Seta de missões em masmorras, raides e campos de batalha."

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
-- TRANSLATORS: each QUEST_TYPE_* is what the matching QUEST_SUFFIX_* letter above stands for
L["QUEST_TYPE_DUNGEON"] = "masmorra"
L["QUEST_TYPE_RAID"] = "raide"
L["QUEST_TYPE_GROUP"] = "grupo"
L["QUEST_TYPE_ELITE"] = "elite"
L["QUEST_TYPE_PVP"] = "JxJ"
-- TRANSLATORS: %s is the QUEST_LEVEL_LEGEND_ENTRY pairs, joined by LIST_SEPARATOR
L["QUEST_LEVEL_LEGEND"] = "As letras após o nível indicam o tipo de missão. %s."
-- TRANSLATORS: the first %s is a QUEST_SUFFIX_* letter and the second is its QUEST_TYPE_* word, as in "D dungeon"
L["QUEST_LEVEL_LEGEND_ENTRY"] = "%s %s"
L["QUEST_ID"] = "ID da missão %d"
-- TRANSLATORS: a quest reward choice's tooltip line, under the item; it has the coin that marks the choice worth the most at a vendor
L["REWARD_SELLS_MOST"] = "Vende pelo maior valor entre estas recompensas."
L["REWARD_HONOR"] = "Honra:"
-- TRANSLATORS: the first %d is this quest's step in its chain and the second is how many steps the chain has
L["QUEST_CHAIN_PROGRESS"] = "Sequência de missões (%d de %d)"
-- TRANSLATORS: %s is the time left as the game writes it, such as "3 Hr 12 Min"
L["DAILY_RESET"] = "As missões diárias são renovadas em %s."
-- TRANSLATORS: a row in the menu that opens on hovering a Quest ID; shows the quest's Wowhead address to copy
L["WOWHEAD_LINK_ACTION"] = "Obter link do Wowhead"
L["WOWHEAD_LINK_COPY"] = "Pressione Ctrl+C (Cmd+C no Mac) para copiar o link do Wowhead."
-- TRANSLATORS: in the quest list's place while the search box over it matches no quest
L["QUEST_LOG_SEARCH_NONE"] = "Nenhuma missão corresponde."
L["QUEST_MENU_LEAVE_OFF_ROUTE"] = "Deixar fora da rota"
L["HIDE_MAP"] = "Ocultar mapa"
-- TRANSLATORS: a menu row, beside ROUTES_CLICK_LEFT on a quest giver on the quest log's map, and on a world map marker with one quest to pick up; hides the quest from the maps and the route
L["HIDE_QUEST"] = "Ocultar missão"
-- TRANSLATORS: a world map marker's menu row when the marker has several quests to pick up; %s is a quest's name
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
-- TRANSLATORS: an item tooltip's heading after "PWQL //"; the quests that need the item are listed under it
L["ZONE_INFO_NEEDED_FOR"] = "Necessário para"
L["ZONE_INFO_LINK_ITEM"] = "Linkar no chat"
L["ZONE_INFO_IN_BAGS"] = "Nas suas bolsas"
L["ZONE_INFO_IN_BANK"] = "No seu banco"
L["ZONE_INFO_MENU_QUEST"] = "Esta missão"
L["ZONE_INFO_MENU_HERE"] = "Onde você está"
L["ZONE_INFO_MENU_LOG"] = "Suas missões"
L["ZONE_INFO_MENU_AVAILABLE"] = "Mais missões para você"
L["ZONE_INFO_NO_QUESTS"] = "Nenhuma missão de outras zonas para pegar para aqui."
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
-- TRANSLATORS: %s is where a city's gate leads, the zone around it or the city itself, such as "Durotar" or "Orgrimmar"
L["ROUTES_EXIT_TO"] = "Siga para %s"
-- TRANSLATORS: under a quest to pick up on the world map, why the route doesn't go there
L["ROUTES_OFF_ROUTE_ESCORT"] = "Missão de escolta, fora da rota"
L["ROUTES_OFF_ROUTE_ELSEWHERE"] = "Leva a outra zona, fora da rota"
L["ROUTES_OFF_ROUTE_DUNGEON"] = "Missão de masmorra, fora da rota"
L["ROUTES_OFF_ROUTE_RAID"] = "Missão de raide, fora da rota"
L["ROUTES_OFF_ROUTE_LOG_FULL"] = "Registro de missões cheio, fora da rota"
L["ROUTES_OFF_ROUTE_FAR"] = "Além do alcance de busca, fora da rota"
L["ROUTES_OFF_ROUTE_ELITE"] = "Missão de elite, fora da rota"
L["ROUTES_OFF_ROUTE_GROUP"] = "Missão de grupo, fora da rota"
L["ROUTES_OFF_ROUTE_PVP"] = "Missão JxJ, fora da rota"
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
-- TRANSLATORS: the title of the "…" marker's tooltip where the zone map stops drawing the route; in ROUTES_MORE_WAYPOINTS, %d is how many waypoints it hides
L["ROUTES_MORE_WAYPOINT"] = "Mais 1 ponto de passagem"
L["ROUTES_MORE_WAYPOINTS"] = "Mais %d pontos de passagem"
L["ROUTES_MORE_WAYPOINTS_DESCRIPTION"] =
	"O resto da rota, exibido enquanto você passa o mouse. A opção Mostrar no mapa da zona, em Mapa da zona na interface de opções, define quantos o mapa desenha."
L["ROUTES_CLICK_DRAG"] = "Arrastar"
L["ROUTES_CLICK_RIGHT"] = "Clique direito"
L["ROUTES_CLICK_LEFT"] = "Clique esquerdo"
L["ROUTES_CLICK_MIDDLE"] = "Clique do meio"
L["ROUTES_CLICK"] = "Clique"
-- TRANSLATORS: beside ROUTES_CLICK, or the bound key, on a Quest Arrow item button's tooltip
L["ROUTES_CLICK_USE_ITEM"] = "Usar item"
-- TRANSLATORS: the title of a Quest Arrow target button's tooltip; %s is the mob a click targets
L["ROUTES_TARGET_TIP"] = "Selecionar %s"
-- TRANSLATORS: the key binding's name in the game's Key Bindings list, under the add-on's name
L["BINDING_USE_QUEST_ITEM"] = "Usar item de missão"
L["ROUTES_DRAG_MOVE"] = "Mover a Seta de missões"
L["ROUTES_RIGHT_CLICK_IGNORE_WAYPOINT"] = "Ignorar este ponto de passagem"
-- TRANSLATORS: right-clicking a map marker for one objective, which leaves it off the route or puts it back
L["ROUTES_RIGHT_CLICK_IGNORE"] = "Ignorar este objetivo"
L["ROUTES_RIGHT_CLICK_UNIGNORE"] = "Restaurar na rota"
-- TRANSLATORS: beside ROUTES_CLICK or ROUTES_CLICK_RIGHT, on Zone Info and on a map marker for a quest to pick up; puts the quest on the route
L["ROUTES_ADD_TO_ROUTE"] = "Adicionar à rota"
-- TRANSLATORS: as ROUTES_ADD_TO_ROUTE, for a quest to pick up already put on the route; takes it back off
L["ROUTES_TAKE_OFF_ROUTE"] = "Tirar da rota"
L["ROUTES_MIDDLE_CLICK_RESET_ZONE"] = "Redefinir esta zona"
-- TRANSLATORS: beside ROUTES_CLICK on the "…" marker's tooltip; the whole route shows until the map closes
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
-- TRANSLATORS: the menu of the world map's round button that hides or shows the route: its title, and the note under its switch
L["ROUTES_MAP_TOGGLE"] = "Rota e objetivos"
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
-- TRANSLATORS: a choice under WAYPOINTS_SHOWN on the Quest Arrow's menu (no markers on the zone map), and the gray row in the Ignore sub-menu while nothing is ignored
L["ROUTES_MENU_NONE"] = "Nenhum"
-- TRANSLATORS: the Quest Arrow menu's row naming what a right-click on the arrow does
L["ROUTES_MENU_IGNORE_CURRENT"] = "Ignorar objetivos atuais"
-- TRANSLATORS: the Quest Arrow menu's row naming what a middle-click on the arrow does
L["ROUTES_MENU_RESET_ZONE"] = "Redefinir zona atual"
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
L["ROUTES_MENU_SHOWN_FLIGHTS"] = "Rotas de voo"
L["ROUTES_MENU_SHOWN_PARTY"] = "Missões dos membros do grupo"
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
-- TRANSLATORS: a switch in the Quest Arrow menu's Arrow sub-menu, beside Quest Item Buttons
L["ROUTES_MENU_SHOWN_TARGET_BUTTON"] = "Botões de alvo"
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
L["ROUTES_GROUP_UP_DESC"] = "Onde seu grupo se reúne. A seta de missão leva você até aqui até que estejam juntos."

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
