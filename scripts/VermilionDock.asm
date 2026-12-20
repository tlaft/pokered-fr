VermilionDock_Script:
	call EnableAutoTextBoxDrawing
	ld hl, wCurrentMapScriptFlags
	bit BIT_CUR_MAP_LOADED_1, [hl]
	res BIT_CUR_MAP_LOADED_1, [hl]
	call nz, VermilionDockMapLoadedScript
	ld a, [wVermilionDockCurScript]
	and a
	call z, VermilionDockShipScript
	ld hl, VermilionDockTrainerHeaders
	ld de, VermilionDock_ScriptPointers
	ld a, [wVermilionDockCurScript]
	call ExecuteCurMapScriptInTable
	ld [wVermilionDockCurScript], a
	ret

VermilionDock_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_VERMILIONDOCK_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_VERMILIONDOCK_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_VERMILIONDOCK_END_BATTLE
	dw_const VermilionDockPushTruckScript,          SCRIPT_VERMILIONDOCK_PUSH_TRUCK

DEF VERMILION_DOCK_TRUCK_HALF_LEFT  EQU $17 ; dock, then the left half of the truck
DEF VERMILION_DOCK_TRUCK_HALF_RIGHT EQU $18 ; the right half of the truck, then dock

VermilionDockPushTruckScript:
; the truck slides one step with Strength dust, then Mew (hidden under it)
; attacks right away
	ld a, PAD_BUTTONS | PAD_CTRL_PAD
	ld [wJoyIgnore], a
	ld a, SFX_PUSH_BOULDER
	call PlaySound
	callfar AnimateBoulderDust
	lb bc, 0, 10 ; pushed right: truck across blocks 10 and 11
	CheckEvent EVENT_VERMILION_DOCK_TRUCK_MOVED_RIGHT
	jr nz, .gotBlocks
	lb bc, 0, 9 ; pushed left: across blocks 9 and 10
.gotBlocks
	push bc
	ld a, VERMILION_DOCK_TRUCK_HALF_LEFT
	ld [wNewTileBlockID], a
	predef ReplaceTileBlock
	pop bc
	inc c
	ld a, VERMILION_DOCK_TRUCK_HALF_RIGHT
	ld [wNewTileBlockID], a
	predef ReplaceTileBlock
	ld c, 8
	call DelayFrames
; Mew appears
	call VermilionDockMapLoadedScript
	call UpdateSprites
	ld a, SFX_CUT
	call PlaySound
	call WaitForSoundToFinish
	xor a
	ld [wJoyIgnore], a
	ld [wCurMapScript], a ; SCRIPT_VERMILIONDOCK_DEFAULT
	CheckEvent EVENT_VERMILION_DOCK_TRUCK_MOVED_RIGHT
	ld a, VERMILIONDOCK_MEW1
	jr nz, .gotMew
	ld a, VERMILIONDOCK_MEW2
.gotMew
	ldh [hSpriteIndex], a
	jp DisplayTextID ; as if the player talked to Mew: the battle starts

VermilionDockMapLoadedScript:
; After the S.S. Anne left: remove the ship, put the truck where it was
; pushed, and show Miyazawa (after the League) and Mew (after the push).
; Miyazawa: only once the player has entered the Hall of Fame
	ld a, [wNumHoFTeams]
	and a
	ld a, TOGGLE_VERMILION_DOCK_MIYAZAWA
	call VermilionDockShowObjectIfNZ
; Mew: where the truck was, once it has been pushed
	ld a, TOGGLE_VERMILION_DOCK_MEW1
	ld [wToggleableObjectIndex], a
	CheckEvent EVENT_VERMILION_DOCK_TRUCK_MOVED_RIGHT
	jr z, .hideMew1
	CheckEvent EVENT_BEAT_VERMILION_DOCK_MEW1
	jr nz, .hideMew1
	predef ShowObject
	jr .mew2
.hideMew1
	predef HideObject
.mew2
	ld a, TOGGLE_VERMILION_DOCK_MEW2
	ld [wToggleableObjectIndex], a
	CheckEvent EVENT_VERMILION_DOCK_TRUCK_MOVED_LEFT
	jr z, .hideMew2
	CheckEvent EVENT_BEAT_VERMILION_DOCK_MEW2
	jr nz, .hideMew2
	predef ShowObject
	jr VermilionDockUpdateBlocks
.hideMew2
	predef HideObject
	; fallthrough

