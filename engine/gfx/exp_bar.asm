; In-battle EXP bar under the player mon's HP bar (row 11, columns 10-17).
; Based on the pokered wiki tutorial by DannyE33, filling right to left,
; 2 pixels at a time, with 5 tiles taken from unused font slots.
DEF EXP_BAR_FIRST_TILE EQU $cd ; empty; +1 = 2 pixels, ..., +4 = full; +5/+6 = end (empty/filled)
DEF EXP_BAR_NUM_TILES EQU 7

PrintEXPBar::
; Pokémon Reverse: load the light gray (2bpp) version of the bar tiles
	ld de, EXPBarGFX
	ld hl, vFont + (EXP_BAR_FIRST_TILE - $80) tiles
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	jr nz, .lcdOn
	ld bc, EXP_BAR_NUM_TILES tiles
	push de
	ld d, h
	ld e, l
	pop hl
	call CopyData
	jr .tilesLoaded
.lcdOn
	lb bc, BANK(EXPBarGFX), EXP_BAR_NUM_TILES
	call CopyVideoData
.tilesLoaded
	call CalcEXPBarPixelLength
	ldh a, [hQuotient + 3] ; pixel length (0-64)
	and %11111110
	ld [wEXPBarPixelLength], a
	; fallthrough

; draw the bar with a pixels (0-64) filled
DrawEXPBar:
	ld e, a
	srl a ; units of 2 pixels
	ld b, a
	hlcoord 17, 11 ; Pokémon Reverse: the bar fills from right to left
	ld c, 8
.loop
	ld a, b
	cp 4
	jr c, .partialTile
	sub 4
	ld b, a
	ld a, 4
	jr .writeTile
.partialTile
	ld b, 0
.writeTile
	add EXP_BAR_FIRST_TILE
	ld [hld], a
	dec c
	jr nz, .loop
; right end of the bar, a right angle with the HUD frame
	ld a, e
	and a
	ld a, EXP_BAR_FIRST_TILE + 5
	jr z, .endTile
	inc a
.endTile
	hlcoord 18, 11
	ld [hl], a
	ret

EXPBarGFX: INCBIN "gfx/battle/exp_bar.2bpp"

CalcEXPBarPixelLength:
	ld hl, wEXPBarKeepFullFlag
	bit 0, [hl]
	jr z, .start
	res 0, [hl]
	ld a, 8 * 8
	ldh [hQuotient + 3], a
	ret

.start
	; full bar once the level cap is reached (see GetBadgeLevelCap)
	call GetBadgeLevelCap
	ld a, [wBattleMonLevel]
	cp d
	jr c, .belowCap
	ld a, 8 * 8
	ldh [hQuotient + 3], a
	ret
.belowCap
	; get the base exp needed for the current level
	ld a, [wPlayerBattleStatus3]
	ld hl, wBattleMonSpecies
	bit TRANSFORMED, a
	jr z, .skip
	ld hl, wPartyMon1
	call BattleMonPartyAttr
.skip
	ld a, [hl]
	ld [wCurSpecies], a
	call GetMonHeader
	ld a, [wBattleMonLevel]
	ld d, a
	callfar CalcExperience
	ld hl, hMultiplicand
	ld de, wEXPBarBaseEXP
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a

	; get the exp needed to gain a level
	ld a, [wBattleMonLevel]
	ld d, a
	inc d
	callfar CalcExperience

	; get the address of the active Pokemon's current experience
	ld hl, wPartyMon1Exp
	call BattleMonPartyAttr

	; current exp - base exp
	ld b, h
	ld c, l
	ld hl, wEXPBarBaseEXP
	ld de, wEXPBarCurEXP
	call SubThreeByteNum

	; exp needed - base exp
	ld bc, hMultiplicand
	ld hl, wEXPBarBaseEXP
	ld de, wEXPBarNeededEXP
	call SubThreeByteNum

	; make the divisor an 8-bit number
	ld hl, wEXPBarNeededEXP
	ld de, wEXPBarCurEXP + 1
	ld a, [hli]
	and a
	jr z, .twoBytes
	ld a, [hli]
	ld [hld], a
	dec hl
	ld a, [hli]
	ld [hld], a
	ld a, [de]
	inc de
	ld [de], a
	dec de
	dec de
	ld a, [de]
	inc de
	ld [de], a
	dec de
	xor a
	ld [hli], a
	ld [de], a
	inc de
.twoBytes
	ld a, [hl]
	and a
	jr z, .oneByte
	srl a
	ld [hli], a
	ld a, [hl]
	rr a
	ld [hld], a
	ld a, [de]
	srl a
	ld [de], a
	inc de
	ld a, [de]
	rr a
	ld [de], a
	dec de
	jr .twoBytes
.oneByte

	; current exp * (8 tiles * 8 pixels)
	ld hl, hMultiplicand
	ld de, wEXPBarCurEXP
	ld a, [de]
	inc de
	ld [hli], a
	ld a, [de]
	inc de
	ld [hli], a
	ld a, [de]
	ld [hl], a
	ld a, 8 * 8
	ldh [hMultiplier], a
	call Multiply

	; product / needed exp = pixel length
	ld a, [wEXPBarNeededEXP + 2]
	ldh [hDivisor], a
	ld b, 4
	call Divide
	ldh a, [hQuotient + 3]
	cp 8 * 8 + 1
	ret c
	ld a, 8 * 8 ; never more than full (level cap reached)
	ldh [hQuotient + 3], a
	ret

; calculates the three byte number starting at [bc]
; minus the three byte number starting at [hl]
; and stores it into the three bytes starting at [de]
; assumes that [hl] is smaller than [bc]
SubThreeByteNum:
	call .subByte
	call .subByte
.subByte
	ld a, [bc]
	inc bc
	sub [hl]
	inc hl
	ld [de], a
	jr nc, .noCarry
	dec de
	ld a, [de]
	dec a
	ld [de], a
	inc de
.noCarry
	inc de
	ret

; return the address of the BattleMon's party struct attribute in hl
BattleMonPartyAttr:
	ld a, [wPlayerMonNumber]
	ld bc, PARTYMON_STRUCT_LENGTH
	jp AddNTimes

; after a level up: empty the bar, then fill it
AnimateEXPBarAgain:
	call IsCurrentMonBattleMon
	ret nz
	xor a
	ld [wEXPBarPixelLength], a
	call DrawEXPBar
AnimateEXPBar:
	call IsCurrentMonBattleMon
	ret nz
	ld a, SFX_HEAL_HP
	call PlaySoundWaitForCurrent
	call CalcEXPBarPixelLength
	ldh a, [hQuotient + 3]
	and %11111110
	ld b, a ; target length
	ld a, [wEXPBarPixelLength]
.loop
	cp b
	jr nc, .done
	add 2
	push af
	push bc
	call DrawEXPBar
	call DelayFrame
	pop bc
	pop af
	jr .loop
.done
	ld a, b
	ld [wEXPBarPixelLength], a
	ld bc, 9
	hlcoord 10, 11
	ld de, wTileMapBackup + 10 + 11 * SCREEN_WIDTH
	call CopyData
	ld c, 32
	jp DelayFrames

KeepEXPBarFull:
	call IsCurrentMonBattleMon
	ret nz
	ld a, [wEXPBarKeepFullFlag]
	set 0, a
	ld [wEXPBarKeepFullFlag], a
	ret

IsCurrentMonBattleMon:
	ld a, [wPlayerMonNumber]
	ld b, a
	ld a, [wWhichPokemon]
	cp b
	ret
