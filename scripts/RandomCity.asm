; Pokémon Reverse: RANDOM CITY, east of Viridian City.
; Every visit creates a new town: tall grass, trees, the POKéMON CENTER and the
; MART, trainers (random teams), people and wild Pokémon are all random.
; The layout is made again from a saved seed each time the map is reloaded
; (after a battle, coming out of a building...), so it stays the same during a
; visit; leaving to Viridian City starts a new one.

DEF RANDOM_CITY_STRIDE EQU RANDOM_CITY_WIDTH + MAP_BORDER * 2

DEF RC_BLOCK_GROUND EQU $0a
DEF RC_BLOCK_GRASS  EQU $0b
DEF RC_BLOCK_TREE   EQU $0f
DEF RC_BLOCK_PATH   EQU $01 ; kept free (no people on it)
DEF RC_BLOCK_CAVE   EQU $06 ; entrance in the bottom-left square

DEF RC_CAVE_FLOOR   EQU $01 ; CAVERN tileset
DEF RC_CAVE_ROCKS   EQU $7d
DEF RC_CAVE_WATER   EQU $76
DEF RC_CAVE_EXIT    EQU $24

; scratch (only used while the map is being made)
DEF wRCState  EQUS "wBuffer"
DEF wRCState2 EQUS "wBuffer + 1"
DEF wRCCenterX EQUS "wBuffer + 2" ; top-left block of the POKéMON CENTER
DEF wRCCenterY EQUS "wBuffer + 3"
DEF wRCMartX  EQUS "wBuffer + 4"
DEF wRCMartY  EQUS "wBuffer + 5"
DEF wRCCount  EQUS "wBuffer + 6"
DEF wRCTotal  EQUS "wBuffer + 7"
DEF wRCMode   EQUS "wBuffer + 8" ; 0: town, 1: cave

DEF RANDOM_CITY_SEED_ADDR EQUS "(wEventFlags + EVENT_RANDOM_CITY_SEED / 8)"

RandomCity_Script:
	call EnableAutoTextBoxDrawing
	ld hl, RandomCityTrainerHeaders
	ld de, RandomCity_ScriptPointers
	ld a, [wRandomCityCurScript]
	call ExecuteCurMapScriptInTable
	ld [wRandomCityCurScript], a
	ret

RandomCity_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_RANDOMCITY_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_RANDOMCITY_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_RANDOMCITY_END_BATTLE

RandomCity_TextPointers:
	def_text_pointers
	dw_const RandomCityYoungsterText,    TEXT_RANDOMCITY_YOUNGSTER
	dw_const RandomCityCooltrainerMText, TEXT_RANDOMCITY_COOLTRAINER_M
	dw_const RandomCityGirlText,         TEXT_RANDOMCITY_GIRL
	dw_const RandomCityGamblerText,      TEXT_RANDOMCITY_GAMBLER
	dw_const RandomCityFisherText,       TEXT_RANDOMCITY_FISHER
	dw_const RandomCityNPC1Text,         TEXT_RANDOMCITY_NPC1
	dw_const RandomCityNPC2Text,         TEXT_RANDOMCITY_NPC2
	dw_const RandomCitySignText,         TEXT_RANDOMCITY_SIGN

RandomCityTrainerHeaders:
	def_trainers
RandomCityTrainerHeader0:
	trainer EVENT_BEAT_RANDOM_CITY_TRAINER_0, 3, RandomCityBattleText, RandomCityEndBattleText, RandomCityAfterBattleText
RandomCityTrainerHeader1:
	trainer EVENT_BEAT_RANDOM_CITY_TRAINER_1, 3, RandomCityBattleText, RandomCityEndBattleText, RandomCityAfterBattleText
RandomCityTrainerHeader2:
	trainer EVENT_BEAT_RANDOM_CITY_TRAINER_2, 3, RandomCityBattleText, RandomCityEndBattleText, RandomCityAfterBattleText
RandomCityTrainerHeader3:
	trainer EVENT_BEAT_RANDOM_CITY_TRAINER_3, 3, RandomCityBattleText, RandomCityEndBattleText, RandomCityAfterBattleText
RandomCityTrainerHeader4:
	trainer EVENT_BEAT_RANDOM_CITY_TRAINER_4, 3, RandomCityBattleText, RandomCityEndBattleText, RandomCityAfterBattleText
	db -1 ; end

RandomCityYoungsterText:
	text_asm
	ld hl, RandomCityTrainerHeader0
	jr RandomCityTalkToTrainer

RandomCityCooltrainerMText:
	text_asm
	ld hl, RandomCityTrainerHeader1
	jr RandomCityTalkToTrainer

RandomCityGirlText:
	text_asm
	ld hl, RandomCityTrainerHeader2
	jr RandomCityTalkToTrainer

RandomCityGamblerText:
	text_asm
	ld hl, RandomCityTrainerHeader3
	jr RandomCityTalkToTrainer

RandomCityFisherText:
	text_asm
	ld hl, RandomCityTrainerHeader4
RandomCityTalkToTrainer:
	call TalkToTrainer
	jp TextScriptEnd

