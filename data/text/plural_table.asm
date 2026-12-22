	; use rawchars so `plural` can reverse strings
	setcharmap no_ngrams

MACRO plural
	for i, CHARLEN(\1)
		db STRCHAR(\1, CHARLEN(\1) - 1 - i)
	endr
	db "@", \2, "@"
ENDM

PluralTable:
	; Note that order matters since "AY" is a subset of "Y" for example.
if !DEF(FAITHFUL)
	plural "E OF RAGE", "ES OF RAGE" ; Cakes of Rage
endc
	plural "HONEY",     "HONEY"      ; (Sweet) Honey
	plural "AY",        "AYS"        ; Light Clays, and Throat Sprays
	plural "Y",         "IES"        ; Rare Candies, Berries, etc
	plural "X",         "XES"        ; PP Maxes
	plural "LK",        "LK"         ; Moomoo Milk
	plural "RUNCH",     "RUNCHIES"   ; PewterCrunchies
	plural "H",         "HES"        ; Sacred Ashes, Mulches, etc
	plural "DER",       "DER"        ; Powders (EnergyPowder, Heal Powder, etc)
if DEF(FAITHFUL)
	plural "C.",        "CS."        ; Guard Specs.
endc
	plural "TS",        "TS"         ; Guard Stats, Heavy Boots
	plural "EF",        "EFS"        ; X Sp.Defs
	plural "F",         "VES"        ; Silk Scarves, Silver Leaves, etc
	plural "SAND",      "SAND"       ; Soft Sand
	plural "ES",        "ES"         ; BlackGlasses, Wise Glasses, Safe Goggles
	plural "RS",        "RS"         ; Leftovers
	plural "DS",        "DS"         ; Protect Pads
	plural "DICE",      "DICE"       ; Loaded Dice
	plural "NS",        "NSES"       ; Lenses (Scope Lenses, Wide Lenses, etc)
	plural "S",         "S"          ; Carbos
	plural "",          "S"          ; everything else

	setcharmap default
