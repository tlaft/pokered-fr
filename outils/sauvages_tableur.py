import json
from openpyxl import Workbook
from openpyxl.styles import Font
d = json.load(open('data.json'))
fr, disp, maps = d['fr'], d['disp'], d['maps']
groups = dict(d['groups']); sr = {}
for m, g in d['superrod']: sr.setdefault(m, g)
CH = ['20 %','20 %','15 %','10 %','10 %','10 %','5 %','5 %','4 %','1 %']
# (label, map file or None, super rod constant or None)
L = [("Bourg Palette",None,"PALLET_TOWN"),("Route 1","Route1",None),("Jadielle",None,"VIRIDIAN_CITY"),
("Route 22","Route22","ROUTE_22"),("Route 2","Route2",None),("Forêt de Jade","ViridianForest",None),
("Route 3","Route3",None),("Mont Sélénite RDC","MtMoon1F",None),("Mont Sélénite SS1","MtMoonB1F",None),
("Mont Sélénite SS2","MtMoonB2F",None),("Route 4","Route4","ROUTE_4"),("Azuria",None,"CERULEAN_CITY"),
("Arène d'Azuria",None,"CERULEAN_GYM"),("Route 24","Route24","ROUTE_24"),("Route 25","Route25","ROUTE_25"),
("Route 5","Route5",None),("Route 6","Route6","ROUTE_6"),("Carmin sur Mer",None,"VERMILION_CITY"),
("Quai de Carmin sur Mer",None,"VERMILION_DOCK"),("Route 11","Route11","ROUTE_11"),("Cave Taupiqueur","DiglettsCave",None),
("Route 9","Route9",None),("Route 10","Route10","ROUTE_10"),("Grotte RDC","RockTunnel1F",None),("Grotte SS1","RockTunnelB1F",None),
("Centrale","PowerPlant",None),("Tour Pokémon 2e étage","PokemonTower3F",None),("Tour Pokémon 3e étage","PokemonTower4F",None),
("Tour Pokémon 4e étage","PokemonTower5F",None),("Tour Pokémon 5e étage","PokemonTower6F",None),("Tour Pokémon 6e étage","PokemonTower7F",None),
("Route 8","Route8",None),("Route 7","Route7",None),("Céladopole",None,"CELADON_CITY"),
("Route 12","Route12","ROUTE_12"),("Route 13","Route13","ROUTE_13"),("Route 14","Route14",None),("Route 15","Route15",None),
("Route 16","Route16",None),("Route 17","Route17","ROUTE_17"),("Route 18","Route18","ROUTE_18"),("Parmanie",None,"FUCHSIA_CITY"),
("Parc Safari Centre","SafariZoneCenter","SAFARI_ZONE_CENTER"),("Parc Safari Est","SafariZoneEast","SAFARI_ZONE_EAST"),
("Parc Safari Nord","SafariZoneNorth","SAFARI_ZONE_NORTH"),("Parc Safari Ouest","SafariZoneWest","SAFARI_ZONE_WEST"),
("Route 19","SeaRoutes","ROUTE_19"),("Route 20","SeaRoutes","ROUTE_20"),
("Îles Écume RDC","SeafoamIslands1F",None),("Îles Écume SS1","SeafoamIslandsB1F",None),("Îles Écume SS2","SeafoamIslandsB2F",None),
("Îles Écume SS3","SeafoamIslandsB3F","SEAFOAM_ISLANDS_B3F"),("Îles Écume SS4","SeafoamIslandsB4F","SEAFOAM_ISLANDS_B4F"),
("Cramois'Île",None,"CINNABAR_ISLAND"),("Manoir Pokémon RDC","PokemonMansion1F",None),("Manoir Pokémon 1er étage","PokemonMansion2F",None),
("Manoir Pokémon 2e étage","PokemonMansion3F",None),("Manoir Pokémon SS1","PokemonMansionB1F",None),("Route 21","Route21","ROUTE_21"),
("Route 23","Route23","ROUTE_23"),("Route Victoire RDC","VictoryRoad1F",None),("Route Victoire 1er étage","VictoryRoad2F",None),
("Route Victoire 2e étage","VictoryRoad3F",None),("Caverne Azurée RDC","CeruleanCave1F","CERULEAN_CAVE_1F"),
("Caverne Azurée 1er étage","CeruleanCave2F","CERULEAN_CAVE_2F"),("Caverne Azurée SS1","CeruleanCaveB1F","CERULEAN_CAVE_B1F")]
used_maps = {m for _, m, _ in L if m}; used_sr = {s for *_, s in L if s}
missing = set(maps) - used_maps - {'PokemonTower1F','PokemonTower2F'}
missing_sr = set(sr) - used_sr - {'RANDOM_CITY','RANDOM_CAVE'}
assert not missing and not missing_sr, (missing, missing_sr)
rows = [("Partout", "Pêche (Canne)", 1, "100 %", 5, fr['MAGIKARP'], fr['MAGIKARP']),
        ("Partout", "Pêche (Bonne Canne)", 1, "50 %", 10, fr['GOLDEEN'], fr['GOLDEEN']),
        ("Partout", "Pêche (Bonne Canne)", 2, "50 %", 10, fr['POLIWAG'], fr['POLIWAG'])]
for lab, m, s in L:
    if m:
        for sec, name in (('grass', 'Terre'), ('water', 'Mer (Surf)')):
            r, b = maps[m][sec]['RED'], maps[m][sec]['BLUE']
            for i, ((lr, sp_r), (lb, sp_b)) in enumerate(zip(r, b)):
                lv = lr if lr == lb else f"{lr} (Bleu : {lb})"
                rows.append((lab, name, i+1, CH[i], lv, fr[sp_r], fr[sp_b]))
    if s:
        g = groups[sr[s]]; n = len(g)
        for i, (lv, sp) in enumerate(g):
            rows.append((lab, "Pêche (Super Canne)", i+1, f"{round(100/n)} %", lv, fr[sp], fr[sp]))
wb = Workbook(); ws = wb.active; ws.title = "Pokémon sauvages"
ws.append(["Lieu","Milieu","Case","Chance","Niveau","Pokémon Rouge","Pokémon Bleu","Apparence Reverse Rouge","Apparence Reverse Bleu"])
for k, r in enumerate(rows, start=2):
    ws.append(list(r) + [f'=IFERROR(VLOOKUP(F{k},Apparences!$A$2:$B$200,2,FALSE),"?")', f'=IFERROR(VLOOKUP(G{k},Apparences!$A$2:$B$200,2,FALSE),"?")'])
for c in ws[1]: c.font = Font(bold=True)
ws.freeze_panes = "A2"
for col, w in zip("ABCDEFGHI", (24,20,6,8,14,14,14,22,22)): ws.column_dimensions[col].width = w
ws2 = wb.create_sheet("Apparences"); ws2.append(["Pokémon","Apparence Reverse"]); ws2['A1'].font = ws2['B1'].font = Font(bold=True)
for c in sorted((c for c in fr if fr[c] != 'Missingno.' and c in disp), key=lambda c: fr[c]):
    ws2.append([fr[c], fr[disp[c]]])
ws2.column_dimensions['A'].width = ws2.column_dimensions['B'].width = 20
wb.save('/home/claude/sauvages/Pokemon sauvages - Pokemon Reverse.xlsx')
print(len(rows), ws2.max_row - 1)
