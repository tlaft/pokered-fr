; Pokémon Reverse: PIXOU AVENTURE, a small side-scrolling platform game
; played on the console in the player's bedroom. Original hero, enemies,
; graphics and level.

INCLUDE "engine/minigame/platformer_metatiles.asm"
INCLUDE "engine/minigame/platformer_level.asm"

DEF PLAT_MAX_ENEMIES EQU 4
DEF PLAT_ENEMY_SIZE  EQU 6 ; type + 1 (0 = free), x (2), y, direction (0 = right), unused

DEF PM_SKY    EQU 0
DEF PM_BERRY  EQU 8
DEF PM_THORNS EQU 9
DEF PM_SOLID  EQU 16 ; this metatile and the ones after it are solid
DEF PM_STONE  EQU 18

DEF PLAT_START_X EQU 32
DEF PLAT_START_Y EQU 96
DEF PLAT_HUD_Y   EQU 136
DEF PLAT_CAM_MAX EQU PLAT_LEVEL_WIDTH * 16 - 160

; speeds are in 1/16 pixel per frame
DEF PLAT_WALK_SPEED    EQU 20
DEF PLAT_RUN_SPEED     EQU 36
DEF PLAT_ACCEL         EQU 2
DEF PLAT_DECEL         EQU 3
DEF PLAT_JUMP_SPEED    EQU 72
DEF PLAT_GRAVITY_HOLD  EQU 3
DEF PLAT_GRAVITY       EQU 6
DEF PLAT_MAX_FALL      EQU 64
DEF PLAT_STOMP_BOUNCE  EQU 48

	const_def
	const PLAT_STATE_PLAY
	const PLAT_STATE_DYING
	const PLAT_STATE_WIN

	const_def
	const PLAT_QUIT
	const PLAT_WIN
	const PLAT_LOSE

; sprite tiles
DEF PLAT_TILE_HERO   EQU 0
DEF PLAT_TILE_WALKER EQU 12
DEF PLAT_TILE_SPIKY  EQU 20

RedSNESPlatformer::
	call SaveScreenTilesToBuffer2
	ld a, BANK(DisplayTextIDInit)
	ASSERT BANK(DisplayTextIDInit) == 1 << BIT_NO_AUTO_TEXT_BOX
	ld [wAutoTextBoxDrawingControl], a
	ld b, a
	ld hl, DisplayTextIDInit
	call Bankswitch
	ld hl, PlatPromptText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .done
	call PlatRunGame
	ld a, [wPlatResult]
	and a ; PLAT_QUIT
	jr z, .done
	cp PLAT_WIN
	jr nz, .lost
	ld hl, PlatWinText
	call PrintText
	ld hl, PlatRecordText
	ld a, [wPlatNewRecord]
	and a
	jr z, .print
	ld hl, PlatNewRecordText
	jr .print
.lost
	ld hl, PlatLoseText
.print
	call PrintText
.done
	call LoadScreenTilesFromBuffer2
	call Delay3
	call GBPalNormal
	ld a, BANK(RedSNESPlatformer)
	push af
	jp CloseTextDisplay

PlatPromptText:
	text "<PLAYER> allume la"
	line "Super Nintendo."
	para "Jouer à"
	line "PIXOU AVENTURE?"
	done

PlatWinText:
	text "Bravo! PIXOU est"
	line "arrivé en @"
	text_decimal wPlatTime, 2, 3
	text " s"
	cont "avec @"
	text_decimal wPlatBerries, 1, 2
	text "/16 baies!"
	prompt

PlatNewRecordText:
	text "Nouveau record!"
	done

PlatRecordText:
	text "Record: @"
	text_decimal wPlatBestTime, 2, 3
	text " s."
	done

PlatLoseText:
	text "Perdu! PIXOU n'a"
	line "plus de vies..."
	para "Réessaie!"
	done