RandomCityBattleText:
	text "Bienvenue à"
	line "RANDOM CITY!"
	cont "En garde!"
	done

RandomCityEndBattleText:
	text "Quoi?"
	line "Ici, rien n'est"
	cont "jamais pareil..."
	prompt

RandomCityAfterBattleText:
	text "Reviens demain,"
	line "tout aura changé!"
	done

RandomCitySignText:
	text "Sortie vers"
	line "CARMIN SUR MER"
	done

RandomCityNPC1Text:
	text_asm
	ld a, [RANDOM_CITY_SEED_ADDR]
	jr RandomCityPrintNPCText

RandomCityNPC2Text:
	text_asm
	ld a, [RANDOM_CITY_SEED_ADDR + 1]
	add 3
RandomCityPrintNPCText:
	and %111
	add a
	ld c, a
	ld b, 0
	ld hl, .Phrases
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call PrintText
	jp TextScriptEnd

.Phrases:
	dw .Phrase1, .Phrase2, .Phrase3, .Phrase4
	dw .Phrase5, .Phrase6, .Phrase7, .Phrase8

.Phrase1:
	text "Cette ville change"
	line "chaque fois qu'on"
	cont "y revient!"
	done

.Phrase2:
	text "La grotte n'est"
	line "jamais la même."
	cont "Des dresseurs s'y"
	cont "cachent!"
	done

.Phrase3:
	text "Je me suis encore"
	line "perdu en allant"
	cont "au CENTRE #MON!"
	done

.Phrase4:
	text "On trouve de tout"
	line "dans les herbes"
	cont "de RANDOM CITY!"
	done

.Phrase5:
	text "Les dresseurs ici"
	line "ne sont jamais"
	cont "les mêmes."
	done

.Phrase6:
	text "Je cherche ma"
	line "maison. Elle a"
	cont "encore bougé!"
	done

.Phrase7:
	text "Plus tu as de"
	line "badges, plus les"
	cont "#MON d'ici sont"
	cont "forts."
	done

.Phrase8:
	text "La sortie vers"
	line "CARMIN SUR MER"
	cont "est la porte en"
	cont "haut à gauche."
	done

; b = y, c = x: put the player there (after an outdoor to outdoor warp, the
; position is not loaded from the map data)
RandomCitySetPlayerPosition:
	ld a, b
	ld [wYCoord], a
	and 1
	ld [wYBlockCoord], a
	ld a, c
	ld [wXCoord], a
	and 1
	ld [wXBlockCoord], a
; view pointer = wOverworldMap + stride * (y / 2 + 1) + x / 2 + 1
	ld a, [wCurMapWidth]
	add MAP_BORDER * 2
	ld e, a
	ld d, 0
	ld hl, wOverworldMap + 1
	ld a, b
	srl a
	inc a
.row
	add hl, de
	dec a
	jr nz, .row
	ld a, c
	srl a
	ld e, a
	add hl, de
	ld a, l
	ld [wCurrentTileBlockMapViewPointer], a
	ld a, h
	ld [wCurrentTileBlockMapViewPointer + 1], a
	ret

; Vermilion City: after the LEAGUE, the building on the construction site is
; finished, its door leads to RANDOM CITY
RandomCityVermilionHook::
	CheckEvent EVENT_BEAT_CHAMPION_RIVAL
	ret z
	lb bc, 14, 3
	ld a, $20
	call RandomCitySetBlock
	inc b
	ld a, $21
	call RandomCitySetBlock
	inc c
	ld a, $7e
	call RandomCitySetBlock
	dec b
	ld a, $7c
	call RandomCitySetBlock
; the builder and his MACHOP outside, next to the building
	ld hl, wSpriteStateData2 + VERMILIONCITY_GAMBLER2 * SPRITESTATEDATA2_LENGTH + SPRITESTATEDATA2_MAPY
	ld a, 11 + 4
	ld [hli], a
	ld a, 32 + 4
	ld [hl], a
	ld hl, wSpriteStateData2 + VERMILIONCITY_MACHOP * SPRITESTATEDATA2_LENGTH + SPRITESTATEDATA2_MAPY
	ld a, 11 + 4
	ld [hli], a
	ld a, 27 + 4
	ld [hl], a
; back from RANDOM CITY: in front of the building's door
	ld a, [wDestinationWarpID]
	cp $ff
	ret z
	ld a, [wLastMap]
	cp RANDOM_CITY
	ret nz
	ld a, [wYCoord]
	cp 3
	ret nz
	ld a, [wXCoord]
	cp 2
	ret nz
	lb bc, 9, 29
	jp RandomCitySetPlayerPosition

; ---------------------------------------------------------------------------
; Making the town (called from LoadTileBlockMap)
; ---------------------------------------------------------------------------

RandomCityGenerate::
	CheckEvent EVENT_RANDOM_CITY_VISIT
	jr nz, .gotSeed
