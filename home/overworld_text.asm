TextScriptEndingText::
	text_end

TextScriptEnd::
	ld hl, TextScriptEndingText
	ret

ExclamationText::
	text_far _ExclamationText
	text_end

GroundRoseText::
	text_far _GroundRoseText
	text_end

BoulderText::
	text_asm
	farcall BoulderTextScript ; can use Strength (engine/overworld/field_moves_overworld.asm)
	jp TextScriptEnd

CalmWaterText::
	text_asm
	farcall CalmWaterTextScript
	jp TextScriptEnd

CutTreeText::
	text_asm
	farcall CutTreeTextScript
	jp TextScriptEnd

MartSignText::
	text_far _MartSignText
	text_end

PokeCenterSignText::
	text_far _PokeCenterSignText
	text_end

PickUpItemText::
	text_asm
	predef PickUpItem
	jp TextScriptEnd
