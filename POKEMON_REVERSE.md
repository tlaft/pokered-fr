# Pokémon Reverse — récapitulatif

Hack de Pokémon Rouge et Bleu (version française) où les Pokémon commencent
à leur dernier stade et **régressent** en montant de niveau.

État au 4 décembre 2026. **Presque rien n'a été testé en jeu** : la ROM
compile, mais chaque nouveauté doit être vérifiée sur émulateur.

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
| [#13](https://github.com/tlaft/pokered-fr/pull/13) | « REVERSE » sur l'écran titre |
| [#14](https://github.com/tlaft/pokered-fr/pull/14) | Les adversaires utilisent leurs PP, attaque au réveil |
| [#15](https://github.com/tlaft/pokered-fr/pull/15) | Bugs de combat d'origine corrigés (inclut #14) |
| [#16](https://github.com/tlaft/pokered-fr/pull/16) | Les dresseurs n'utilisent plus d'objets (inclut #15) |
| [#17](https://github.com/tlaft/pokered-fr/pull/17) | Boutiques : Poké Balls, Repousses et Total Soin seulement |
| [#18](https://github.com/tlaft/pokered-fr/pull/18) | Attaques d'origine par lignée, niveaux d'origine inversés ×1,2 (inclut #12) |

Abandonné : le Pokémon qui suit le joueur ([#2](https://github.com/tlaft/pokered-fr/pull/2),
fermée ; le code reste dans la branche `pokemon-qui-suit`).

## Régression de toutes les lignées (#12, #18)
- Seule l'**apparence** est inversée : on commence avec l'apparence du
  dernier stade, puis le Pokémon régresse.
- **Niveaux** : ceux du jeu d'origine, inversés, avec le même
  multiplicateur ×1,2 pour tous. Le dernier stade régresse au niveau de
  la première évolution d'origine ×1,2, le stade du milieu au niveau de
  la seconde ×1,2. Exemples : Dracaufeu → Reptincelle au niv. 19,
  Reptincelle → Salamèche au niv. 43 ; Léviator → Magicarpe au niv. 24.
- Anciennes évolutions **par échange** (Alakazam, Mackogneur, Grolem,
  Ectoplasma) : la seconde régression se fait au **niv. 55**.
- Anciennes évolutions **par pierre** : au niveau qui suit la dernière
  attaque de la pré-évolution, ×1,2 (ex. Raichu → Pikachu au niv. 53).
- Aquali, Voltali et Pyroli → Évoli au **niv. 42**.
- **Attaques** : tous les stades d'une lignée apprennent les attaques de
  la lignée d'origine selon le niveau (Dracaufeu niv. 9 apprend Flammèche
  comme Salamèche). Aucune attaque n'est ratée en régressant. La famille
  d'Évoli garde ses attaques.
- **Dresseurs, champions, Conseil 4 et rival** : chaque Pokémon a le stade
  qui correspond à son niveau. Exceptions : Miyazawa et le Prof. Chen.

## Régression des starters (#1)
- Starters : **Dracaufeu, Tortank, Florizarre** (niv. 5).
- Régression : dernier stade → stade du milieu au **niv. 25** → premier
  stade au **niv. 45**. Le texte reste « évolue ».
- Les attaques suivent la progression d'origine : Florizarre a les
  attaques de départ et la liste d'apprentissage de Bulbizarre, et
  inversement (pareil pour les deux autres lignées).
- Le starter du rival suit la même règle selon son niveau.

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
- **Boutiques Pokémon** (#17) : seulement leurs Poké Balls, Repousses et
  Total Soin d'origine. Le Centre commercial de Céladopole ne change pas.
- **Niveau maximum selon les badges** (#10) : 10 sans badge, puis 20, 30…
  jusqu'à 90 avec 8 badges, et 100 après la Ligue. Au plafond, plus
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
- **Bug d'origine corrigé** (#3) : un Pokémon capturé après avoir utilisé
  Morphing garde son espèce (avant, il devenait Métamorph).

## Confort (#8, #9, #10)
- **Courir** en maintenant B (vitesse du vélo).
- **Skateboard** : au magasin de vélos d’Azuria, choix entre la
  Bicyclette et le Skateboard (sprite de la démo Space World 1997), et
  échange possible à tout moment.
- **CS sur la carte** : face à un arbre, à l'eau ou à un rocher, appuyer
  sur A propose Coupe, Surf ou Force si on a le badge et qu'un Pokémon
  de l'équipe connaît la CS.
- **Repousse** : quand l'effet se termine, le jeu propose d'en utiliser
  une autre (la plus forte du sac).
- **Barre d'expérience** sous les PV du Pokémon du joueur, en combat.
- **Icône Poké Ball** en combat sauvage si l'espèce est déjà capturée.

## Après la Ligue
- **Miyazawa et Mew** (#3) : le quai de Carmin sur Mer est rouvert (sans
  l'Océane). Miyazawa, vainqueur de la Nintendo Cup 97 (Space World 1997),
  attend devant le camion avec son équipe de la finale, niv. 100, avec
  ses vraies attaques : Lippoutou, Artikodin, Tauros, Électrode, Staross,
  Kangourex. Une fois battu, on pousse le camion d'une case avec **Force**
  (par la gauche ou la droite) et **Mew niv. 80** attaque aussitôt
  (combat unique).
- **2e Ligue** (#6) : chaque membre tire à chaque combat 6 Pokémon
  niv. 100 au premier stade, au hasard selon ses types. Le rival garde
  son starter (premier stade) en dernier.
- **Revanches des champions d'arène** (#6) : on peut les redéfier en leur
  parlant (sans nouveau badge ni CT). Ils tirent 6 Pokémon niv. 100 au
  premier stade dans leur type. Giovanni revient dans l'arène de Jadielle.
- **Prof. Chen** (#11) : dans son labo, il propose un combat (sinon il
  évalue le Pokédex). Son équipe d'origine inutilisée de Rouge/Bleu, au
  **niv. 100** : Tauros, Noeunoeuf, Arcanin, Léviator et le starter que
  ni le joueur ni le rival n'ont pris. Musique du combat final.
- **Écran titre** (#13) : « REVERSE » sous le logo Pokémon, à la place de
  « Version Rouge / Bleue ».
- **Nom** : la ROM s'appelle **POKEMON REVERSE**, avec une page dans les
  crédits de fin (« avec l'aide de Claude (Anthropic) ») (#4).

## Version de test
Branche `version-test` (sans demande de fusion) : nouvelle partie avec
les 8 badges, le Panthéon déjà fait, tous les lieux de Vol, le Pokédex
complet, des objets, de l'argent et une équipe niv. 100 (Mewtwo,
Dracaufeu, Lokhlass, Ronflex, Électhor, Dracolosse).

## Décisions en attente
1. **CT** qui enseignent encore des attaques supprimées : Danse-Lames,
   Cyclone, Téléport, Reflet, Protection, Clonage → les remplacer par
   quelles attaques ?
2. **CS05** (ancienne Flash) : quelle attaque à la place ?
3. **Sac plus grand** : rend les anciennes sauvegardes incompatibles.
4. Ce que dit **Miyazawa** quand on le bat.
5. **Niveau maximum 150**, et niveau des Pokémon sauvages adapté à l'équipe.

## Reste à faire
- **Tester en jeu** toutes les nouveautés ci-dessus.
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

Pour compiler soi-même : installer RGBDS 1.0, fusionner les branches
voulues (toutes les demandes de fusion ouvertes, plus `version-test` pour
la version de test), puis lancer `make` (voir `INSTALL.md`).
