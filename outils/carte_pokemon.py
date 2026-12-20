import json, re
from collections import OrderedDict
from PIL import Image, ImageDraw, ImageFont
from openpyxl import load_workbook
wb = load_workbook('/home/claude/sauvages/Pokemon sauvages - Pokemon Reverse.xlsx')
rows = list(wb['Pokémon sauvages'].iter_rows(min_row=2, values_only=True))
boxes = json.load(open('/home/claude/carte/boxes.json'))
base = Image.open('/home/claude/carte/kanto_base.png').convert('RGB')
W, H = base.size
# group places: label -> (list of sheet places, anchor map, anchor fraction x,y)
def C(lab, fx=.5, fy=.5): return (lab, fx, fy)
GROUPS = OrderedDict([
 ("Bourg Palette", (["Bourg Palette"], C('PalletTown', .4, .8))),
 ("Route 1", (["Route 1"], C('Route1'))),
 ("Jadielle", (["Jadielle"], C('ViridianCity', .3, .3))),
 ("Route 22", (["Route 22"], C('Route22'))),
 ("Route 2 et Forêt de Jade", (["Route 2", "Forêt de Jade"], C('Route2', .5, .4))),
 ("Route 3", (["Route 3"], C('Route3'))),
 ("Mont Sélénite", (["Mont Sélénite RDC", "Mont Sélénite SS1", "Mont Sélénite SS2"], C('Route4', .25, .3))),
 ("Route 4", (["Route 4"], C('Route4', .7, .6))),
 ("Azuria", (["Azuria", "Arène d'Azuria"], C('CeruleanCity', .6, .6))),
 ("Caverne Azurée", (["Caverne Azurée RDC", "Caverne Azurée 1er étage", "Caverne Azurée SS1"], C('CeruleanCity', .1, .3))),
 ("Route 24", (["Route 24"], C('Route24'))),
 ("Route 25", (["Route 25"], C('Route25'))),
 ("Route 5", (["Route 5"], C('Route5'))),
 ("Route 6", (["Route 6"], C('Route6'))),
 ("Carmin sur Mer", (["Carmin sur Mer", "Quai de Carmin sur Mer"], C('VermilionCity', .5, .8))),
 ("Route 11 et Cave Taupiqueur", (["Route 11", "Cave Taupiqueur"], C('Route11', .3, .5))),
 ("Route 9", (["Route 9"], C('Route9'))),
 ("Route 10, Grotte et Centrale", (["Route 10", "Grotte RDC", "Grotte SS1", "Centrale"], C('Route10', .5, .3))),
 ("Tour Pokémon (Lavanville)", (["Tour Pokémon 2e étage", "Tour Pokémon 3e étage", "Tour Pokémon 4e étage", "Tour Pokémon 5e étage", "Tour Pokémon 6e étage"], C('LavenderTown', .3, .5))),
 ("Route 8", (["Route 8"], C('Route8'))),
 ("Route 7", (["Route 7"], C('Route7'))),
 ("Céladopole", (["Céladopole"], C('CeladonCity', .6, .7))),
 ("Route 12", (["Route 12"], C('Route12', .5, .5))),
 ("Route 13", (["Route 13"], C('Route13'))),
 ("Route 14", (["Route 14"], C('Route14'))),
 ("Route 15", (["Route 15"], C('Route15'))),
 ("Route 16", (["Route 16"], C('Route16'))),
 ("Route 17", (["Route 17"], C('Route17'))),
 ("Route 18", (["Route 18"], C('Route18'))),
 ("Parmanie et Parc Safari", (["Parmanie", "Parc Safari Centre", "Parc Safari Est", "Parc Safari Nord", "Parc Safari Ouest"], C('FuchsiaCity', .5, .3))),
 ("Route 19", (["Route 19"], C('Route19'))),
 ("Route 20 et Îles Écume", (["Route 20", "Îles Écume RDC", "Îles Écume SS1", "Îles Écume SS2", "Îles Écume SS3", "Îles Écume SS4"], C('Route20', .5, .5))),
 ("Cramois'Île et Manoir", (["Cramois'Île", "Manoir Pokémon RDC", "Manoir Pokémon 1er étage", "Manoir Pokémon 2e étage", "Manoir Pokémon SS1"], C('CinnabarIsland', .5, .5))),
 ("Route 21", (["Route 21"], C('Route21'))),
 ("Route 23 et Route Victoire", (["Route 23", "Route Victoire RDC", "Route Victoire 1er étage", "Route Victoire 2e étage"], C('Route23', .5, .5))),
])
used = {p for g in GROUPS.values() for p in g[0]} | {"Partout"}
assert {r[0] for r in rows} <= used, {r[0] for r in rows} - used
for g in GROUPS.values(): assert g[1][0] in boxes, g[1][0]
KIND = OrderedDict([("Terre", "Herbes / sol"), ("Mer (Surf)", "Surf"), ("Pêche (Super Canne)", "Super Canne")])
def lvl(v):
    if isinstance(v, str): return [int(x) for x in re.findall(r'\d+', v)]
    return [int(v)]
