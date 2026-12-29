FollowerLoadTiles::
; Pokémon Reverse: the first party Pokémon that has not fainted follows the
; player, with the walking sprite of the species it is shown as.
	xor a
	ld [wFollowerGfx], a
	farcall FollowerGetMon
	ret c
	ld a, [wFollowerIcon]
	ld c, a
	ld b, 0
	ld hl, wPartySpecies
	add hl, bc
	ld a, [hl]
	ld [wFollowerSpecies], a
	ld b, a
	ld a, [wPokedexNum]
	push af
	ld a, b
	call ReverseHook
	ld [wPokedexNum], a
	predef IndexToPokedex
	ld a, [wPokedexNum]
	ld [wFollowerDexNum], a
	pop af
	ld [wPokedexNum], a
	call FollowerDirectionalSprite
	ret c
	ld a, FOLLOWER_GFX_DIRECTIONAL
	ld [wFollowerGfx], a
	ld a, $ff ; force loading the frame
	ld [wFollowerFacing], a
	jp FollowerUpdateFacing

FollowerDirectionalSprite:
; b:hl = walking sprite of Pokédex number [wFollowerDexNum]
; carry if there is none
	ld a, [wFollowerDexNum]
	and a
	jr z, .none
	cp NUM_POKEMON + 1
	jr nc, .none
	cp DEX_PIKACHU
	jr z, .pikachu
	dec a
	ld c, a
	and %11111 ; position in its sheet of 32 Pokémon
; hl = position * 24 tiles = position * (256 + 128) bytes
	ld h, a
	ld l, 0
	srl a
	ld d, a
	ld a, 0
	rra
	ld e, a ; de = position * 128
	add hl, de
	ld a, c
	swap a
	rrca
	and %111 ; sheet
	ld e, a
	add a
	add e ; * 3
	ld e, a
	ld d, 0
	push hl
	ld hl, FollowerSheets
	add hl, de
	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop de
	add hl, de
	and a
	ret
.pikachu ; keeps its sprite from Pokémon Yellow
	ld b, BANK(PikachuSprite)
	ld hl, PikachuSprite
	and a
	ret
.none
	scf
	ret

FollowerSheets:
	db BANK(FollowerSprites001)
	dw FollowerSprites001
	db BANK(FollowerSprites033)
	dw FollowerSprites033
	db BANK(FollowerSprites065)
	dw FollowerSprites065
	db BANK(FollowerSprites097)
	dw FollowerSprites097
	db BANK(FollowerSprites129)
	dw FollowerSprites129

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
