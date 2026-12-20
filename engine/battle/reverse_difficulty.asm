; Pokémon Reverse: stronger opponents.
; Trainer Pokémon have perfect DVs and stat exp that grows with their level,
; like a well trained Pokémon of the player. Wild Pokémon fight the same way,
; but a caught one gets back its own (random) DVs and normal stats.

; stat exp of each stat for level [wCurEnemyLevel]: level * level * 6
; (60000 at level 100); writes the 5 big-endian words at hl
ReverseFillStatExp:
	push hl
	ld a, [wCurEnemyLevel]
	ld c, a
	ld h, 0
	ld l, a
	add hl, hl
	ld d, h
	ld e, l
	add hl, hl
	add hl, de ; level * 6
	xor a
	ldh [hMultiplicand], a
	ld a, h
	ldh [hMultiplicand + 1], a
	ld a, l
	ldh [hMultiplicand + 2], a
	ld a, c
	ldh [hMultiplier], a
	call Multiply
	pop hl
	ld b, NUM_STATS
.loop
	ldh a, [hProduct + 2]
	ld [hli], a
	ldh a, [hProduct + 3]
	ld [hli], a
	dec b
	jr nz, .loop
	ret

; called by ReadTrainer once the enemy party is made
ReverseBoostTrainerParty::
	ld a, [wCurEnemyLevel]
	push af
	ld a, [wWhichPokemon]
	push af
	xor a
.monLoop
	ld [wWhichPokemon], a
	ld hl, wEnemyPartyCount
	cp [hl]
	jr nc, .done
	ld hl, wEnemyMons
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	push hl
	ld a, [hl]
	ld [wCurSpecies], a
	call GetMonHeader
	pop hl
	push hl
	ld bc, MON_LEVEL
	add hl, bc
	ld a, [hl]
	ld [wCurEnemyLevel], a
	pop hl
	push hl
	ld bc, MON_DVS
	add hl, bc
	ld a, $ff
	ld [hli], a
	ld [hl], a
	pop hl
	push hl
	ld bc, MON_HP_EXP
	add hl, bc
	call ReverseFillStatExp
	pop hl
	push hl
	ld bc, MON_MAXHP
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	push hl
	ld bc, MON_HP_EXP - 1
	add hl, bc
	ld b, TRUE ; consider stat exp
	call CalcStats
	pop hl
; current HP = max HP
	ld d, h
	ld e, l
	inc de ; MON_HP
	ld bc, MON_MAXHP
	add hl, bc
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	ld a, [wWhichPokemon]
	inc a
	jr .monLoop
.done
	pop af
	ld [wWhichPokemon], a
	pop af
	ld [wCurEnemyLevel], a
	ret

; called by LoadEnemyMonData: writes the enemy's stats at de (wEnemyMonMaxHP)
ReverseCalcEnemyStats:
	ld a, [wIsInBattle]
	cp $2 ; trainer battle?
	jr z, .trainer
; a capture loads the data again with TRANSFORMED set: then normal stats
	ld a, [wEnemyBattleStatus3]
	bit TRANSFORMED, a
	jr nz, .normal
; wild Pokémon: perfect DVs and stat exp, put together in wEnemyMon1,
; which wild battles don't use
	push de
	ld hl, wEnemyMon1 + MON_HP_EXP
	call ReverseFillStatExp
	ld a, $ff
	ld [wEnemyMon1 + MON_DVS], a
	ld [wEnemyMon1 + MON_DVS + 1], a
	pop de
	ld hl, wEnemyMon1 + MON_HP_EXP - 1
	ld b, TRUE ; consider stat exp
	jp CalcStats
.normal
	ld hl, wEnemyMonHP ; makes CalcStat find wEnemyMonDVs
	ld b, FALSE
	jp CalcStats
.trainer
; the stats that ReverseBoostTrainerParty calculated
	push de
	ld hl, wEnemyMon1MaxHP
	ld a, [wWhichPokemon]
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	pop de
	ld bc, NUM_STATS * 2
	jp CopyData

