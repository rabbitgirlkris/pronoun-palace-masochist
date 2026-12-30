extends CharacterData# ty green child for like all of this :>


#func get_speech_bubble_hv_frames() -> Vector2i:
#	return Vector2i(1,1)


#func get_speech_bubble_frame_coords() -> Vector2i:
#	return Vector2i(0,0)



# thank you to automaton dev for this that i will use in Soons
# func get_ghost_texture() -> Texture2D:
# 	return load(Automaton.STRINGS.GHOST_SPRITE_FILEPATH)


func get_icon_hv_frames(_trans: bool) -> Vector2i:
	return Vector2i(1, 2)


func get_icon_texture(_trans: bool) -> Texture2D:
	var path: = "res://mods/masochist/arte/select_icons.png"
	return load(path)


func get_character_select_spell() -> String:
	return MasochistMod.SPELLS.BLOOD_SACRIFICE
	
	

#func get_nobody_string_group() -> String:
#	return "nobody/%s" % "masochist:masochist"