PlatRunGame:
	ldh a, [hSCX]
	ld [wPlatSavedSCX], a
	ldh a, [hSCY]
	ld [wPlatSavedSCY], a
	ldh a, [hTileAnimations]
	ld [wPlatSavedTileAnim], a
	ld a, $ff
	ld [wUpdateSpritesEnabled], a
	call GBPalWhiteOutWithDelay3
	xor a
	ldh [hAutoBGTransferEnabled], a
	ldh [hTileAnimations], a
	ld [wPlatResult], a
	ld [wPlatNewRecord], a
	call ClearSprites
	call DisableLCD
	ld hl, PlatBGTiles
	ld de, vChars2
	ld bc, PlatBGTilesEnd - PlatBGTiles
	call CopyData
	ld hl, PlatObjTiles
	ld de, vChars0
	ld bc, PlatObjTilesEnd - PlatObjTiles
	call CopyData
	ld a, 3
	ld [wPlatLives], a
	call PlatResetLevel
	ld a, PLAT_HUD_Y
	ldh [hWY], a
	ldh [rWY], a
	ld a, 7
	ldh [rWX], a
	call EnableLCD
	ld c, BANK(Music_BikeRiding)
	ld a, MUSIC_BIKE_RIDING
	call PlayMusic
	call PlatPalNormal
.loop
	call DelayFrame
	call PlatReadJoypad
	ld a, [wPlatJoyNew]
	bit B_PAD_START, a
	jr nz, .quit
	call PlatUpdate
	ld a, [wPlatResult]
	and a
	jr nz, .end
	call PlatDrawSprites
	call PlatUpdateHUD
	call PlatStreamColumns
	jr .loop
.quit
	xor a ; PLAT_QUIT
	ld [wPlatResult], a
.end
	ld a, [wPlatResult]
	cp PLAT_WIN
	call z, PlatCheckRecord
	call GBPalWhiteOutWithDelay3
	xor a
	ldh [hWY], a
	ldh [hRedrawRowOrColumnMode], a
	ldh [hVBlankCopyBGSource], a
	call ClearSprites
	ld a, [wPlatSavedSCX]
	ldh [hSCX], a
	ld a, [wPlatSavedSCY]
	ldh [hSCY], a
	call ReloadMapSpriteTilePatterns
	call ReloadTilesetTilePatterns
	farcall RedrawMapView
	ld a, [wPlatSavedTileAnim]
	ldh [hTileAnimations], a
	ld a, 1
	ld [wUpdateSpritesEnabled], a
	call RunDefaultPaletteCommand
	call PlayDefaultMusic
	call LoadScreenTilesFromBuffer2
	call Delay3
	jp GBPalNormal

PlatPalNormal:
	call GBPalNormal
	ld a, %11100100
	ldh [rOBP0], a
	ret

PlatCheckRecord:
; save the time if there is no record yet or if it is faster
	ld hl, wPlatBestTime
	ld a, [hli]
	or [hl]
	jr z, .newRecord
	ld a, [wPlatTime + 1]
	sub [hl] ; low bytes
	dec hl
	ld a, [wPlatTime]
	sbc [hl]
	ret nc
.newRecord
	ld a, [wPlatTime]
	ld [wPlatBestTime], a
	ld a, [wPlatTime + 1]
	ld [wPlatBestTime + 1], a
	ld a, 1
	ld [wPlatNewRecord], a
	ret

PlatReadJoypad:
	ldh a, [hJoyInput]
	ld b, a
	ld a, [wPlatJoy]
	cpl
	and b
	ld [wPlatJoyNew], a
	ld a, b
	ld [wPlatJoy], a
	ret

; Puts the hero back at the start of the level and redraws it. The LCD must be off.
PlatResetLevel:
	ld hl, wPlatLevelVars
	ld bc, wPlatLevelVarsEnd - wPlatLevelVars
	xor a
	call FillMemory
	ldh [hSCX], a
	ldh [hSCY], a
	ldh [hRedrawRowOrColumnMode], a
	ldh [hVBlankCopyBGSource], a
	ld a, $ff
	ld [wPlatRedrawCol], a
	ld [wPlatJoy], a
	ld hl, PLAT_START_X
	call PlatSetX
	ld a, PLAT_START_Y
	call PlatSetY
	xor a
.drawLoop
	push af
	call PlatBuildColumn
	pop af
	push af
	call PlatWriteColumnNow
	pop af
	inc a
	cp 16
	jr nz, .drawLoop
	ld [wPlatNextCol], a
	ld a, 1
	ld [wPlatHudDirty], a
	call PlatUpdateHUD
	ld hl, wTileMap
	ld de, vBGMap1
	ld bc, SCREEN_WIDTH
	call CopyData
	xor a
	ldh [hVBlankCopyBGSource], a
	jp PlatSpawnEnemies

; hl = x in pixels
PlatSetX:
	ld a, l
	ld [wPlatX], a
	ld a, h
	ld [wPlatX + 1], a
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	ld a, l
	ld [wPlatXF], a
	ld a, h
	ld [wPlatXF + 1], a
	ret

