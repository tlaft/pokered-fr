VendingMachineMenu::
	ld hl, VendingMachineText1
	call PrintText
	ld a, MONEY_BOX
	ld [wTextBoxID], a
	call DisplayTextBoxID
	xor a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	ld a, PAD_A | PAD_B
	ld [wMenuWatchedKeys], a
	ld a, 3
	ld [wMaxMenuItem], a
	ld a, 5
	ld [wTopMenuItemY], a
	ld a, 1
	ld [wTopMenuItemX], a
	ld hl, wStatusFlags5
	set BIT_NO_TEXT_DELAY, [hl]
	hlcoord 0, 3
	ld b, 8
	ld c, 12
	call TextBoxBorder
	call UpdateSprites
	hlcoord 2, 5
	ld de, DrinkText
	call PlaceString
	hlcoord 9, 6
	ld de, DrinkPriceText
	call PlaceString
	ld hl, wStatusFlags5
	res BIT_NO_TEXT_DELAY, [hl]
	call HandleMenuInput
	bit B_PAD_B, a
	jr nz, .notThirsty
	ld a, [wCurrentMenuItem]
	cp 3 ; chose Cancel?
	jr z, .notThirsty
; Pokémon Reverse: only 2 Fresh Waters, 1 Soda Pop and 1 Lemonade in total
	and a
	jr nz, .notWater
	CheckEvent EVENT_BOUGHT_FRESH_WATER_2
	jr .checkSoldOut
.notWater
	dec a
	jr nz, .notSoda
	CheckEvent EVENT_BOUGHT_SODA_POP
	jr .checkSoldOut
.notSoda
	CheckEvent EVENT_BOUGHT_LEMONADE
.checkSoldOut
	jr z, .notSoldOut
	ld hl, VendingMachineSoldOutText
	jp PrintText
.notSoldOut
	xor a
	ldh [hMoney], a
	ldh [hMoney + 2], a
	ld a, $2
	ldh [hMoney + 1], a
	call HasEnoughMoney
	jr nc, .enoughMoney
	ld hl, VendingMachineText4
	jp PrintText
.enoughMoney
	call LoadVendingMachineItem
	ldh a, [hVendingMachineItem]
	ld b, a
	ld c, 1
	call GiveItem
	jr nc, .BagFull

	ld b, 60 ; number of times to play the "brrrrr" sound
.playDeliverySound
	ld c, 2
	call DelayFrames
	push bc
	ld a, SFX_PUSH_BOULDER
	call PlaySound
	pop bc
	dec b
	jr nz, .playDeliverySound

	call .countBoughtDrink
	ld hl, VendingMachineText5
	call PrintText
	ld hl, hVendingMachinePrice + 2
	ld de, wPlayerMoney + 2
	ld c, $3
	predef SubBCDPredef
	ld a, MONEY_BOX
	ld [wTextBoxID], a
	jp DisplayTextBoxID
.BagFull
	ld hl, VendingMachineText6
	jp PrintText
.notThirsty
	ld hl, VendingMachineText7
	jp PrintText

.countBoughtDrink
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .boughtNotWater
	CheckEvent EVENT_BOUGHT_FRESH_WATER_1
	jr nz, .secondWater
	SetEvent EVENT_BOUGHT_FRESH_WATER_1
	ret
.secondWater
	SetEvent EVENT_BOUGHT_FRESH_WATER_2
	ret
.boughtNotWater
	dec a
	jr nz, .boughtLemonade
	SetEvent EVENT_BOUGHT_SODA_POP
	ret
.boughtLemonade
	SetEvent EVENT_BOUGHT_LEMONADE
	ret

VendingMachineSoldOutText:
	text_far _VendingMachineSoldOutText
	text_end

VendingMachineText1:
	text_far _VendingMachineText1
	text_end

DrinkText:
	db   "EAU FRAICHE"
	next "SODA COOL"
	next "LIMONADE"
	next "RETOUR@"

DrinkPriceText:
	db   "200¥"
	next "300¥"
	next "350¥"
	next "@"

VendingMachineText4:
	text_far _VendingMachineText4
	text_end

VendingMachineText5:
	text_far _VendingMachineText5
	text_end

VendingMachineText6:
	text_far _VendingMachineText6
	text_end

VendingMachineText7:
	text_far _VendingMachineText7
	text_end

LoadVendingMachineItem:
	ld hl, VendingPrices
	ld a, [wCurrentMenuItem]
	add a
	add a
	ld d, 0
	ld e, a
	add hl, de
	ld a, [hli]
	ldh [hVendingMachineItem], a
	ld a, [hli]
	ldh [hVendingMachinePrice], a
	ld a, [hli]
	ldh [hVendingMachinePrice + 1], a
	ld a, [hl]
	ldh [hVendingMachinePrice + 2], a
	ret

INCLUDE "data/items/vending_prices.asm"
