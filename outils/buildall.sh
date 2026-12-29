set -e
cd /home/claude/patchbuild/mod
build(){ name=$1; shift; git checkout -q -B $name origin/master; for br in "$@"; do git -c user.name=Claude -c user.email=noreply@anthropic.com merge -q --no-edit origin/$br >/dev/null 2>&1 || true; if git diff --name-only --diff-filter=U | grep -q .; then python3 outils/resoudre_conflits.py >/dev/null; git add -A; git -c user.name=Claude -c user.email=noreply@anthropic.com commit -qm "merge $br"; fi; done; python3 - <<'EOF'
p='audio/play_battle_music.asm'; s=open(p).read()
s=s.replace('\tcp OPP_CHIEF ; Miyazawa\n\tcp OPP_PROF_OAK\n','\tcp OPP_CHIEF ; Miyazawa\n\tjr z, .finalBattle\n\tcp OPP_PROF_OAK\n')
open(p,'w').write(s)
EOF
git add -A; git -c user.name=Claude -c user.email=noreply@anthropic.com commit -qm fix >/dev/null 2>&1 || true; }
BR="regression-starters sans-attaques-inutiles regression-toutes attaques-lignee ligue-2 miyazawa-mew ia-difficile courir skateboard confort-difficulte prof-chen mode-reverse logo-reverse combat-pp-reveil bugs-combat sans-objets-dresseurs boutiques-balls phrases-rival nuzlocke casino-500 starters-jaune rival-premier capture-difficile infirmiere-directe parmanie-barriere random-city pikachu-suit celadon-claude sac-plus-grand jessie-james objet-select chaussures reverse-images cs-automatiques titre-starters difficulte-stats niveau-sauvages repousse-route1 maitre-capacites suiveur-151"
B=/home/claude/patchbuild/base O=/home/claude/out T=outils/make_ips.py
for v in normal; do
  if [ $v = normal ]; then build build-normal $BR; S=" BETA"; else build build-test $BR version-test; S=" BETA TEST"; fi
  make -j8 RGBDS=/tmp/build/rgbds/ pokered.gbc pokeblue.gbc > /tmp/make.log 2>&1
  python3 $T $B/pokered.gbc pokered.gbc "$O/Pokemon Reverse$S (Rouge).ips"
  python3 $T $B/pokeblue.gbc pokeblue.gbc "$O/Pokemon Reverse$S (Bleu).ips"
done
