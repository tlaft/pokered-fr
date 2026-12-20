; Pokémon Reverse: the following PIKACHU (outside of VBlank; see follower_oam.asm)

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
; under the player: it comes out with the next step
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
	farcall FollowerGetPikachu
	ret c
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
	farcall FollowerGetPikachu
	ld a, [wFollowerIcon] ; party index of the following PIKACHU
	ld hl, wPartyMonNicks
	call GetPartyMonName
	ld hl, .NameText
	call PrintText
	ld a, PIKACHU ; Pokémon Reverse: PIKACHU's cry in both modes
	ld b, a
	CheckEvent EVENT_REVERSE_MODE_OFF
	ld a, b
	jr nz, .gotCry
	ld a, RAICHU ; shown (and heard) as PIKACHU
.gotCry
	call PlayCry
	jp WaitForSoundToFinish

.NameText:
	text_ram wNameBuffer
	text ": Pika!"
	done


LoadSurfingPlayerSprite::
; Pokémon Reverse: with a PIKACHU in the party (not fainted), the player surfs
; on PIKACHU, with its sprite from Pokémon Yellow (instead of SEEL)
	farcall FollowerGetPikachu
	ld hl, vNPCSprites
	ld de, SeelSprite
	jp c, LoadPlayerSpriteGraphicsCommon
	ld de, SurfingPikachuSprite
	ld b, BANK(SurfingPikachuSprite)
	jp LoadPlayerSpriteGraphicsFromBank
