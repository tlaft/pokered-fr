ReadTrainer:

; don't change any moves in a link battle
	ld a, [wLinkState]
	and a
	ret nz

; set [wEnemyPartyCount] to 0, [wEnemyPartySpecies] to FF
; XXX first is total enemy pokemon?
; XXX second is species of first pokemon?
	ld hl, wEnemyPartyCount
	xor a
	ld [hli], a
	dec a
	ld [hl], a

; Pokémon Reverse: random teams in RANDOM CITY
	ld a, [wCurMap]
	cp RANDOM_CITY
	jr z, .randomCity
	cp RANDOM_CAVE
	jr nz, .notRandomCity
.randomCity
	farcall RandomCityTrainerParty
	jp .FinishUp
.notRandomCity

; after the first Hall of Fame, the Elite Four, the Champion and the gym
; leaders pick a random team of level 100 Pokémon in their first stage
	ld a, [wNumHoFTeams]
	and a
	jp z, .notLeagueRematch
	ld a, [wCurOpponent]
	sub OPP_ID_OFFSET
	ld b, a
	ld hl, .leagueRematchPools
.findPool
	ld a, [hli]
	cp -1
	jp z, .notLeagueRematch
	cp b
	jr z, .foundPool
	ld e, [hl]
	inc hl
	ld d, 0
	add hl, de
	jr .findPool
.foundPool
; the Elite Four and the Champion only pick these teams once the Pokédex
; is complete (all Pokémon but Mew caught); gym leaders right after the
; first Hall of Fame
	push hl
	push bc
	ld a, b
	ld hl, .eliteFourClasses
	ld de, 1
	call IsInArray
	jr nc, .leagueUnlocked
	ld hl, wPokedexOwned
	ld b, wPokedexOwnedEnd - wPokedexOwned
	call CountSetBits
	ld a, [wNumSetBits]
	cp NUM_POKEMON - 1 ; discount Mew, like the diploma
	jr nc, .leagueUnlocked
	pop bc
	pop hl
	jp .notLeagueRematch
.leagueUnlocked
	pop bc
	pop hl
	ld a, 100
	ld [wCurEnemyLevel], a
	ld d, PARTY_LENGTH
	ld a, b
	cp RIVAL3
	jr nz, .gotTeamSize
	dec d ; the Champion's last Pokémon is his starter
.gotTeamSize
	ld a, [hli]
	ld c, a ; pool size, hl = pool
.leagueMonLoop
	ld a, [wEnemyPartyCount]
	cp d
	jr nc, .leagueTeamDone
.pickLeagueMon
	call Random
.modulo
	cp c
	jr c, .gotPoolIndex
	sub c
	jr .modulo
.gotPoolIndex
	push hl
	add l
	ld l, a
	jr nc, .noCarry
	inc h
.noCarry
	ld a, [hl]
	pop hl
; pick again if it is already in the team
	push hl
	ld e, a
	ld hl, wEnemyPartySpecies
.checkDuplicate
	ld a, [hli]
	cp $ff
	jr z, .notDuplicate
	cp e
	jr nz, .checkDuplicate
	pop hl
	jr .pickLeagueMon
.notDuplicate
	pop hl
	ld a, e
	push hl
	push bc
	push de
	call .addLeagueMon
	pop de
	pop bc
	pop hl
	jr .leagueMonLoop
.leagueTeamDone
	ld a, b
	cp RIVAL3
	jp nz, .FinishUp
	ld a, [wRivalStarter]
	ld b, CHARIZARD
	cp STARTER1
	jr z, .gotRivalStarter
	ld b, BLASTOISE
	cp STARTER2
	jr z, .gotRivalStarter
	ld b, VENUSAUR
.gotRivalStarter
	ld a, b
	call .addLeagueMon
	jp .FinishUp
.addLeagueMon
	ld [wCurPartySpecies], a
	ld a, ENEMY_PARTY_DATA
	ld [wMonDataLocation], a
	jp AddPartyMon

; 2nd League: each member picks 6 Pokémon (the Champion 5 + his starter)
; at random from the first stage of the strongest lines of his types
.eliteFourClasses:
	db LORELEI, BRUNO, AGATHA, LANCE, RIVAL3, -1

.leagueRematchPools:
	db LORELEI, 8
	db CLOYSTER, STARMIE, DEWGONG, LAPRAS, JYNX, POLIWRATH, BLASTOISE, SEADRA
	db BRUNO, 9
	db MACHAMP, PRIMEAPE, HITMONLEE, HITMONCHAN, GOLEM, RHYDON, OMASTAR, KABUTOPS, AERODACTYL
	db AGATHA, 8
	db GENGAR, WEEZING, MUK, ARBOK, NIDOQUEEN, NIDOKING, GOLBAT, TENTACRUEL
	db LANCE, 7
	db DRAGONITE, CHARIZARD, PIDGEOT, FEAROW, DODRIO, AERODACTYL, LAPRAS
	db RIVAL3, 8
	db PIDGEOT, ALAKAZAM, RHYDON, ARCANINE, EXEGGUTOR, SNORLAX, LAPRAS, DRAGONITE