F = '/usr/share/fonts/truetype/dejavu/'
ft_t = ImageFont.truetype(F + 'DejaVuSans-Bold.ttf', 30)
ft_k = ImageFont.truetype(F + 'DejaVuSans-Bold.ttf', 24)
ft = ImageFont.truetype(F + 'DejaVuSans.ttf', 24)
RED, BLUE, INK = (200, 40, 40), (30, 80, 200), (20, 20, 20)
def wrap_tokens(tokens, maxw, draw):
    lines, cur, w = [], [], 0
    for text, col in tokens:
        tw = draw.textlength(text, font=ft)
        if cur and w + tw > maxw:
            lines.append(cur); cur, w = [], 0
        cur.append((text, col)); w += tw
    if cur: lines.append(cur)
    return lines
scratch = ImageDraw.Draw(Image.new('RGB', (10, 10)))
labels = []
for title, (places, anchor) in GROUPS.items():
    sub = [r for r in rows if r[0] in places]
    blocks = []
    for kind, kname in KIND.items():
        rk = [r for r in sub if r[1] == kind]
        if not rk: continue
        lv = [x for r in rk for x in lvl(r[4])]
        order = []
        for r in rk:
            for sp in (r[5], r[6]):
                if sp not in order: order.append(sp)
        red = {r[5] for r in rk}; blue = {r[6] for r in rk}
        toks = []
        for i, sp in enumerate(order):
            col = INK if (sp in red and sp in blue) else (RED if sp in red else BLUE)
            toks.append((sp + (', ' if i < len(order) - 1 else ''), col))
        head = f"{kname} (niv. {min(lv)}-{max(lv)})" if min(lv) != max(lv) else f"{kname} (niv. {min(lv)})"
        blocks.append((head, toks))
    maxw = 430
    lines = []
    for head, toks in blocks:
        lines.append(('head', head))
        for l in wrap_tokens(toks, maxw, scratch): lines.append(('toks', l))
    tw = max([scratch.textlength(title, font=ft_t)] + [scratch.textlength(h, font=ft_k) for k, h in lines if k == 'head'] + [sum(scratch.textlength(t, font=ft) for t, c in l) for k, l in lines if k == 'toks'])
    w = int(tw) + 28; h = 20 + 38 + sum(32 if k == 'head' else 30 for k, _ in lines) + 6
    bx, by, bw, bh = boxes[anchor[0]]
    ax, ay = bx + bw * anchor[1], by + bh * anchor[2]
    labels.append(dict(title=title, lines=lines, w=w, h=h, ax=ax, ay=ay))
# placement: avoid other labels, prefer empty (black) area, stay close
import numpy as np
dark = (np.asarray(base.convert('L')) < 8).astype(np.int32)
integ = dark.cumsum(0).cumsum(1)
def dark_frac(x, y, w, h):
    x0, y0, x1, y1 = max(0, x), max(0, y), min(W - 1, x + w), min(H - 1, y + h)
    if x1 <= x0 or y1 <= y0: return 0
    s = integ[y1, x1] - integ[y0, x1] - integ[y1, x0] + integ[y0, x0]
    return s / ((x1 - x0) * (y1 - y0))
placed = []
def overlap(a, b, m=14):
    return not (a[0] + a[2] + m < b[0] or b[0] + b[2] + m < a[0] or a[1] + a[3] + m < b[1] or b[1] + b[3] + m < a[1])
