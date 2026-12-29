# Reprendre Pokémon Reverse avec Claude

Ce fichier sert de mémoire pour reprendre le projet dans une nouvelle
conversation. Le détail du jeu lui-même est dans `POKEMON_REVERSE.md`.

## Le projet
- ROM hack « Pokémon Reverse » de TLAFT, basé sur la décompilation
  française de Rouge/Bleu : https://github.com/tlaft/pokered-fr
- Chaque modification a sa branche et sa demande de fusion (PR) sur GitHub.
- La branche `recap` contient `POKEMON_REVERSE.md` (description complète
  et historique), ce fichier et le dossier `outils/`.

## Versions
- **v1** : figée le 10/12/2026. Branches `stable-v1` et `stable-v1-test`.
  On n'y touche plus.
- **BETA** : v1 + les nouveautés. Contenu actuel en plus de la v1 :
  - #37 `cs-automatiques` : CS comme dans Let's Go (CS obtenue une fois +
    badge + Pokémon compatible ; menu et devant l'arbre, l'eau, le rocher) ;
  - #38 `titre-starters` : écran titre avec Carapuce, Bulbizarre, Salamèche
    côte à côte, centrés, sans le joueur, sans défilement ;
  - #39 `difficulte-stats` : adversaires plus forts (gènes max, points de
    stats cachés, niveau des dresseurs calé sur le meilleur Pokémon du joueur) ;
  - #40 `niveau-sauvages` (basée sur #39) : niveau des sauvages calé pareil ;
  - #41 `repousse-route1` (basée sur #40) : Repousse selon le meilleur
    Pokémon, Route 1 garde ses niveaux d'origine ;
  - #42 `maitre-capacites` : Maître des Capacités au Centre Pokémon de
    Céladopole, après l'ouverture de la 2e Ligue. Sa liste d'attaques par
    niveau vient de `outils/tuteur_gen.py` (données de `master`).
- On ne livre plus que le patch BETA (plus de « BETA TEST »).

## Règles de travail avec TLAFT
- Réponses en français. TLAFT parle souvent en vocal : réponses courtes,
  faciles à lire à voix haute.
- **Livrer uniquement des patchs IPS**, jamais de ROM :
  « Pokemon Reverse BETA (Bleu).ips » (et Rouge si besoin).
- Toujours donner le lien https://www.marcrobledo.com/RomPatcher.js/ et :
  « Choisis ta ROM d'origine, puis le patch de la même couleur, et clique
  sur « Apply patch » ».
- TLAFT aime les petites captures d'écran du résultat.
- Une question, « regarde », « juste dis-moi si c'est possible »,
  « ne le fais pas » : répondre **sans rien modifier**.