; new visit: new seed, trainers can be fought again
	SetEvent EVENT_RANDOM_CITY_VISIT
	call Random
	ld [RANDOM_CITY_SEED_ADDR], a
	ldh a, [rDIV]
	ld b, a
	call Random
	xor b
	ld [RANDOM_CITY_SEED_ADDR + 1], a
	ld hl, wEventFlags + EVENT_BEAT_RANDOM_CITY_TRAINER_0 / 8
	ld a, [hl]
	and ~(%11111 << (EVENT_BEAT_RANDOM_CITY_TRAINER_0 % 8))
	ld [hl], a
	ld hl, wEventFlags + EVENT_BEAT_RANDOM_CAVE_TRAINER_0 / 8
	ld a, [hl]
	and ~(%111 << (EVENT_BEAT_RANDOM_CAVE_TRAINER_0 % 8))
	ld [hl], a
	ld hl, wEventFlags + EVENT_BEAT_RANDOM_GYM_TRAINER_0 / 8
	ld a, [hl]
	and ~(%111 << (EVENT_BEAT_RANDOM_GYM_TRAINER_0 % 8))
	ld [hl], a
.gotSeed
	ld a, [RANDOM_CITY_SEED_ADDR]
	ld [wRCState], a
	ld a, [RANDOM_CITY_SEED_ADDR + 1]
	ld [wRCState2], a

; random grass and trees inside (not on the corridor row 4)
	ld c, 1 ; y
.rowLoop
	ld b, 1 ; x
.colLoop
	ld a, c
	cp 4
	ld a, RC_BLOCK_PATH
	jr z, .setCell
	call RandomCityRand
	cp 40 percent
	ld a, RC_BLOCK_GRASS
	jr c, .setCell
	call RandomCityRand
	cp 20 percent
	ld a, RC_BLOCK_TREE
	jr c, .setCell
	ld a, RC_BLOCK_GROUND
.setCell
	call RandomCitySetBlock
	inc b
	ld a, b
	cp RANDOM_CITY_WIDTH - 1
	jr nz, .colLoop
	inc c
	ld a, c
	cp RANDOM_CITY_HEIGHT - 1
	jr nz, .rowLoop

; exit house (fixed) and the path from its door to the corridor
	lb bc, 1, 1
	ld a, $66 ; small door
	call RandomCitySetBlock
	lb bc, 2, 1
	ld a, $08 ; sign
	call RandomCitySetBlock
	lb bc, 1, 2
	ld a, RC_BLOCK_PATH
	call RandomCitySetBlock
	lb bc, 1, 3
	ld a, RC_BLOCK_PATH
	call RandomCitySetBlock

; the POKéMON CENTER and the GYM: one above the corridor, the other below
	call RandomCityRand
	rra
	jr c, .gymOnTop
; POKéMON CENTER on top (x = 3, 5 or 7), GYM below (x = 1 or 6)
	ld a, 3
	call RandomCityRandRange
	add a
	add 3
	ld [wRCCenterX], a
	ld a, 1
	ld [wRCCenterY], a
	call RandomCityRand
	and 1
	ld a, 1
	jr z, .gotGymXBottom
	ld a, 6
.gotGymXBottom
	ld [wRCMartX], a
	ld a, 5
	ld [wRCMartY], a
	jr .placeBuildings
.gymOnTop
; GYM on top (x = 3 or 6), POKéMON CENTER below (x = 1, 4 or 7)
	ld a, 3
	call RandomCityRandRange
	ld b, a
	add a
	add b
	inc a
	ld [wRCCenterX], a
	ld a, 5
	ld [wRCCenterY], a
	call RandomCityRand
	and 1
	ld a, 3
	jr z, .gotGymXTop
	ld a, 6
.gotGymXTop
	ld [wRCMartX], a
	ld a, 1
	ld [wRCMartY], a
.placeBuildings
	ld a, [wRCCenterX]
	ld b, a
	ld a, [wRCCenterY]
	ld c, a
	ld e, $72 ; POKéMON CENTER door block
	call RandomCityPlaceBuilding
	ld a, [wRCMartX]
	ld b, a
	ld a, [wRCMartY]
	ld c, a
	call RandomCityPlaceGym

; warps 5 (GYM) and 7 (POKéMON CENTER): the doors
	ld hl, wWarpEntries + 4 * 4
	ld a, [wRCMartY] ; GYM door: bottom-left square of the bottom-right block
	inc a
	add a
	inc a
	ld [hli], a
	ld a, [wRCMartX]
	add 2
	add a
	ld [hl], a
	ld hl, wWarpEntries + 6 * 4
	ld a, [wRCCenterY]
	ld b, a
	ld a, [wRCCenterX]
	call RandomCitySetDoorWarp

; the cave: a small rocky hill (3x2 blocks, rows 2 and 3) above the corridor,
; the entrance in the middle of its bottom row
.pickCave
	ld a, 5
	call RandomCityRandRange
	add 2 ; x = 2 to 6
	ld b, a
	ld c, 2
	ld e, 3 ; columns
