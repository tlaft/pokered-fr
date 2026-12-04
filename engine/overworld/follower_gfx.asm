FollowerLoadTiles::
; Load the walking sprite of the first party Pokémon (or its party menu
; icon) into the follower's sprite tiles (see follower_oam.asm).
	xor a
	ld [wFollowerGfx], a
	ld a, [wPartyCount]
	and a
	ret z
; Pokédex number of the first party Pokémon
	ld a, [wPokedexNum]
	push af
	ld a, [wPartySpecies]
	ld [wPokedexNum], a
	predef IndexToPokedex
	ld a, [wPokedexNum]
	ld [wFollowerDexNum], a
	pop af
	ld [wPokedexNum], a
	call FollowerDirectionalSprite
	jr c, .notDirectional
; its own walking sprite in 4 directions (gfx/followers)
	ld a, FOLLOWER_GFX_DIRECTIONAL
	ld [wFollowerGfx], a
	ld a, $ff ; force loading the frame
	ld [wFollowerFacing], a
	jp FollowerUpdateFacing

.notDirectional ; party menu icon (not a Pokémon of the Pokédex)
	ld a, [wPokedexNum]
	push af
	ld a, [wPartySpecies]
	call GetPartyMonSpriteID ; a = ICON_* << 2
	ld b, a
	pop af
	ld [wPokedexNum], a
	ld a, b
	srl a
	srl a
	cp ICON_QUADRUPED + 1
	ret nc
	push af
; hl = FollowerIconTiles + icon * 12
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	ld d, h
	ld e, l
	add hl, hl
	add hl, de
	ld de, FollowerIconTiles
	add hl, de
	ld de, vNPCSprites2 tile $78
	ld c, 4
.loop
	push bc
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a ; bc = source
	ld a, [hli] ; bank
	push hl
	push de
	ld l, a
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	ld a, l
	jr nz, .lcdOn
	ld h, b
	ld l, c
	ld bc, TILE_SIZE
	call FarCopyData2
	jr .copied
.lcdOn
	ld h, d
	ld l, e
	ld d, b
	ld e, c
	ld b, a
	ld c, 1
	call CopyVideoData
.copied
	pop de
	ld hl, TILE_SIZE
	add hl, de
	ld d, h
	ld e, l
	pop hl
	pop bc
	dec c
	jr nz, .loop
	pop af
	cp ICON_HELIX
	ld a, FOLLOWER_GFX_SYMMETRIC
	jr nz, .done
	ld a, FOLLOWER_GFX_ASYMMETRIC
.done
	ld [wFollowerGfx], a
	ret

FollowerDirectionalSprite:
; b:hl = walking sprite of Pokédex number [wFollowerDexNum]
; carry if there is none
	ld a, [wFollowerDexNum]
	and a
	jr z, .none
	cp NUM_POKEMON + 1
	jr nc, .none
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
	ret c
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

MACRO follower_tile
	dw \1 tile (\2)
	db BANK(\1)
ENDM

FollowerIconTiles:
; symmetric icons: top and bottom left tiles of frame 1, then of frame 2
; asymmetric icon (helix): top left, top right, bottom left, bottom right
	table_width 4 * 3
	follower_tile MonsterSprite, 12      ; ICON_MON
	follower_tile MonsterSprite, 14
	follower_tile MonsterSprite, 0
	follower_tile MonsterSprite, 2
	follower_tile PokeBallSprite, 0      ; ICON_BALL
	follower_tile PokeBallSprite, 2
	follower_tile PokeBallSprite, 0
	follower_tile PokeBallSprite, 2
	follower_tile PokeBallSprite, 4      ; ICON_HELIX
	follower_tile PokeBallSprite, 5
	follower_tile PokeBallSprite, 6
	follower_tile PokeBallSprite, 7
	follower_tile FairySprite, 12        ; ICON_FAIRY
	follower_tile FairySprite, 14
	follower_tile FairySprite, 0
	follower_tile FairySprite, 2
	follower_tile BirdSprite, 12         ; ICON_BIRD
	follower_tile BirdSprite, 14
	follower_tile BirdSprite, 0
	follower_tile BirdSprite, 2
	follower_tile SeelSprite, 0          ; ICON_WATER
	follower_tile SeelSprite, 2
	follower_tile SeelSprite, 12
	follower_tile SeelSprite, 14
	follower_tile BugIconFrame2, 0       ; ICON_BUG
	follower_tile BugIconFrame2, 1
	follower_tile BugIconFrame1, 0
	follower_tile BugIconFrame1, 1
	follower_tile PlantIconFrame2, 0     ; ICON_GRASS
	follower_tile PlantIconFrame2, 1
	follower_tile PlantIconFrame1, 0
	follower_tile PlantIconFrame1, 1
	follower_tile SnakeIconFrame1, 0     ; ICON_SNAKE
	follower_tile SnakeIconFrame1, 1
	follower_tile SnakeIconFrame2, 0
	follower_tile SnakeIconFrame2, 1
	follower_tile QuadrupedIconFrame1, 0 ; ICON_QUADRUPED
	follower_tile QuadrupedIconFrame1, 1
	follower_tile QuadrupedIconFrame2, 0
	follower_tile QuadrupedIconFrame2, 1
	assert_table_length ICON_QUADRUPED + 1
