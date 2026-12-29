; Pokémon Reverse: JESSIE, JAMES and MIAOUSS, at the places where they are
; in Pokémon Yellow (Mt. Moon B2F, Rocket Hideout B4F, Pokémon Tower 7F and
; Silph Co. 11F).
;
; They stand there until the player steps on one of the trigger tiles of the
; map: they talk, then fight (OPP_ROCKET, parties 42 to 45). Once beaten, they
; blast off and stay hidden (see JessieJamesIsHidden in toggleable_objects.asm,
; which hides them as long as the map's EVENT_BEAT_*_JESSIE_JAMES is set).
;
; Each map's script calls JessieJamesCheckTrigger in its default script and,
; if it returns carry, switches to a script that calls JessieJamesAfterBattle.

	const_def
	const JESSIE_JAMES_MT_MOON        ; 0
	const JESSIE_JAMES_ROCKET_HIDEOUT ; 1
	const JESSIE_JAMES_POKEMON_TOWER  ; 2
	const JESSIE_JAMES_SILPH_CO       ; 3

DEF JESSIE_JAMES_FIRST_PARTY EQU 42 ; Rocket parties

MACRO jessie_james_encounter
; map, trigger coords, event when beaten, intro text
	db \1
	dw \2
	dw wEventFlags + (\3) / 8
	db 1 << ((\3) % 8)
	dw \4
ENDM
DEF JESSIE_JAMES_ENCOUNTER_SIZE EQU 8

JessieJamesEncounters:
	jessie_james_encounter MT_MOON_B2F,        .MtMoonCoords,        EVENT_BEAT_MT_MOON_B2F_JESSIE_JAMES,        JessieJamesMtMoonText
	jessie_james_encounter ROCKET_HIDEOUT_B4F, .RocketHideoutCoords, EVENT_BEAT_ROCKET_HIDEOUT_B4F_JESSIE_JAMES, JessieJamesRocketHideoutText
	jessie_james_encounter POKEMON_TOWER_7F,   .PokemonTowerCoords,  EVENT_BEAT_POKEMON_TOWER_7F_JESSIE_JAMES,   JessieJamesPokemonTowerText
	jessie_james_encounter SILPH_CO_11F,       .SilphCoCoords,       EVENT_BEAT_SILPH_CO_11F_JESSIE_JAMES,       JessieJamesSilphCoText
	db -1 ; end

.MtMoonCoords:
; JESSIE and JAMES at (9, 3) and (9, 4), in the corridor to the exit
	dbmapcoord  8,  2
	dbmapcoord  8,  3
	dbmapcoord  8,  4
	dbmapcoord 10,  2
	dbmapcoord 10,  3
	dbmapcoord 10,  4
	db -1 ; end

.RocketHideoutCoords:
; JESSIE and JAMES at (24, 10) and (25, 10), at the door of GIOVANNI's room
	dbmapcoord 24, 11
	dbmapcoord 25, 11
	dbmapcoord 24, 12
	dbmapcoord 25, 12
	db -1 ; end

.PokemonTowerCoords:
; JESSIE and JAMES at (10, 8) and (11, 8), on the way to MR.FUJI
	dbmapcoord  9,  9
	dbmapcoord 10,  9
	dbmapcoord 11,  9
	dbmapcoord  9, 10
	dbmapcoord 10, 10
	dbmapcoord 11, 10
	dbmapcoord 12, 10
	db -1 ; end

.SilphCoCoords:
; JESSIE and JAMES at (3, 8) and (2, 8), in the west corridor
	dbmapcoord  1,  6
	dbmapcoord  2,  6
	dbmapcoord  3,  6
	dbmapcoord  1, 10
	dbmapcoord  2, 10
	dbmapcoord  3, 10
	db -1 ; end

; hl = encounter entry of the current map (carry), or no carry
JessieJamesGetEncounter:
	ld hl, JessieJamesEncounters
	ld c, 0
.loop
	ld a, [hl]
	cp -1
	jr z, .none
	ld b, a
	ld a, [wCurMap]
	cp b
	jr z, .found
	ld de, JESSIE_JAMES_ENCOUNTER_SIZE
	add hl, de
	inc c
	jr .loop
.found
	scf
	ret
.none
	and a
	ret

; returns nz if the encounter at hl is beaten
JessieJamesIsBeaten:
	push hl
	inc hl
	inc hl
	inc hl
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [de]
	and [hl]
	pop hl
	ret

; Called by the map's default script: carry if the battle starts.
JessieJamesCheckTrigger::
	call JessieJamesGetEncounter
	ret nc
	call JessieJamesIsBeaten
	jr nz, .no
	push bc ; c = encounter number
	push hl
	inc hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call ArePlayerCoordsInArray
	pop hl
	pop bc
	jr nc, .no
	xor a
	ldh [hJoyHeld], a
	ld a, SFX_STOP_ALL_MUSIC
	call PlaySound
	ld c, BANK(Music_MeetEvilTrainer)
	ld a, MUSIC_MEET_EVIL_TRAINER
	call PlayMusic
	scf
	ret
.no
	and a
	ret

; Called by the map's script after the intro text: starts the battle.
JessieJamesStartBattle::
	call JessieJamesGetEncounter
	ret nc
	push bc
	ld hl, wStatusFlags3
	set BIT_TALKED_TO_TRAINER, [hl]
	set BIT_PRINT_END_BATTLE_TEXT, [hl]
	ld hl, JessieJamesEndBattleText
	ld de, JessieJamesEndBattleText
	call SaveEndBattleTextPointers
	ld a, OPP_ROCKET
	ld [wCurOpponent], a
	pop bc
	ld a, c
	add JESSIE_JAMES_FIRST_PARTY
	ld [wTrainerNo], a
	xor a
	ldh [hJoyHeld], a
	ld [wJoyIgnore], a
	ret

; Called by the map's script after the battle (not after a lost battle),
; once it has shown JessieJamesBlastOffText.
JessieJamesAfterBattle::
	call JessieJamesGetEncounter
	ret nc
	push hl
	call GBFadeOutToBlack
; set the map's EVENT_BEAT_*_JESSIE_JAMES: they are hidden from now on
	pop hl
	inc hl
	inc hl
	inc hl
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [de]
	or [hl]
	ld [de], a
	call UpdateSprites
	call Delay3
	call GBFadeInFromBlack
	call PlayDefaultMusic
	xor a
	ldh [hJoyHeld], a
	ld [wJoyIgnore], a
	ret

; Called by IsObjectHidden for objects that are not toggleable: JESSIE and
; JAMES are hidden once beaten. Sets [hIsToggleableObjectOff].
JessieJamesIsHidden::
	call JessieJamesGetEncounter
	jr nc, .visible
	call JessieJamesIsBeaten
	jr z, .visible
	ld hl, JessieJamesObjects
	ld b, 0
	sla c
	add hl, bc
	ldh a, [hCurrentSpriteOffset]
	swap a
	ld b, a
	ld a, [hli]
	cp b
	jr z, .hidden
	ld a, [hl]
	cp b
	jr z, .hidden
.visible
	xor a
	ldh [hIsToggleableObjectOff], a
	ret
.hidden
	ld a, 1
	ldh [hIsToggleableObjectOff], a
	ret

; same order as JessieJamesEncounters
JessieJamesObjects:
	db MTMOONB2F_JESSIE,        MTMOONB2F_JAMES
	db ROCKETHIDEOUTB4F_JESSIE, ROCKETHIDEOUTB4F_JAMES
	db POKEMONTOWER7F_JESSIE,   POKEMONTOWER7F_JAMES
	db SILPHCO11F_JESSIE,       SILPHCO11F_JAMES

JessieJamesMtMoonText::
	text "JESSIE: Halte-là!"

	para "Ce fossile est à"
	line "la TEAM ROCKET!"

	para "JAMES: Rends-le,"
	line "ou prépare-toi"
	cont "à te battre!"

	para "MIAOUSS: Ouais,"
	line "c'est ça!"
	done

JessieJamesRocketHideoutText::
	text "JESSIE: Encore"
	line "toi, le morveux?"

	para "JAMES: Tu ne"
	line "verras pas notre"
	cont "chef!"

	para "MIAOUSS: On va"
	line "t'arrêter ici!"
	done

JessieJamesPokemonTowerText::
	text "JESSIE: Tiens,"
	line "tiens! Le gamin"
	cont "est de retour!"

	para "JAMES: Le vieux"
	line "FUJI reste avec"
	cont "nous!"

	para "MIAOUSS: Et toi,"
	line "tu dégages!"
	done

JessieJamesSilphCoText::
	text "JESSIE: Tu ne"
	line "passeras pas!"

	para "JAMES: SYLPHE"
	line "SARL est à nous!"

	para "MIAOUSS: Cette"
	line "fois, on gagne!"
	done

JessieJamesEndBattleText:
	text "Quoi?!"
	line "Encore battus"
	cont "par un gamin?"
	prompt

JessieJamesBlastOffText::
	text "JESSIE: On s'en"
	line "souviendra!"

	para "JAMES: La TEAM"
	line "ROCKET s'envole"
	cont "vers d'autres"
	cont "cieux!"

	para "MIAOUSS: Miaouss,"
	line "oui, la guerre!"
	done

JessieJamesTalkText::
	text "Hé hé hé..."
	done
