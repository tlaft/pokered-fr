import re, os, json, sys
from PIL import Image
R = sys.argv[1]; os.chdir(R)
dims = {m.group(1): (int(m.group(2)), int(m.group(3))) for m in re.finditer(r'map_const (\w+),\s*(\d+),\s*(\d+)', open('constants/map_constants.asm').read())}
hdr = {}
for f in os.listdir('data/maps/headers'):
    s = open('data/maps/headers/' + f).read()
    m = re.search(r'map_header (\w+), (\w+), (\w+)', s)
    if not m: continue
    lab, const, ts = m.groups()
    conns = re.findall(r'connection (\w+), (\w+), (\w+), (-?\d+)', s)
    hdr[lab] = dict(const=const, ts=ts, conns=conns)
pos = {'PalletTown': (0, 0)}
todo = ['PalletTown']
while todo:
    a = todo.pop()
    ax, ay = pos[a]; aw, ah = dims[hdr[a]['const']]
    for d, lab, const, off in hdr[a]['conns']:
        off = int(off); bw, bh = dims[const]
        if d == 'north': p = (ax + off, ay - bh)
        elif d == 'south': p = (ax + off, ay + ah)
        elif d == 'west': p = (ax - bw, ay + off)
        else: p = (ax + aw, ay + off)
        if lab not in pos:
            pos[lab] = p; todo.append(lab)
        elif pos[lab] != p: print('mismatch', a, lab, pos[lab], p)
minx = min(x for x, y in pos.values()); miny = min(y for x, y in pos.values())
maxx = max(x + dims[hdr[l]['const']][0] for l, (x, y) in pos.items()); maxy = max(y + dims[hdr[l]['const']][1] for l, (x, y) in pos.items())
W, H = (maxx - minx) * 32, (maxy - miny) * 32
print(len(pos), 'maps', W, H)
cache = {}
def tileset(ts):
    if ts in cache: return cache[ts]
    name = ts.lower()
    gfx = Image.open(f'gfx/tilesets/{name}.png').convert('L')
    tiles = [gfx.crop((x*8, y*8, x*8+8, y*8+8)) for y in range(gfx.size[1]//8) for x in range(16)]
    bst = open(f'gfx/blocksets/{name}.bst', 'rb').read()
    blocks = []
    for b in range(len(bst)//16):
        im = Image.new('L', (32, 32), 255)
        for i in range(16):
            t = bst[b*16+i]
            if t < len(tiles): im.paste(tiles[t], ((i % 4)*8, (i//4)*8))
        blocks.append(im)
    cache[ts] = blocks; return blocks
out = Image.new('L', (W, H), 0)
boxes = {}
for lab, (x, y) in pos.items():
    w, h = dims[hdr[lab]['const']]
    blk = open(f'maps/{lab}.blk', 'rb').read()
    blocks = tileset(hdr[lab]['ts'])
    for j in range(h):
        for i in range(w):
            out.paste(blocks[blk[j*w+i]], ((x - minx + i)*32, (y - miny + j)*32))
    boxes[lab] = [(x - minx)*32, (y - miny)*32, w*32, h*32]
out.save('/home/claude/carte/kanto_base.png')
json.dump(boxes, open('/home/claude/carte/boxes.json', 'w'), indent=0)
