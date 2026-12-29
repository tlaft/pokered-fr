DecrementPP:
; after using a move, decrement pp in battle and (if not transformed?) in party
; Pokémon Reverse: also for the enemy (on its turn), from the trainer's party
	ld a, [de]
	cp STRUGGLE
	ret z                ; if the pokemon is using "struggle", there's nothing to do
	                     ; we don't decrement PP for "struggle"
	ld hl, wPlayerBattleStatus1
	ldh a, [hWhoseTurn]
	and a
	jr z, .gotBattleStatus
	ld hl, wEnemyBattleStatus1
.gotBattleStatus
	ld a, [hli]          ; load the battle status 1 flags and increment hl to load the
	                     ; battle status 2 flags later
	and (1 << STORING_ENERGY) | (1 << THRASHING_ABOUT) | (1 << ATTACKING_MULTIPLE_TIMES)
	ret nz               ; if any of these statuses are true, don't decrement PP
	bit USING_RAGE, [hl]
	ret nz               ; don't decrement PP either if Pokemon is using Rage
	inc hl
	bit TRANSFORMED, [hl]
	push af              ; z if not transformed
	ld hl, wBattleMonPP  ; PP of first move (in battle)
	ldh a, [hWhoseTurn]
	and a
	jr z, .gotBattlePP
	ld hl, wEnemyMonPP
.gotBattlePP

; decrement PP in the battle struct
	call .DecrementPP

; decrement PP in the party struct
	pop af
	ret nz               ; Return if transformed: a transformed Pokemon has separate PP
	                     ; for the move set that it copied from its opponent.
	ldh a, [hWhoseTurn]
	and a
	jr z, .playerParty
	ld a, [wIsInBattle]
	dec a
	ret z                ; wild Pokemon: no party
	ld hl, wEnemyMon1PP
	ld a, [wEnemyMonPartyPos]
	jr .gotParty
.playerParty
	ld hl, wPartyMon1PP  ; PP of first move (in party)
	ld a, [wPlayerMonNumber] ; which mon in party is active
.gotParty
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes       ; calculate address of the mon to modify
.DecrementPP:
	ld a, [wPlayerMoveListIndex] ; which move (0, 1, 2, 3) did we use?
	ld c, a
	ldh a, [hWhoseTurn]
	and a
	jr z, .gotMoveIndex
	ld a, [wEnemyMoveListIndex]
	ld c, a
.gotMoveIndex
	ld b, 0
	add hl, bc           ; calculate the address in memory of the PP we need to decrement
	                     ; based on the move chosen.
	dec [hl]             ; Decrement PP
	ret

SetEnemyPartyMovePPs::
; Pokémon Reverse: give every move of the enemy trainer's party its full PP
; (moves added after the party was built, like Brock's Bide, had none)
	ld hl, wEnemyMon1Moves
	ld a, [wEnemyPartyCount]
	and a
	ret z
	ld c, a
.monLoop
	push hl
	push bc
	ld d, h
	ld e, l ; de = moves
	ld bc, wEnemyMon1PP - wEnemyMon1Moves
	add hl, bc ; hl = PP
	ld b, NUM_MOVES
.moveLoop
	ld a, [de]
	inc de
	and a
	jr z, .noMove
	push hl
	push de
	push bc
	dec a
	ld hl, Moves
	ld bc, MOVE_LENGTH
	call AddNTimes
	ld de, wMoveData
	ld a, BANK(Moves)
	call FarCopyData
	pop bc
	pop de
	pop hl
	ld a, [wMoveData + MOVE_PP]
.noMove
	ld [hli], a
	dec b
	jr nz, .moveLoop
	pop bc
	pop hl
	push bc
	ld bc, wEnemyMon2 - wEnemyMon1
	add hl, bc
	pop bc
	dec c
	jr nz, .monLoop
	ret