; a = y in pixels
PlatSetY:
	ld [wPlatY], a
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	ld a, l
	ld [wPlatYF], a
	ld a, h
	ld [wPlatYF + 1], a
	ret

; hl = x * 16 -> wPlatXF and wPlatX
PlatStoreXF:
	ld a, l
	ld [wPlatXF], a
	ld a, h
	ld [wPlatXF + 1], a
	srl h
	rr l
	srl h
	rr l
	srl h
	rr l
	srl h
	rr l
	ld a, l
	ld [wPlatX], a
	ld a, h
	ld [wPlatX + 1], a
	ret

; a = column -> wRedrawRowOrColumnSrcTiles
PlatBuildColumn:
	ld [wPlatTmpCol], a
	ld de, wRedrawRowOrColumnSrcTiles
	xor a
.loop
	ld [wPlatTmpRow], a
	push de
	ld c, a
	ld a, [wPlatTmpCol]
	call PlatLevelTile
	pop de
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	ld bc, PlatMetatiles
	add hl, bc
	ld c, 4
.copy
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .copy
	ld a, [wPlatTmpRow]
	inc a
	cp 9
	jr nz, .loop
	ret

; a = column: copies wRedrawRowOrColumnSrcTiles into the BG map now (LCD off)
PlatWriteColumnNow:
	and 15
	add a
	ld e, a
	ld d, HIGH(vBGMap0)
	ld hl, wRedrawRowOrColumnSrcTiles
	ld c, SCREEN_HEIGHT
.loop
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	ld a, e
	add TILEMAP_WIDTH - 1
	ld e, a
	jr nc, .noCarry
	inc d
.noCarry
	dec c
	jr nz, .loop
	ret

; a = column, c = row -> a = metatile (a collected berry reads as sky)
PlatLevelTile:
	ld e, a
	ld l, a
	ld h, 0
	ld d, h
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, de ; column * 9
	ld b, 0
	add hl, bc
	ld bc, PlatLevel
	add hl, bc
	ld a, [hl]
	cp PM_BERRY
	ret nz
	ld a, e
	call PlatCollectedFlag
	ld a, [hl]
	and b
	ld a, PM_BERRY
	ret z
	xor a ; PM_SKY
	ret

; a = column -> hl = flag byte, b = flag bit
PlatCollectedFlag:
	ld b, a
	srl a
	srl a
	srl a
	ld hl, wPlatCollected
	add l
	ld l, a
	jr nc, .noCarry
	inc h
.noCarry
	ld a, b
	and 7
	ld b, 1
	ret z
.shift
	sla b
	dec a
	jr nz, .shift
	ret

; de = x in pixels, a = y in pixels -> a = metatile there
; also sets wPlatTmpCol to the column
PlatTileAtPixel:
	cp 9 * 16
	jr nc, .sky
	swap a
	and $f
	ld c, a
	bit 7, d
	jr nz, .wall
	ld a, e
	srl d
	rra
	srl d
	rra
	srl d
	rra
	srl d
	rra
	inc d
	dec d
	jr nz, .wall
	cp PLAT_LEVEL_WIDTH
	jr nc, .wall
	ld [wPlatTmpCol], a
	jp PlatLevelTile
.sky
	xor a
	ret
.wall
	ld a, PM_STONE
	ret

; b = x offset, c = y offset from the hero's top-left corner -> a = metatile
PlatHeroTile:
	ld a, [wPlatX]
	add b
	ld e, a
	ld a, [wPlatX + 1]
	adc 0
	ld d, a
	ld a, [wPlatY]
	add c
	jr PlatTileAtPixel

; b = x offset, c1/c2 = two y offsets: carry set if either point is solid
MACRO plat_solid_pair
	lb bc, \1, \2
	call PlatHeroTile
	cp PM_SOLID
	jr nc, \4
	lb bc, \1, \3
	call PlatHeroTile
	cp PM_SOLID
	jr nc, \4
ENDM

PlatUpdate:
	ld hl, wPlatAnim
	inc [hl]
	ld a, [wPlatState]
	and a ; PLAT_STATE_PLAY
	jp z, PlatUpdatePlay
	dec a ; PLAT_STATE_DYING
	jr z, .dying
; PLAT_STATE_WIN
	ld hl, wPlatTimer
	dec [hl]
	ret nz
	ld a, PLAT_WIN
	ld [wPlatResult], a
	ret
