DEF __move_choices__ = 0

MACRO move_choices
	IF _NARG
		db \# ; all args
	ENDC
	db 0 ; end
	DEF __move_choices__ += 1
ENDM

; move choice modification methods that are applied for each trainer class
; All trainers use 1 (no status move on a mon that already has a status)
; and 4 (rewritten: the move that should do the most damage, or a useful
; status move). 2 makes the AI waste turns on stat-boosting moves, and 3
; is replaced by the more accurate 4.
TrainerClassMoveChoiceModifications:
	move_choices 1, 4    ; YOUNGSTER
	move_choices 1, 4    ; BUG CATCHER
	move_choices 1, 4    ; LASS
	move_choices 1, 4    ; SAILOR
	move_choices 1, 4    ; JR_TRAINER_M
	move_choices 1, 4    ; JR_TRAINER_F
	move_choices 1, 4    ; POKEMANIAC
	move_choices 1, 4    ; SUPER_NERD
	move_choices 1, 4    ; HIKER
	move_choices 1, 4    ; BIKER
	move_choices 1, 4    ; BURGLAR
	move_choices 1, 4    ; ENGINEER
	move_choices 1, 4    ; UNUSED_JUGGLER
	move_choices 1, 4    ; FISHER
	move_choices 1, 4    ; SWIMMER
	move_choices 1, 4    ; CUE_BALL
	move_choices 1, 4    ; GAMBLER
	move_choices 1, 4    ; BEAUTY
	move_choices 1, 4    ; PSYCHIC_TR
	move_choices 1, 4    ; ROCKER
	move_choices 1, 4    ; JUGGLER
	move_choices 1, 4    ; TAMER
	move_choices 1, 4    ; BIRD_KEEPER
	move_choices 1, 4    ; BLACKBELT
	move_choices 1, 4    ; RIVAL1
	move_choices 1, 4    ; PROF_OAK
	move_choices 1, 4    ; CHIEF
	move_choices 1, 4    ; SCIENTIST
	move_choices 1, 4    ; GIOVANNI
	move_choices 1, 4    ; ROCKET
	move_choices 1, 4    ; COOLTRAINER_M
	move_choices 1, 4    ; COOLTRAINER_F
	move_choices 1, 4    ; BRUNO
	move_choices 1, 4    ; BROCK
	move_choices 1, 4    ; MISTY
	move_choices 1, 4    ; LT_SURGE
	move_choices 1, 4    ; ERIKA
	move_choices 1, 4    ; KOGA
	move_choices 1, 4    ; BLAINE
	move_choices 1, 4    ; SABRINA
	move_choices 1, 4    ; GENTLEMAN
	move_choices 1, 4    ; RIVAL2
	move_choices 1, 4    ; RIVAL3
	move_choices 1, 4    ; LORELEI
	move_choices 1, 4    ; CHANNELER
	move_choices 1, 4    ; AGATHA
	move_choices 1, 4    ; LANCE
	assert __move_choices__ == NUM_TRAINERS, \
		"TrainerClassMoveChoiceModifications: expected {d:NUM_TRAINERS} entries, got {d:__move_choices__}"
