extends Mod

const modid="masochist"
const prefix=modid+":"

const SPELLS={
	BLOOD_SACRIFICE=prefix+"blood_sacrifice",
	BODY=prefix+"body_sacrifice"
}

const CHARACTERS={
	MASOCHIST=prefix+"masochist"
}


func register_callbacks(helper: CallbackHelper) -> void:
	helper.add_callback(Callbacks.REGISTER_SPELLS.MOD,register_spells)
	helper.add_callback(Callbacks.REGISTER_CHARACTERS.MOD,_register_characters, Callbacks.BASE_GAME_PRIORITY.FIRST)

func register_spells():
	SpellRegistry.register(self,SPELLS.values())
#	SpellRegistry.add_spells_to_categories(SPELL_CATEGORIES)

func _register_characters():
	CharacterRegistry.register(
		self,
		[CHARACTERS.MASOCHIST], # CHANGE THIS TO MATCHING IDS
		load("res://mods/masochist/source/characters/char_data/masochist_data.gd") # CHANGE THIS TO MATCHING FILEPATH
	)
	CharacterRegistry.get_data(CHARACTERS.MASOCHIST).set_flag("selectable")