.dying
	call PlatUpdateEnemies
	ld hl, wPlatTimer
	dec [hl]
	ret nz
	ld hl, wPlatLives
	dec [hl]
	jr nz, .restart
	ld a, PLAT_LOSE
	ld [wPlatResult], a
	ret
.restart
	call GBPalWhiteOutWithDelay3
	call ClearSprites
	call DisableLCD
	call PlatResetLevel
	call EnableLCD
	jp PlatPalNormal

PlatUpdatePlay:
; horizontal input
	ld a, [wPlatJoy]
	ld b, PLAT_WALK_SPEED
	bit B_PAD_B, a
	jr z, .gotSpeed
	ld b, PLAT_RUN_SPEED
.gotSpeed
	ld c, 0
	bit B_PAD_RIGHT, a
	jr z, .notRight
	ld c, b
	xor a
	ld [wPlatFacing], a
	jr .gotTarget
.notRight
	bit B_PAD_LEFT, a
	jr z, .gotTarget
	xor a
	sub b
	ld c, a
	ld a, 1
	ld [wPlatFacing], a
.gotTarget
	ld b, PLAT_ACCEL
	ld a, c
	and a
	jr nz, .accel
	ld b, PLAT_DECEL
.accel
	ld a, [wPlatVX]
	call PlatApproach
	ld [wPlatVX], a

; jump
	ld a, [wPlatJoyNew]
	bit B_PAD_A, a
	jr z, .noJump
	ld a, [wPlatOnGround]
	and a
	jr z, .noJump
	ld a, -PLAT_JUMP_SPEED
	ld [wPlatVY], a
	xor a
	ld [wPlatOnGround], a
	ld a, SFX_LEDGE
	call PlaySound
.noJump

; gravity
	ld a, [wPlatVY]
	ld b, PLAT_GRAVITY
	bit 7, a
	jr z, .gravity
	ld c, a
	ld a, [wPlatJoy]
	bit B_PAD_A, a
	ld a, c
	jr z, .gravity
	ld b, PLAT_GRAVITY_HOLD
.gravity
	add b
	bit 7, a
	jr nz, .storeVY
	cp PLAT_MAX_FALL + 1
	jr c, .storeVY
	ld a, PLAT_MAX_FALL
.storeVY
	ld [wPlatVY], a

	call PlatMoveX
	call PlatMoveY

; fell into a hole?
	ld a, [wPlatY]
	cp 144
	jr c, .notFallen
	cp 200
	jp c, PlatKillHero
.notFallen
; thorns
	lb bc, 8, 12
	call PlatHeroTile
	cp PM_THORNS
	jp z, PlatKillHero
; berries
	lb bc, 8, 4
	call PlatHeroTile
	cp PM_BERRY
	call z, PlatCollectBerry
	lb bc, 8, 13
	call PlatHeroTile
	cp PM_BERRY
	call z, PlatCollectBerry
; goal
	ld a, [wPlatX]
	add 8
	ld l, a
	ld a, [wPlatX + 1]
	adc 0
	ld h, a
	ld a, l
	sub LOW(PLAT_GOAL_X)
	ld a, h
	sbc HIGH(PLAT_GOAL_X)
	jr c, .notGoal
	ld a, PLAT_STATE_WIN
	ld [wPlatState], a
	ld a, 150
	ld [wPlatTimer], a
	xor a
	ld [wPlatVX], a
	ld a, SFX_GET_KEY_ITEM
	call PlaySound
	ret
.notGoal
	call PlatUpdateCamera
	call PlatSpawnEnemies
	call PlatUpdateEnemies
	jp PlatUpdateTimer

; a = current, c = target, b = step (signed values) -> a
PlatApproach:
	xor $80
	ld d, a
	ld a, c
	xor $80
	ld e, a
	ld a, d
	cp e
	jr z, .done
	jr nc, .down
	add b
	cp e
	jr c, .done
	ld a, e
	jr .done
.down
	sub b
	jr c, .clamp
	cp e
	jr nc, .done
.clamp
	ld a, e
.done
	xor $80
	ret

PlatMoveX:
	ld a, [wPlatVX]
	ld e, a
	rlca
	sbc a
	ld d, a
	ld hl, wPlatXF
	ld a, [hli]
	ld h, [hl]
	ld l, a
	add hl, de
	bit 7, h
	jr z, .notNegative
	ld hl, 0
.notNegative
	call PlatStoreXF
