InitialOptionNames:
	table_width 2
	dw .Natures
	dw .Abilities
	dw .PSS
	dw .EVs
	dw .Experience
	dw .Affection
	dw .RTC
	dw .PerfectStats
	dw .TradedMon
	dw .EvolveInBattle
	dw .ColorVariation
	assert_table_length NUM_INITIAL_MENU_OPTIONS

.Natures:
	db "NATURES@"
.Abilities:
	db "ABILITIES@"
.PSS:
	db "PHYS/SPCL SPLIT@"
.EVs:
	db "EV GAIN@"
.Experience:
	db "EXP. GAIN@"
.Affection:
	db "AFFECTION BONUS@"
.RTC:
	db "REAL-TIME CLOCK@"
.PerfectStats:
	db "PERFECT STATS@"
.TradedMon:
	db "TRADED <PK><MN> OBEY@"
.EvolveInBattle:
	db "EVOLVE IN BATTLE@"
.ColorVariation:
	db "COLOR VARIATION@"
