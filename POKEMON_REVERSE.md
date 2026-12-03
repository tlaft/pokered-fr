# Pokémon Reverse — récapitulatif

Hack de Pokémon Rouge (version française) où les Pokémon commencent à
leur dernier stade et **régressent** en montant de niveau.

État au 3 décembre 2026. **Rien n'a encore été testé en jeu** : la ROM
compile, mais chaque nouveauté doit être vérifiée sur émulateur.

## Ce qui est fait

| Demande de fusion | Contenu |
|---|---|
| [#1](https://github.com/tlaft/pokered-fr/pull/1) | Starters au dernier stade, régression, attaques, badges, CS |
| [#2](https://github.com/tlaft/pokered-fr/pull/2) | Le Pokémon de tête suit le joueur |
| [#3](https://github.com/tlaft/pokered-fr/pull/3) | Miyazawa et Mew sous le camion de Carmin sur Mer |
| [#4](https://github.com/tlaft/pokered-fr/pull/4) | IA, style Défini, Multi Exp, nom et crédits |
| [#5](https://github.com/tlaft/pokered-fr/pull/5) | Attaques inutiles et Flash supprimées, Grotte éclairée (inclut #1) |
| [#6](https://github.com/tlaft/pokered-fr/pull/6) | 2e Ligue et revanches des champions d'arène, niv. 100 (inclut #1) |

### Régression des starters (#1)
- Starters : **Dracaufeu, Tortank, Florizarre** (niv. 5).
- Régression : dernier stade → stade du milieu au **niv. 25** → premier
  stade au **niv. 45**.
- Les attaques suivent la progression d'origine : Florizarre a les
  attaques de départ et la liste d'apprentissage de Bulbizarre, et
  inversement (pareil pour les deux autres lignées).
- Le starter du rival suit la même règle selon son niveau.

### Règles du jeu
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

### Nouveautés
- **Pokémon qui suit** (#2) : le 1er Pokémon de l'équipe marche derrière
  le joueur avec son icône animée du menu. Caché à vélo, en Surf, pendant
  les dialogues et s'il est K.O. Pas de collision.
- **Miyazawa et Mew** (#3) : après le Panthéon, le quai de Carmin sur Mer
  est rouvert (sans l'Océane). Miyazawa, vainqueur de la Nintendo Cup 97
  (Space World 1997), attend devant le camion avec son équipe de la
  finale, niv. 100, avec ses vraies attaques :
  Lippoutou, Artikodin, Tauros, Électrode, Staross, Kangourex.
  Il se présente comme le premier champion Pokémon au monde et propose
  au joueur de prendre sa place.
  Une fois battu, on pousse le camion avec **Force** (par la gauche ou la
  droite) et **Mew niv. 80** apparaît (combat unique).
- **2e Ligue** (#6) : après le Panthéon, chaque membre tire à chaque
  combat 6 Pokémon niv. 100 au premier stade, au hasard selon ses types.
  Le rival garde son starter (premier stade) en dernier.
- **Revanches des champions d'arène** (#6) : après le Panthéon, on peut
  les redéfier en leur parlant (sans nouveau badge ni CT). Ils tirent
  6 Pokémon niv. 100 au premier stade dans leur type, comme la 2e Ligue.
  Giovanni revient dans l'arène de Jadielle.
- **Nom** : la ROM s'appelle **POKEMON REVERSE**, avec une page dans les
  crédits de fin (« avec l'aide de Claude (Anthropic) ») (#4).

## Décisions en attente
1. **CT** qui enseignent encore des attaques supprimées : Danse-Lames,
   Cyclone, Téléport, Reflet, Protection, Clonage → les remplacer par
   quelles attaques ?
2. **CS05** (ancienne Flash) : quelle attaque à la place ?
3. **Combat contre le Prof. Chen** après la Ligue : son équipe.
4. **Sac plus grand** : rend les anciennes sauvegardes incompatibles.

## Reste à faire
- **Tester en jeu** toutes les nouveautés ci-dessus.
- **Régression des autres lignées** (pour l'instant seulement les starters),
  y compris par pierre et par échange.
- **Dresseurs, champions d'arène et rival** au dernier stade.
- **Pokémon sauvages** au dernier stade (prévu à la main).
- **Logo de l'écran titre** : affiche encore « Version Rouge ».
- Le Pokémon qui suit ne passe pas derrière les hautes herbes.
- Équilibrage : beaucoup de Pokémon commencent avec une seule attaque.

## Comment jouer
Le patch `Pokemon Reverse.ips` s'applique sur une ROM
**Pokémon Version Rouge (France)** d'origine (SHA-1
`47a7622fa30e6402a3891fe65b3a930bf9bd7aec`), par exemple avec
[Rom Patcher JS](https://www.marcrobledo.com/RomPatcher.js/).

Pour compiler soi-même : installer RGBDS 1.0, fusionner les branches
voulues, puis lancer `make` (voir `INSTALL.md`).
