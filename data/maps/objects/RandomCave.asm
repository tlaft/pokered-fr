	object_const_def
	const_export RANDOMCAVE_HIKER
	const_export RANDOMCAVE_SUPER_NERD
	const_export RANDOMCAVE_ROCKET

RandomCave_Object:
	db $3 ; border block

	def_warp_events
	warp_event  6, 13, LAST_MAP, 8
	warp_event  7, 13, LAST_MAP, 8

	def_bg_events

	def_object_events
	object_event  2,  2, SPRITE_HIKER, STAY, DOWN, TEXT_RANDOMCAVE_HIKER, OPP_HIKER, 1
	object_event  4,  2, SPRITE_SUPER_NERD, STAY, LEFT, TEXT_RANDOMCAVE_SUPER_NERD, OPP_SUPER_NERD, 1
	object_event 10,  2, SPRITE_ROCKET, STAY, RIGHT, TEXT_RANDOMCAVE_ROCKET, OPP_ROCKET, 1

	def_warps_to RANDOM_CAVE
