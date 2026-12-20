; Pokémon Reverse: the MOVE TUTOR, in the Celadon City Pokémon Center.
; He is there once the 2nd League is open (first Hall of Fame done and
; Pokédex complete but Mew), and teaches for free:
; - the Pokémon's original level-up moves up to its level, the moves that
;   Pokémon Reverse removed included (the player chooses them);
; - the TM and HM moves it is compatible with.

DEF wMoveTutorList EQUS "wEnemyMon2" ; free outside battles (count, moves, -1)
DEF MOVE_TUTOR_MAX_MOVES EQU 80

MoveTutorShowOrHide::
	ld a, TOGGLE_CELADON_POKECENTER_MOVE_TUTOR
	ld [wToggleableObjectIndex], a
	call MoveTutorIsAvailable
	jr nc, .hide
	predef_jump ShowObject
.hide
	predef_jump HideObject

; carry if the 2nd League is open (as in ReadTrainer)
MoveTutorIsAvailable:
	ld a, [wNumHoFTeams]
	and a
	ret z
	ld hl, wPokedexOwned
	ld b, wPokedexOwnedEnd - wPokedexOwned
	call CountSetBits
	ld a, [wNumSetBits]
	cp NUM_POKEMON - 1 ; Mew isn't needed
	ccf
	ret

MoveTutor::
	ld hl, MoveTutorIntroText
	call PrintText
.chooseMon
	ld hl, MoveTutorWhichMonText
	call PrintText
	call SaveScreenTilesToBuffer2
	xor a ; NORMAL_PARTY_MENU
	ld [wPartyMenuTypeOrMessageID], a
	ld [wUpdateSpritesEnabled], a
	ld [wMenuItemToSwap], a
	call DisplayPartyMenu
	push af
	call GBPalWhiteOutWithDelay3
	call RestoreScreenTilesAndReloadTilePatterns
	call LoadGBPal
	pop af
	jr c, .bye
	call MoveTutorBuildList
	ld a, [wMoveTutorList]
	and a
	jr nz, .chooseMove
	ld hl, MoveTutorNothingText
	call PrintText
	jr .chooseMon
.chooseMove
	ld hl, MoveTutorWhichMoveText
	call PrintText
	ld a, [wWhichPokemon]
	push af
	ld hl, wMoveTutorList
	ld a, l
	ld [wListPointer], a
	ld a, h
	ld [wListPointer + 1], a
	xor a
	ld [wPrintItemPrices], a
	ld [wListScrollOffset], a
	ld [wCurrentMenuItem], a
	ld a, MOVESLISTMENU
	ld [wListMenuID], a
	call SaveScreenTilesToBuffer1
	call DisplayListMenuID
	push af
	call LoadScreenTilesFromBuffer1 ; remove the list
	pop af
	pop bc
	ld a, b
	ld [wWhichPokemon], a
	jr c, .chooseMon ; cancelled
	ld a, [wCurListMenuItem]
	ld [wMoveNum], a
	ld [wNamedObjectIndex], a
	call GetMoveName
	call CopyToStringBuffer
	ld a, [wWhichPokemon]
	ld hl, wPartyMonNicks
	call GetPartyMonName
	predef LearnMove
.bye
	ld hl, MoveTutorByeText
	jp PrintText

; builds wMoveTutorList for party Pokémon [wWhichPokemon]
MoveTutorBuildList:
	ld hl, wMoveTutorList
	xor a
	ld [hli], a
	ld [hl], -1
	ld a, [wWhichPokemon]
	ld c, a
	ld b, 0
	ld hl, wPartySpecies
	add hl, bc
	ld a, [hl]
	ld [wCurPartySpecies], a
	ld [wCurSpecies], a
	call GetMonHeader
	ld a, [wWhichPokemon]
	ld hl, wPartyMon1Level
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	ld a, [hl]
	ld [wCurEnemyLevel], a ; the Pokémon's level (free outside battles)
; original level-up moves up to its level
	ld a, [wCurPartySpecies]
	dec a
	ld c, a
	ld b, 0
	ld hl, TutorLevelMovesPointers
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
.levelMovesLoop
	ld a, [hli]
	and a
	jr z, .machines
	ld b, a
	ld a, [wCurEnemyLevel]
	cp b
	jr c, .machines ; the moves are in level order
	ld a, [hli]
	push hl
	call MoveTutorAddMove
	pop hl
	jr .levelMovesLoop
.machines
; TM and HM moves it is compatible with
	xor a
.machinesLoop
	ld [wTempTMHM], a
	ld c, a
	ld b, FLAG_TEST
	ld hl, wMonHLearnset
	predef FlagActionPredef
	ld a, c
	and a
	jr z, .nextMachine
	ld a, [wTempTMHM]
	push af
	inc a
	ld [wTempTMHM], a
	predef TMToMove
	ld a, [wTempTMHM]
	call MoveTutorAddMove
	pop af
	ld [wTempTMHM], a
.nextMachine
	ld a, [wTempTMHM]
	inc a
	cp NUM_TMS + NUM_HMS
	jr c, .machinesLoop
	ret

; adds move a to the list, unless the Pokémon knows it or it is there
MoveTutorAddMove:
	and a
	ret z
	ld d, a
	ld a, [wWhichPokemon]
	ld hl, wPartyMon1Moves
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	ld b, NUM_MOVES
.knownLoop
	ld a, [hli]
	cp d
	ret z
	dec b
	jr nz, .knownLoop
	ld hl, wMoveTutorList
	ld a, [hli]
	ld b, a
	cp MOVE_TUTOR_MAX_MOVES
	ret nc
	and a
	jr z, .add
.listLoop
	ld a, [hli]
	cp d
	ret z
	dec b
	jr nz, .listLoop
.add
	ld a, d
	ld [hli], a
	ld [hl], -1
	ld hl, wMoveTutorList
	inc [hl]
	ret

MoveTutorIntroText:
	text "Je suis le MAITRE"
	line "des CAPACITES!"

	para "J'enseigne les"
	line "attaques oubliées"
	cont "et celles des CT"
	cont "et des CS."

	para "Même celles que"
	line "plus personne"
	cont "n'apprend!"

	para "Et c'est gratuit!"
	prompt

MoveTutorWhichMonText:
	text "Quel POKéMON?"
	done

MoveTutorWhichMoveText:
	text "Quelle attaque?"
	done

MoveTutorNothingText:
	text "Je n'ai rien à"
	line "lui apprendre!"
	prompt

MoveTutorByeText:
	text "Reviens quand tu"
	line "veux!"
	done

INCLUDE "data/pokemon/tutor_moves.asm"
