; After the first Hall of Fame, gym leaders can be fought again.
; [wGymLeaderNo] = gym leader number (1-8), set by the gym's text script.
; Their team is picked by ReadTrainer (see read_trainer_party.asm).
GymLeaderRematch::
	ld a, [wGymLeaderNo]
	push af
	ld hl, GymLeaderRematchText
	call PrintText
	ld hl, wStatusFlags3
	set BIT_TALKED_TO_TRAINER, [hl]
	set BIT_PRINT_END_BATTLE_TEXT, [hl]
	ld hl, GymLeaderRematchEndText
	ld de, GymLeaderRematchEndText
	call SaveEndBattleTextPointers
	ldh a, [hSpriteIndex]
	ld [wSpriteIndex], a
	call EngageMapTrainer
	call InitBattleEnemyParameters
	pop af
	ld [wGymLeaderNo], a
	xor a
	ldh [hJoyHeld], a
	ret

GymLeaderRematchText:
	text_far _GymLeaderRematchText
	text_end

GymLeaderRematchEndText:
	text_far _GymLeaderRematchEndText
	text_end