; after a capture: the caught Pokémon's HP can't exceed its normal max HP
ClampEnemyMonHP::
	ld hl, wEnemyMonMaxHP
	ld de, wEnemyMonHP
	ld a, [de]
	cp [hl]
	ret c
	jr nz, .clamp
	inc hl
	inc de
	ld a, [de]
	cp [hl]
	dec hl
	dec de
	ret c
.clamp
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	ret

; Wild Pokémon levels follow the player's strongest Pokémon, like trainers:
; if the strongest Pokémon of the list (grass, water or fishing rod) is below
; it, every Pokémon of the list goes up by the difference. Random City keeps
; its own levels, and so does Route 1 (to train), and so do the Pokémon met in
; a fixed place (Snorlax, Mew...).
; Repel: it blocks every wild Pokémon whose level isn't above the level of
; the player's strongest Pokémon.

; de points into wGrassMons or wWaterMons (TryDoWildEncounter)
ReverseWildEncounterLevelBoost::
	push de
	call ReverseGetPlayerMaxLevel
	inc a
	ldh [hMultiplier], a ; for the Repel check in TryDoWildEncounter
	pop de
	call ReverseIsUnscaledMap
	ret z
	ld hl, wWaterMons
	ld a, e
	sub l
	ld a, d
	sbc h
	jr nc, .gotTable
	ld hl, wGrassMons
.gotTable
	ld e, 0
	ld b, NUM_WILDMONS
.loop
	ld a, [hli]
	inc hl ; skip the species
	cp e
	jr c, .notHigher
	ld e, a
.notHigher
	dec b
	jr nz, .loop
	jr ReverseApplyWildLevelBoost

; called by RodResponse when a Pokémon bites
ReverseFishingLevelBoost::
	call ReverseIsUnscaledMap
	ret z
	ld a, [wCurItem]
	ld e, 5 ; the Old Rod's MAGIKARP
	cp OLD_ROD
	jr z, ReverseApplyWildLevelBoost
	ld e, 10 ; GoodRodMons
	cp GOOD_ROD
	jr z, ReverseApplyWildLevelBoost
; Super Rod: highest level of this map's fishing group
	ld hl, SuperRodData
.findMap
	call .readByte
	cp -1
	ret z
	ld b, a
	call .readByte
	ld c, a
	call .readByte
	ld d, a
	ld a, [wCurMap]
	cp b
	jr nz, .findMap
	ld h, d
	ld l, c
	call .readByte
	ld b, a ; how many Pokémon in the group
	ld e, 0
.groupLoop
	call .readByte
	inc hl ; skip the species
	cp e
	jr c, .groupNotHigher
	ld e, a
.groupNotHigher
	dec b
	jr nz, .groupLoop
	jr ReverseApplyWildLevelBoost

; a = byte at hl in the Super Rod data's bank; hl goes to the next byte
.readByte
	push bc
	push de
	push hl
	ld de, hMultiplier ; a free byte here
	ld bc, 1
	ld a, BANK(SuperRodData)
	call FarCopyData
	pop hl
	inc hl
	pop de
	pop bc
	ldh a, [hMultiplier]
	ret

; e = highest level of the list; raises [wCurEnemyLevel]
ReverseApplyWildLevelBoost:
	call ReverseGetPlayerMaxLevel
	sub e
	ret c
	ret z
	ld b, a
	ld a, [wCurEnemyLevel]
	add b
	cp MAX_LEVEL + 1
	jr c, .gotLevel
	ld a, MAX_LEVEL
.gotLevel
	ld [wCurEnemyLevel], a
	ret

; z if the wild Pokémon of this map keep their levels
ReverseIsUnscaledMap:
	ld a, [wCurMap]
	cp ROUTE_1
	ret z
	cp RANDOM_CITY
	ret z
	cp RANDOM_CAVE
	ret

; a = highest level of the player's party
ReverseGetPlayerMaxLevel:
	ld hl, wPartyMon1Level
	ld a, [wPartyCount]
	ld c, a
	ld d, 0
.loop
	ld a, [hl]
	cp d
	jr c, .notHigher
	ld d, a
.notHigher
	push bc
	ld bc, PARTYMON_STRUCT_LENGTH
	add hl, bc
	pop bc
	dec c
	jr nz, .loop
	ld a, d
	ret
