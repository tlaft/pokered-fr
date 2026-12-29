; Pokémon Reverse: the home bank is full; these live in the free space after
; the rst vectors and interrupts ("High Home").

; a = species: returns the species it is shown as (REVERSE mode), and gives
; the loaded Pokémon header the pictures of that species if it is this one
; (other registers are kept)
ReverseHook::
	push bc
	push hl
	ld [wReverseHookSpecies], a
	farcall ReverseHookBanked
	ld a, [wReverseHookSpecies]
	pop hl
	pop bc
	ret

GetCryData::
; Load cry data for monster a.
	call ReverseHook ; Pokémon Reverse: cry of the species it is shown as
	dec a
	ld c, a
	ld b, 0
	ld hl, CryData
	add hl, bc
	add hl, bc
	add hl, bc

	ld a, BANK(CryData)
	call BankswitchHome
	ld a, [hli]
	ld b, a ; cry id
	ld a, [hli]
	ld [wFrequencyModifier], a
	ld a, [hl]
	ld [wTempoModifier], a
	call BankswitchBack

	; Cry headers have 3 channels,
	; and start from index CRY_SFX_START,
	; so add 3 times the cry id.
	ld a, b
	ld c, CRY_SFX_START
	rlca ; * 2
	add b
	add c
	ret
