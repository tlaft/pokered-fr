; Pokémon Reverse: after the Hall of Fame, Prof. Oak offers three choices in his
; lab: rate the Pokédex, fight him, or switch the « REVERSE » mode.
; The REVERSE mode only changes how Pokémon look: each one is shown as the
; other end of its line (ReverseDisplayPartner). Switching it renames the
; Pokémon that still have their species name; boxes that aren't loaded are
; renamed when the player switches to them (EVENT_REVERSE_BOX_* = to do).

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
	text "Tes #MON ont"
	line "une drôle d'allure"
	cont "en ce moment!"

	para "Je peux arrêter"
	line "le mode REVERSE:"
	cont "ils retrouveront"
	cont "leur vraie"
	cont "apparence."

	para "On l'arrête?"
	done

.StartText:
	text "Tu veux relancer"
	line "le mode REVERSE?"

	para "Tes #MON"
	line "changeront de"
	cont "nouveau"
	cont "d'apparence."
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

; rename the Pokémon if it still has its species name as shown in the other mode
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
	ld hl, ReverseDisplayPartner
	add hl, bc
	ld a, [hl]
	ld hl, wReverseConvOldSpecies
	cp [hl]
	ret z ; shown the same way in both modes
; the name it had in the other mode is the current name of its partner
	ld [wReverseConvNewSpecies], a
	ld a, MONSTER_NAME
	ld [wNameListType], a
	ld a, BANK(TrainerNames) ; bank is not used for monster names
	ld [wPredefBank], a
	ld a, [wReverseConvNewSpecies]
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
	ret nz ; nicknamed
	cp '@'
	jr nz, .compareNames
	ld a, [wReverseConvOldSpecies]
	ld [wNameListIndex], a
	call GetName
	ld a, [wReverseConvNickPtr]
	ld e, a
	ld a, [wReverseConvNickPtr + 1]
	ld d, a
	ld hl, wNameBuffer
	ld bc, NAME_LENGTH
	jp CopyData

; a = species: the species it is shown as (a itself with the REVERSE mode off)
ReverseDisplaySpecies::
	and a
	ret z
	cp NUM_POKEMON_INDEXES + 1
	ret nc
	push hl
	push bc
	ld c, a
	CheckEvent EVENT_REVERSE_MODE_OFF
	ld a, c
	jr nz, .done
	dec a
	ld b, 0
	ld c, a
	ld hl, ReverseDisplayPartner
	add hl, bc
	ld a, [hl]
.done
	pop bc
	pop hl
	ret

; called from the home bank (ReverseHook) with the species in [wReverseHookSpecies]:
; maps it, and if the loaded Pokémon header is this species, gives it the
; pictures of the species it is shown as
ReverseHookBanked::
	ld a, [wReverseHookSpecies]
	ld b, a
	call ReverseDisplaySpecies
	ld [wReverseHookSpecies], a
	cp b
	ret z
	ld c, a ; shown species
	ld a, [wMonHIndex]
	cp b
	ret nz
	cp MEW
	ret z
; copy the sprite dimensions and pointers of the shown species
	ld a, [wPokedexNum]
	push af
	ld a, c
	ld [wPokedexNum], a
	predef IndexToPokedex
	ld a, [wPokedexNum]
	dec a
	ld bc, BASE_DATA_SIZE
	ld hl, BaseStats + (wMonHSpriteDim - wMonHeader)
	call AddNTimes
	ld de, wMonHSpriteDim
	ld bc, wMonHBackSprite + 2 - wMonHSpriteDim
	ld a, [wBuffer] ; FarCopyData uses it, and it is shared (wEvoOldSpecies...)
	push af
	ld a, BANK(BaseStats)
	call FarCopyData
	pop af
	ld [wBuffer], a
	pop af
	ld [wPokedexNum], a
	ret

INCLUDE "data/pokemon/reverse_display.asm"
