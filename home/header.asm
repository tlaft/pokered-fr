; rst vectors (unused)

SECTION "rst0", ROM0[$0000]
	rst $38

	ds $08 - @, 0 ; unused

SECTION "rst8", ROM0[$0008]
; rst $08 and rst $10 are unused: this space holds DisplayFollowerText,
; since the home bank is full
DisplayFollowerText::
	farcall FollowerText
	jp AfterDisplayingTextID

	ds $18 - @, 0 ; unused

SECTION "rst18", ROM0[$0018]
; rst $18 and rst $20 are unused: this space holds PlayerIsRunning,
; since the home bank is full
; nz if B is held and the running shoes were in Oak's parcel (delivered)
PlayerIsRunning::
	ldh a, [hJoyHeld]
	and PAD_B
	ret z
	ld a, [wEventFlags + EVENT_OAK_GOT_PARCEL / 8]
	and 1 << (EVENT_OAK_GOT_PARCEL % 8)
	ret

	ds $28 - @, 0 ; unused

SECTION "rst28", ROM0[$0028]
	rst $38

	ds $30 - @, 0 ; unused

SECTION "rst30", ROM0[$0030]
	rst $38

	ds $38 - @, 0 ; unused

SECTION "rst38", ROM0[$0038]
	rst $38

	ds $40 - @, 0 ; unused


; Game Boy hardware interrupts

SECTION "vblank", ROM0[$0040]
	jp VBlank

	ds $48 - @, 0 ; unused

SECTION "lcd", ROM0[$0048]
	rst $38

	ds $50 - @, 0 ; unused

SECTION "timer", ROM0[$0050]
	jp Timer

	ds $58 - @, 0 ; unused

SECTION "serial", ROM0[$0058]
	jp Serial

	ds $60 - @, 0 ; unused

SECTION "joypad", ROM0[$0060]
	reti


SECTION "Header", ROM0[$0100]

Start::
; Nintendo requires all Game Boy ROMs to begin with a nop ($00) and a jp ($C3)
; to the starting address.
	nop
	jp _Start

; The Game Boy cartridge header data is patched over by rgbfix.
; This makes sure it doesn't get used for anything else.

	ds $0150 - @

ENDSECTION
