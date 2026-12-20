	object_const_def
	const_export RANDOMGATE_GUARD

RandomGate_Object:
	db $a ; border block

	def_warp_events
	warp_event  3,  5, VERMILION_CITY, 10
	warp_event  4,  5, VERMILION_CITY, 10
	warp_event  3,  0, RANDOM_CITY, 1
	warp_event  4,  0, RANDOM_CITY, 1

	def_bg_events

	def_object_events
	object_event  1,  3, SPRITE_GUARD, STAY, RIGHT, TEXT_RANDOMGATE_GUARD

	def_warps_to RANDOM_GATE
