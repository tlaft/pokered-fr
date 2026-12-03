; The first Pokémon of the party follows the player in the overworld,
; drawn with its party menu icon (loaded by FollowerLoadTiles).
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

FollowerEnterMap::
; Called when a map is loaded. Back from a battle on the same map, the
; follower stays where it was; otherwise it starts under the player.
	ld a, [wStatusFlags4]
	bit BIT_BATTLE_OVER_OR_BLACKOUT, a
	jr z, .reset
	ld a, [wCurMap]
	ld hl, wFollowerMap
	cp [hl]
	ret z
.reset
	ld a, [wCurMap]
	ld [wFollowerMap], a
	; fallthrough

FollowerResetPosition::
; Put the follower under the player: it comes out with the next step.
	xor a
	ld hl, wFollowerFromX
	ld [hli], a ; wFollowerFromX
	ld [hli], a ; wFollowerFromY
	ld [hli], a ; wFollowerToX
	ld [hl], a  ; wFollowerToY
	ret

FollowerStartStep::
; Called when the player starts a step: the follower walks to the tile
; the player is leaving. Also starts the player's walking animation, with
; interrupts disabled so that DrawFollower never sees a half-done update.
	ld a, [wSpritePlayerStateData1XStepVector]
	call .timesMinus16
	ld b, a
	ld a, [wSpritePlayerStateData1YStepVector]
	call .timesMinus16
	ld c, a
	di
	ld a, [wFollowerToX]
	ld [wFollowerFromX], a
	ld a, [wFollowerToY]
	ld [wFollowerFromY], a
	ld a, b
	ld [wFollowerToX], a
	ld a, c
	ld [wFollowerToY], a
	ld a, 8
	ld [wWalkCounter], a
	ei
	ld a, [wFollowerGfx]
	cp FOLLOWER_GFX_DIRECTIONAL
	ret nz
	farjp FollowerUpdateFacing ; turn the follower where it walks

.timesMinus16
	cpl
	inc a
	add a
	add a
	add a
	add a
	ret

FollowerCheckInFront::
; If the follower stands in front of the player, set [hTextID] to
; TEXT_FOLLOWER: pressing A then shows its name and plays its cry.
	ld a, [wWalkBikeSurfState]
	and a
	ret nz
	ld a, [wFollowerHidden]
	and a
	ret nz
	ld a, [wFollowerGfx]
	and a
	ret z
	ld a, [wWalkCounter]
	and a
	ret nz
	ld hl, wPartyMon1HP
	ld a, [hli]
	or [hl]
	ret z
; b, c = offset of the tile in front of the player
	ld a, [wSpritePlayerStateData1FacingDirection]
	lb bc, 0, 16
	cp SPRITE_FACING_DOWN
	jr z, .gotFront
	lb bc, 0, -16
	cp SPRITE_FACING_UP
	jr z, .gotFront
	lb bc, -16, 0
	cp SPRITE_FACING_LEFT
	jr z, .gotFront
	lb bc, 16, 0
.gotFront
	ld a, [wFollowerToX]
	cp b
	ret nz
	ld a, [wFollowerToY]
	cp c
	ret nz
	ld a, TEXT_FOLLOWER
	ldh [hTextID], a
	ret

FollowerText::
	ld hl, .NameText
	call PrintText
	ld a, [wPartySpecies]
	call PlayCry
	jp WaitForSoundToFinish

.NameText:
	text_ram wPartyMon1Nick
	text "!"
	done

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
	ld hl, wPartyMon1HP
	ld a, [hli]
	or [hl]
	ret z ; fainted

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
