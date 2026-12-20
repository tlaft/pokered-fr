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
