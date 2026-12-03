; Pokémon Reverse: after the Hall of Fame, Prof. Oak can be fought in his lab
; with his original (unused) team from Red/Blue: TAUROS 66, EXEGGUTOR 67,
; ARCANINE 68, the starter that beats the player's 69 and GYARADOS 70.
; Returns carry if the battle was accepted.
ProfOakBattle::
	ld hl, .ChallengeText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .refused
	ld hl, .AcceptedText
	call PrintText
	ld hl, .DefeatedText
	ld de, .WonText
	call SaveEndBattleTextPointers
	ld hl, wStatusFlags3
	set BIT_TALKED_TO_TRAINER, [hl]
	set BIT_PRINT_END_BATTLE_TEXT, [hl]
	ld a, OPP_PROF_OAK
	ld [wCurOpponent], a
; same choice as the rival: Oak has the starter strong against the player's
	ld a, [wRivalStarter]
	cp STARTER2
	ld a, 1 ; BLASTOISE
	jr z, .gotTeam
	ld a, [wRivalStarter]
	cp STARTER3
	ld a, 2 ; VENUSAUR
	jr z, .gotTeam
	ld a, 3 ; CHARIZARD
.gotTeam
	ld [wTrainerNo], a
	scf
	ret
.refused ; Oak rates the Pokédex instead
	and a
	ret

.ChallengeText:
	text_far _OaksLabOakChallengeText
	text_end

.AcceptedText:
	text_far _OaksLabOakAcceptedText
	text_end

.DefeatedText:
	text_far _OaksLabOakDefeatedText
	text_end

.WonText:
	text_far _OaksLabOakWonText
	text_end
