; Pokémon Reverse: PIKACHU follows the player in the overworld, like in
; Pokémon Yellow, drawn with its overworld sprite (loaded by FollowerLoadTiles).
;
; The follower is only drawn on screen: it has no sprite slot and no
; collision. Its position is kept as an offset in pixels from the player:
; wFollowerFrom* at the start of the current step, wFollowerTo* at its end.
; At the end of a step, the follower stands where the player was.

DEF FOLLOWER_GFX_SYMMETRIC  EQU 1
DEF FOLLOWER_GFX_ASYMMETRIC EQU 2
DEF FOLLOWER_GFX_DIRECTIONAL EQU 3 ; overworld sprite with 4 directions
	const_def
	const FOLLOWER_FACING_DOWN  ; 0
	const FOLLOWER_FACING_UP    ; 1
	const FOLLOWER_FACING_LEFT  ; 2
	const FOLLOWER_FACING_RIGHT ; 3
DEF FOLLOWER_FIRST_TILE     EQU $f8 ; vNPCSprites2 tile $78, unused by map sprites

FollowerResetPosition::
; Put the follower under the player: it comes out with the next step.
	xor a
	ld hl, wFollowerFromX
	ld [hli], a ; wFollowerFromX
	ld [hli], a ; wFollowerFromY
	ld [hli], a ; wFollowerToX
	ld [hl], a  ; wFollowerToY
	ret

DrawFollower:
; Add the follower's 4 OAM entries after the map sprites.
	ld a, [wWalkBikeSurfState]
	and a
	jr z, .walking
; riding a bike or surfing: hidden, it comes back out from under the player
	jp FollowerResetPosition

.walking
	ld a, [wFollowerHidden]
	and a
	ret nz ; put back in its Poké Ball
	ld a, [wFollowerGfx]
	and a
	ret z
	ld a, [wFontLoaded]
	bit BIT_FONT_LOADED, a ; text tiles overwrite the follower's tiles
	ret nz
	ld a, [wSpritePlayerStateData1ImageIndex]
	inc a ; is the player hidden?
	ret z
	call FollowerGetMon
	ret c ; no Pokémon able to walk
; hidden until its sprite is reloaded if the walking Pokémon has changed
	ld hl, wPartySpecies
	ld b, 0
	add hl, bc
	ld a, [wFollowerSpecies]
	cp [hl]
	ret nz

; make sure there is room left in the OAM buffer
	ld a, [wMovementFlags]
	bit BIT_LEDGE_OR_FISHING, a
	ld a, LOW(wShadowOAMEnd) - 4 * OBJ_SIZE
	jr z, .gotLimit
	ld a, LOW(wShadowOAMSprite36) - 4 * OBJ_SIZE
.gotLimit
	ld b, a
	ldh a, [hOAMBufferOffset]
	ld c, a
	ld a, b
	cp c
	ret c

; d = X offset, e = Y offset from the player
	ld a, [wWalkCounter]
	and a
	jr nz, .moving
	ld a, [wFollowerToX]
	ld d, a
	ld a, [wFollowerToY]
	ld e, a
	or d
	ret z ; under the player
	jr .gotOffset

.moving
	cpl
	add 9
	ld c, a ; walking animation progress (1-8)
	ld hl, wFollowerFromX
	call .interpolate
	ld d, a
	ld hl, wFollowerFromY
	call .interpolate
	ld e, a

.gotOffset
; animation frame: c = 0 or 2
	ld hl, wFollowerAnimCounter
	inc [hl]
	ld a, [wWalkCounter]
	and a
	ld a, [hl]
	jr z, .idle
	add a ; animate faster while walking
.idle
	and %00010000
	swap a
	add a
	ld c, a

; screen position of the top left corner
	ld a, e
	add $3c + 16
	ld e, a
	ld a, d
	add $40 + 8
	ld d, a

	ldh a, [hOAMBufferOffset]
	ld l, a
	ld h, HIGH(wShadowOAM)
	ld a, [wFollowerGfx]
	cp FOLLOWER_GFX_DIRECTIONAL
	jr z, .directional
	cp FOLLOWER_GFX_ASYMMETRIC
	jr z, .asymmetric

; symmetric icon: the right half is the left half flipped
	ld a, FOLLOWER_FIRST_TILE
	add c
	ld b, a
	call .writeSymmetricRow
	inc b
	ld a, e
	add 8
	ld e, a
	call .writeSymmetricRow
	jr .done

