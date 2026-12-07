	object_const_def
	const_export RANDOMCITY_YOUNGSTER
	const_export RANDOMCITY_COOLTRAINER_M
	const_export RANDOMCITY_GIRL
	const_export RANDOMCITY_GAMBLER
	const_export RANDOMCITY_FISHER
	const_export RANDOMCITY_NPC1
	const_export RANDOMCITY_NPC2

RandomCity_Object:
	db $f ; border block

	def_warp_events
	warp_event  2,  3, VERMILION_CITY, 11 ; exit door (fixed)
	warp_event  5,  1, VERMILION_CITY, 11 ; unused (in the trees)
	warp_event  7,  1, VERMILION_CITY, 11 ; unused
	warp_event  9,  1, VERMILION_CITY, 11 ; unused
	warp_event  1,  1, RANDOM_GYM, 1 ; GIOVANNI's house door, moved at random (warp 5)
	warp_event 11,  1, VERMILION_CITY, 11 ; unused
	warp_event  3,  1, PEWTER_POKECENTER, 1 ; POKECENTER door, moved at random (warp 7)
	warp_event 12,  1, RANDOM_CAVE, 1 ; cave entrance, moved at random (warp 8)

	def_bg_events
	bg_event  5,  3, TEXT_RANDOMCITY_SIGN

	def_object_events
	object_event  4,  8, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_RANDOMCITY_YOUNGSTER, OPP_YOUNGSTER, 1
	object_event  6,  8, SPRITE_COOLTRAINER_M, STAY, LEFT, TEXT_RANDOMCITY_COOLTRAINER_M, OPP_JR_TRAINER_M, 1
	object_event  8,  8, SPRITE_GIRL, STAY, RIGHT, TEXT_RANDOMCITY_GIRL, OPP_LASS, 1
	object_event 10,  8, SPRITE_GAMBLER, STAY, UP, TEXT_RANDOMCITY_GAMBLER, OPP_GAMBLER, 1
	object_event 12,  8, SPRITE_FISHER, STAY, DOWN, TEXT_RANDOMCITY_FISHER, OPP_FISHER, 1
	object_event 14,  8, SPRITE_GIRL, STAY, DOWN, TEXT_RANDOMCITY_NPC1
	object_event 16,  8, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_RANDOMCITY_NPC2

	def_warps_to RANDOM_CITY