for L in sorted(labels, key=lambda L: -L['h']):
    best = None
    for d in range(0, 1400, 40):
        for k in range(16):
            ang = k * np.pi / 8
            x = int(L['ax'] + d * np.cos(ang) - L['w'] / 2); y = int(L['ay'] + d * np.sin(ang) - L['h'] / 2)
            if x < 4 or y < 4 or x + L['w'] > W - 4 or y + L['h'] > H - 4: continue
            r = (x, y, L['w'], L['h'])
            if any(overlap(r, p) for p in placed): continue
            score = d * 1.0 + (1 - dark_frac(x, y, L['w'], L['h'])) * 900
            if best is None or score < best[0]: best = (score, r)
        if best and d > 300 and best[0] < d: break
    L['box'] = best[1]; placed.append(best[1])
img = base.copy()
ov = Image.new('RGBA', (W, H), (0, 0, 0, 0)); d = ImageDraw.Draw(ov)
for L in labels:
    x, y, w, h = L['box']
    cx, cy = min(max(L['ax'], x), x + w), min(max(L['ay'], y), y + h)
    d.line([(L['ax'], L['ay']), (cx, cy)], fill=(255, 170, 0, 255), width=6)
    d.ellipse([L['ax'] - 12, L['ay'] - 12, L['ax'] + 12, L['ay'] + 12], fill=(255, 170, 0, 255), outline=(0, 0, 0, 255), width=3)
img.paste(ov, (0, 0), ov)
d = ImageDraw.Draw(img)
for L in labels:
    x, y, w, h = L['box']
    d.rounded_rectangle([x, y, x + w, y + h], radius=12, fill=(255, 252, 240), outline=(255, 170, 0), width=4)
    d.text((x + 14, y + 10), L['title'], font=ft_t, fill=(0, 0, 0))
    yy = y + 10 + 42
    for kind, content in L['lines']:
        if kind == 'head':
            d.text((x + 14, yy), content, font=ft_k, fill=(90, 90, 90)); yy += 32
        else:
            xx = x + 14
            for t, col in content:
                d.text((xx, yy), t, font=ft, fill=col); xx += d.textlength(t, font=ft)
            yy += 30
# legend
leg = ["Pokémon sauvages – Pokémon Reverse",
       "Noir : Rouge et Bleu   Rouge : seulement Rouge   Bleu : seulement Bleu",
       "Partout où l'on pêche : Canne → Magicarpe (niv. 5) ; Bonne Canne → Poissirène, Ptitard (niv. 10)",
       "Niveaux de base : le jeu les remonte selon ton meilleur Pokémon (sauf Route 1).",
       "Grottes, forêt et bâtiments : tous les étages regroupés près de l'entrée."]
lw = int(max(d.textlength(t, font=ft_t if i == 0 else ft) for i, t in enumerate(leg))) + 40
lx, ly = 1500, 40
lh = 60 + 36 * (len(leg) - 1) + 20
for p in placed:
    if overlap((lx, ly, lw, lh), p): print('legend overlaps', p)
d.rounded_rectangle([lx, ly, lx + lw, ly + lh], radius=14, fill=(255, 252, 240), outline=(0, 0, 0), width=4)
d.text((lx + 20, ly + 14), leg[0], font=ft_t, fill=(0, 0, 0))
d.text((lx + 20, ly + 64), "Noir : Rouge et Bleu", font=ft, fill=INK)
xx = lx + 20 + d.textlength("Noir : Rouge et Bleu    ", font=ft)
d.text((xx, ly + 64), "Rouge : seulement Rouge", font=ft, fill=RED)
xx += d.textlength("Rouge : seulement Rouge    ", font=ft)
d.text((xx, ly + 64), "Bleu : seulement Bleu", font=ft, fill=BLUE)
for i, t in enumerate(leg[2:]):
    d.text((lx + 20, ly + 100 + 36 * i), t, font=ft, fill=INK)
img.save('/home/claude/carte/Carte Pokemon sauvages.png')
img.resize((W // 4, H // 4), Image.LANCZOS).save('/home/claude/carte/preview2.png')
print('ok', len(labels))