.directional
; 4-direction sprite (only the frame of the current direction is loaded):
; it hops a little while walking
	ld a, [wWalkCounter]
	and a
	jr z, .noHop
	ld a, c
	and a
	jr z, .noHop
	dec e
.noHop
	ld b, FOLLOWER_FIRST_TILE
	ld a, [wFollowerFacing]
	cp FOLLOWER_FACING_RIGHT
	jr nz, .asymmetricRows
; facing right: the left frame flipped
	call .writeFlippedRow
	ld a, e
	add 8
	ld e, a
	call .writeFlippedRow
	jr .done

.asymmetric
	ld b, FOLLOWER_FIRST_TILE
.asymmetricRows
	call .writeAsymmetricRow
	ld a, e
	add 8
	ld e, a
	call .writeAsymmetricRow

.done
	ld a, l
	ldh [hOAMBufferOffset], a
	ret

.writeSymmetricRow
	ld a, e
	ld [hli], a
	ld a, d
	ld [hli], a
	ld a, b
	ld [hli], a
	xor a
	ld [hli], a
	ld a, e
	ld [hli], a
	ld a, d
	add 8
	ld [hli], a
	ld a, b
	ld [hli], a
	ld a, OAM_XFLIP
	ld [hli], a
	ret

.writeAsymmetricRow
	ld a, e
	ld [hli], a
	ld a, d
	ld [hli], a
	ld a, b
	ld [hli], a
	xor a
	ld [hli], a
	inc b
	ld a, e
	ld [hli], a
	ld a, d
	add 8
	ld [hli], a
	ld a, b
	ld [hli], a
	xor a
	ld [hli], a
	inc b
	ret

.writeFlippedRow
	ld a, e
	ld [hli], a
	ld a, d
	ld [hli], a
	ld a, b
	inc a
	ld [hli], a
	ld a, OAM_XFLIP
	ld [hli], a
	ld a, e
	ld [hli], a
	ld a, d
	add 8
	ld [hli], a
	ld a, b
	ld [hli], a
	ld a, OAM_XFLIP
	ld [hli], a
	inc b
	inc b
	ret

.interpolate
; a = [hl] + ([hl + 2] - [hl]) / 8 * c
	ld a, [hli]
	ld b, a
	ld a, c
	and a
	ld a, b
	ret z ; the step has not started yet
	inc hl
	ld a, [hl]
	sub b
	sra a
	sra a
	sra a
	push de
	ld e, a
	ld d, c
	ld a, b
.multiply
	add e
	dec d
	jr nz, .multiply
	pop de
	ret

FollowerGetPikachu::
; c = party index of the first PIKACHU that has not fainted, hl = its HP
; carry if there is none
	ld hl, wPartySpecies
	ld c, 0
; Pokémon Reverse: the one shown as PIKACHU (a real RAICHU in REVERSE mode)
	ld b, PIKACHU
	ld a, [wEventFlags + EVENT_REVERSE_MODE_OFF / 8]
	bit EVENT_REVERSE_MODE_OFF % 8, a
	jr nz, .loop
	ld b, RAICHU
.loop
	ld a, [hli]
	cp -1
	jr z, .none
	cp b
	jr z, .checkHP
.next
	inc c
	jr .loop
.checkHP
	push hl
	ld hl, wPartyMon1HP
	ld a, c
	ld de, PARTYMON_STRUCT_LENGTH
	and a
	jr z, .gotMon
.mult
	add hl, de
	dec a
	jr nz, .mult
.gotMon
	ld a, [hli]
	or [hl]
	dec hl
	pop de
	jr nz, .found
	ld h, d
	ld l, e
	jr .next
.found
	ld a, c
	ld [wFollowerIcon], a ; party index of the following PIKACHU
	and a
	ret
.none
	scf
	ret


FollowerGetMon::
; Pokémon Reverse: c = party index of the first Pokémon that has not fainted
; carry if there is none
	ld a, [wPartyCount]
	and a
	jr z, .none
	ld b, a
	ld c, 0
	ld hl, wPartyMon1HP
	ld de, PARTYMON_STRUCT_LENGTH
.loop
	ld a, [hli]
	or [hl]
	dec hl
	jr nz, .found
	add hl, de
	inc c
	dec b
	jr nz, .loop
.none
	scf
	ret
.found
	ld a, c
	ld [wFollowerIcon], a
	and a
	ret