.checkCaveColumn
	call .isFree
	jr nz, .pickCave
	inc c
	call .isFree
	jr nz, .pickCave
	dec c
	inc b
	dec e
	jr nz, .checkCaveColumn
	dec b
	dec b
	dec b
	ld a, $3e
	call RandomCitySetBlock
	inc b
	ld a, $3f
	call RandomCitySetBlock
	inc b
	ld a, $3b
	call RandomCitySetBlock
	inc c
	ld a, $25
	call RandomCitySetBlock
	dec b
	ld a, RC_BLOCK_CAVE
	call RandomCitySetBlock
	dec b
	ld a, $24
	call RandomCitySetBlock
	inc b
	ld hl, wWarpEntries + 7 * 4 ; warp 8
	ld a, 3 * 2 + 1
	ld [hli], a
	ld a, b
	add a
	ld [hl], a

; a small pond (2x2 blocks, rows 5 and 6) just below the corridor, for SURF
; and fishing
	ld e, 30 ; tries
.pickPond
	dec e
	jr z, .pondDone
	ld a, RANDOM_CITY_WIDTH - 3
	call RandomCityRandRange
	inc a ; x = 1 to 7
	ld b, a
	ld c, 5
	call .isFree
	jr nz, .pickPond
	inc b
	call .isFree
	jr nz, .pickPond
	inc c
	call .isFree
	jr nz, .pickPond
	dec b
	call .isFree
	jr nz, .pickPond
	ld a, $65
	call RandomCitySetBlock
	inc b
	ld a, $64
	call RandomCitySetBlock
	dec c
	ld a, $1e
	call RandomCitySetBlock
	dec b
	ld a, $1d
	call RandomCitySetBlock
	jr .pondDone

; z if the block at b, c can be replaced (ground, grass or tree)
.isFree
	call RandomCityGetBlock
	cp RC_BLOCK_GROUND
	ret z
	cp RC_BLOCK_GRASS
	ret z
	cp RC_BLOCK_TREE
	ret

.pondDone
; coming out of the MART, the POKéMON CENTER or the cave: the warp position
; from the map data is a dummy one in the trees, put the player in front of
; the door
	ld a, [wDestinationWarpID]
	cp $ff
	jr z, .playerOK ; not after a warp (after a battle...)
; coming from Vermilion City (outdoor to outdoor warp: the position is not set)
	ld a, [wLastMap]
	cp VERMILION_CITY
	jr nz, .notFromVermilion
	ld a, [wYCoord]
	cp 9
	jr nz, .notFromVermilion
	ld a, [wXCoord]
	cp 29
	jr nz, .notFromVermilion
	ld hl, wWarpEntries
	jr .movePlayer
.notFromVermilion
	ld a, [wYCoord]
	cp 1
	jr nz, .playerOK
	ld a, [wXCoord]
	ld hl, wWarpEntries + 4 * 4
	cp 1
	jr z, .movePlayer
	ld hl, wWarpEntries + 6 * 4
	cp 3
	jr z, .movePlayer
	ld hl, wWarpEntries + 7 * 4
	cp 12
	jr nz, .playerOK
.movePlayer
	ld a, [hli]
	ld b, a
	ld c, [hl]
	call RandomCitySetPlayerPosition
.playerOK

; people: on random ground or grass blocks, away from the doors
	xor a
	ld [wRCMode], a
	ld a, 7
	call RandomCityPlacePeople

; wild Pokémon in the tall grass and in the pond
	ld b, 25
	jp RandomCityFillWild

; a = number of people (sprites 1 to a), wRCMode: 0 = town, 1 = cave
RandomCityPlacePeople:
	ld [wRCCount], a
	ld [wRCTotal], a
	ld hl, wSpriteStateData2 + SPRITESTATEDATA2_LENGTH + SPRITESTATEDATA2_MAPY
.personLoop
	push hl
.pickPlace
	ldh a, [hMapWidth]
	sub 2
	call RandomCityRandRange
	inc a
	ld b, a
	ld a, [wCurMapHeight]
	sub 2
	call RandomCityRandRange
	inc a
	ld c, a
	ld a, [wRCMode]
	and a
	jr nz, .cave
; town: not on the corridor row (people must not block the way) nor near the exit
	ld a, c
	cp 4
	jr z, .pickPlace
	ld a, b
	cp 3
	jr c, .pickPlace
	call RandomCityGetBlock
	cp RC_BLOCK_GROUND
	jr z, .placeOK
	cp RC_BLOCK_GRASS
	jr nz, .pickPlace
	jr .placeOK
.cave
; cave: not on the middle row and column (the way from the exit)
	ld a, c
	cp 3
	jr z, .pickPlace
	ld a, b
	cp 3
	jr z, .pickPlace
	call RandomCityGetBlock
	cp RC_CAVE_FLOOR
	jr nz, .pickPlace
.placeOK
; map coordinates (+4), bottom-left 16x16 square of the block
	ld a, c
	add a
	add 1 + 4
	ld d, a
	ld a, b
	add a
	add 4
	ld e, a
; not on someone already placed
	ld a, [wRCCount]
	ld c, a
	ld a, [wRCTotal]
	sub c
	jr z, .free
	ld c, a
	ld hl, wSpriteStateData2 + SPRITESTATEDATA2_LENGTH + SPRITESTATEDATA2_MAPY
