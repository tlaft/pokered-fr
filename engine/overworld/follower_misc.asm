; Pokémon Reverse: the following Pokémon (outside of VBlank; see follower_oam.asm)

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
	farcall FollowerGetMon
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
; its name and its cry
	farcall FollowerGetMon
	ld a, [wFollowerIcon]
	ld hl, wPartyMonNicks
	call GetPartyMonName
	ld hl, .NameText
	ld a, [wFollowerDexNum]
	cp DEX_PIKACHU
	jr nz, .gotText
	ld hl, .PikachuText
.gotText
	call PrintText
	ld a, [wFollowerSpecies]
	call PlayCry
	jp WaitForSoundToFinish

.NameText:
	text_ram wNameBuffer
	text " !"
	done

.PikachuText:
	text_ram wNameBuffer
	text ": Pika!"
	done


LoadSurfingPlayerSprite::
; Pokémon Reverse: with a PIKACHU in the party (not fainted), the player surfs
; on PIKACHU, with its sprite from Pokémon Yellow (instead of SEEL)
	call FollowerGetPikachu
	ld hl, vNPCSprites
	ld de, SeelSprite
	jp c, LoadPlayerSpriteGraphicsCommon
	ld de, SurfingPikachuSprite
	ld b, BANK(SurfingPikachuSprite)
	jp LoadPlayerSpriteGraphicsFromBank

FollowerGetPikachu:
; is there a PIKACHU that has not fainted in the party? (to SURF on it)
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
	and a
	ret
.none
	scf
	ret