- « go », « fais », « je veux », « oui », « tu peux / tu pourrais [faire X] » :
  implémenter (sauf s'il dit ensuite de ne pas le faire).
- Pour un changement visuel important : envoyer des images d'abord et le
  laisser choisir.
- Noter chaque modification dans l'historique : la PR sur GitHub **et**
  `POKEMON_REVERSE.md` (branche `recap`).
- Ne pas ajouter de personnages Pokémon dans du contenu entièrement nouveau
  (mini-jeux, etc.) : le mini-jeu de plateforme a été abandonné pour ça.

## Construire les patchs
1. Outils : RGBDS 1.0, Python 3, PyBoy pour tester.
2. Les ROM de base (`pokered.gbc`, `pokeblue.gbc`) se construisent depuis
   `master` : `make RGBDS=<chemin rgbds>/ pokered.gbc pokeblue.gbc`.
3. `outils/buildall.sh` fusionne dans l'ordre toutes les branches de la
   liste `BR` dans `origin/master` (branche `build-normal`), corrige les
   conflits avec `outils/resoudre_conflits.py`, compile, puis crée les IPS
   avec `outils/make_ips.py`. Adapter les chemins `B` (ROM de base) et
   `O` (dossier de sortie) au début du script.
4. Nouvelle modification : créer une branche depuis `build-normal`, la
   pousser, ouvrir une PR, puis l'ajouter à la fin de `BR`.

## Pièges techniques connus
- La banque « home » est pleine. Place libre utilisée : rst $18/$20
  (PlayerIsRunning) et « High Home » $00BE-$00FF (environ 10 octets libres).
  rst $28/$30 sont encore libres.
- Toutes les banques audio sont pleines : pas de musiques de Jaune.
- `farcall` écrase a, bc et hl : renvoyer les résultats par la RAM.
- `FarCopyData` utilise wBuffer, partagé avec wEvoOldSpecies.
- RAM sauvegardée libre : environ 20 octets dans le bloc de 128 octets
  après wDestinationWarpID.
- Événements libres : $918-$9B0 ($980-$983 pris par Jessie et James).
  Trouver un numéro d'événement :
  `printf 'PRINTLN EVENT_X\n' > ev.asm; rgbasm -P includes.asm -o /dev/null ev.asm`
- Apparence inversée : les espèces affichées sont échangées (ex. l'espèce
  VENUSAUR s'affiche en Bulbizarre). Voir `data/pokemon/reverse_display.asm`.
- Écran titre : les tuiles libres sont $00-$30, $50-$5F et $E0-$FF.
- Après `buildall.sh`, le dépôt de travail est sur `build-normal` :
  revenir sur la bonne branche avant de modifier (erreur déjà commise).
- Avant `buildall.sh`, faire `git fetch origin` : le script fusionne les branches
  `origin/...` et reprend sinon un ancien commit.
- PyBoy : faire `tick(2, True)` avant une capture, sinon l'écran est noir.
  Pour marcher ou ouvrir un menu : `button_press`, quelques `tick`, puis
  `button_release` (un simple `button` est souvent ignoré).
- Tester un combat sans jouer : sur la version de test, écrire `wCurOpponent`
  (et `wTrainerNo`, ou `wCurEnemyLevel` pour un sauvage) en RAM dans le
  monde ; `wNumHoFTeams` à 0 évite les revanches des champions.
- `wGrassMons`/`wWaterMons` partagent la RAM avec `wEnemyMons` : rechargés
  à chaque retour sur la carte, mais ne rien y écrire hors combat.
- `buildall.sh` efface `outils/` en route (une branche le suit) : garder une
  copie des scripts hors du dépôt et y pointer.

## Suiveurs des 151 (#43) : prêts mais mis de côté
- Décision de TLAFT (29 décembre) : **seul Pikachu suit le joueur pour le
  moment**. La branche `suiveur-151` marche, mais elle n'est pas dans `BR` de
  `outils/buildall.sh` ni dans les patchs. Ne pas l'activer sans sa demande ;
  pour l'activer, l'ajouter à la fin de `BR`.
- Contenu : le premier POKéMON non K.O. suit le joueur ; ligne « SUIVEUR OUI
  NON » des Options (même réglage que RANGER / SORTIR, `wFollowerHidden`).
- Code : `engine/overworld/follower_*.asm` ; planches dans `gfx/followers/`
  (ShockSlayer / Crystal Clear, à créditer).
- Sur cette branche, la « bank1 » n'a plus que 43 octets libres : mettre le nouveau code ailleurs.
- Testé dans l'émulateur en Bleu (les 151, 4 directions, avec et sans mode
  REVERSE, K.O., combat, changement de carte, vélo, surf, sauvegarde).
  En Rouge : démarrage et Options seulement.
- Le suiveur sautille en marchant ; les planches ont aussi de vraies images de
  pas, pas utilisées (aperçu montré à TLAFT le 29 décembre).

## Idées en attente
- Pokémon sauvages qui « débordent » d'une route à l'autre (TLAFT fait les
  listes à la main). Tableau en français, à relire quand il dit que c'est
  prêt, puis à reporter dans `data/wild/` (noms anglais) :
  https://claude.ai/artifact/2RJa1JawAsHPe8XkVvZocF
  Fait avec `outils/sauvages_extraire.py` puis `outils/sauvages_tableur.py`.
  Les listes de Super Canne sont partagées entre plusieurs lieux.
  Carte de Kanto avec les Pokémon de chaque lieu : `outils/carte_rendu.py`
  (dessine Kanto depuis `maps/*.blk`) puis `outils/carte_pokemon.py`
  (étiquettes depuis le tableau .xlsx).
  Depuis #40, les niveaux du tableau sont des niveaux de base que le jeu
  remonte selon l'équipe (sauf Route 1 et Random City).
- Niveaux des dresseurs +10 ou 20 % (proposé, pas demandé pour l'instant).
- Décidé (20/12) : les Pokémon placés à un endroit fixe (Ronflex, oiseaux
  légendaires, Mewtwo, Mew) gardent leur niveau. Ne plus le proposer.
  TLAFT remaniera lui-même les Pokémon sauvages.
- Faire évoluer les Pokémon des dresseurs et des sauvages dont le niveau
  monte (TLAFT : « on verra après »).
- Attaques choisies à la main pour les champions d'arène.
- Taux de capture selon le stade d'évolution.
- Pokémon de la démo Space World.
- Combats contre deux dresseurs à la suite (alternative aux vrais combats
  en double, jugés trop lourds).

## Pas encore testé dans l'émulateur
- Choix du starter chez Chen, équipes de la 2e Ligue, starters offerts.
- Pikachu qui suit en mode Reverse, icônes et fiches du Pokédex.
- SELECT avec les cannes, la Corde Sortie et la Poké Flûte.
- Coupe et Force devant un arbre ou un rocher avec un Pokémon compatible
  qui ne connaît pas l'attaque (Surf testé et OK).

## Abandonné
- PR #32 `xp-inversee` (XP selon le stade inversé) : fermée le 20/12/2026,
  retirée de `buildall.sh` (patch identique sans elle).
- Pikachu Surfeur et le mini-jeu de plateforme (branche `pixou-aventure`,
  PR #36 fermée).