VermilionDockUpdateBlocks:
	CheckEvent EVENT_SS_ANNE_LEFT
	ret z
	hlowcoord 5, 1, VERMILION_DOCK_WIDTH
	ld a, $1 ; water along the dock's edge (under the dock)
	ld [hli], a
	ld a, $d ; open water (under the pier, no dock edge)
	ld [hli], a
	ld [hli], a
	ld a, $1
	ld [hl], a
	hlowcoord 5, 2, VERMILION_DOCK_WIDTH
	ld a, $d ; water block
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ld a, [wNumberOfWarps]
	cp 2
	jr nz, .removedShipWarp
	dec a ; remove the warp to the S.S. Anne
	ld [wNumberOfWarps], a
.removedShipWarp
	CheckEvent EVENT_VERMILION_DOCK_TRUCK_MOVED_RIGHT
	jr z, .notMovedRight
	hlowcoord 10, 0, VERMILION_DOCK_WIDTH ; pushed one step right
	ld a, VERMILION_DOCK_TRUCK_HALF_LEFT
	ld [hli], a
	ld [hl], VERMILION_DOCK_TRUCK_HALF_RIGHT
.notMovedRight
	CheckEvent EVENT_VERMILION_DOCK_TRUCK_MOVED_LEFT
	jr z, .notMovedLeft
	hlowcoord 9, 0, VERMILION_DOCK_WIDTH ; pushed one step left
	ld a, VERMILION_DOCK_TRUCK_HALF_LEFT
	ld [hli], a
	ld [hl], VERMILION_DOCK_TRUCK_HALF_RIGHT
.notMovedLeft
; redraw the map view with the new blocks: ReplaceTileBlock redraws it
; if the block is on screen (the ship's place, or the truck's place)
	hlowcoord 8, 2, VERMILION_DOCK_WIDTH
	ld a, [hl]
	ld [wNewTileBlockID], a
	lb bc, 2, 8
	predef ReplaceTileBlock
	hlowcoord 10, 0, VERMILION_DOCK_WIDTH
	ld a, [hl]
	ld [wNewTileBlockID], a
	lb bc, 0, 10
	predef_jump ReplaceTileBlock

VermilionDockShowObjectIfNZ:
	ld [wToggleableObjectIndex], a
	jr z, .hide
	predef_jump ShowObject
.hide
	predef_jump HideObject

VermilionDockShipScript:
	CheckEventHL EVENT_STARTED_WALKING_OUT_OF_DOCK
	jr nz, .walking_out_of_dock
	CheckEventReuseHL EVENT_GOT_HM01
	ret z
	ld a, [wDestinationWarpID]
	cp $1
	ret nz
	CheckEventReuseHL EVENT_SS_ANNE_LEFT
	jp z, VermilionDockSSAnneLeavesScript
	SetEventReuseHL EVENT_STARTED_WALKING_OUT_OF_DOCK
	call Delay3
	ld hl, wStatusFlags5
	set BIT_SCRIPTED_MOVEMENT_STATE, [hl]
	ld hl, wSimulatedJoypadStatesEnd
	ld a, PAD_UP
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ld a, $3
	ld [wSimulatedJoypadStatesIndex], a
	xor a
	ld [wSpritePlayerStateData2MovementByte1], a
	ld [wOverrideSimulatedJoypadStatesMask], a
	dec a
	ld [wJoyIgnore], a
	ret
.walking_out_of_dock
	CheckEventAfterBranchReuseHL EVENT_WALKED_OUT_OF_DOCK, EVENT_STARTED_WALKING_OUT_OF_DOCK
	ret nz
	ld a, [wSimulatedJoypadStatesIndex]
	and a
	ret nz
	ld [wJoyIgnore], a
	SetEventReuseHL EVENT_WALKED_OUT_OF_DOCK
	ret

