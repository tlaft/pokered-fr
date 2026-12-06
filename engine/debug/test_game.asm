; Test version only (branch version-test, not for the real game):
; a new game starts as if the game was finished.
PrepareTestGame::
	xor a ; PLAYER_PARTY_DATA
	ld [wMonDataLocation], a

; all badges, Fly anywhere, entered the Hall of Fame, money
	ld a, $ff
	ld [wTownVisitedFlag], a
	ld [wTownVisitedFlag + 1], a
	ld [wObtainedBadges], a
	ld [wBeatGymFlags], a
	ld a, 1
	ld [wNumHoFTeams], a
	ld hl, wStatusFlags1
	set BIT_GAVE_SAFFRON_GUARDS_DRINK, [hl]
	ld a, $99
	ld hl, wPlayerMoney
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ld a, STARTER2
	ld [wRivalStarter], a
	ld a, STARTER1
	ld [wPlayerStarter], a

; story events
	ld hl, TestGameEvents
.eventLoop
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	and c
	inc a
	jr z, .eventsDone ; -1
	push hl
	call TestGameSetEvent
	pop hl
	jr .eventLoop
.eventsDone

; objects that are gone once the story is over
	ld hl, TestGameHiddenObjects
.hideLoop
	ld a, [hli]
	cp -1
	jr z, .hideDone
	push hl
	ld c, a
	ld b, FLAG_SET
	ld hl, wToggleableObjectFlags
	predef FlagActionPredef
	pop hl
	jr .hideLoop
.hideDone
	ld c, TOGGLE_OLD_MAN
	ld b, FLAG_RESET
	ld hl, wToggleableObjectFlags
	predef FlagActionPredef

; ultimate team
	ld hl, TestGameParty
.partyLoop
	ld a, [hli]
	cp -1
	jr z, .partyDone
	ld [wCurPartySpecies], a
	ld a, [hli]
	ld [wCurEnemyLevel], a
	push hl
	call AddPartyMon
	pop hl
	jr .partyLoop
.partyDone
	ld hl, TestGamePartyMoves
	ld de, wPartyMon1Moves
	ld a, [wPartyCount]
	ld b, a
.movesLoop
	push bc
	push de
	ld bc, NUM_MOVES
	call CopyData ; hl = next moves in the list
	pop de
	push hl
	push de
	ld h, d
	ld l, e
	ld bc, MON_PP - MON_MOVES - 1
	add hl, bc
	ld d, h
	ld e, l ; de = PP - 1
	pop hl ; hl = moves
	push hl
	predef LoadMovePPs
	pop hl
	ld bc, PARTYMON_STRUCT_LENGTH
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	pop bc
	dec b
	jr nz, .movesLoop

; items
	ld hl, wNumBagItems
	ld de, TestGameItems
.itemsLoop
	ld a, [de]
	cp -1
	jr z, .itemsDone
	ld [wCurItem], a
	inc de
	ld a, [de]
	inc de
	ld [wItemQuantity], a
	push de
	push hl
	call AddItemToInventory
	pop hl
	pop de
	jr .itemsLoop
.itemsDone

; complete Pokédex
	ld hl, wPokedexOwned
	call .fillDex
	ld hl, wPokedexSeen
.fillDex
	ld b, wPokedexOwnedEnd - wPokedexOwned - 1
	ld a, %11111111
.dexLoop
	ld [hli], a
	dec b
	jr nz, .dexLoop
	ld [hl], %01111111
	ret

; bc = event number
TestGameSetEvent:
	ld hl, wEventFlags
	push bc
	srl b
	rr c
	srl b
	rr c
	srl b
	rr c ; bc = event / 8
	add hl, bc
	pop bc
	ld a, c
	and 7
	ld b, a
	ld a, 1
	inc b
.shift
	dec b
	jr z, .gotBit
	add a
	jr .shift
.gotBit
	or [hl]
	ld [hl], a
	ret

