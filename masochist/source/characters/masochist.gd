extends Player

func _init():
	max_health = 20
	health = 15
	id = "masochist:masochist"
	starting_spells = ["masochist:blood_sacrifice"]
	print(Globals.CRIT_CHANCE[CHARACTERS.LEXICOGRAPHER])


func get_gender():
	if is_trans():
		return Gender.NONBINARY
	else:
		return Gender.FEMALE



func get_crit_chance() -> Dictionary:
	var crit_chance = {
		"REPLACE_CRIT_WITH": "candy", 
		"crits_are_wildcards": "true"
	}
	crit_chance.merge(Globals.CRIT_CHANCE[CHARACTERS.LEXICOGRAPHER])
	crit_chance.MIN = 0.05
	crit_chance.BONUS_PER_LETTER = 0.1
	return crit_chance
	

func get_number_of_eyes() -> int:
	if is_trans():
		return 0
	else:
		return 2