VermilionDockSSAnneLeavesScript:
	SetEventForceReuseHL EVENT_SS_ANNE_LEFT
	ld a, SFX_STOP_ALL_MUSIC
	ld [wJoyIgnore], a
	ld [wNewSoundID], a
	call PlaySound
	ld c, BANK(Music_Surfing)
	ld a, MUSIC_SURFING
	call PlayMusic
	farcall LoadSmokeTileFourTimes
	xor a
	ld [wSpritePlayerStateData1ImageIndex], a
	ld c, 120
	call DelayFrames
	ld b, HIGH(vBGMap1)
	call CopyScreenTileBufferToVRAM
	hlcoord 0, 10
	ld bc, SCREEN_WIDTH * 6
	ld a, $14 ; water tile
	call FillMemory
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	xor a
	ldh [hAutoBGTransferEnabled], a
	ld [wSSAnneSmokeDriftAmount], a
	ldh [rOBP1], a
	ld a, 88
	ld [wSSAnneSmokeX], a
	ld hl, wMapViewVRAMPointer
	ld c, [hl]
	inc hl
	ld b, [hl]
	push bc
	push hl
	ld a, SFX_SS_ANNE_HORN
	call PlaySoundWaitForCurrent
	ld a, $ff
	ld [wUpdateSpritesEnabled], a
	ld d, $0
	ld e, $8
.shift_columns_up
	ld hl, $2
	add hl, bc
	ld a, l
	ld [wMapViewVRAMPointer], a
	ld a, h
	ld [wMapViewVRAMPointer + 1], a
	push hl
	push de
	call ScheduleEastColumnRedraw
	call VermilionDock_EmitSmokePuff
	pop de
	ld b, $10
.smoke_puff_drift_loop
	call VermilionDock_AnimSmokePuffDriftRight
	ld c, $8
.delay_between_drifts
	call VermilionDock_SyncScrollWithLY
	dec c
	jr nz, .delay_between_drifts
	inc d
	dec b
	jr nz, .smoke_puff_drift_loop
	pop bc
	dec e
	jr nz, .shift_columns_up
	xor a
	ldh [rWY], a
	ldh [hWY], a
	call VermilionDock_EraseSSAnne
	ld a, $90
	ldh [hWY], a
	ld a, $1
	ld [wUpdateSpritesEnabled], a
	pop hl
	pop bc
	ld [hl], b
	dec hl
	ld [hl], c
	call LoadPlayerSpriteGraphics
	ld hl, wNumberOfWarps
	dec [hl]
	ret

VermilionDock_AnimSmokePuffDriftRight:
	push bc
	push de
	ld hl, wShadowOAMSprite04XCoord
	ld a, [wSSAnneSmokeDriftAmount]
	swap a
	ld c, a
	ld de, OBJ_SIZE
.drift_loop
	inc [hl]
	inc [hl]
	add hl, de
	dec c
	jr nz, .drift_loop
	pop de
	pop bc
	ret

VermilionDock_EmitSmokePuff:
; new smoke puff above the S.S. Anne's front smokestack
	ld a, [wSSAnneSmokeX]
	sub 16
	ld [wSSAnneSmokeX], a
	ld c, a
	ld b, 100 ; Y
	ld a, [wSSAnneSmokeDriftAmount]
	inc a
	ld [wSSAnneSmokeDriftAmount], a
	ld a, $1
	ld de, VermilionDockOAMBlock
	call WriteOAMBlock
	ret

VermilionDockOAMBlock:
; tile ID, attributes
	db $fc, OAM_PAL1
	db $fd, OAM_PAL1
	db $fe, OAM_PAL1
	db $ff, OAM_PAL1

VermilionDock_SyncScrollWithLY:
	ld h, d
	ld l, $50
	call .sync_scroll_ly
	ld h, $0
	ld l, $80
.sync_scroll_ly
	ldh a, [rLY]
	cp l
	jr nz, .sync_scroll_ly
	ld a, h
	ldh [rSCX], a
.wait_for_ly_match
	ldh a, [rLY]
	cp h
	jr z, .wait_for_ly_match
	ret

VermilionDock_EraseSSAnne:
; Fill the area the S.S. Anne occupies in BG map 0 with water tiles.
	ld hl, wVermilionDockTileMapBuffer
	ld bc, wVermilionDockTileMapBufferEnd - wVermilionDockTileMapBuffer
	ld a, $14 ; water tile
	call FillMemory
	hlbgcoord 0, 10
	ld de, wVermilionDockTileMapBuffer
	lb bc, BANK(wVermilionDockTileMapBuffer), 12
	call CopyVideoData

; Replace the blocks of the lower half of the ship with water blocks. This
; leaves the upper half alone, but that doesn't matter because replacing any of
; the blocks is unnecessary because the blocks the ship occupies are south of
; the player and won't be redrawn when the player automatically walks north and
; exits the map. This code could be removed without affecting anything.
	hlowcoord 5, 2, VERMILION_DOCK_WIDTH
	ld a, $d ; water block
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hl], a

	ld a, SFX_SS_ANNE_HORN
	call PlaySound
	ld c, 120
	call DelayFrames
	ret

