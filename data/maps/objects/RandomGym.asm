	object_const_def
	const_export RANDOMGYM_COOLTRAINER_M
	const_export RANDOMGYM_COOLTRAINER_F
	const_export RANDOMGYM_LEADER
	const_export RANDOMGYM_GYM_GUIDE

RandomGym_Object:
	db $3 ; border block

	def_warp_events
	warp_event  4, 17, LAST_MAP, 5
	warp_event  5, 17, LAST_MAP, 5

	def_bg_events

	def_object_events
	; the room, the trainers' places and the leader are drawn at random
	; (RandomGymGenerate)
	object_event  2,  5, SPRITE_COOLTRAINER_M, STAY, RIGHT, TEXT_RANDOMGYM_COOLTRAINER_M, OPP_COOLTRAINER_M, 1
	object_event  6,  9, SPRITE_COOLTRAINER_F, STAY, LEFT, TEXT_RANDOMGYM_COOLTRAINER_F, OPP_COOLTRAINER_F, 1
	object_event  4,  2, SPRITE_SUPER_NERD, STAY, DOWN, TEXT_RANDOMGYM_LEADER, OPP_BROCK, 1
	object_event  8, 14, SPRITE_GYM_GUIDE, STAY, DOWN, TEXT_RANDOMGYM_GYM_GUIDE

	def_warps_to RANDOM_GYM
