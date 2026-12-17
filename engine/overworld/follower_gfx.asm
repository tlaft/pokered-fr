FollowerLoadTiles::
; Pokémon Reverse: only PIKACHU follows the player, like in Pokémon Yellow
; (first PIKACHU of the party that has not fainted), with its overworld sprite
; from Pokémon Yellow.
	xor a
	ld [wFollowerGfx], a
	farcall FollowerGetPikachu
	ret c
	ld a, FOLLOWER_GFX_DIRECTIONAL
	ld [wFollowerGfx], a
	ld a, $ff ; force loading the frame
	ld [wFollowerFacing], a
	jp FollowerUpdateFacing

FollowerDirectionalSprite:
; hl = PIKACHU's overworld sprite, b = its bank
	ld b, BANK(PikachuSprite)
	ld hl, PikachuSprite
	and a
	ret

FollowerUpdateFacing::
; Turn the follower in the direction it walks: it goes to the tile the
; player just left, so it moves by -wFollowerFrom (or -wFollowerTo when it
; comes out from under the player). Loads the frame if the facing changed.
	ld a, [wFollowerFromX]
	ld b, a
	ld a, [wFollowerFromY]
	ld c, a
	or b
	jr nz, .gotVector
	ld a, [wFollowerToX]
	ld b, a
	ld a, [wFollowerToY]
	ld c, a
	or b
	jr nz, .gotVector
; not moving: keep the current facing
	ld a, [wFollowerFacing]
	cp $ff
	ret nz
	ld a, FOLLOWER_FACING_DOWN
	jr .gotFacing
.gotVector
	ld a, c
	and a
	jr z, .horizontal
	bit 7, a ; offset up: it walks down
	ld a, FOLLOWER_FACING_DOWN
	jr nz, .gotFacing
	ld a, FOLLOWER_FACING_UP
	jr .gotFacing
.horizontal
	bit 7, b ; offset left: it walks right
	ld a, FOLLOWER_FACING_RIGHT
	jr nz, .gotFacing
	ld a, FOLLOWER_FACING_LEFT
.gotFacing
	ld hl, wFollowerFacing
	cp [hl]
	ret z
	ld [hl], a
; frame: 0 = down, 1 = up, 2 = left (flipped for right)
	cp FOLLOWER_FACING_RIGHT
	jr nz, .gotFrame
	ld a, FOLLOWER_FACING_LEFT
.gotFrame
	swap a
	add a
	add a ; 4 tiles of 16 bytes per frame
	ld e, a
	ld d, 0
	push de
	call FollowerDirectionalSprite
	pop de
	add hl, de ; b:hl = source
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	jr nz, .lcdOn
	ld a, b
	ld de, vNPCSprites2 tile $78
	ld bc, 4 * TILE_SIZE
	jp FarCopyData2
.lcdOn
	ld d, h
	ld e, l
	ld hl, vNPCSprites2 tile $78
	ld c, 4
	jp CopyVideoData