; stay inside the camera on the left
	ld a, [wPlatX]
	ld hl, wPlatCamX
	sub [hl]
	inc hl
	ld a, [wPlatX + 1]
	sbc [hl]
	jr nc, .insideLeft
	ld a, [hld]
	ld l, [hl]
	ld h, a
	call PlatSetX
	xor a
	ld [wPlatVX], a
.insideLeft
; and inside the level on the right
	ld a, [wPlatX]
	sub LOW(PLAT_LEVEL_WIDTH * 16 - 16)
	ld a, [wPlatX + 1]
	sbc HIGH(PLAT_LEVEL_WIDTH * 16 - 16)
	jr c, .insideRight
	ld hl, PLAT_LEVEL_WIDTH * 16 - 16
	call PlatSetX
	xor a
	ld [wPlatVX], a
.insideRight
; walls
	ld a, [wPlatVX]
	and a
	ret z
	bit 7, a
	jr nz, .left
	plat_solid_pair 12, 3, 15, .hitRight
	ret
.hitRight
	ld hl, wPlatX
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, 12
	add hl, de
	ld a, l
	and $f0
	ld l, a
	ld de, -13
	add hl, de
	jr .stop
.left
	plat_solid_pair 3, 3, 15, .hitLeft
	ret
.hitLeft
	ld hl, wPlatX
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, 3
	add hl, de
	ld a, l
	and $f0
	ld l, a
	ld de, 13
	add hl, de
.stop
	call PlatSetX
	xor a
	ld [wPlatVX], a
	ret

PlatMoveY:
	ld a, [wPlatVY]
	ld e, a
	rlca
	sbc a
	ld d, a
	ld hl, wPlatYF
	ld a, [hli]
	ld h, [hl]
	ld l, a
	add hl, de
	bit 7, h
	jr z, .notNegative
	ld hl, 0
	xor a
	ld [wPlatVY], a
.notNegative
	ld a, l
	ld [wPlatYF], a
	ld a, h
	ld [wPlatYF + 1], a
	srl h
	rr l
	srl h
	rr l
	srl h
	rr l
	srl h
	rr l
	ld a, l
	ld [wPlatY], a
	xor a
	ld [wPlatOnGround], a
	ld a, [wPlatVY]
	bit 7, a
	jr nz, .up
	plat_solid_pair 4, 16, 16, .land
	lb bc, 11, 16
	call PlatHeroTile
	cp PM_SOLID
	ret c
.land
	ld a, [wPlatY]
	add 16
	and $f0
	sub 16
	call PlatSetY
	xor a
	ld [wPlatVY], a
	inc a
	ld [wPlatOnGround], a
	ret
.up
	plat_solid_pair 4, 3, 3, .bump
	lb bc, 11, 3
	call PlatHeroTile
	cp PM_SOLID
	ret c
.bump
	ld a, [wPlatY]
	add 3
	and $f0
	add 13
	call PlatSetY
	xor a
	ld [wPlatVY], a
	ret

PlatCollectBerry:
	ld a, [wPlatTmpCol]
	ld [wPlatRedrawCol], a
	call PlatCollectedFlag
	ld a, [hl]
	or b
	ld [hl], a
	ld hl, wPlatBerries
	inc [hl]
	ld a, 1
	ld [wPlatHudDirty], a
	ld a, SFX_PURCHASE
	jp PlaySound

PlatKillHero:
	ld a, PLAT_STATE_DYING
	ld [wPlatState], a
	ld a, 60
	ld [wPlatTimer], a
	ld a, SFX_DENIED
	jp PlaySound

PlatUpdateTimer:
	ld hl, wPlatFrames
	inc [hl]
	ld a, [hl]
	cp 60
	ret c
	ld [hl], 0
	ld hl, wPlatTime + 1
	ld a, [hld]
	cp LOW(999)
	jr nz, .inc
	ld a, [hl]
	cp HIGH(999)
	ret z
.inc
	inc hl
	inc [hl]
	jr nz, .noCarry
	dec hl
	inc [hl]
.noCarry
	ld a, 1
	ld [wPlatHudDirty], a
	ret

PlatUpdateCamera:
; the camera only moves forward, keeping the hero a bit left of center
	ld a, [wPlatX]
	sub 72
	ld l, a
	ld a, [wPlatX + 1]
	sbc 0
	ld h, a
	ret c
	ld a, l
	sub LOW(PLAT_CAM_MAX)
	ld a, h
	sbc HIGH(PLAT_CAM_MAX)
	jr c, .belowMax
	ld hl, PLAT_CAM_MAX