; gym leader rematches
	db BROCK, 9
	db GOLEM, ONIX, RHYDON, OMASTAR, KABUTOPS, AERODACTYL, SANDSLASH, DUGTRIO, MAROWAK
	db MISTY, 8
	db STARMIE, CLOYSTER, LAPRAS, BLASTOISE, POLIWRATH, DEWGONG, SEADRA, GOLDUCK
	db LT_SURGE, 6
	db RAICHU, ELECTRODE, MAGNETON, ELECTABUZZ, EEVEE, ZAPDOS
	db ERIKA, 6
	db VENUSAUR, VILEPLUME, VICTREEBEL, EXEGGUTOR, TANGELA, PARASECT
	db KOGA, 10
	db GENGAR, WEEZING, MUK, ARBOK, NIDOQUEEN, NIDOKING, GOLBAT, TENTACRUEL, VENOMOTH, BEEDRILL
	db SABRINA, 7
	db ALAKAZAM, HYPNO, SLOWBRO, EXEGGUTOR, MR_MIME, JYNX, STARMIE
	db BLAINE, 6
	db CHARIZARD, NINETALES, ARCANINE, RAPIDASH, MAGMAR, EEVEE
	db GIOVANNI, 8
	db RHYDON, GOLEM, DUGTRIO, SANDSLASH, MAROWAK, NIDOKING, NIDOQUEEN, ONIX
	db -1 ; end

.notLeagueRematch
; get the pointer to trainer data for this class
	ld a, [wCurOpponent]
	sub OPP_ID_OFFSET + 1 ; convert value from pokemon to trainer
	add a
	ld hl, TrainerDataPointers
	ld c, a
	ld b, 0
	add hl, bc ; hl points to trainer class
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wTrainerNo]
	ld b, a
; At this point b contains the trainer number,
; and hl points to the trainer class.
; Our next task is to iterate through the trainers,
; decrementing b each time, until we get to the right one.
.CheckNextTrainer
	dec b
	jr z, .IterateTrainer
.SkipTrainer
	ld a, [hli]
	and a
	jr nz, .SkipTrainer
	jr .CheckNextTrainer

; if the first byte of trainer data is FF,
; - each pokemon has a specific level
;      (as opposed to the whole team being of the same level)
; - if [wLoneAttackNo] != 0, one pokemon on the team has a special move
; else the first byte is the level of every pokemon on the team
.IterateTrainer
; Pokémon Reverse: if the trainer's strongest Pokémon is below the player's
; strongest one, the whole team goes up by the difference (d)
	call .GetLevelBoost
	ld a, [hli]
	cp $FF ; is the trainer special?
	jr z, .SpecialTrainer ; if so, check for special moves
	call .AddLevelBoost
	ld [wCurEnemyLevel], a
.LoopTrainerData
	ld a, [hli]
	and a ; have we reached the end of the trainer data?
	jp z, .FinishUp
	ld [wCurPartySpecies], a
	ld a, ENEMY_PARTY_DATA
	ld [wMonDataLocation], a
	push hl
	call AddPartyMon
	pop hl
	jr .LoopTrainerData
.SpecialTrainer
; if this code is being run:
; - each pokemon has a specific level
;      (as opposed to the whole team being of the same level)
; - if [wLoneAttackNo] != 0, one pokemon on the team has a special move
	ld a, [hli]
	and a ; have we reached the end of the trainer data?
	jr z, .AddLoneMove
	call .AddLevelBoost
	ld [wCurEnemyLevel], a
	ld a, [hli]
	ld [wCurPartySpecies], a
	ld a, ENEMY_PARTY_DATA
	ld [wMonDataLocation], a
	push hl
	push de
	call AddPartyMon
	pop de
	pop hl
	jr .SpecialTrainer
.AddLoneMove
; does the trainer have a single monster with a different move?
	ld a, [wLoneAttackNo] ; Brock is 01, Misty is 02, Erika is 04, etc
	and a
	jr z, .AddTeamMove
	dec a
	add a
	ld c, a
	ld b, 0
	ld hl, LoneMoves
	add hl, bc
	ld a, [hli]
	ld d, [hl]
	ld hl, wEnemyMon1Moves + 2
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	ld [hl], d
	jr .FinishUp
