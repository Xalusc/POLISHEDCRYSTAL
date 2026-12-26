IvysLab_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 11, VALENCIA_ISLAND, 1
	warp_event  5, 11, VALENCIA_ISLAND, 1

	def_coord_events

	def_bg_events
	bg_event  5,  0, BGEVENT_JUMPTEXT, IvysLabWindowText
	bg_event  2,  1, BGEVENT_READ, IvysLabHealingMachine
	bg_event  6,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  7,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  8,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  9,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  0,  7, BGEVENT_READ, PokemonJournalProfIvyScript
	bg_event  1,  7, BGEVENT_READ, PokemonJournalProfIvyScript
	bg_event  2,  7, BGEVENT_READ, PokemonJournalProfIvyScript
	bg_event  3,  7, BGEVENT_READ, PokemonJournalProfIvyScript
	bg_event  6,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  7,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  8,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  9,  7, BGEVENT_JUMPSTD, difficultbookshelf

	def_object_events
	object_event  4,  3, SPRITE_IVY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ProfIvyScript, -1
	object_event  5,  3, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, NIDORINO, -1, PAL_MON_WHITE_PURPLE, OBJECTTYPE_SCRIPT, NO_FORM, IvysLabNidorinoScript, -1
	object_event  2,  9, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, IvysLabHopeScript, -1

	object_const_def
	const IVYSLAB_IVY
	const IVYSLAB_NIDORINO

ProfIvyScript:
	faceplayer
	opentext
	checkevent EVENT_HEALED_NIDORINO
	iftruefwd .GetItem
	writetext .RequestText
	yesorno
	iffalse_jumpopenedtext .NoBerryText
	checkitem LIECHI_BERRY
	iffalse_jumpopenedtext .NoBerryText
	takeitem LIECHI_BERRY
	checkitem LIECHI_BERRY
	iffalsefwd .Return1
	takeitem LIECHI_BERRY
	checkitem LIECHI_BERRY
	iffalsefwd .Return2
	takeitem LIECHI_BERRY
	writetext .OkayText
	waitbutton
	closetext
	turnobject IVYSLAB_IVY, RIGHT
	pause 15
	playmusic MUSIC_HEAL
	pause 60
	special RestartMapMusic
	pause 15
	showcrytext IvysLabNidorinoText, NIDORINO
	showemote EMOTE_HAPPY, IVYSLAB_NIDORINO, 15
	setevent EVENT_HEALED_NIDORINO
	setlasttalked IVYSLAB_IVY
	faceplayer
	opentext
.GetItem
	checkevent EVENT_GOT_MOON_STONE_FROM_IVY
	iftruefwd .GotItem
	writetext .ThanksText
	promptbutton
	verbosegiveitem MOON_STONE, iffalse_endtext
	setevent EVENT_GOT_MOON_STONE_FROM_IVY
.GotItem:
	checkevent EVENT_BEAT_PROF_IVY
	iftrue_jumpopenedtext .AfterText
	writetext .ChallengeText
	yesorno
	iffalse_jumpopenedtext .NoText
	writetext .SeenText
	waitbutton
	closetext
	winlosstext .BeatenText, 0
	setlasttalked IVYSLAB_IVY
	loadtrainer PROF_IVY, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_PROF_IVY
	jumptext .AfterText

.Return2:
	; Refund a berry just removed from the Bag.
	giveitem_unsafe LIECHI_BERRY
.Return1:
	; Refund a berry just removed from the Bag.
	giveitem_unsafe LIECHI_BERRY
	jumpthisopenedtext

.NoBerryText:
	text "IVY: I under-"
	line "stand…"

	para "You don't have"
	line "three LIECHI"
	cont "BERRIES to spare."
	done

.RequestText:
	text "IVY: Hello again,"
	line "<PLAYER>!"

	para "Can I ask you to"
	line "do me a favor?"

	para "This NIDORINO"
	line "is sick, and my"

	para "LUM BERRIES aren't"
	line "helping it."

	para "Can you please"
	line "find three LIECHI"
	cont "BERRIES for it?"
	done

.OkayText:
	text "IVY: Perfect!"
	line "Thanks, <PLAYER>!"

	para "Let's see if this"
	line "helps NIDORINO…"
	done

.ThanksText:
	text "IVY: Thank you,"
	line "<PLAYER>!"

	para "NIDORINO looks"
	line "much healthier!"

	para "Please take this"
	line "for your trouble."
	done

.ChallengeText:
	text "IVY: I could use a"
	line "break from work."

	para "How about a quick"
	line "battle?"
	done

.NoText:
	text "Ah well, I'll just"
	line "keep on with my"
	cont "research."
	done

.SeenText:
	text "PROFESSOR versus"
	line "CHAMPION--let's go!"
	done

.BeatenText:
	text "No surprises"
	line "here!"
	done

.AfterText:
	text "IVY: That was an"
	line "exhilarating"
	cont "battle!"
	done

IvysLabHopeScript:
	checkevent EVENT_HEALED_NIDORINO
	iftrue_jumptextfaceplayer .Text2
	jumpthistextfaceplayer

	text "HOPE: PROF.IVY"
	line "takes care of the"

	para "#MON on this"
	line "island."

	para "Right now she's"
	line "tending to a sick"
	cont "NIDORINO."
	done

.Text2:
	text "HOPE: Thanks for"
	line "helping out with"
	cont "that NIDORINO!"
	done

IvysLabNidorinoScript:
	checkevent EVENT_HEALED_NIDORINO
	iftruefwd .Healed
	opentext
	writetext .WeakCry
	setmonval NIDORINO
	special PlaySlowCry
	promptbutton
	jumpthisopenedtext

	text "Its cry is weak…"
	done

.WeakCry:
	text "NIDORINO: Gyun…"
	done

.Healed:
	showcrytext IvysLabNidorinoText, NIDORINO
	end

IvysLabNidorinoText:
	text "NIDORINO: Gyun!"
	done

IvysLabWindowText:
	text "The window's open."

	para "An ocean breeze"
	line "is blowing in."
	done

IvysLabHealingMachine:
	opentext
	writetext .Text
	yesorno
	iftruefwd .HealParty
	endtext

.HealParty:
	special HealParty
	special SaveMusic
	playmusic MUSIC_NONE
	setval 1 ; Machine is in Elm's Lab
	special HealMachineAnim
	pause 30
	special RestoreMusic
	endtext

.Text:
	text "Would you like to"
	line "heal your #MON?"
	done

PokemonJournalProfIvyScript:
	setflag ENGINE_READ_PROF_IVY_JOURNAL
	jumpthistext

	text "#MON JOURNAL"

	para "SPECIAL FEATURE:"
	line "#MON PROF.IVY!"

	para "PHILENA IVY worked"
	line "with BROCK of PEW-"
	cont "TER CITY to study"

	para "a shiny ONIX's"
	line "crystalline body."
	done