.belowMax
	ld a, [wPlatCamX]
	ld e, a
	ld a, [wPlatCamX + 1]
	ld d, a
	ld a, e
	sub l
	ld a, d
	sbc h
	jr nc, .setScroll ; target <= camera
	ld a, l
	ld [wPlatCamX], a
	ld a, h
	ld [wPlatCamX + 1], a
.setScroll
	ld a, [wPlatCamX]
	ldh [hSCX], a
	ret

; a = camera x / 16
PlatCamCol:
	ld a, [wPlatCamX + 1]
	ld h, a
	ld a, [wPlatCamX]
	srl h
	rra
	srl h
	rra
	srl h
	rra
	srl h
	rra
	ret

PlatStreamColumns:
	ldh a, [hRedrawRowOrColumnMode]
	and a
	ret nz
	ld a, [wPlatRedrawCol]
	cp $ff
	jr z, .stream
	ld b, a
	ld a, $ff
	ld [wPlatRedrawCol], a
	ld a, b
	jr .draw
.stream
	ld a, [wPlatNextCol]
	cp PLAT_LEVEL_WIDTH
	ret nc
	ld b, a
	call PlatCamCol
	add 15
	cp b
	ret c
	ld a, b
	inc a
	ld [wPlatNextCol], a
	ld a, b
.draw
	push af
	call PlatBuildColumn
	pop af
	and 15
	add a
	ldh [hRedrawRowOrColumnDest], a
	ld a, HIGH(vBGMap0)
	ldh [hRedrawRowOrColumnDest + 1], a
	ld a, REDRAW_COL
	ldh [hRedrawRowOrColumnMode], a
	ret

PlatUpdateHUD:
	ld a, [wPlatHudDirty]
	and a
	ret z
	ldh a, [hVBlankCopyBGSource]
	and a
	ret nz
	xor a
	ld [wPlatHudDirty], a
	hlcoord 0, 0
	ld de, PlatHUDString
	call PlaceString
	ld a, [wPlatLives]
	add '0'
	ldcoord_a 4, 0
	hlcoord 11, 0
	ld de, wPlatBerries
	lb bc, LEADING_ZEROES | 1, 2
	call PrintNumber
	hlcoord 16, 0
	ld de, wPlatTime
	lb bc, LEADING_ZEROES | 2, 3
	call PrintNumber
	ld a, LOW(vBGMap1)
	ldh [hVBlankCopyBGDest], a
	ld a, HIGH(vBGMap1)
	ldh [hVBlankCopyBGDest + 1], a
	ld a, 1
	ldh [hVBlankCopyBGNumRows], a
	ld a, HIGH(wTileMap)
	ldh [hVBlankCopyBGSource + 1], a
	ld a, LOW(wTileMap)
	ldh [hVBlankCopyBGSource], a
	ret

PlatHUDString:
	db "VIE:  BAIE:   T:    @"

; Enemies

PlatSpawnEnemies:
	call PlatCamCol
	add 11
	ld [wPlatTmpCol], a
	xor a
	ld [wPlatTmpIdx], a
.loop
	ld a, [wPlatTmpIdx]
	cp PLAT_NUM_ENEMIES
	ret z
	ld c, a
	ld b, 0
	ld hl, wPlatEnemySpawned
	add hl, bc
	ld a, [hl]
	and a
	jr nz, .next
	ld hl, PlatEnemyTable
	add hl, bc
	add hl, bc
	add hl, bc
	ld a, [wPlatTmpCol]
	cp [hl]
	jr c, .next
	ld d, h
	ld e, l
	call PlatFindFreeSlot
	jr c, .next
	push hl
	ld a, [wPlatTmpIdx]
	ld c, a
	ld b, 0
	ld hl, wPlatEnemySpawned
	add hl, bc
	ld [hl], 1
	pop hl
	ld a, [de] ; column
	ld [wPlatTmpR], a
	inc de
	ld a, [de] ; row
	swap a
	ld [wPlatTmpRow], a
	inc de
	ld a, [de] ; type
	inc a
	ld [hli], a
	ld a, [wPlatTmpR]
	swap a
	ld b, a
	and $f0
	ld [hli], a
	ld a, b
	and $0f
	ld [hli], a
	ld a, [wPlatTmpRow]
	ld [hli], a
	ld a, 1 ; walking left
	ld [hli], a
	xor a
	ld [hl], a
.next
	ld hl, wPlatTmpIdx
	inc [hl]
	jr .loop

