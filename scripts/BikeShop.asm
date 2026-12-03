BikeShop_Script:
	jp EnableAutoTextBoxDrawing

BikeShop_TextPointers:
	def_text_pointers
	dw_const BikeShopClerkText,             TEXT_BIKESHOP_CLERK
	dw_const BikeShopMiddleAgedWomanText,   TEXT_BIKESHOP_MIDDLE_AGED_WOMAN
	dw_const BikeShopYoungsterText,         TEXT_BIKESHOP_YOUNGSTER

BikeShopClerkText:
	text_asm
	CheckEvent EVENT_GOT_BICYCLE
	jr z, .dontHaveBike
; swap the bicycle and the skateboard
	ld b, BICYCLE
	call IsItemInBag
	ld hl, BikeShopClerkSwapBicycleText
	jr nz, .gotSwapText
	ld hl, BikeShopClerkSwapSkateboardText
.gotSwapText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .noSwap
	ld b, BICYCLE
	call IsItemInBag
	lb de, BICYCLE, SKATEBOARD ; d = item to take back, e = item to give
	jr nz, .swap
	lb de, SKATEBOARD, BICYCLE
.swap
	ld a, d
	ldh [hItemToRemoveID], a
	push de
	farcall RemoveItemByID
	pop de
	ld b, e
	call BikeShopGiveVehicle
	ld hl, BikeShopSwappedText
	call PrintText
	jp .Done
.noSwap
	ld hl, BikeShopClerkHowDoYouLikeYourBicycleText
	call PrintText
	jp .Done
.dontHaveBike
	ld b, BIKE_VOUCHER
	call IsItemInBag
	jp z, .dontHaveVoucher
	ld hl, BikeShopClerkOhThatsAVoucherText
	call PrintText
	ld hl, BikeShopClerkWhichOneText
	call PrintText
	call SaveScreenTilesToBuffer1
	ld a, BIKE_SKATE_MENU
	ld [wTwoOptionMenuID], a
	hlcoord 12, 7
	lb bc, 8, 13
	ld a, TWO_OPTION_MENU
	ld [wTextBoxID], a
	call DisplayTextBoxID
	call LoadScreenTilesFromBuffer1
	ld b, BICYCLE
	ld a, [wCurrentMenuItem]
	and a
	jr z, .gotChoice
	ld b, SKATEBOARD
.gotChoice
	ld a, b
	ld [wCurItem], a
	call BikeShopGiveVehicle
	jr nc, .BagFull
	ld a, BIKE_VOUCHER
	ldh [hItemToRemoveID], a
	farcall RemoveItemByID
	SetEvent EVENT_GOT_BICYCLE
	ld hl, BikeShopExchangedVoucherText
	ld a, [wCurItem]
	cp SKATEBOARD
	jr nz, .printExchanged
	ld hl, BikeShopExchangedVoucherForSkateboardText
.printExchanged
	call PrintText
	jp .Done
.BagFull
	ld hl, BikeShopBagFullText
	call PrintText
	jp .Done
.dontHaveVoucher
	ld hl, BikeShopClerkWelcomeText
	call PrintText
	xor a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	ld a, PAD_A | PAD_B
	ld [wMenuWatchedKeys], a
	ld a, $1
	ld [wMaxMenuItem], a
	ld a, $2
	ld [wTopMenuItemY], a
	ld a, $1
	ld [wTopMenuItemX], a
	ld hl, wStatusFlags5
	set BIT_NO_TEXT_DELAY, [hl]
	hlcoord 0, 0
	ld b, 4
	ld c, 15
	call TextBoxBorder
	call UpdateSprites
	hlcoord 2, 2
	ld de, BikeShopMenuText
	call PlaceString
	hlcoord 8, 3
	ld de, BikeShopMenuPrice
	call PlaceString
	ld hl, BikeShopClerkDoYouLikeItText
	call PrintText
	call HandleMenuInput
	bit B_PAD_B, a
	jr nz, .cancel
	ld hl, wStatusFlags5
	res BIT_NO_TEXT_DELAY, [hl]
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .cancel
	ld hl, BikeShopCantAffordText
	call PrintText
.cancel
	ld hl, BikeShopComeAgainText
	call PrintText
.Done
	jp TextScriptEnd

BikeShopMenuText:
	db   "BICYCLETTE"
	next "RETOUR@"

BikeShopMenuPrice:
	db "1000000¥@"

BikeShopClerkWelcomeText:
	text_far _BikeShopClerkWelcomeText
	text_end

BikeShopClerkDoYouLikeItText:
	text_far _BikeShopClerkDoYouLikeItText
	text_end

BikeShopCantAffordText:
	text_far _BikeShopCantAffordText
	text_end

BikeShopClerkOhThatsAVoucherText:
	text_far _BikeShopClerkOhThatsAVoucherText
	text_end

BikeShopExchangedVoucherText:
	text_far _BikeShopExchangedVoucherText
	sound_get_key_item
	text_end

BikeShopComeAgainText:
	text_far _BikeShopComeAgainText
	text_end

BikeShopClerkHowDoYouLikeYourBicycleText:
	text_far _BikeShopClerkHowDoYouLikeYourBicycleText
	text_end

BikeShopBagFullText:
	text_far _BikeShopBagFullText
	text_end

BikeShopMiddleAgedWomanText:
	text_asm
	ld hl, .Text
	call PrintText
	jp TextScriptEnd

.Text:
	text_far _BikeShopMiddleAgedWomanText
	text_end

BikeShopYoungsterText:
	text_asm
	CheckEvent EVENT_GOT_BICYCLE
	ld hl, .CoolBikeText
	jr nz, .gotBike
	ld hl, .TheseBikesAreExpensiveText
.gotBike
	call PrintText
	jp TextScriptEnd

.TheseBikesAreExpensiveText:
	text_far _BikeShopYoungsterTheseBikesAreExpensiveText
	text_end

.CoolBikeText:
	text_far _BikeShopYoungsterCoolBikeText
	text_end

; give item b (bicycle or skateboard) and remember which one the player has
; carry set if it was given
BikeShopGiveVehicle:
	ld a, b
	push af
	ld c, 1
	call GiveItem
	pop bc
	ret nc
	ld a, b
	cp SKATEBOARD
	ld a, 0
	jr nz, .setVehicle
	inc a
.setVehicle
	ld [wPlayerOnSkateboard], a
	scf
	ret

BikeShopClerkSwapBicycleText:
	text_far _BikeShopClerkSwapBicycleText
	text_end

BikeShopClerkSwapSkateboardText:
	text_far _BikeShopClerkSwapSkateboardText
	text_end

BikeShopSwappedText:
	text_far _BikeShopSwappedText
	sound_get_key_item
	text_end

BikeShopClerkWhichOneText:
	text_far _BikeShopClerkWhichOneText
	text_end

BikeShopExchangedVoucherForSkateboardText:
	text_far _BikeShopExchangedVoucherForSkateboardText
	sound_get_key_item
	text_end