.AddTeamMove
; check if our trainer's team has special moves

; get trainer class number
	ld a, [wCurOpponent]
	sub OPP_ID_OFFSET
	ld b, a
	ld hl, TeamMoves

; iterate through entries in TeamMoves, checking each for our trainer class
.IterateTeamMoves
	ld a, [hli]
	cp b
	jr z, .GiveTeamMoves ; is there a match?
	inc hl ; if not, go to the next entry
	inc a
	jr nz, .IterateTeamMoves

; no matches found. is this trainer champion rival?
	ld a, b
	cp RIVAL3
	jr z, .ChampionRival
	cp CHIEF
	jr z, .Miyazawa
	jr .FinishUp ; nope
.Miyazawa ; give his whole team the moves of his Space World '97 team
	ld hl, MiyazawaMoves
	ld de, wEnemyMon1Moves
	ld b, PARTY_LENGTH
.miyazawaLoop
	push bc
	push de
	ld bc, NUM_MOVES
	call CopyData
	pop de
	push hl
	ld hl, PARTYMON_STRUCT_LENGTH
	add hl, de
	ld d, h
	ld e, l
	pop hl
	pop bc
	dec b
	jr nz, .miyazawaLoop
	jr .FinishUp
.GiveTeamMoves
	ld a, [hl]
	ld [wEnemyMon5Moves + 2], a
	jr .FinishUp
.ChampionRival ; give moves to his team

; pidgeot
	ld a, SKY_ATTACK
	ld [wEnemyMon1Moves + 2], a

; starter
	ld a, [wRivalStarter]
	cp STARTER3
	ld b, MEGA_DRAIN
	jr z, .GiveStarterMove
	cp STARTER1
	ld b, FIRE_BLAST
	jr z, .GiveStarterMove
	ld b, BLIZZARD ; must be squirtle
.GiveStarterMove
	ld a, b
	ld [wEnemyMon6Moves + 2], a
.FinishUp
; Pokémon Reverse: perfect DVs and stat exp for every trainer Pokémon
	farcall ReverseBoostTrainerParty
; clear wAmountMoneyWon addresses
	xor a
	ld de, wAmountMoneyWon
	ld [de], a
	inc de
	ld [de], a
	inc de
	ld [de], a
	ld a, [wCurEnemyLevel]
	ld b, a
.LastLoop
; update wAmountMoneyWon addresses (money to win) based on enemy's level
	ld hl, wTrainerBaseMoney + 1
	ld c, 2 ; wAmountMoneyWon is a 3-byte number
	push bc
	predef AddBCDPredef
	pop bc
	inc de
	inc de
	dec b
	jr nz, .LastLoop ; repeat wCurEnemyLevel times
	ret

; Pokémon Reverse: d = highest level of the player's party minus highest level
; of the trainer's data at hl (0 if not higher); hl is kept
.GetLevelBoost
	push hl
	ld e, 0
	ld a, [hli]
	cp $FF
	jr z, .trainerMaxLoop
	ld e, a ; the whole team has this level
	jr .gotTrainerMax
.trainerMaxLoop
	ld a, [hli]
	and a
	jr z, .gotTrainerMax
	inc hl ; skip the species
	cp e
	jr c, .trainerMaxLoop
	ld e, a
	jr .trainerMaxLoop
.gotTrainerMax
	ld hl, wPartyMon1Level
	ld a, [wPartyCount]
	ld c, a
	ld d, 0
.playerMaxLoop
	ld a, [hl]
	cp d
	jr c, .notHigher
	ld d, a
.notHigher
	push bc
	ld bc, PARTYMON_STRUCT_LENGTH
	add hl, bc
	pop bc
	dec c
	jr nz, .playerMaxLoop
	ld a, d
	sub e
	jr nc, .gotBoost
	xor a
.gotBoost
	ld d, a
	pop hl
	ret

.AddLevelBoost
	add d
	cp MAX_LEVEL + 1
	ret c
	ld a, MAX_LEVEL
	ret

MiyazawaMoves:
	db DOUBLE_TEAM, LOVELY_KISS, PSYCHIC_M, BLIZZARD   ; Jynx
	db FLY, ICE_BEAM, BLIZZARD, DOUBLE_TEAM            ; Articuno
	db HYPER_BEAM, BLIZZARD, BODY_SLAM, EARTHQUAKE     ; Tauros
	db THUNDERBOLT, EXPLOSION, LIGHT_SCREEN, THUNDER_WAVE ; Electrode
	db RECOVER, SURF, PSYCHIC_M, MINIMIZE              ; Starmie
	db HYPER_BEAM, ROCK_SLIDE, BLIZZARD, EARTHQUAKE    ; Kangaskhan