; hl = free enemy slot, carry set if there is none
PlatFindFreeSlot:
	push de
	ld hl, wPlatEnemies
	ld de, PLAT_ENEMY_SIZE
	ld b, PLAT_MAX_ENEMIES
.loop
	ld a, [hl]
	and a
	jr z, .found
	add hl, de
	dec b
	jr nz, .loop
	pop de
	scf
	ret
.found
	pop de
	ret

PlatUpdateEnemies:
	ld hl, wPlatEnemies
	ld b, PLAT_MAX_ENEMIES
.loop
	push bc
	push hl
	ld a, [hl]
	and a
	call nz, PlatUpdateEnemy
	pop hl
	pop bc
	ld de, PLAT_ENEMY_SIZE
	add hl, de
	dec b
	jr nz, .loop
	ret

; hl = enemy slot
PlatUpdateEnemy:
	ld a, l
	ld [wPlatEnemyPtr], a
	ld a, h
	ld [wPlatEnemyPtr + 1], a
	ld a, [hli]
	ld [wPlatEType], a
	ld a, [hli]
	ld [wPlatEX], a
	ld a, [hli]
	ld [wPlatEX + 1], a
	ld a, [hli]
	ld [wPlatEY], a
	ld a, [hl]
	ld [wPlatEDir], a
; gone off the left of the screen?
	ld hl, wPlatEX
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, 32
	add hl, de
	ld a, [wPlatCamX]
	ld e, a
	ld a, [wPlatCamX + 1]
	ld d, a
	ld a, l
	sub e
	ld a, h
	sbc d
	jr nc, .onScreen
	xor a
	ld [wPlatEType], a
	jp .store
.onScreen
	ld a, [wPlatAnim]
	and 1
	jr nz, .collide
; wall or edge ahead: turn around
	call .aheadX
	ld a, [wPlatEY]
	add 8
	call PlatTileAtPixel
	cp PM_SOLID
	jr nc, .turn
	call .aheadX
	ld a, [wPlatEY]
	add 16
	call PlatTileAtPixel
	cp PM_SOLID
	jr nc, .move
.turn
	ld hl, wPlatEDir
	ld a, [hl]
	xor 1
	ld [hl], a
	jr .collide
.move
	ld hl, wPlatEX
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, 1
	ld a, [wPlatEDir]
	and a
	jr z, .addX
	ld de, -1
.addX
	add hl, de
	ld a, l
	ld [wPlatEX], a
	ld a, h
	ld [wPlatEX + 1], a
.collide
	ld a, [wPlatState]
	and a ; PLAT_STATE_PLAY
	jr nz, .store
; horizontal distance
	ld hl, wPlatEX
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wPlatX]
	ld e, a
	ld a, [wPlatX + 1]
	ld d, a
	ld a, l
	sub e
	ld l, a
	ld a, h
	sbc d
	jr z, .dxPositive
	inc a
	jr nz, .store
	ld a, l
	cp -11
	jr c, .store
	jr .dxOK
.dxPositive
	ld a, l
	cp 12
	jr nc, .store
.dxOK
; vertical distance
	ld a, [wPlatY]
	ld b, a
	ld a, [wPlatEY]
	sub b
	ld c, a ; enemy y - hero y
	cp 12
	jr c, .hit
	cp -11
	jr c, .store
.hit
	ld a, [wPlatEType]
	cp 1 ; walker
	jr nz, .hurt
	ld a, [wPlatVY]
	bit 7, a
	jr nz, .hurt
	and a
	jr z, .hurt
	ld a, c
	cp 4
	jr c, .hurt
	cp 12
	jr nc, .hurt
; stomped
	xor a
	ld [wPlatEType], a
	ld a, -PLAT_STOMP_BOUNCE
	ld [wPlatVY], a
	ld a, SFX_CUT
	call PlaySound
	jr .store
.hurt
	call PlatKillHero
.store
	ld hl, wPlatEnemyPtr
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wPlatEType]
	ld [hli], a
	ld a, [wPlatEX]
	ld [hli], a
	ld a, [wPlatEX + 1]
	ld [hli], a
	ld a, [wPlatEY]
	ld [hli], a
	ld a, [wPlatEDir]
	ld [hl], a
	ret

; de = the x just in front of the enemy
.aheadX
	ld hl, wPlatEX
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, 16
	ld a, [wPlatEDir]
	and a
	jr z, .gotOffset
	ld de, -1
.gotOffset
	add hl, de
	ld d, h
	ld e, l
	ret

; Sprites

