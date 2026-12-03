FollowerLoadTiles::
; Load the party menu icon of the first party Pokémon into the
; follower's sprite tiles (see follower_oam.asm).
	xor a
	ld [wFollowerGfx], a
	ld a, [wPartyCount]
	and a
	ret z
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
