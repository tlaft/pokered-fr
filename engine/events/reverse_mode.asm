; Pokémon Reverse: after the Hall of Fame, Prof. Oak offers three choices in his
; lab: rate the Pokédex, fight him, or switch the « REVERSE » mode.
; With the mode off, every Pokémon (party and PC) takes its final form and
; evolves like in the original game; with it on again, they all take their
; base form and regress again. Boxes that aren't loaded are converted when
; the player switches to them (EVENT_REVERSE_BOX_* = box still to convert).

; temporary variables (only used in Oak's lab or when switching boxes)
DEF wReverseMenuResult EQUS "wBuffer"
DEF wReverseConvIsParty EQUS "wBuffer + 1"
DEF wReverseConvOldSpecies EQUS "wBuffer + 2"
DEF wReverseConvNewSpecies EQUS "wBuffer + 3"
DEF wReverseConvSpeciesPtr EQUS "wBuffer + 4"
DEF wReverseConvStructPtr EQUS "wBuffer + 6"
DEF wReverseConvNickPtr EQUS "wBuffer + 8"
DEF wReverseConvOldMaxHP EQUS "wBuffer + 10"

; [wReverseMenuResult] = 0: rate the Pokédex, 1: battle, 2: nothing else to do
ProfOakHoFMenu::
	ld hl, .WhatCanIDoText
	call PrintText
	xor a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	ld a, PAD_A | PAD_B
	ld [wMenuWatchedKeys], a
	ld a, 2
	ld [wMaxMenuItem], a
	ld a, 3
	ld [wTopMenuItemY], a
	ld a, 11
	ld [wTopMenuItemX], a
	hlcoord 10, 2
	ld b, 3
	ld c, 8
	call TextBoxBorder
	call UpdateSprites
	hlcoord 12, 3
	ld de, .Options
	call PlaceString
	call HandleMenuInput
	bit B_PAD_B, a
	jr nz, .nothing
	ld a, [wCurrentMenuItem]
	and a
	jr z, .done ; 0: Pokédex
	dec a
	jr nz, .reverse
	farcall ProfOakBattle
	ld a, 1
	jr .done
.reverse
	call ReverseModeSwitch
.nothing
	ld a, 2
.done
	ld [wReverseMenuResult], a
	ret

.Options:
	db   "POKéDEX"
	next "COMBAT"
	next "REVERSE@"

.WhatCanIDoText:
	text "CHEN: Que puis-je"
	line "faire pour toi?"
	done

ReverseModeSwitch:
	ld hl, .StopText
	CheckEvent EVENT_REVERSE_MODE_OFF
	jr z, .gotQuestion
	ld hl, .StartText
.gotQuestion
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr z, .switch
	ld hl, .MaybeLaterText
	jp PrintText
.switch
	CheckEvent EVENT_REVERSE_MODE_OFF
	jr nz, .turnOn
	SetEvent EVENT_REVERSE_MODE_OFF
	jr .convert
.turnOn
	ResetEvent EVENT_REVERSE_MODE_OFF
.convert
	call ReverseModeConvertParty
	call ReverseModeConvertCurrentBox
; every other box will be converted when the player switches to it
	ld c, EVENT_REVERSE_BOX_1
	ld d, NUM_BOXES
.setBoxFlags
	push bc
	push de
	ld hl, wEventFlags
	ld b, FLAG_SET
	predef FlagActionPredef
	pop de
	pop bc
	inc c
	dec d
	jr nz, .setBoxFlags
	call ReverseModeCurrentBoxFlag
	ld b, FLAG_RESET
	predef FlagActionPredef
	ld a, SFX_HEAL_AILMENT
	call PlaySoundWaitForCurrent
	ld hl, .DoneOffText
	CheckEvent EVENT_REVERSE_MODE_OFF
	jr nz, .printDone
	ld hl, .DoneOnText
.printDone
	jp PrintText

.StopText:
	text "Tes #MON"
	line "rajeunissent sans"
	cont "cesse!"

	para "Je peux arrêter"
	line "le mode REVERSE:"
	cont "ils reprendront"
	cont "leur forme finale"
	cont "et évolueront"
	cont "normalement."

	para "On l'arrête?"
	done

.StartText:
	text "Tu veux relancer"
	line "le mode REVERSE?"

	para "Tes #MON"
	line "reprendront leur"
	cont "forme de base et"
	cont "régresseront de"
	cont "nouveau."
	done

.MaybeLaterText:
	text "CHEN: Reviens"
	line "quand tu veux!"
	done

.DoneOffText:
	text "Mode REVERSE"
	line "arrêté!"
	prompt

.DoneOnText:
	text "Mode REVERSE"
	line "relancé!"
	prompt

; hl = wEventFlags, c = flag of the current box
ReverseModeCurrentBoxFlag:
	ld a, [wCurrentBoxNum]
	and %01111111
	add EVENT_REVERSE_BOX_1
	ld c, a
	ld hl, wEventFlags
	ret

; called when the player switches boxes
ReverseModeCheckBoxOnLoad::
	call ReverseModeCurrentBoxFlag
	ld b, FLAG_TEST
	predef FlagActionPredef
	ld a, c
	and a
	ret z
	call ReverseModeConvertCurrentBox
	call ReverseModeCurrentBoxFlag
	ld b, FLAG_RESET
	predef_jump FlagActionPredef

ReverseModeConvertParty:
	ld a, [wPartyCount]
	and a
	ret z
	ld b, 0
.loop
	push bc
	ld a, 1
	ld [wReverseConvIsParty], a
	ld c, b
	ld b, 0
	ld hl, wPartySpecies
	add hl, bc
	call .storeSpeciesPtr
	ld a, c
	ld hl, wPartyMon1
	ld bc, PARTYMON_STRUCT_LENGTH
	push af
	call AddNTimes
	call .storeStructPtr
	ld bc, MON_LEVEL
	add hl, bc
	ld a, [hl]
	ld [wCurEnemyLevel], a
	pop af
	ld hl, wPartyMonNicks
	ld bc, NAME_LENGTH
	call AddNTimes
	call .storeNickPtr
	call ReverseModeConvertMon
	pop bc
	inc b
	ld a, [wPartyCount]
	cp b
	jr nz, .loop
	ret

.storeSpeciesPtr
	ld a, l
	ld [wReverseConvSpeciesPtr], a
	ld a, h
	ld [wReverseConvSpeciesPtr + 1], a
	ret
.storeStructPtr
	ld a, l
	ld [wReverseConvStructPtr], a
	ld a, h
	ld [wReverseConvStructPtr + 1], a
	ret
.storeNickPtr
	ld a, l
	ld [wReverseConvNickPtr], a
	ld a, h
	ld [wReverseConvNickPtr + 1], a
	ret

ReverseModeConvertCurrentBox:
	ld a, [wBoxCount]
	and a
	ret z
	ld b, 0
.loop
	push bc
	xor a
	ld [wReverseConvIsParty], a
	ld c, b
	ld b, 0
	ld hl, wBoxSpecies
	add hl, bc
	call ReverseModeConvertParty.storeSpeciesPtr
	ld a, c
	ld hl, wBoxMon1
	ld bc, BOXMON_STRUCT_LENGTH
	push af
	call AddNTimes
	call ReverseModeConvertParty.storeStructPtr
	ld bc, MON_BOX_LEVEL
	add hl, bc
	ld a, [hl]
	ld [wCurEnemyLevel], a
	pop af
	ld hl, wBoxMonNicks
	ld bc, NAME_LENGTH
	call AddNTimes
	call ReverseModeConvertParty.storeNickPtr
	call ReverseModeConvertMon
	pop bc
	inc b
	ld a, [wBoxCount]
	cp b
	jr nz, .loop
	ret

ReverseModeGetStructPtr:
	ld a, [wReverseConvStructPtr]
	ld l, a
	ld a, [wReverseConvStructPtr + 1]
	ld h, a
	ret

; a = species: compute its stats into wLoadedMonStats
; (for the mon at [wReverseConvStructPtr], level in [wCurEnemyLevel])
ReverseModeCalcStats:
	ld [wCurSpecies], a
	call GetMonHeader
	call ReverseModeGetStructPtr
	ld bc, MON_HP_EXP - 1
	add hl, bc
	ld de, wLoadedMonStats
	ld b, 1 ; consider stat exp
	jp CalcStats

ReverseModeConvertMon:
	ld a, [wReverseConvSpeciesPtr]
	ld l, a
	ld a, [wReverseConvSpeciesPtr + 1]
	ld h, a
	ld a, [hl]
	ld [wReverseConvOldSpecies], a
	dec a
	ld c, a
	ld b, 0
	ld hl, ReverseModeToBaseForm
	CheckEvent EVENT_REVERSE_MODE_OFF
	jr z, .gotTable
	ld hl, ReverseModeToFinalForm
.gotTable
	add hl, bc
	ld a, [hl]
	ld hl, wReverseConvOldSpecies
	cp [hl]
	ret z ; nothing to change
	ld [wReverseConvNewSpecies], a
; old max HP
	ld a, [wReverseConvOldSpecies]
	call ReverseModeCalcStats
	ld a, [wLoadedMonMaxHP]
	ld [wReverseConvOldMaxHP], a
	ld a, [wLoadedMonMaxHP + 1]
	ld [wReverseConvOldMaxHP + 1], a
; new stats (and header, for the types)
	ld a, [wReverseConvNewSpecies]
	call ReverseModeCalcStats
; species
	ld a, [wReverseConvSpeciesPtr]
	ld l, a
	ld a, [wReverseConvSpeciesPtr + 1]
	ld h, a
	ld a, [wReverseConvNewSpecies]
	ld [hl], a
	call ReverseModeGetStructPtr
	ld [hl], a ; MON_SPECIES
; types
	ld bc, MON_TYPE1
	add hl, bc
	ld a, [wMonHType1]
	ld [hli], a
	ld a, [wMonHType2]
	ld [hl], a
; stats (party only)
	ld a, [wReverseConvIsParty]
	and a
	jr z, .adjustHP
	call ReverseModeGetStructPtr
	ld bc, MON_STATS
	add hl, bc
	ld d, h
	ld e, l
	ld hl, wLoadedMonStats
	ld bc, NUM_STATS * 2
	call CopyData
.adjustHP
; HP += new max HP - old max HP, between 1 and the new max HP (0 stays 0)
	call ReverseModeGetStructPtr
	inc hl ; MON_HP
	ld a, [hli]
	ld d, a
	ld e, [hl] ; de = current HP
	or e
	jr z, .rename ; fainted
	ld a, [wLoadedMonMaxHP + 1]
	add e
	ld e, a
	ld a, [wLoadedMonMaxHP]
	adc d
	ld d, a ; de = HP + new max HP
	ld a, [wReverseConvOldMaxHP + 1]
	ld b, a
	ld a, e
	sub b
	ld e, a
	ld a, [wReverseConvOldMaxHP]
	ld b, a
	ld a, d
	sbc b
	ld d, a ; de = HP + new max - old max
	jr c, .minHP
	or e
	jr z, .minHP
; cap at the new max HP
	ld a, [wLoadedMonMaxHP]
	cp d
	jr c, .maxHP
	jr nz, .storeHP
	ld a, [wLoadedMonMaxHP + 1]
	cp e
	jr nc, .storeHP
.maxHP
	ld a, [wLoadedMonMaxHP]
	ld d, a
	ld a, [wLoadedMonMaxHP + 1]
	ld e, a
	jr .storeHP
.minHP
	ld de, 1
.storeHP
	ld a, e
	ld [hld], a
	ld [hl], d
.rename
; a nickname equal to the old species name becomes the new one
	ld a, MONSTER_NAME
	ld [wNameListType], a
	ld a, BANK(TrainerNames) ; bank is not used for monster names
	ld [wPredefBank], a
	ld a, [wReverseConvOldSpecies]
	ld [wNameListIndex], a
	call GetName
	ld a, [wReverseConvNickPtr]
	ld e, a
	ld a, [wReverseConvNickPtr + 1]
	ld d, a
	ld hl, wNameBuffer
.compareNames
	ld a, [de]
	inc de
	cp [hl]
	inc hl
	jr nz, .dex
	cp '@'
	jr nz, .compareNames
	ld a, [wReverseConvNewSpecies]
	ld [wNameListIndex], a
	call GetName
	ld a, [wReverseConvNickPtr]
	ld e, a
	ld a, [wReverseConvNickPtr + 1]
	ld d, a
	ld hl, wNameBuffer
	ld bc, NAME_LENGTH
	call CopyData
.dex
; the new species is seen and owned
	ld a, [wPokedexNum]
	push af
	ld a, [wReverseConvNewSpecies]
	ld [wPokedexNum], a
	predef IndexToPokedex
	ld a, [wPokedexNum]
	dec a
	ld c, a
	push bc
	ld hl, wPokedexOwned
	ld b, FLAG_SET
	predef FlagActionPredef
	pop bc
	ld hl, wPokedexSeen
	ld b, FLAG_SET
	predef FlagActionPredef
	pop af
	ld [wPokedexNum], a
	ret

; with the REVERSE mode off, evolutions are the original ones:
; hl = evolution entries of species [wEvoOldSpecies] (copied to WRAM)
GetOriginalEvolutions::
	ld a, [wEvoOldSpecies]
	dec a
	ld c, a
	ld b, 0
	ld hl, OriginalEvolutionsPointerTable
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, wEvoDataBuffer
	ld bc, wEvoDataBufferEnd - wEvoDataBuffer
	call CopyData
	ld hl, wEvoDataBuffer
	ret

INCLUDE "data/pokemon/reverse_mode.asm"
