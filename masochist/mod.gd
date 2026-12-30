extends Mod
class_name MasochistMod #thank you nimtie for this idea :>

const modid="masochist"
const prefix=modid+":"

const SPELLS={#from xanderath's steam guide
	BLOOD_SACRIFICE=prefix+"blood_sacrifice",
	BODY=prefix+"body_sacrifice",
	RED_LETTER=prefix+"red_letter"
}

const CHARACTERS={
	MASOCHIST=prefix+"masochist"
}

#thank you nimtie mod for this
const BANNED_SPELLS: Array[String] = [
	Globals.SPELLS.EYE_DROPS, #convert 0 tiles to frozen I! this is useless so HJKDSFKJHSDFHJK
	Globals.SPELLS.RED_LETTER
]
	


func register_callbacks(helper: CallbackHelper) -> void:
	helper.add_callback(Callbacks.REGISTER_SPELLS.MOD,register_spells)
	helper.add_callback(Callbacks.REGISTER_CHARACTERS.MOD,_register_characters, Callbacks.BASE_GAME_PRIORITY.FIRST)

func register_spells():
	SpellRegistry.register(self,SPELLS.values())
#	SpellRegistry.add_spells_to_categories(SPELL_CATEGORIES)
#im only adding character spells, so this variable isn't necessary

func _register_characters():
	CharacterRegistry.register(
		self,
		[CHARACTERS.MASOCHIST], # CHANGE THIS TO MATCHING IDS
		load("res://mods/masochist/source/characters/char_data/masochist_data.gd") # CHANGE THIS TO MATCHING FILEPATH
	)
	CharacterRegistry.get_data(CHARACTERS.MASOCHIST).set_flag("selectable")