TestGameEvents:
	dw EVENT_FOLLOWED_OAK_INTO_LAB, EVENT_FOLLOWED_OAK_INTO_LAB_2
	dw EVENT_OAK_ASKED_TO_CHOOSE_MON, EVENT_GOT_STARTER
	dw EVENT_BATTLED_RIVAL_IN_OAKS_LAB, EVENT_GOT_POKEBALLS_FROM_OAK
	dw EVENT_OAK_GOT_PARCEL, EVENT_GOT_OAKS_PARCEL, EVENT_GOT_POKEDEX
	dw EVENT_GOT_TM27, EVENT_BEAT_VIRIDIAN_GYM_GIOVANNI
	dw EVENT_GOT_TM34, EVENT_BEAT_BROCK
	dw EVENT_GOT_TM11, EVENT_BEAT_MISTY
	dw EVENT_GOT_TM24, EVENT_BEAT_LT_SURGE
	dw EVENT_GOT_TM21, EVENT_BEAT_ERIKA
	dw EVENT_GOT_TM06, EVENT_BEAT_KOGA
	dw EVENT_GOT_TM38, EVENT_BEAT_BLAINE
	dw EVENT_GOT_TM46, EVENT_BEAT_SABRINA
	dw EVENT_GOT_HM01, EVENT_SS_ANNE_LEFT, EVENT_WALKED_PAST_GUARD_AFTER_SS_ANNE_LEFT
	dw EVENT_STARTED_WALKING_OUT_OF_DOCK, EVENT_WALKED_OUT_OF_DOCK
	dw EVENT_GOT_BICYCLE, EVENT_GOT_HM02, EVENT_GOT_HM03, EVENT_GOT_HM04, EVENT_GOT_HM05
	dw EVENT_BEAT_ROUTE12_SNORLAX, EVENT_BEAT_ROUTE16_SNORLAX
	dw EVENT_BEAT_CHAMPION_RIVAL
	dw -1 ; end

TestGameHiddenObjects:
	db TOGGLE_PALLET_TOWN_OAK
	db TOGGLE_LYING_OLD_MAN
	db TOGGLE_ROUTE_12_SNORLAX
	db TOGGLE_ROUTE_16_SNORLAX
	db TOGGLE_OAKS_LAB_RIVAL
	db TOGGLE_STARTER_BALL_1
	db TOGGLE_STARTER_BALL_2
	db TOGGLE_STARTER_BALL_3
	db -1 ; end

TestGameParty:
	db MEWTWO, 100
	db CHARIZARD, 100
	db LAPRAS, 100
	db SNORLAX, 100
	db ZAPDOS, 100
	db DRAGONITE, 100
	db -1 ; end

TestGamePartyMoves:
	db PSYCHIC_M, RECOVER, ICE_BEAM, THUNDERBOLT   ; Mewtwo
	db FLY, CUT, FIRE_BLAST, EARTHQUAKE            ; Charizard
	db SURF, STRENGTH, BLIZZARD, THUNDERBOLT       ; Lapras
	db BODY_SLAM, EARTHQUAKE, REST, HYPER_BEAM     ; Snorlax
	db THUNDERBOLT, DRILL_PECK, THUNDER_WAVE, FLY  ; Zapdos
	db HYPER_BEAM, THUNDERBOLT, BLIZZARD, SURF     ; Dragonite

TestGameItems:
	db BICYCLE, 1
	db FULL_RESTORE, 99
	db MAX_REVIVE, 99
	db MASTER_BALL, 99
	db RARE_CANDY, 99
	db MAX_REPEL, 99
	db ESCAPE_ROPE, 99
	db EXP_ALL, 1
	db POKE_FLUTE, 1
	db SILPH_SCOPE, 1
	db SECRET_KEY, 1
	db CARD_KEY, 1
	db LIFT_KEY, 1
	db TOWN_MAP, 1
	db SUPER_ROD, 1
	db HM_CUT, 1
	db HM_FLY, 1
	db HM_SURF, 1
	db HM_STRENGTH, 1
	db -1 ; end
