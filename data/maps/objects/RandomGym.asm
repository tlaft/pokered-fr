	object_const_def
	const_export RANDOMGYM_GIOVANNI

RandomGym_Object:
	db $a ; border block

	def_warp_events
	warp_event  2,  7, LAST_MAP, 5
	warp_event  3,  7, LAST_MAP, 5

	def_bg_events

	def_object_events
	object_event  5,  3, SPRITE_GIOVANNI, STAY, LEFT, TEXT_RANDOMGYM_GIOVANNI, OPP_GIOVANNI, 3

	def_warps_to RANDOM_GYM