VermilionDock_TextPointers:
	def_text_pointers
	dw_const VermilionDockUnusedText,   TEXT_VERMILIONDOCK_UNUSED
	dw_const VermilionDockMiyazawaText, TEXT_VERMILIONDOCK_MIYAZAWA
	dw_const VermilionDockMew1Text,     TEXT_VERMILIONDOCK_MEW1
	dw_const VermilionDockMew2Text,     TEXT_VERMILIONDOCK_MEW2
	dw_const VermilionDockTruckText,    TEXT_VERMILIONDOCK_TRUCK

VermilionDockTrainerHeaders:
	def_trainers
MiyazawaTrainerHeader:
	trainer EVENT_BEAT_MIYAZAWA, 0, VermilionDockMiyazawaBattleText, VermilionDockMiyazawaEndBattleText, VermilionDockMiyazawaAfterBattleText
Mew1TrainerHeader:
	trainer EVENT_BEAT_VERMILION_DOCK_MEW1, 0, VermilionDockMewBattleText, VermilionDockMewBattleText, VermilionDockMewBattleText
Mew2TrainerHeader:
	trainer EVENT_BEAT_VERMILION_DOCK_MEW2, 0, VermilionDockMewBattleText, VermilionDockMewBattleText, VermilionDockMewBattleText
	db -1 ; end

VermilionDockMiyazawaText:
	text_asm
	ld hl, MiyazawaTrainerHeader
	jr VermilionDockTalkToTrainer

VermilionDockMew1Text:
	text_asm
	ld hl, Mew1TrainerHeader
	jr VermilionDockTalkToTrainer

VermilionDockMew2Text:
	text_asm
	ld hl, Mew2TrainerHeader
VermilionDockTalkToTrainer:
	call TalkToTrainer
	ld a, [wCurMapScript]
	ld [wVermilionDockCurScript], a
	jp TextScriptEnd

VermilionDockMiyazawaBattleText:
	text_far _VermilionDockMiyazawaBattleText
	text_end

VermilionDockMiyazawaEndBattleText:
	text_far _VermilionDockMiyazawaEndBattleText
	text_end

VermilionDockMiyazawaAfterBattleText:
	text_far _VermilionDockMiyazawaAfterBattleText
	text_end

VermilionDockMewBattleText:
	text_far _VermilionDockMewBattleText
	text_asm
	ld a, MEW
	call PlayCry
	call WaitForSoundToFinish
	jp TextScriptEnd

VermilionDockTruckText:
; Once Miyazawa is beaten, the truck can be pushed aside with Strength,
; from its left or right side, to reveal Mew.
	text_asm
	ld hl, .OldTruckText
	CheckEitherEventSet EVENT_VERMILION_DOCK_TRUCK_MOVED_LEFT, EVENT_VERMILION_DOCK_TRUCK_MOVED_RIGHT
	jr nz, .print ; already pushed
	CheckEvent EVENT_BEAT_MIYAZAWA
	jr z, .print
	ld hl, .NeedStrengthText
	ld a, [wStatusFlags1]
	bit BIT_STRENGTH_ACTIVE, a
	jr z, .print
	ld a, [wSpritePlayerStateData1FacingDirection]
	cp SPRITE_FACING_RIGHT
	jr z, .pushRight
	cp SPRITE_FACING_LEFT
	jr z, .pushLeft
	ld hl, .PushFromSideText
.print
	call PrintText
	jp TextScriptEnd

.pushRight
	SetEvent EVENT_VERMILION_DOCK_TRUCK_MOVED_RIGHT
	jr .pushed
.pushLeft
	SetEvent EVENT_VERMILION_DOCK_TRUCK_MOVED_LEFT
.pushed
	ld hl, .PushedTruckText
	call PrintText
	ld a, SCRIPT_VERMILIONDOCK_PUSH_TRUCK
	ld [wVermilionDockCurScript], a
	jp TextScriptEnd

.OldTruckText:
	text_far _VermilionDockOldTruckText
	text_end

.NeedStrengthText:
	text_far _VermilionDockTruckNeedStrengthText
	text_end

.PushFromSideText:
	text_far _VermilionDockTruckPushFromSideText
	text_end

.PushedTruckText:
	text_far _VermilionDockPushedTruckText
	text_end


VermilionDockUnusedText:
	text_far _VermilionDockUnusedText
	text_end