.checkLoop
	ld a, [hli]
	cp d
	jr nz, .next
	ld a, [hl]
	cp e
	jr z, .pickPlace
.next
	ld a, l
	add SPRITESTATEDATA2_LENGTH - 1
	ld l, a
	dec c
	jr nz, .checkLoop
.free
	pop hl
	ld a, d
	ld [hli], a ; MAPY
	ld a, e
	ld [hld], a ; MAPX
	ld de, SPRITESTATEDATA2_LENGTH
	add hl, de
	ld a, [wRCCount]
	dec a
	ld [wRCCount], a
	jr nz, .personLoop
	ret

; b = encounter rate on land; water: rate 4 (also the number of fishing slots)
RandomCityFillWild:
	ld a, b
	ld [wGrassRate], a
	ld hl, RandomCitySpeciesBands
	ld de, wGrassMons
	call .fill
	ld a, 4
	ld [wWaterRate], a
	ld hl, RandomCityWaterBands
	ld de, wWaterMons
.fill
	push de
	call RandomCityGetSpeciesBand ; hl = species list, c = count
	pop de
	ld b, NUM_WILDMONS
.wildLoop
	push bc
	push hl
	call RandomCityWildLevel
	ld [de], a
	inc de
	pop hl
	push hl
	ld a, c
	call RandomCityRandRange
	inc a
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hl]
	ld [de], a
	inc de
	pop hl
	pop bc
	dec b
	jr nz, .wildLoop
	ret

; b = x, c = y (top-left block), e = door block of the bottom-right... building
RandomCityPlaceBuilding:
	ld a, $20
	call RandomCitySetBlock
	inc b
	ld a, $21
	call RandomCitySetBlock
	inc c
	ld a, e
	call RandomCitySetBlock
	dec b
	ld a, $7c
	call RandomCitySetBlock
; ground in front of the doors, down to the corridor (or the bottom row)
	inc c
	ld a, RC_BLOCK_PATH
	call RandomCitySetBlock
	inc b
	ld a, RC_BLOCK_PATH
	call RandomCitySetBlock
	dec b
	ld a, c
	cp 3
	ret z ; above the corridor
; below the corridor: keep a column free next to the building
	ld a, b
	cp 7
	jr c, .leftColumnFree
	dec b ; x = 7: column 6
	jr .freeColumn
.leftColumnFree
	dec b ; x = 1: column 0 is a tree... use column 3
	ld a, b
	and a
	jr nz, .freeColumn
	ld b, 3
.freeColumn
	ld c, 5
	ld a, RC_BLOCK_PATH
	call RandomCitySetBlock
	inc c
	ld a, RC_BLOCK_PATH
	call RandomCitySetBlock
	inc c
	ld a, RC_BLOCK_PATH
	jp RandomCitySetBlock

; b = x, c = y: the GYM (3x2 blocks), path in front of it
RandomCityPlaceGym:
	ld a, $0c
	call RandomCitySetBlock
	inc b
	ld a, $0d
	call RandomCitySetBlock
	inc b
	ld a, $0e
	call RandomCitySetBlock
	inc c
	ld a, $12 ; door block
	call RandomCitySetBlock
	dec b
	ld a, $11
	call RandomCitySetBlock
	dec b
	ld a, $10
	call RandomCitySetBlock
	inc c
	ld a, RC_BLOCK_PATH
	call RandomCitySetBlock
	inc b
	call RandomCitySetBlock
	inc b
	call RandomCitySetBlock
	ld a, c
	cp 3
	ret z ; above the corridor
; below the corridor: a free column next to it (x = 4 or 5)
	ld a, b
	cp 3
	ld b, 4
	jr z, .column
	ld b, 5
.column
	ld c, 5
	ld a, RC_BLOCK_PATH
	call RandomCitySetBlock
	inc c
	call RandomCitySetBlock
	inc c
	jp RandomCitySetBlock

; hl = warp entry, a = x, b = y of the building's top-left block
RandomCitySetDoorWarp:
	add a
	inc a ; door x = block x * 2 + 1
	ld c, a
	ld a, b
	inc a
	add a
	inc a ; door y = (block y + 1) * 2 + 1
	ld [hli], a
	ld [hl], c
	ret

; b = x, c = y, a = block
RandomCitySetBlock:
	push hl
	push de
	push af
	call RandomCityBlockAddress
	pop af
	ld [hl], a
	pop de
	pop hl
	ret

; b = x, c = y: a = block
RandomCityGetBlock:
	push hl
	push de
	call RandomCityBlockAddress
	ld a, [hl]
	pop de
	pop hl
	ret

RandomCityBlockAddress:
	ld a, [wCurMapWidth]
	add MAP_BORDER * 2
	ld e, a
	ld d, 0
	ld hl, wOverworldMap + MAP_BORDER
	add hl, de
	add hl, de
	add hl, de
	ld a, c
	and a
	jr z, .gotRow
.rowLoop
	add hl, de
	dec a
	jr nz, .rowLoop
.gotRow
	ld e, b
	ld d, 0
	add hl, de
	ret

; a = random number from the seed (same numbers for the same seed)
; (16-bit xorshift)
RandomCityRand:
	push hl
	ld a, [wRCState]
	ld h, a
	ld a, [wRCState2]
	ld l, a
	or h
	jr nz, .nonZero
	inc l
.nonZero
	ld a, h
	rra
	ld a, l
	rra
	xor h
	ld h, a
	ld a, l
	rra
	ld a, h
	rra
	xor l
	ld l, a
	xor h
	ld h, a
	ld [wRCState], a
	ld a, l
	ld [wRCState2], a
	xor h
	pop hl
	ret

; a = random number in [0, a)
RandomCityRandRange:
	push bc
	ld c, a
	call RandomCityRand
.modulo
	cp c
	jr c, .done
	sub c
	jr .modulo
.done
	pop bc
	ret

; hl = band table; returns hl = species list of the level cap's band, c = count
RandomCityGetSpeciesBand:
	push hl
	farcall GetBadgeLevelCap
	pop hl
	ld a, d
	ld b, 0
.div10
	sub 10
	jr c, .gotBand
	inc b
	jr .div10
.gotBand
	ld a, b
	and a
	jr z, .band0
	dec a
.band0
	cp 10
	jr c, .bandOK
	ld a, 9
.bandOK
	add a
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld c, [hl]
	ret

; a = level of a wild Pokémon: cap - 8 to cap - 3 (at least 2)
RandomCityWildLevel:
	push de
	push bc
	farcall GetBadgeLevelCap
	ld a, 6
	call RandomCityRandRange
	ld b, a
	ld a, d
	sub 8
	jr c, .min
	add b
	cp 2
	jr nc, .done
.min
	ld a, 2
.done
	pop bc
	pop de
	ret

; trainer teams (called from ReadTrainer in RANDOM CITY): 1 to 3 Pokémon,
; level cap - 5 to cap - 1, species of the band (not from the seed)
RandomCityTrainerParty::
	ld hl, RandomCitySpeciesBands
	call RandomCityGetSpeciesBand
	push hl
	call Random
	and %11
	jr nz, .gotCount
	inc a
.gotCount
	ld [wRCCount], a
	pop hl
.monLoop
	push hl
	farcall GetBadgeLevelCap
	call Random
	and %11
	ld b, a
	ld a, d
	sub 5
	jr c, .minLevel
	add b
	cp 2
	jr nc, .gotLevel
.minLevel
	ld a, 2
.gotLevel
	ld [wCurEnemyLevel], a
	pop hl
	push hl
	ld c, [hl]
	call Random
.modulo
	cp c
	jr c, .gotIndex
	sub c
	jr .modulo
.gotIndex
	inc a
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hl]
	ld [wCurPartySpecies], a
	ld a, ENEMY_PARTY_DATA
	ld [wMonDataLocation], a
	call AddPartyMon
	pop hl
	ld a, [wRCCount]
	dec a
	ld [wRCCount], a
	jr nz, .monLoop
	ret

INCLUDE "data/maps/random_city_species.asm"

; ---------------------------------------------------------------------------
; RANDOM CITY's cave: rocks, a pond and trainers, all random (same seed as
; the town, so the cave changes with it)
; ---------------------------------------------------------------------------

RandomCave_Script:
	call EnableAutoTextBoxDrawing
	ld hl, RandomCaveTrainerHeaders
	ld de, RandomCave_ScriptPointers
	ld a, [wRandomCaveCurScript]
	call ExecuteCurMapScriptInTable
	ld [wRandomCaveCurScript], a
	ret

RandomCave_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_RANDOMCAVE_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_RANDOMCAVE_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_RANDOMCAVE_END_BATTLE

RandomCave_TextPointers:
	def_text_pointers
	dw_const RandomCaveHikerText,     TEXT_RANDOMCAVE_HIKER
	dw_const RandomCaveSuperNerdText, TEXT_RANDOMCAVE_SUPER_NERD
	dw_const RandomCaveRocketText,    TEXT_RANDOMCAVE_ROCKET

RandomCaveTrainerHeaders:
	def_trainers
RandomCaveTrainerHeader0:
	trainer EVENT_BEAT_RANDOM_CAVE_TRAINER_0, 3, RandomCaveBattleText, RandomCaveEndBattleText, RandomCaveAfterBattleText
RandomCaveTrainerHeader1:
	trainer EVENT_BEAT_RANDOM_CAVE_TRAINER_1, 3, RandomCaveBattleText, RandomCaveEndBattleText, RandomCaveAfterBattleText
RandomCaveTrainerHeader2:
	trainer EVENT_BEAT_RANDOM_CAVE_TRAINER_2, 3, RandomCaveBattleText, RandomCaveEndBattleText, RandomCaveAfterBattleText
	db -1 ; end

RandomCaveHikerText:
	text_asm
	ld hl, RandomCaveTrainerHeader0
	jr RandomCaveTalkToTrainer

RandomCaveSuperNerdText:
	text_asm
	ld hl, RandomCaveTrainerHeader1
	jr RandomCaveTalkToTrainer