PlatDrawSprites:
	ld hl, wShadowOAM
	ld a, [wPlatState]
	cp PLAT_STATE_DYING
	jr nz, .showHero
	ld a, [wPlatAnim]
	and 4
	jr nz, .enemies
.showHero
	ld d, PLAT_TILE_HERO + 8 ; jumping
	ld a, [wPlatOnGround]
	and a
	jr z, .gotHeroTile
	ld d, PLAT_TILE_HERO
	ld a, [wPlatVX]
	and a
	jr z, .gotHeroTile
	ld a, [wPlatAnim]
	and 8
	jr z, .gotHeroTile
	ld d, PLAT_TILE_HERO + 4
.gotHeroTile
	ld e, 0
	ld a, [wPlatFacing]
	and a
	jr z, .gotFlip
	ld e, OAM_XFLIP
.gotFlip
	ld a, [wPlatCamX]
	ld b, a
	ld a, [wPlatX]
	sub b
	ld c, a
	ld a, [wPlatY]
	ld b, a
	call PlatPutMetasprite
.enemies
	ld de, wPlatEnemies
	ld a, PLAT_MAX_ENEMIES
.enemyLoop
	ld [wPlatTmpIdx], a
	ld a, [de]
	and a
	jr z, .nextEnemy
	push de
	ld b, PLAT_TILE_WALKER
	dec a
	jr z, .gotType
	ld b, PLAT_TILE_SPIKY
.gotType
	ld a, [wPlatAnim]
	and 16
	jr z, .gotFrame
	ld a, b
	add 4
	ld b, a
.gotFrame
	ld a, b
	ld [wPlatTmpR], a
	inc de
	; screen x = enemy x - camera x, skip if far off screen
	push hl
	ld a, [de]
	ld l, a
	inc de
	ld a, [de]
	ld h, a
	inc de
	ld a, [wPlatCamX]
	ld c, a
	ld a, l
	sub c
	ld l, a
	ld a, [wPlatCamX + 1]
	ld c, a
	ld a, h
	sbc c
	ld h, a
	ld c, l
	pop hl
	jr z, .visible
	inc a
	jr nz, .skipEnemy
	ld a, c
	cp -16
	jr c, .skipEnemy
.visible
	ld a, c
	cp 168
	jr nc, .skipEnemy
	ld a, [de] ; y
	ld b, a
	inc de
	ld a, [de] ; direction
	and a
	ld e, 0
	jr nz, .gotEnemyFlip
	ld e, OAM_XFLIP
.gotEnemyFlip
	ld a, [wPlatTmpR]
	ld d, a
	call PlatPutMetasprite
.skipEnemy
	pop de
.nextEnemy
	ld a, e
	add PLAT_ENEMY_SIZE
	ld e, a
	jr nc, .noCarry
	inc d
.noCarry
	ld a, [wPlatTmpIdx]
	dec a
	jr nz, .enemyLoop
; hide the remaining entries
.clear
	ld a, l
	cp LOW(wShadowOAMEnd)
	ret z
	xor a
	ld [hli], a
	jr .clear

; hl = OAM pointer, b = y, c = x, d = first tile, e = attributes
PlatPutMetasprite:
	ld a, e
	and OAM_XFLIP
	jr z, .noFlip
	ld a, d
	ld [wPlatTmpRight], a
	inc d
	jr .write
.noFlip
	ld a, d
	inc a
	ld [wPlatTmpRight], a
.write
	ld a, b
	add 16
	ld [hli], a
	ld a, c
	add 8
	ld [hli], a
	ld a, d
	ld [hli], a
	ld a, e
	ld [hli], a

	ld a, b
	add 16
	ld [hli], a
	ld a, c
	add 16
	ld [hli], a
	ld a, [wPlatTmpRight]
	ld [hli], a
	ld a, e
	ld [hli], a

	ld a, b
	add 24
	ld [hli], a
	ld a, c
	add 8
	ld [hli], a
	ld a, d
	add 2
	ld [hli], a
	ld a, e
	ld [hli], a

	ld a, b
	add 24
	ld [hli], a
	ld a, c
	add 16
	ld [hli], a
	ld a, [wPlatTmpRight]
	add 2
	ld [hli], a
	ld a, e
	ld [hli], a
	ret


PlatBGTiles: INCBIN "gfx/minigame/plat_bg.2bpp"
PlatBGTilesEnd:
PlatObjTiles: INCBIN "gfx/minigame/plat_obj.2bpp"
PlatObjTilesEnd:
