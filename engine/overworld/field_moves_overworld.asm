; Pokémon Reverse: use Cut, Surf and Strength by talking to a tree, the
; water or a boulder, without going through the party menu.
; Based on the pokered wiki tutorial "Use Cut, Surf, and Strength From the
; Overworld". The texts are tiny stubs in home/overworld_text.asm.

; checks all party mon movesets for the move in [wSearchedMove]
; sets carry if no party mon knows it; otherwise its name is in wNameBuffer
; (and its species in wCurPartySpecies for Strength's cry)
CheckPartyForMove:
	push de
	ld a, [wSearchedMove]
	ld d, a
	ld e, 1 ; party slot being checked
	ld hl, wPartyMon1Moves
	push hl
.getNumMoves
	ld c, NUM_MOVES
.checkCurrentMonMoves
	ld a, [hli]
	cp d
	jr z, .found
	dec c
	jr nz, .checkCurrentMonMoves
	inc e
	ld a, [wPartyCount]
	cp e
	jr c, .done ; carry: nobody knows the move
	pop hl
	ld bc, wPartyMon2 - wPartyMon1
	add hl, bc
	push hl
	jr .getNumMoves
.found
	ld hl, wPartySpecies
	ld a, e
	dec a
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hl]
	ld [wCurPartySpecies], a
	ld hl, wPartyMon1Nick
	ld a, e
	dec a
	ld bc, wPartyMon2Nick - wPartyMon1Nick
	call AddNTimes
	ld de, wNameBuffer
	ld bc, NAME_LENGTH
	call CopyData
	and a ; clear carry
.done
	pop hl
	pop de
	ret

BoulderTextScript::
	ld a, [wStatusFlags1]
	bit BIT_STRENGTH_ACTIVE, a
	jr nz, .canBeMoved
	ld hl, .RequiresStrengthText
	call PrintText
	ld a, [wObtainedBadges]
	bit BIT_RAINBOWBADGE, a
	ret z
	ld a, STRENGTH
	ld [wSearchedMove], a
	call CheckPartyForMove
	ret c
	call WaitForTextScrollButtonPress
	ld hl, .LikeToUseStrengthText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .closeTextBox
	farcall PrintStrengthText
.closeTextBox
	ld a, 1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
	ret
.canBeMoved
	ld hl, .BouldersCanBeMovedText
	jp PrintText

.RequiresStrengthText:
	text_far _BoulderText
	text_end

.LikeToUseStrengthText:
	text_far _LikeToUseStrengthText
	text_end

.BouldersCanBeMovedText:
	text_far _BouldersCanBeMovedText
	text_end

CalmWaterTextScript::
	farcall IsSurfingAllowed ; not on the Cycling Road nor in Seafoam Islands B4F
	ld hl, wStatusFlags1
	bit BIT_SURF_ALLOWED, [hl]
	res BIT_SURF_ALLOWED, [hl]
	jr z, .closeTextBox
	ld hl, .WaterIsCalmText
	call PrintText
	ld a, [wObtainedBadges]
	bit BIT_SOULBADGE, a
	ret z
	ld a, SURF
	ld [wSearchedMove], a
	call CheckPartyForMove
	ret c
	call WaitForTextScrollButtonPress
	ld hl, .LikeToUseSurfText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .closeTextBox
	ld a, SURFBOARD ; same as using Surf from the party menu
	ld [wCurItem], a
	ld [wPseudoItemID], a
	call UseItem
.closeTextBox
	ld a, 1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
	ret

.WaterIsCalmText:
	text_far _WaterIsCalmText
	text_end

.LikeToUseSurfText:
	text_far _LikeToUseSurfText
	text_end

CutTreeTextScript::
	ld hl, .TreeCanBeCutText
	call PrintText
	ld a, [wObtainedBadges]
	bit BIT_CASCADEBADGE, a
	ret z
	ld a, CUT
	ld [wSearchedMove], a
	call CheckPartyForMove
	ret c
	call WaitForTextScrollButtonPress
	ld hl, .LikeToUseCutText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .closeTextBox
	ld hl, .UsedCutText
	call PrintText
	predef UsedCut ; short version, since wSearchedMove = CUT
.closeTextBox
	xor a
	ld [wSearchedMove], a ; Cut from the party menu needs the full routine
	ld a, 1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
	ret

.TreeCanBeCutText:
	text_far _TreeCanBeCutText
	text_end

.LikeToUseCutText:
	text_far _LikeToUseCutText
	text_end

.UsedCutText:
	text_far _UsedCutText
	text_end