RandomCaveRocketText:
	text_asm
	ld hl, RandomCaveTrainerHeader2
RandomCaveTalkToTrainer:
	call TalkToTrainer
	jp TextScriptEnd

RandomCaveBattleText:
	text "Personne ne sort"
	line "de cette grotte"
	cont "sans combattre!"
	done

RandomCaveEndBattleText:
	text "Aïe!"
	line "La grotte a"
	cont "parlé..."
	prompt

RandomCaveAfterBattleText:
	text "Demain, elle aura"
	line "encore changé."
	done

RandomCaveGenerate::
	ld a, [RANDOM_CITY_SEED_ADDR]
	xor $5a
	ld [wRCState], a
	ld a, [RANDOM_CITY_SEED_ADDR + 1]
	xor $c3
	ld [wRCState2], a

; floor and rocks (the middle row and column stay free: the way from the exit)
	ld c, 1 ; y
.rowLoop
	ld b, 1 ; x
.colLoop
	ld a, b
	cp 3
	jr z, .floor
	ld a, c
	cp 3
	jr z, .floor
	call RandomCityRand
	cp 22 percent
	ld a, RC_CAVE_ROCKS
	jr c, .setCell
.floor
	ld a, RC_CAVE_FLOOR
.setCell
	call RandomCitySetBlock
	inc b
	ld a, b
	cp RANDOM_CAVE_WIDTH - 1
	jr nz, .colLoop
	inc c
	ld a, c
	cp RANDOM_CAVE_HEIGHT - 1
	jr nz, .rowLoop

; a 2x2 pond next to the middle row or column
	ld a, 3
	call RandomCityRandRange
	and a
	jr z, .gotPondX ; x = 1
	add 3 ; x = 4 or 5
.gotPondX
	jr nz, .pondXOK
	inc a
.pondXOK
	ld b, a
	call RandomCityRand
	and 1
	ld c, 1 ; y = 1
	jr z, .gotPondY
	ld c, 4 ; y = 4
.gotPondY
	ld a, RC_CAVE_WATER
	call RandomCitySetBlock
	inc b
	call RandomCitySetBlock
	inc c
	call RandomCitySetBlock
	dec b
	call RandomCitySetBlock

; trainers on random floor blocks
	ld a, 1
	ld [wRCMode], a
	ld a, 3
	call RandomCityPlacePeople

; wild Pokémon everywhere in the cave and in the water
	ld b, 10
	jp RandomCityFillWild

; ---------------------------------------------------------------------------
; RANDOM CITY's GYM: one of the 8 gym leaders, drawn at random for each visit,
; with his random team of the rematches (level 100); no badge
; ---------------------------------------------------------------------------

RandomGym_Script:
	call EnableAutoTextBoxDrawing
	ld hl, RandomGymTrainerHeaders
	ld de, RandomGym_ScriptPointers
	ld a, [wRandomGymCurScript]
	call ExecuteCurMapScriptInTable
	ld [wRandomGymCurScript], a
	ret

RandomGym_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_RANDOMGYM_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_RANDOMGYM_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_RANDOMGYM_END_BATTLE

RandomGym_TextPointers:
	def_text_pointers
	dw_const RandomGymCooltrainerMText, TEXT_RANDOMGYM_COOLTRAINER_M
	dw_const RandomGymCooltrainerFText, TEXT_RANDOMGYM_COOLTRAINER_F
	dw_const RandomGymLeaderText,       TEXT_RANDOMGYM_LEADER
	dw_const RandomGymGuideText,        TEXT_RANDOMGYM_GYM_GUIDE

RandomGymTrainerHeaders:
	def_trainers 5
; (in the same order as the objects)
RandomGymTrainerHeader1:
	trainer EVENT_BEAT_RANDOM_GYM_TRAINER_0, 3, RandomGymTrainerBattleText, RandomGymTrainerEndBattleText, RandomGymTrainerAfterBattleText
RandomGymTrainerHeader2:
	trainer EVENT_BEAT_RANDOM_GYM_TRAINER_1, 3, RandomGymTrainerBattleText, RandomGymTrainerEndBattleText, RandomGymTrainerAfterBattleText
RandomGymTrainerHeader0:
	trainer EVENT_BEAT_RANDOM_GYM_LEADER, 0, RandomGymLeaderBattleText, RandomGymLeaderEndBattleText, RandomGymLeaderAfterBattleText
	db -1 ; end

RandomGymLeaderText:
	text_asm
	ld hl, RandomGymTrainerHeader0
	jr RandomGymTalkToTrainer

RandomGymCooltrainerMText:
	text_asm
	ld hl, RandomGymTrainerHeader1
	jr RandomGymTalkToTrainer

RandomGymCooltrainerFText:
	text_asm
	ld hl, RandomGymTrainerHeader2
RandomGymTalkToTrainer:
	call TalkToTrainer
	jp TextScriptEnd

RandomGymLeaderBattleText:
	text "Bienvenue dans"
	line "l'ARENE de RANDOM"
	cont "CITY!"

	para "Aujourd'hui, c'est"
	line "moi le CHAMPION!"
	cont "En garde!"
	done

