# Pokémon Reverse — récapitulatif

Hack de Pokémon Rouge et Bleu (version française) où les Pokémon ont
**l'apparence inversée** : ils ont l'air d'être à leur dernier stade au
début et « régressent » en évoluant. Seule l'apparence change : ce sont
les vrais Pokémon du jeu d'origine.

État au 9 décembre 2026. La ROM compile. Les dernières nouveautés (Random
City, le rival qui choisit en premier, l'écran titre, la capture) ont été
essayées sur émulateur ; le reste doit encore être vérifié en jouant.

Il n'y a que deux patchs par couleur : le jeu complet (`Pokemon Reverse`)
et la partie de test (`Pokemon Reverse TEST`). Random City fait partie des
deux.

## Demandes de fusion

| PR | Contenu |
|---|---|
| [#1](https://github.com/tlaft/pokered-fr/pull/1) | Starters au dernier stade, régression, attaques, badges, CS |
| [#3](https://github.com/tlaft/pokered-fr/pull/3) | Miyazawa et Mew sous le camion de Carmin sur Mer |
| [#4](https://github.com/tlaft/pokered-fr/pull/4) | IA, style Défini, Multi Exp, nom et crédits |
| [#5](https://github.com/tlaft/pokered-fr/pull/5) | Attaques inutiles et Flash supprimées, Grotte éclairée (inclut #1) |
| [#6](https://github.com/tlaft/pokered-fr/pull/6) | 2e Ligue et revanches des champions d'arène, niv. 100 (inclut #1) |
| [#8](https://github.com/tlaft/pokered-fr/pull/8) | Courir en maintenant B |
| [#9](https://github.com/tlaft/pokered-fr/pull/9) | Skateboard au choix avec la Bicyclette |
| [#10](https://github.com/tlaft/pokered-fr/pull/10) | CS sur la carte, objets interdits, niveaux plafonnés, barre d'EXP… |
| [#11](https://github.com/tlaft/pokered-fr/pull/11) | Combat contre le Prof. Chen |
| [#12](https://github.com/tlaft/pokered-fr/pull/12) | Régression de toutes les lignées et des dresseurs (inclut #5 et #1) |
| [#13](https://github.com/tlaft/pokered-fr/pull/13) | « VERSION REVERSE » en vert sur l'écran titre, Florizarre en premier |
| [#14](https://github.com/tlaft/pokered-fr/pull/14) | Les adversaires utilisent leurs PP, attaque au réveil |
| [#15](https://github.com/tlaft/pokered-fr/pull/15) | Bugs de combat d'origine corrigés (inclut #14) |
| [#16](https://github.com/tlaft/pokered-fr/pull/16) | Les dresseurs n'utilisent plus d'objets (inclut #15) |
| [#17](https://github.com/tlaft/pokered-fr/pull/17) | Boutiques : Poké Balls et Repousses ; plus de Super/Hyper Ball ; boissons limitées |
| [#18](https://github.com/tlaft/pokered-fr/pull/18) | Attaques d'origine par lignée, niveaux d'origine inversés ×1,2 (inclut #12) |
| [#19](https://github.com/tlaft/pokered-fr/pull/19) | Mode REVERSE au choix chez le Prof. Chen après la Ligue (inclut #11) |
| [#20](https://github.com/tlaft/pokered-fr/pull/20) | Phrases du rival quand il gagne |
| [#21](https://github.com/tlaft/pokered-fr/pull/21) | Nuzlocke toujours actif (inclut #20) |
| [#22](https://github.com/tlaft/pokered-fr/pull/22) | Casino : choix entre 500 et 50 jetons |
| [#23](https://github.com/tlaft/pokered-fr/pull/23) | Les deux autres starters à recevoir, comme dans Jaune |
| [#24](https://github.com/tlaft/pokered-fr/pull/24) | Le rival choisit son starter en premier (inclut #19) |
| [#25](https://github.com/tlaft/pokered-fr/pull/25) | Capture plus difficile (taux ÷2) |
| [#34](https://github.com/tlaft/pokered-fr/pull/34) | Le colis de Chen contenait les chaussures de course |
| [#33](https://github.com/tlaft/pokered-fr/pull/33) | Objet associé à SELECT |
| [#35](https://github.com/tlaft/pokered-fr/pull/35) | Mode Reverse : seule l'apparence s'inverse (remplace #1, #12, #18, #32) |
| [#32](https://github.com/tlaft/pokered-fr/pull/32) | Mode Reverse : l'XP rapportée suit le stade inversé (retiré par #35, fermée) |
| [#31](https://github.com/tlaft/pokered-fr/pull/31) | Jessie, James et Miaouss aux endroits de Pokémon Jaune |
| [#30](https://github.com/tlaft/pokered-fr/pull/30) | Sac : 50 places au lieu de 20 |
| [#29](https://github.com/tlaft/pokered-fr/pull/29) | Céladopole : Claude chez les concepteurs, annonce de la 2e Ligue |
| [#28](https://github.com/tlaft/pokered-fr/pull/28) | Parmanie : barrière retirée devant le Centre Pokémon |
| [#27](https://github.com/tlaft/pokered-fr/pull/27) | Centre Pokémon : l'infirmière soigne directement |
| [#26](https://github.com/tlaft/pokered-fr/pull/26) | Pikachu suit le joueur et surfe, comme dans Jaune (basée sur `random-city`) |
| [#39](https://github.com/tlaft/pokered-fr/pull/39) | Adversaires plus forts : gènes parfaits, points de stats cachés, niveau calé sur le joueur (BETA) |
| [#40](https://github.com/tlaft/pokered-fr/pull/40) | Niveau des Pokémon sauvages calé sur le joueur (inclut #39, BETA) |
| [#41](https://github.com/tlaft/pokered-fr/pull/41) | Repousse selon le meilleur Pokémon, Route 1 sans calage (inclut #40, BETA) |
| [#42](https://github.com/tlaft/pokered-fr/pull/42) | Maître des Capacités au Centre Pokémon de Céladopole (BETA) |
| [#43](https://github.com/tlaft/pokered-fr/pull/43) | Le premier Pokémon de l'équipe suit le joueur (les 151), réglage SUIVEUR dans les Options (BETA) |

Branche `random-city` (sans demande de fusion, elle contient déjà toutes
les autres) : Random City, voir plus bas. Elle fait partie des patchs.

Idées abandonnées :
- pour Random City : l'entrée à Bourg-Palette, la petite porte avec un
  panneau, le tunnel du Machoc, la Boutique et l'arène au hasard
  (remplacées par le poste de garde de Carmin et la maison de Giovanni).

## Apparence inversée (#35, remplace #1, #12, #18 et #32)
- Chaque Pokémon est le **vrai Pokémon d'origine** : stats, types,
  attaques, XP rapportée, taux de capture et évolutions normales
  (Bulbizarre au niv. 16 et 32…). Les évolutions **par échange** se font
  au **niv. 37**.
- En mode REVERSE, il est seulement **montré** comme l'autre bout de sa
  lignée : image, nom, cri, icône et entrée du Pokédex. Un vrai
  BULBIZARRE (stats et attaques de Bulbizarre, Fouet Lianes au niv. 13)
  s'affiche **FLORIZARRE** ; il prend l'apparence d'HERBIZARRE au niv. 16,
  puis de BULBIZARRE au niv. 32, en étant en vrai un Florizarre.
- Lignée à 2 stades : les deux apparences sont échangées (un vrai
  Magicarpe s'affiche LEVIATOR). Le stade du milieu, Évoli et ses
  évolutions, et les Pokémon sans évolution gardent leur apparence.
- **Starters** : un vrai Bulbizarre, Salamèche ou Carapuce (niv. 5),
  affiché FLORIZARRE, DRACAUFEU ou TORTANK.
- **Dresseurs** : équipes du jeu d'origine (un Rattata du début
  s'affiche RATTATAC). Chen, Miyazawa, Mew, Jessie et James gardent
  leurs vrais Pokémon, donc affichés à l'envers (le Léviator de Chen
  s'affiche MAGICARPE).
- Les Pokémon sauvages sont ceux du jeu d'origine (Route 1 : des
  Roucool affichés ROUCARNAGE).

## Règles du jeu
- **Badges** : plus aucun bonus de stats (#1).
- **CS** : elles peuvent être oubliées partout (#1).
- **Style de combat** bloqué sur **Défini** (#4).
- **Multi Exp** : la moitié de l'expérience va aux Pokémon qui ont
  combattu, l'autre moitié **seulement au 2e Pokémon** de l'équipe (#4).
- **IA de tous les dresseurs** réécrite (#4) : meilleure attaque selon
  puissance × efficacité sur les deux types × bonus de type × précision ;
  attaques sans effet presque jamais utilisées ; statuts (Poudre Dodo,
  Toxik, Onde Folie, Vampigraine...) seulement s'ils servent ; soins
  sous la moitié des PV.
- **Objets en combat** (#10, #16) : interdits contre les dresseurs ; contre
  les Pokémon sauvages, seules les Poké Balls sont permises. Les dresseurs
  n'utilisent plus d'objets non plus.
- **Soins** (#10) : les objets de soin ne s'utilisent qu'à la **Ligue**
  (du Plateau Indigo au Hall of Fame). Les boissons ne soignent jamais :
  elles servent seulement à l'échange sur le toit du Centre commercial
  de Céladopole.
- **Boutiques** (#17) : partout, seulement des **Poké Balls** et les
  Repousses d'origine du magasin. Plateau Indigo : Poké Ball, Potion Max,
  Total Soin, Repousse Max. Centre commercial de Céladopole (2e étage) :
  Poké Ball et Super Repousse.
- **Capture plus difficile** (#25) : le taux de capture de chaque Pokémon
  sauvage est divisé par 2 (Magicarpe 255 → 127, Bulbizarre 45 → 22).
  La Master Ball attrape toujours.
- **Plus de Super Ball ni d'Hyper Ball** (#17) : celles cachées ou posées
  au sol (Caverne Azurée comprise) sont devenues des Poké Balls. Restent
  la Poké Ball et la Master Ball.
- **Distributeurs** (#17) : 4 boissons en tout pour toute la partie
  (2 Eau Fraîche, 1 Soda Cool, 1 Limonade). Plus de Potion dans le PC au
  début du jeu.
- **Nuzlocke toujours actif** (#21) : un Pokémon K.O. est mort et quitte
  l'équipe à la fin du combat (ou après le poison). Si toute l'équipe
  meurt : « GAME OVER », la sauvegarde est effacée et le jeu redémarre.
  Pas de règle de première rencontre.
- **Niveau maximum selon les badges** (#10) : 10 sans badge, puis 20, 30…
  jusqu'à 90 avec les 8 badges, et 100 après le Temple de la Renommée.
  Au plafond, plus
  d'expérience, et les Super Bonbons sont sans effet.
- **Attaques supprimées** des attaques apprises et de départ (#5) :
  Danse-Lames, Cyclone, Jet de Sable, Mimi-Queue, Groz'Yeux, Rugissement,
  Hurlement, Brume, Croissance, Sécrétion, Méditation, Hâte, Téléport,
  Grincement, Reflet, Armure, Lilliput, Brouillard, Repli, Boul'Armure,
  Bouclier, Mur Lumière, Buée Noire, Protection, Puissance, Amnésie,
  Télékinésie, Trempette, Acidarmure, Affûtage, Conversion, Clonage.
  - Gardées : statuts, Vampigraine, Soin, E-Coque, Repos, Ténèbres,
    Patience, Entrave, Copie, Métronome, Mimique, Morphing.
  - Abra, Magicarpe, Chrysacier et Coconfort commencent avec Charge.
  - Peter : Ultralaser au lieu de Bouclier.
- **Flash** : plus aucun Pokémon ne peut l'apprendre ; la CS05 existe
  toujours (emplacement libre). La **Grotte** n'est plus sombre (#5).
- **PP des adversaires** (#14) : chaque attaque adverse coûte des PP
  (gardés entre les changements de Pokémon chez les dresseurs), Lutte
  quand il n'en reste plus, l'IA évite les attaques sans PP.
- **Sommeil** (#14) : un Pokémon qui se réveille attaque dans le même tour
  (joueur et adversaire) ; on choisit son attaque même endormi.
- **Bugs de combat corrigés** (#15) : attaques à 100 % qui ratent 1 fois
  sur 256, Puissance (×4 au lieu de ÷4), Clone à 0 PV, messages
  d'efficacité contre les doubles types, attaques qui drainent contre un
  Clone, Vol/Tunnel invulnérables, Soin à 255/511 PV près, Buée Noire et
  gel, IA des Topdresseuses et d'Auguste, etc. Pas corrigé : Riposte.
- **Adversaires plus forts** (#39, BETA) :
  - Pokémon des dresseurs : gènes au maximum et points de stats cachés
    selon leur niveau (60 000 au niv. 100), comme un Pokémon bien entraîné.
  - Pokémon sauvages : pareil pendant le combat. Une fois capturé, il
    retrouve ses vrais gènes et des stats normales.
  - Niveau des dresseurs calé sur le **meilleur Pokémon du joueur** : si le
    meilleur Pokémon du dresseur est en dessous, toute son équipe monte de
    la différence (écarts gardés). Un dresseur déjà plus haut ne change pas.
    Les attaques suivent le niveau, pas les évolutions (un Rattata reste un
    Rattata).
  - Niveau des **Pokémon sauvages** calé de la même façon (#40) : le plus
    fort de la liste (herbes, eau, Canne, Bonne Canne, Super Canne du lieu)
    prend le niveau du meilleur Pokémon du joueur, les autres gardent leur
    écart. Pas pour Random City, ni la **Route 1** (#41, pour s'entraîner),
    ni les Pokémon fixes (Ronflex, Mew…).
  - **Repousse** (#41) : elle bloque tout Pokémon sauvage dont le niveau ne
    dépasse pas celui du meilleur Pokémon de l'équipe.
- **Bug d'origine corrigé** (#3) : un Pokémon capturé après avoir utilisé
  Morphing garde son espèce (avant, il devenait Métamorph).

## Confort (#8, #9, #10)
- **Courir** en maintenant B (vitesse du vélo), une fois le colis livré au
  Prof. Chen : il contenait des chaussures de course pour le joueur (#34).
- **Skateboard** : au magasin de vélos d’Azuria, choix entre la
  Bicyclette et le Skateboard (sprite de la démo Space World 1997), et
  échange possible à tout moment.
- **CS sur la carte** : face à un arbre, à l'eau ou à un rocher, appuyer
  sur A propose Coupe, Surf ou Force si on a le badge et qu'un Pokémon
  de l'équipe connaît la CS.
- **Repousse** : quand l'effet se termine, le jeu propose d'en utiliser
  une autre (la plus forte du sac).
- **Barre d'expérience** sous les PV du Pokémon du joueur, en combat ;
  elle se remplit de droite à gauche, en gris clair, et rejoint le cadre
  à angle droit.
- **Icône Poké Ball** ronde en combat sauvage si l'espèce est déjà capturée.
- **Le premier Pokémon suit le joueur** (#43, BETA) : le premier Pokémon de
  l'équipe qui n'est pas K.O. marche derrière le joueur, dans les
  4 directions, pour les 151 espèces (en mode REVERSE, celle qu'il montre).
  Sprites de ShockSlayer et de l'équipe de Pokémon Crystal Clear (crédits
  dans `gfx/followers/CREDITS.md`) ; Pikachu garde son sprite de Jaune. On
  peut lui parler (son nom et son cri). Ligne **SUIVEUR OUI / NON** dans les
  Options, enregistrée avec la partie : c'est le même réglage que RANGER /
  SORTIR du menu POKéMON. Il disparaît à vélo et en surf.
- **Surf sur Pikachu** (#26) : avec un Pikachu dans l'équipe, on surfe sur
  lui (sprite de Jaune) au lieu du Phoque.
- **Objet sur SELECT** (#33) : dans le sac, UTIL. / JETER / SELECT.
  Bicyclette, skateboard, cherch'objet, cannes, corde sortie ou poké flûte
  s'utilisent ensuite d'un appui sur SELECT.
- **Jessie, James et Miaouss** (#31) : comme dans Pokémon Jaune, au Mont
  Sélénite, au Repaire Rocket, à la Tour Pokémon et chez Sylphe SARL. Ils
  parlent, combattent (équipes de Jaune), puis s'envolent et disparaissent.
  Musique : celle des sbires Rocket (celle de Jaune ne rentre pas).
- **Sac** (#30) : 50 places au lieu de 20. Les anciennes sauvegardes
  gardent leurs objets.
- **Claude** (#29) : un petit extraterrestre dans la salle des concepteurs
  de Céladopole présente le jeu (« J'ai codé POKéMON REVERSE avec les
  idées de TLAFT! »).
- **Parmanie** (#28) : le poteau qui bloquait l'accès au Centre Pokémon
  par l'est est retiré (comme dans Yellow Legacy).
- **Centre Pokémon** (#27) : l'infirmière soigne directement, sans
  question ni menu.
- **Casino** (#22) : le caissier laisse le choix entre 500 jetons
  (10 000 ¥) et 50 jetons (1 000 ¥).

## Début de partie
- **Le rival choisit en premier** (#24) : dans le labo, il prend une
  Poké Ball au hasard (il marche jusqu'à la table puis revient), puis le
  joueur choisit parmi les deux qui restent.
- **Les deux autres starters** (#23), niv. 10, comme dans Jaune : Florizarre
  par Mélanie (Azuria), Dracaufeu par Damien (Route 24), Tortank par un
  agent à Carmin sur Mer après le Badge Foudre. La lignée choisie par le
  joueur n'est pas proposée.
- **Phrases du rival** (#20) : quand le joueur perd contre le rival, le
  rival dit sa phrase de victoire.

## Après la Ligue
- **Miyazawa et Mew** (#3) : le quai de Carmin sur Mer est rouvert (sans
  l'Océane). Miyazawa, vainqueur de la Nintendo Cup 97 (Space World 1997),
  attend devant le camion avec son équipe de la finale, niv. 100, avec
  ses vraies attaques : Lippoutou, Artikodin, Tauros, Électrode, Staross,
  Kangourex. Une fois battu, on pousse le camion d'une case avec **Force**
  (par la gauche ou la droite) et **Mew niv. 80** attaque aussitôt
  (combat unique).
- **2e Ligue** (#6, #29) : ouverte seulement une fois le Pokédex complété
  (150 Pokémon capturés, sans Mew) et après le premier Temple de la
  Renommée. Le concepteur de Céladopole l'annonce après le diplôme.
  Chaque membre tire à chaque combat 6 Pokémon
  niv. 100 au premier stade, au hasard selon ses types. Le rival garde
  son starter (premier stade) en dernier.
- **Maître des Capacités** (#42, BETA) : un vieil homme au Centre Pokémon
  de Céladopole, présent dès que la 2e Ligue est ouverte. Gratuit. Il
  apprend à un Pokémon de l'équipe ses attaques par niveau du jeu d'origine
  (jusqu'à son niveau, **attaques supprimées comprises** puisque c'est le
  joueur qui choisit) et les attaques des CT et CS qu'il peut apprendre.
- **Revanches des champions d'arène** (#6) : on peut les redéfier en leur
  parlant (sans nouveau badge ni CT). Ils tirent 6 Pokémon niv. 100 au
  premier stade dans leur type. Giovanni, lui, est dans Random City.
- **Prof. Chen** (#11, #19) : dans son labo, menu POKéDEX / COMBAT /
  REVERSE. POKéDEX : il évalue le Pokédex. Son équipe d'origine inutilisée de Rouge/Bleu, au
  **niv. 100** : Tauros, Noeunoeuf, Arcanin, Léviator et le starter que
  ni le joueur ni le rival n'ont pris. Musique du combat final.
  REVERSE (#19, #35) : active ou désactive le mode Reverse à tout moment.
  Sans le mode Reverse, chaque Pokémon a sa vraie apparence ; ceux qui
  portent encore le nom de leur espèce sont renommés (équipe et boîtes).
- **Écran titre** (#13) : « VERSION REVERSE » en vert sous le logo
  Pokémon, à la place de « Version Rouge / Bleue », et Florizarre est le
  premier Pokémon affiché.
- **Nom** : la ROM s'appelle **POKEMON REVERSE**, avec une page dans les
  crédits de fin (« avec l'aide de Claude (Anthropic) ») (#4).

## Random City (après la Ligue)
Branche `random-city`, incluse dans les patchs :
- **Accès** : après la Ligue, le Machoc du chantier de **Carmin sur Mer**
  a fini de damer le terrain : un bâtiment apparaît. C'est un poste de
  garde, comme ceux de Safrania, qui mène à Random City. Le Prof. Chen le
  dit une seule fois, à la fin du premier Hall of Fame ; le Croupier du
  chantier le dit aussi.
- **Une nouvelle ville à chaque visite** (elle reste la même tant qu'on ne
  retourne pas à Carmin ; la ville tirée est enregistrée dans la
  sauvegarde) : hautes herbes, Centre Pokémon (à la place de celui-ci
  ou de la maison de Giovanni, en haut ou en bas), 2 habitants,
  5 dresseurs aux équipes au hasard. Pas de Boutique.
- **La petite maison de Giovanni** : après la Ligue, Giovanni quitte
  l'arène de Jadielle et attend dans une petite maison de Random City.
  On peut l'affronter une fois par visite, avec son équipe de revanche
  (6 Pokémon Sol niv. 100 au hasard). « Je reviendrai encore plus fort! »
- **Étang** pour Surf et la pêche (Pokémon Eau au hasard ; la Super Canne
  aussi).
- **Mini-grotte** au hasard : entrée dans une petite colline, rochers,
  étang, 3 dresseurs (Montagnard, Intello, Rocket), Pokémon sauvages.
- **Niveaux** selon le plafond des badges : sauvages 8 à 3 niveaux en
  dessous, dresseurs 5 à 1 niveaux en dessous.
- Sortie par le poste de garde, en haut à gauche.
- Pas d'arbres au hasard dans la ville (aucune zone inaccessible), et les
  dresseurs n'engagent pas le combat quand le joueur surfe.

## CS comme dans Let's Go (#37, BETA)
Idée de TLAFT : c'est le joueur qui « connaît » les CS, pas un Pokémon
(Pikachu n'est pas forcément dans l'équipe). Une CS s'utilise depuis le
menu d'un Pokémon quand :
1. le joueur a obtenu la CS une fois (pas besoin de la garder dans le sac) ;
2. il a le badge requis ;
3. le Pokémon peut apprendre cette CS.
Le Pokémon n'a pas besoin de connaître l'attaque. On peut toujours
apprendre la CS comme vraie attaque pour combattre avec.
C'est valable dans le menu et quand on appuie sur A devant un arbre,
l'eau ou un rocher.

## Écran titre : les trois starters (#38, BETA)
Carapuce à gauche, Bulbizarre au milieu, Salamèche à droite, resserrés et
centrés entre « VERSION REVERSE » et le copyright. Ils restent affichés sans défiler ni changer. Le joueur n'est
plus sur l'écran titre.

## Version de test
Branche `version-test` (sans demande de fusion) : nouvelle partie avec
les 8 badges, le Champion battu et le Panthéon déjà fait (Random City est
ouverte), tous les lieux de Vol, le Pokédex complet, 99 Master Balls,
999 999 ¥ et une équipe niv. 100 avec les CS (Mewtwo, Dracaufeu,
Lokhlass, Ronflex, Électhor, Dracolosse).

## Décisions en attente
1. **Attaques choisies à la main** pour les Champions (et peut-être le
   Conseil 4 et le rival), au lieu des attaques automatiques selon le
   niveau.
2. **Taux de capture selon le stade** (à faire ensemble avec une liste
   des 151 Pokémon) :
   - lignées à 3 stades : le premier stade (Salamèche, Ptitard…) le plus
     dur, le dernier (Tartard…) le plus facile ;
   - lignées à 2 stades (Rattata…) : moyennement dur ;
   - Pokémon sans évolution (Tauros, Lippoutou…) : très dur.
   En attendant, le taux de tous les Pokémon est divisé par 2.
3. **CT** qui enseignent encore des attaques supprimées : Danse-Lames,
   Cyclone, Téléport, Reflet, Protection, Clonage → les remplacer par
   quelles attaques ?
4. **CS05** (ancienne Flash) : quelle attaque à la place ?
5. **Sac plus grand** : rend les anciennes sauvegardes incompatibles.
6. Ce que dit **Miyazawa** quand on le bat.
7. **Niveau maximum 150** (le niveau des sauvages suit l'équipe depuis #40).
8. **Niveaux des dresseurs +10 ou 20 %** en plus de #39, si les combats
   restent trop faciles.

## Reste à faire
- **Tester en jeu** toutes les nouveautés ci-dessus, en particulier :
  les phrases de fin de combat raccourcies (Chen, Miyazawa, revanches,
  Random City), la phrase de Chen au premier Hall of Fame, Giovanni
  absent de l'arène de Jadielle, Surf et pêche dans Random City.
- **Pokémon sauvages** au dernier stade (prévu à la main).
- Équilibrage : beaucoup de Pokémon commencent avec une seule attaque.

## Comment jouer
Les patchs IPS s'appliquent sur une ROM française d'origine, par exemple
avec [Rom Patcher JS](https://www.marcrobledo.com/RomPatcher.js/) :

| Patch | ROM d'origine | SHA-1 |
|---|---|---|
| `Pokemon Reverse (Rouge).ips` | Pokémon Version Rouge (France) | `47a7622fa30e6402a3891fe65b3a930bf9bd7aec` |
| `Pokemon Reverse (Bleu).ips` | Pokémon Version Bleue (France) | `47faa910d0e073c600665bf9c83b6bd17babdf8a` |

Les patchs `TEST` donnent la partie de test décrite plus haut.

**Versions** : la v1 (branches `stable-v1` et `stable-v1-test`) est figée.
Les nouveautés arrivent dans les patchs `BETA` (« Pokemon Reverse BETA
(Bleu).ips », etc.). Une sauvegarde faite sur une BETA peut ne pas marcher
sur la v1.

Pour compiler soi-même : installer RGBDS 1.0, fusionner les branches
voulues (toutes les demandes de fusion ouvertes, plus `version-test` pour
la version de test, puis `random-city` et `pikachu-suit` en dernier), puis lancer `make`
(voir `INSTALL.md`).
