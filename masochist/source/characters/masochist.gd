extends Player

func _init():
	max_health = 20
	health = 15
	id = "masochist:masochist"
	starting_spells = ["masochist:blood_sacrifice"]


func get_gender():
	if is_trans():
		return Gender.NONBINARY
	else:
		return Gender.FEMALE

func _modify_spell_pool(pool: Dictionary[String, float]) -> void : #banned spells
	for spell_id in MasochistMod.BANNED_SPELLS:
		pool.erase(spell_id)

func get_crit_chance() -> Dictionary:
	var crit_chance = {
		"REPLACE_CRIT_WITH": "candy", 
		"crits_are_wildcards": "true"
	}
	crit_chance.merge(Globals.CRIT_CHANCE[CHARACTERS.LEXICOGRAPHER])
	crit_chance.MIN = 0.05
	crit_chance.BONUS_PER_LETTER = 0.1
	return crit_chance
	

func get_number_of_eyes() -> int:#its so funny. this is unusable
	if is_trans():
		return 0
	else:
		return 2
		
		
func stop_walking(): #from character.gd, adds idle to the queue.. idk why its not in the base game
	if not anim_player.has_animation("walk"):
		return

	await sprite.pend_event("break")
	anim_player.play("halt")
	anim_player.queue("idle")
	
func recompose(): #taken from character.gd, comments out the awaits so that you can spam self damage
	if is_dead:
		if not is_dying:
			flinch_lethal(0)

		return

	if not anim_player.has_animation("recompose"):
		is_flinching = false
		return

	if is_recomposing:
		#await recomposed
		return

	if not is_flinching:
		return

	is_recomposing = true
	if "flinch" in anim_player.assigned_animation and "anvil" in anim_player.assigned_animation:
		anim_player.queue("recompose_anvil")
		anim_player.queue("idle")
	elif "flinch" in anim_player.assigned_animation or "feint" in anim_player.assigned_animation:
		anim_player.queue("recompose")
		anim_player.queue("idle")

	#await pend_animation_played("idle")

	is_recomposing = false
	recomposed.emit()
	is_flinching = false
