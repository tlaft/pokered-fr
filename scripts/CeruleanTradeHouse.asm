CeruleanTradeHouse_Script:
	jp EnableAutoTextBoxDrawing

CeruleanTradeHouse_TextPointers:
	def_text_pointers
	dw_const CeruleanTradeHouseGrannyText,  TEXT_CERULEANTRADEHOUSE_GRANNY
	dw_const CeruleanTradeHouseGamblerText, TEXT_CERULEANTRADEHOUSE_GAMBLER
	dw_const CeruleanTradeHouseMelanieText, TEXT_CERULEANTRADEHOUSE_MELANIE

CeruleanTradeHouseGrannyText:
	text_far _CeruleanTradeHouseGrannyText
	text_end

CeruleanTradeHouseGamblerText:
	text_asm
	ld a, TRADE_FOR_LOLA
	ld [wWhichTrade], a
	predef DoInGameTradeDialogue
	jp TextScriptEnd

; Pokémon Reverse: Melanie gives the VENUSAUR line, like in Pokémon Yellow
CeruleanTradeHouseMelanieText:
	text_asm
	ld hl, .NurseText
	ld a, [wPlayerStarter]
	cp BULBASAUR
	jr z, .print ; the player already chose it
	CheckEvent EVENT_GOT_VENUSAUR_IN_CERULEAN
	ld hl, .DoingWellText
	jr nz, .print
	ld hl, .OfferText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	ld hl, .RefusedText
	jr nz, .print
	ld a, BULBASAUR
	ld [wNamedObjectIndex], a
	ld [wCurPartySpecies], a
	call GetMonName
	ld a, $1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
	lb bc, BULBASAUR, 10
	call GivePokemon
	jp nc, TextScriptEnd
	ld a, [wAddedToParty]
	and a
	call z, WaitForTextScrollButtonPress
	ld a, $1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
	SetEvent EVENT_GOT_VENUSAUR_IN_CERULEAN
	ld hl, .TakeCareText
.print
	call PrintText
	jp TextScriptEnd

.NurseText:
	text "Je soigne les"
	line "#MON blessés."
	done

.OfferText:
	text "Je soigne les"
	line "#MON blessés."

	para "J'ai remis ce"
	line "FLORIZARRE sur"
	cont "pattes."

	para "Il lui faut un"
	line "bon dresseur"
	cont "maintenant."

	para "Tu veux bien t'en"
	line "occuper?"
	done

.TakeCareText:
	text "Prends bien soin"
	line "de FLORIZARRE!"
	done

.DoingWellText:
	text "FLORIZARRE va"
	line "bien?"
	done

.RefusedText:
	text "Oh..."
	line "C'est dommage..."
	done
