OptionNames:
	table_width 2
	dw .TextSpeed
	dw .TextAutoscroll
	dw .Frame
	dw .Typeface
	dw .Keyboard
	dw .Sound
	dw .BattleEffects
	dw .BattleStyle
	dw .Nicknames
	dw .RunningShoes
	dw .TurningSpeed
	dw .ClockFormat
	dw .PokedexUnits
	assert_table_length NUM_OPTIONS

.TextSpeed:
	db "TEXT SPEED@"
.TextAutoscroll:
	db "TEXT AUTOSCROLL@"
.Frame:
	db "FRAME@"
.Typeface:
	db "TYPEFACE@"
.Keyboard:
	db "KEYBOARD@"
.Sound:
	db "SOUND@"
.BattleEffects:
	db "BATTLE EFFECTS@"
.BattleStyle:
	db "BATTLE STYLE@"
.Nicknames:
	db "NICKNAMES@"
.RunningShoes:
	db "RUNNING SHOES@"
.TurningSpeed:
	db "TURNING SPEED@"
.ClockFormat:
	db "CLOCK FORMAT@"
.PokedexUnits:
	db "#DEX UNITS@"
