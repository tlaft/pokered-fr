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

; scratch (only used while the map is being made)
DEF wRCState  EQUS "wBuffer"
DEF wRCState2 EQUS "wBuffer + 1"
DEF wRCCenterX EQUS "wBuffer + 2" ; top-left block of the POKéMON CENTER
DEF wRCCenterY EQUS "wBuffer + 3"
DEF wRCMartX  EQUS "wBuffer + 4"
DEF wRCMartY  EQUS "wBuffer + 5"
DEF wRCCount  EQUS "wBuffer + 6"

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
	text "Ici, rien n'est"
	line "jamais pareil..."
	prompt

RandomCityAfterBattleText:
	text "Reviens demain,"
	line "tout aura changé!"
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
	text "Hier, il y avait"
	line "un lac ici..."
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
	line "JADIELLE est la"
	cont "maison en haut à"
	cont "gauche."
	done

; back in Viridian City from RANDOM CITY: put the player at the gatehouse door
; (outdoor to outdoor warp: the position is still the one in RANDOM CITY)
RandomCityViridianFix::
	ld a, [wYCoord]
	cp 3
	ret nz
	ld a, [wXCoord]
	cp 3
	ret nz
	ld a, 19
	ld [wYCoord], a
	ld a, 37
	ld [wXCoord], a
	ld hl, wOverworldMap + 7 + VIRIDIAN_CITY_WIDTH + (VIRIDIAN_CITY_WIDTH + 6) * (19 / 2) + 37 / 2
	ld a, l
	ld [wCurrentTileBlockMapViewPointer], a
	ld a, h
	ld [wCurrentTileBlockMapViewPointer + 1], a
	ret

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
	ld a, $02
	call RandomCitySetBlock
	lb bc, 2, 1
	ld a, $03
	call RandomCitySetBlock
	lb bc, 1, 2
	ld a, RC_BLOCK_PATH
	call RandomCitySetBlock
	lb bc, 1, 3
	ld a, RC_BLOCK_PATH
	call RandomCitySetBlock

; the POKéMON CENTER above the corridor, the MART below (or the opposite)
	ld a, 3
	call RandomCityRandRange
	add a
	add 3 ; x = 3, 5 or 7
	ld d, a
	ld e, 1 ; y (top)
	ld a, 3
	call RandomCityRandRange
	ld b, a
	add a
	add b
	inc a ; x = 1, 4 or 7
	ld h, a
	ld l, 5 ; y (bottom)
	call RandomCityRand
	rra
	jr c, .centerOnTop
	ld a, d
	ld d, h
	ld h, a
	ld a, e
	ld e, l
	ld l, a
.centerOnTop
	ld a, d
	ld [wRCCenterX], a
	ld a, e
	ld [wRCCenterY], a
	ld a, h
	ld [wRCMartX], a
	ld a, l
	ld [wRCMartY], a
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
	ld e, $73 ; MART door block
	call RandomCityPlaceBuilding

; warps 5 (MART) and 7 (POKéMON CENTER): the doors
	ld hl, wWarpEntries + 4 * 4
	ld a, [wRCMartY]
	ld b, a
	ld a, [wRCMartX]
	call RandomCitySetDoorWarp
	ld hl, wWarpEntries + 6 * 4
	ld a, [wRCCenterY]
	ld b, a
	ld a, [wRCCenterX]
	call RandomCitySetDoorWarp

; coming out of the MART or the POKéMON CENTER: the warp position from the
; map data is a dummy one in the trees, put the player in front of the door
	ld a, [wYCoord]
	cp 19
	jr nz, .notFromViridian
; coming from Viridian City (outdoor to outdoor warp: the position is not set)
	ld a, [wXCoord]
	cp 37
	jr nz, .playerOK
	ld hl, wWarpEntries
	jr .movePlayer
.notFromViridian
	cp 1
	jr nz, .playerOK
	ld a, [wXCoord]
	ld hl, wWarpEntries + 4 * 4
	cp 1
	jr z, .movePlayer
	ld hl, wWarpEntries + 6 * 4
	cp 3
	jr nz, .playerOK
.movePlayer
	ld a, [hli]
	ld [wYCoord], a
	ld b, a
	ld a, [hl]
	ld [wXCoord], a
	srl a
	ld c, a ; x / 2
	ld a, b
	srl a ; y / 2
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl ; * (width + 6)
	ld b, 0
	add hl, bc
	ld bc, wOverworldMap + 7 + RANDOM_CITY_WIDTH
	add hl, bc
	ld a, l
	ld [wCurrentTileBlockMapViewPointer], a
	ld a, h
	ld [wCurrentTileBlockMapViewPointer + 1], a
.playerOK

; people: on random ground or grass blocks, away from the doors
	ld hl, wSpriteStateData2 + SPRITESTATEDATA2_LENGTH + SPRITESTATEDATA2_MAPY
	ld a, 7
	ld [wRCCount], a
.personLoop
	push hl
.pickPlace
	ld a, RANDOM_CITY_WIDTH - 2
	call RandomCityRandRange
	inc a
	ld b, a
	ld a, RANDOM_CITY_HEIGHT - 2
	call RandomCityRandRange
	inc a
	ld c, a
; not on the corridor row (people must not block the way) nor near the exit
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
	ld a, 7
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

; wild Pokémon in the tall grass
	ld a, 25
	ld [wGrassRate], a
	call RandomCityGetSpeciesBand ; hl = species list, c = count
	ld de, wGrassMons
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
	ld hl, wOverworldMap + MAP_BORDER * RANDOM_CITY_STRIDE + MAP_BORDER
	ld a, c
	and a
	jr z, .gotRow
	ld de, RANDOM_CITY_STRIDE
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

; d = level cap (10, 20, ... 100); hl = species list (count first), c = count
RandomCityGetSpeciesBand:
	farcall GetBadgeLevelCap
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
	ld hl, RandomCitySpeciesBands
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
