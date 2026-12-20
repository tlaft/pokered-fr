import re, json, sys, os
R = sys.argv[1]
os.chdir(R)
# species constants -> index
consts = []
for l in open('constants/pokemon_constants.asm'):
    m = re.match(r'\s*const (\w+)', l)
    if m: consts.append(m.group(1))
    elif re.match(r'\s*const_skip', l): consts.append('SKIP%d' % len(consts))
names = re.findall(r'dname "([^"]*)"', open('data/pokemon/names.asm').read())
idx = {c: i for i, c in enumerate(consts)}  # NO_MON=0
game = {c: names[idx[c]-1] for c in consts if c != 'NO_MON' and not c.startswith('SKIP')}
ACC = {'MELOFEE':'Mélofée','MELODELFE':'Mélodelfe','ELECTRODE':'Électrode','ELEKTEK':'Élektek','ELECTHOR':'Électhor','EVOLI':'Évoli','LEVIATOR':'Léviator','METAMORPH':'Métamorph','POISSIRENE':'Poissirène','SALAMECHE':'Salamèche','PTERA':'Ptéra','RHINOFEROS':'Rhinoféros','INSECATEUR':'Insécateur','HYPOCEAN':'Hypocéan','CHETIFLOR':'Chétiflor','FEROSINGE':'Férosinge','MAGNETI':'Magnéti','MAGNETON':'Magnéton','AEROMITE':'Aéromite','TETARTE':'Têtarte','M.MIME':'M. Mime','NIDORAN♀':'Nidoran♀','NIDORAN♂':'Nidoran♂'}
fr = {c: ACC.get(n, n.capitalize()) for c, n in game.items()}
# reverse display partner
rd = re.findall(r'db (\w+)\s*;\s*(\w+)', open('data/pokemon/reverse_display.asm').read())
disp = {real: shown for shown, real in rd}
def parse(path):
    out = {'grass': {'RED': [], 'BLUE': []}, 'water': {'RED': [], 'BLUE': []}, 'rate': {}}
    sec = None; ver = None
    for l in open(path):
        l = l.split(';')[0].strip() if not l.strip().startswith('def_') else l.strip()
        m = re.match(r'def_(grass|water)_wildmons (\d+)', l)
        if m: sec = m.group(1); out['rate'][sec] = int(m.group(2)); continue
        if l.startswith('end_'): sec = None; continue
        if l.startswith('IF DEF(_RED)'): ver = 'RED'; continue
        if l.startswith('IF DEF(_BLUE)'): ver = 'BLUE'; continue
        if l.startswith('ENDC'): ver = None; continue
        m = re.match(r'db\s+(\d+),\s*(\w+)', l)
        if m and sec:
            for v in ([ver] if ver else ['RED', 'BLUE']):
                out[sec][v].append((int(m.group(1)), m.group(2)))
    return out
data = {f[:-4]: parse('data/wild/maps/' + f) for f in os.listdir('data/wild/maps') if f != 'nothing.asm'}
sr = open('data/wild/super_rod.asm').read()
srmaps = re.findall(r'dbw (\w+),\s*\.(Group\d+)', sr)
groups = {}
for g, body in re.findall(r'\.(Group\d+):\s*\n\s*db \d+\n((?:\s*db \d+, \w+\n?)+)', sr):
    groups[g] = [(int(a), b) for a, b in re.findall(r'db (\d+), (\w+)', body)]
assert 'IF DEF' not in sr
json.dump({'fr': fr, 'disp': disp, 'maps': data, 'superrod': srmaps, 'groups': groups}, open('/home/claude/sauvages/data.json', 'w'), ensure_ascii=False, indent=1)
print(len(fr), len(disp), len(data), len(srmaps), sorted(groups))
print(data['Route6']['grass']['BLUE'][:3], data['SeaRoutes']['water']['RED'][:2])
