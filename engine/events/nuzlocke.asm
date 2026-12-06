; Pokémon Reverse: Nuzlocke mode (always on)
; - a Pokémon that faints is dead: it leaves the party after the battle
;   (or right away if it faints from poison outside of battle);
; - if the whole party dies, it's game over (back to the title screen).
; The first battle against the rival in Oak's lab doesn't count.

NuzlockeRemoveDeadMons::
	ld a, [wLinkState]
	cp LINK_STATE_BATTLING
	ret z
	ld a, [wCurMap]
	cp OAKS_LAB
	ret z
	ld a, [wPartyCount]
	and a
	ret z
	dec a ; from the last party mon to the first one
.loop
	ld [wWhichPokemon], a
	ld hl, wPartyMon1HP
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	ld a, [hli]
	or [hl]
	jr nz, .next
	ld a, [wIsInBattle]
	and a
	jr z, .remove ; outside of battle, the "fainted" text was already printed
	ld a, [wWhichPokemon]
	ld hl, wPartyMonNicks
	call GetPartyMonName
	ld hl, .DiedText
	call PrintText
.remove
	xor a
	ld [wRemoveMonFromBox], a
	call RemovePokemon
.next
	ld a, [wWhichPokemon]
	and a
	ret z
	dec a
	jr .loop

.DiedText:
	text_ram wNameBuffer
	text " est"
	line "mort..."
	prompt

NuzlockeGameOver::
	call EnableAutoTextBoxDrawing
	ld hl, .GameOverText
	call PrintText
	CheckEvent EVENT_NUZLOCKE_HARDCORE
	jp z, SoftReset
	farcall ClearAllSRAMBanks ; true Nuzlocke: the save is erased
	ld hl, .SaveErasedText
	call PrintText
	jp SoftReset

.SaveErasedText:
	text "Ta sauvegarde a"
	line "été effacée."
	prompt

.GameOverText:
	text "Tous tes #MON"
	line "sont morts..."

	para "GAME OVER"
	prompt

; at the start of a new game (Oak's speech)
NuzlockeAskHardcore::
	ld hl, .AskText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	ret nz
	SetEvent EVENT_NUZLOCKE_HARDCORE
	ret

.AskText:
	text "Une dernière"
	line "chose: ici, un"
	cont "#MON K.O. est"
	cont "mort pour de bon."

	para "Veux-tu le mode"
	line "NUZLOCKE extrême?"

	para "Si toute ton"
	line "équipe meurt, ta"
	cont "sauvegarde sera"
	cont "effacée!"
	done
