; prints text for bookshelves in buildings without sign events
PrintBookshelfText::
; Pokémon Reverse: also water (Surf) and Cut trees, in any direction
	lda_coord 8, 9
	ld [wTilePlayerStandingOn], a
	predef GetTileAndCoordsInFrontOfPlayer
	call UpdateSprites
	ld a, [wWalkBikeSurfState]
	cp 2 ; surfing: no "the water is calm" text
	jr z, .checkIfCutTreeMap
	farcall IsNextTileShoreOrWater
	jr c, .checkIfCutTreeMap
; facing water: c = tile in front of the player
	predef GetTileAndCoordsInFrontOfPlayer
	ld a, [wSpritePlayerStateData1FacingDirection]
	cp SPRITE_FACING_UP
	jr nz, .loadTilesetForWater
; no surfing up from an elevated floor in caves and forests
	lda_coord 8, 9
	ld b, a
	ld a, [wCurMapTileset]
	cp CAVERN
	ld a, $05 ; elevated cavern floor
	jr z, .checkElevatedFloor
	ld a, [wCurMapTileset]
	cp FOREST
	ld a, $2e ; elevated forest floor
	jr nz, .loadTilesetForWater
.checkElevatedFloor
	cp b
	jr z, .end
.loadTilesetForWater
	ld a, [wCurMapTileset]
	ld b, a
	jr .loadBookshelfTileIDs
.checkIfCutTreeMap
	predef GetTileAndCoordsInFrontOfPlayer
	ld a, [wCurMapTileset]
	ld b, a
	and a ; OVERWORLD
	jr z, .loadBookshelfTileIDs
	cp GYM
	jr z, .loadBookshelfTileIDs
; bookshelves: only when facing up
	ld a, [wSpritePlayerStateData1FacingDirection]
	cp SPRITE_FACING_UP
	jr nz, .noMatch
	ld a, [wCurMapTileset]
	ld b, a
	lda_coord 8, 7
	ld c, a
.loadBookshelfTileIDs
	ld hl, BookshelfTileIDs
.loop
	ld a, [hli]
	cp $ff
	jr z, .noMatch
	cp b
	jr nz, .nextBookshelfEntry1
	ld a, [hli]
	cp c
	jr nz, .nextBookshelfEntry2
	ld a, [hl]
	push af
	call EnableAutoTextBoxDrawing
	pop af
	call PrintPredefTextID
.end
	xor a
	ldh [hInteractedWithBookshelf], a
	ret
.nextBookshelfEntry1
	inc hl
.nextBookshelfEntry2
	inc hl
	jr .loop
.noMatch
	ld a, $ff
	ldh [hInteractedWithBookshelf], a
	farjp PrintCardKeyText

; predef texts run in this bank (PrintPredefTextID doesn't switch banks)
CalmWaterText::
	text_asm
	farcall CalmWaterTextScript
	jp TextScriptEnd

CutTreeText::
	text_asm
	farcall CutTreeTextScript
	jp TextScriptEnd

INCLUDE "data/tilesets/bookshelf_tile_ids.asm"
