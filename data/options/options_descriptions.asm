OptionsDescriptions:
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
	text "How fast text is"
	line "displayed."
	prompt

.TextAutoscroll:
	text "Auto-advance text"
	line "by holding down"
	cont "some button(s)."
	prompt

.Frame:
	text "The frame around"
	line "most text boxes."
	prompt

.Typeface:
	text "The font used for"
	line "ordinary text."
	prompt

.Keyboard:
	text "The keyboard lay-"
	line "out for entering"
	cont "names and mail."
	prompt

.Sound:
	text "Audio output:"
	line "mono (one channel)"

	para "or stereo (two,"
	line "left and right)."
	prompt

.BattleEffects:
	text "Move and status"
	line "animations."
	prompt

.BattleStyle:
	text "After you KO an"
	line "opponent:"

	para "SET: just sends"
	line "out the next foe."

	para "SWITCH: lets you"
	line "switch first."

	para "PREDICT: tells"
	line "you the next foe."
	prompt

.Nicknames:
	text "Whether to give"
	line "nicknames to new"
	cont "#MON."
	prompt

.RunningShoes:
	text "Hold B to run if"
	line "RUNNING SHOES are"

	para "OFF, or to walk"
	line "if they are ON."
	prompt

.TurningSpeed:
	text "How fast you can"
	line "change direction"
	cont "in the overworld."
	prompt

.ClockFormat:
	text "The clock display"
	line "format:"
	cont "12-hour has AM/PM."
	prompt

.PokedexUnits:
	text "#DEX height"
	line "and weight units:"

	para "IMPERIAL: feet,"
	line "inches and pounds."

	para "METRIC: meters"
	line "and kilograms."
	prompt

OptionsDoneDescription:
	text "Save options and"
	line "exit the menu."
	prompt
