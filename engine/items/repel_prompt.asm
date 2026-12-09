; Pokémon Reverse: when a Repel wears off, offer to use another one
; (the best one in the bag: Max Repel, then Super Repel, then Repel).
RepelWoreOffScript::
	ld b, MAX_REPEL
	call IsItemInBag
	lb de, MAX_REPEL, 250
	jr nz, .found
	ld b, SUPER_REPEL
	call IsItemInBag
	lb de, SUPER_REPEL, 200
	jr nz, .found
	ld b, REPEL
	call IsItemInBag
	lb de, REPEL, 100
	jr nz, .found
	ld hl, .RepelWoreOffText
	jp PrintText

.found
	push de
	ld hl, .UseAnotherText
	call PrintText
	call YesNoChoice
	pop de
	ld a, [wCurrentMenuItem]
	and a
	ret nz ; no
	ld a, e
	ld [wRepelRemainingSteps], a
	ld a, d
	push af
	ld [wNamedObjectIndex], a
	call GetItemName
	call CopyToStringBuffer
	pop af
	ldh [hItemToRemoveID], a
	farcall RemoveItemByID
	ld a, SFX_HEAL_AILMENT
	call PlaySound
	ld hl, .UsedAnotherText
	jp PrintText

.RepelWoreOffText:
	text_far _RepelWoreOffText
	text_end

.UseAnotherText:
	text_far _RepelWoreOffUseAnotherText
	text_end

.UsedAnotherText:
	text_far _UsedAnotherRepelText
	text_end