RandomGymLeaderEndBattleText:
	text "Bravo!"
	line "Tu as battu le"
	cont "CHAMPION du jour!"
	prompt

RandomGymLeaderAfterBattleText:
	text "Reviens une autre"
	line "fois: un autre"
	cont "CHAMPION sera là!"
	done

RandomGymTrainerBattleText:
	text "Tu veux voir le"
	line "CHAMPION? Bats-"
	cont "moi d'abord!"
	done

RandomGymTrainerEndBattleText:
	text "Oh!"
	line "Pas mal du tout!"
	prompt

RandomGymTrainerAfterBattleText:
	text "Le CHAMPION change"
	line "à chaque visite."
	done

RandomGymGuideText:
	text "Yo! Champion en"
	line "herbe!"

	para "Ici, le CHAMPION"
	line "n'est jamais le"
	cont "même! Il est tiré"
	cont "au hasard parmi"
	cont "les 8 CHAMPIONS"
	cont "d'arène."

	para "Pas de badge à"
	line "gagner, juste"
	cont "la gloire!"
	done

RandomGymGenerate::
; the leader of this visit (from the seed)
	ld a, [RANDOM_CITY_SEED_ADDR]
	ld b, a
	ld a, [RANDOM_CITY_SEED_ADDR + 1]
	xor b
	xor $a5
	and %111
	ld [wRCCount], a ; leader 0 to 7
	ld c, a
	ld b, 0
	ld hl, .Leaders
	add hl, bc
	add hl, bc
	add hl, bc
	ld a, [hli] ; class
	ld [wMapSpriteExtraData + (RANDOMGYM_LEADER - 1) * 2], a
	ld a, 1
	ld [wMapSpriteExtraData + (RANDOMGYM_LEADER - 1) * 2 + 1], a
	ld a, [hli] ; sprite
	ld [wSpriteStateData1 + RANDOMGYM_LEADER * SPRITESTATEDATA1_LENGTH + SPRITESTATEDATA1_PICTUREID], a
	ld a, [hl] ; obstacle block of the leader's gym
	ld [wRCMode], a

; the room: obstacles at random, the middle column stays free (the way from
; the entrance to the leader)
	ld a, [RANDOM_CITY_SEED_ADDR]
	xor $3c
	ld [wRCState], a
	ld a, [RANDOM_CITY_SEED_ADDR + 1]
	xor $96
	ld [wRCState2], a
; the trainers' rows (1 to 6): left one on column 1, right one on column 3
	ld a, 6
	call RandomCityRandRange
	inc a
	ld [wRCCenterY], a
	ld a, 6
	call RandomCityRandRange
	inc a
	ld [wRCMartY], a
	ld c, 1 ; y
.rowLoop
	ld b, 0 ; x
.colLoop
	ld a, b
	cp 2
	jr z, .next ; middle column
	cp 1
	jr nz, .notLeftTrainer
	ld a, [wRCCenterY]
	cp c
	jr z, .next
.notLeftTrainer
	ld a, b
	cp 3
	jr nz, .notRightTrainer
	ld a, [wRCMartY]
	cp c
	jr z, .next
.notRightTrainer
	call RandomCityRand
	cp 35 percent
	jr nc, .next
	ld a, [wRCMode]
	call RandomCitySetBlock
.next
	inc b
	ld a, b
	cp RANDOM_GYM_WIDTH
	jr nz, .colLoop
	inc c
	ld a, c
	cp 7
	jr nz, .rowLoop

; the trainers: bottom-left square of their block, looking at the middle
	ld hl, wSpriteStateData2 + RANDOMGYM_COOLTRAINER_M * SPRITESTATEDATA2_LENGTH + SPRITESTATEDATA2_MAPY
	ld a, [wRCCenterY]
	add a
	add 1 + 4
	ld [hli], a
	ld [hl], 2 + 4
	ld hl, wSpriteStateData2 + RANDOMGYM_COOLTRAINER_F * SPRITESTATEDATA2_LENGTH + SPRITESTATEDATA2_MAPY
	ld a, [wRCMartY]
	add a
	add 1 + 4
	ld [hli], a
	ld [hl], 6 + 4

; load the sprites again with the leader's sprite (the screen is off)
	farjp InitMapSprites

.Leaders:
	; class, sprite, obstacle block (GYM tileset)
	db OPP_BROCK,    SPRITE_SUPER_NERD,      $0e ; rocks
	db OPP_MISTY,    SPRITE_BRUNETTE_GIRL,   $02 ; water
	db OPP_LT_SURGE, SPRITE_ROCKER,          $27 ; trash cans
	db OPP_ERIKA,    SPRITE_SILPH_WORKER_F,  $3a ; trees
	db OPP_KOGA,     SPRITE_KOGA,            $0e ; rocks
	db OPP_SABRINA,  SPRITE_GIRL,            $19 ; statues
	db OPP_BLAINE,   SPRITE_MIDDLE_AGED_MAN, $19 ; statues
	db OPP_GIOVANNI, SPRITE_GIOVANNI,        $0e ; rocks
