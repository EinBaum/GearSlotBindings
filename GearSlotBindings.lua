local slots = {
	{ button = "GearSlotBindingsHead", id = INVSLOT_HEAD, name = HEADSLOT },
	{ button = "GearSlotBindingsNeck", id = INVSLOT_NECK, name = NECKSLOT },
	{ button = "GearSlotBindingsShoulder", id = INVSLOT_SHOULDER, name = SHOULDERSLOT },
	{ button = "GearSlotBindingsBack", id = INVSLOT_BACK, name = BACKSLOT },
	{ button = "GearSlotBindingsChest", id = INVSLOT_CHEST, name = CHESTSLOT },
	{ button = "GearSlotBindingsShirt", id = INVSLOT_BODY, name = SHIRTSLOT },
	{ button = "GearSlotBindingsTabard", id = INVSLOT_TABARD, name = TABARDSLOT },
	{ button = "GearSlotBindingsWrist", id = INVSLOT_WRIST, name = WRISTSLOT },
	{ button = "GearSlotBindingsHands", id = INVSLOT_HAND, name = HANDSSLOT },
	{ button = "GearSlotBindingsWaist", id = INVSLOT_WAIST, name = WAISTSLOT },
	{ button = "GearSlotBindingsLegs", id = INVSLOT_LEGS, name = LEGSSLOT },
	{ button = "GearSlotBindingsFeet", id = INVSLOT_FEET, name = FEETSLOT },
	{ button = "GearSlotBindingsFinger0", id = INVSLOT_FINGER1, name = FINGER0SLOT_UNIQUE },
	{ button = "GearSlotBindingsFinger1", id = INVSLOT_FINGER2, name = FINGER1SLOT_UNIQUE },
	{ button = "GearSlotBindingsTrinket0", id = INVSLOT_TRINKET1, name = TRINKET0SLOT_UNIQUE },
	{ button = "GearSlotBindingsTrinket1", id = INVSLOT_TRINKET2, name = TRINKET1SLOT_UNIQUE },
	{ button = "GearSlotBindingsMainHand", id = INVSLOT_MAINHAND, name = MAINHANDSLOT },
	{ button = "GearSlotBindingsOffHand", id = INVSLOT_OFFHAND, name = SECONDARYHANDSLOT },
	{ button = "GearSlotBindingsRanged", id = INVSLOT_RANGED, name = RANGEDSLOT },
}

for _, slot in ipairs(slots) do
	_G["BINDING_NAME_CLICK "..slot.button..":LeftButton"] = slot.name
	local button = CreateFrame("Button", slot.button, UIParent, "SecureActionButtonTemplate")
	button:SetAttribute("type", "macro")
	button:SetAttribute("macrotext", SLASH_USE1.." "..slot.id)
	button:RegisterForClicks("LeftButtonUp", "LeftButtonDown")
	button:Hide()
end
