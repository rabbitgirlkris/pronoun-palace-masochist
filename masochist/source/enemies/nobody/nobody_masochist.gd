extends NobodyBoss

#taken from nimtie mod thank you pooltouys for your service
func _get_health_scaling():
	return Enemies.NOBODY_HEALTH_SCALING[Globals.CHARACTERS.CHILD]
#this health scaling feels right, tanky enough to withstand multipliers

func _init():
	super._init()

	launch_from_scene_character = "masochist:masochist"
	next_move = "masochist_S" # intends to shrink the board, do NO damage.

	moves = {
		
		
		masochist_S = {
			next = "masochist_2"
		},
		masochist_1 = {#intends 2dmg board shoudl ALREADY be 4x2. how? not sure
			defense = 99,
			next = "masochist_2", 
		}, 
		masochist_2 = {#4dmg
			defense = 1,
			damage = 2,
			candy = 1,
			next = "masochist_3", 
		}, 
		masochist_3 = {#8dmg
			defense = 2,
			damage = 4,
			candy = 2,
			next = "masochist_4", 
		}, 
		masochist_4 = {#16dmg
			defense = 3,
			damage = 8,
			candy = 4,
			next = "masochist_5", 
		}, 
		masochist_5 = {#99 def, reset
			defense = 4,
			damage = 16,
			candy = 8,
			next = "masochist_1", 
		}, 
	}


func display_intent() -> void :
	if last_move == "masochist_5":
		add_intent(Intents.DEFEND, {defense = 99})
	if next_move == "masochist_S":
		add_intent(Intents.SHRINK_BOARD, {size_x=4, size_y=2})
	if next_move == "masochist_1":
		add_intent(Intents.SHRINK_BOARD, {size_x = 4, size_y = 2})
	elif next_move == "masochist_2":
		add_intent(Intents.EXPAND_BOARD, {size_x = 4, size_y = 4})
		add_intent(Intents.DEFEND, {defense = 4})
		add_intent(Intents.ATTACK, {damage = moves.masochist_2.damage})
		add_intent(Intents.APPLY_STATUS, {status = TileStatus.CANDY, count = moves.masochist_2.candy})
	elif next_move == "masochist_3":
		add_intent(Intents.EXPAND_BOARD, {size_x = 5, size_y = 4})
		add_intent(Intents.DEFEND, {defense = 4})
		add_intent(Intents.ATTACK, {damage = moves.masochist_3.damage})
		add_intent(Intents.APPLY_STATUS, {status = TileStatus.CANDY, count = moves.masochist_3.candy})
	elif next_move == "masochist_4":
		add_intent(Intents.PREPARING)
		add_intent(Intents.DEFEND, {defense = 4})
		add_intent(Intents.ATTACK, {damage = moves.masochist_4.damage})#8
		add_intent(Intents.APPLY_STATUS, {status = TileStatus.CANDY, count = moves.masochist_4.candy})
	elif next_move == "masochist_5":
		add_intent(Intents.DEFEND, {defense = 4})
		add_intent(Intents.ATTACK, {damage = moves.masochist_5.damage})#16
		add_intent(Intents.APPLY_STATUS, {status = TileStatus.CANDY, count = moves.masochist_5.candy})

func masochist_S():
	masochist_1()
func masochist_1():
	await animate_attack()
	Game.screenshake(3, 0.24)
	await tile_board.set_size(3, 4, null, null, false, 0.33,)
	await wait_for_idle()


func masochist_2():

	await animate_attack()
	hit_player(moves.masochist_2.damage)
	await tile_board.set_size(4,4)
	apply_candy(moves.masochist_2.candy,2)
	await wait_for_idle()


func masochist_3():
	await animate_attack()
	hit_player(moves.masochist_3.damage)
	await tile_board.set_size(5, 4, null, null, false, 0.33)
	apply_candy(moves.masochist_3.candy,3)
	await wait_for_idle()
	
func masochist_4():
	await animate_attack()
	hit_player(moves.masochist_4.damage)
	apply_candy(moves.masochist_4.candy,4)
	await wait_for_idle()


func masochist_5():
	await animate_attack()
	hit_player(moves.masochist_5.damage)
	apply_candy(moves.masochist_5.candy,5)
	await wait_for_idle()



func unique_end_player_action() -> void :
	if next_move == "masochist_a":
		dooming_columns = [2, 3, 4]
		
		
func apply_candy(number, attack):
	var setcolumns = [0,1,2,3,4]
	
	if attack == 1:
		setcolumns = [0,1,2,3]
		
	if attack == 5:
		setcolumns = [0,1,2]
	var tiles: = get_tiles({
	amount = number, 
	effect_priority = EFFECT_PRIORITY.STATUS_ONLY, 
	exclude_effects = [TileStatus.CANDY], 
	columns = setcolumns
	})
	
	
	AudioManager.play_sound(Sounds.SPELLS.SODA_CAN)
	
	for tile in tiles:
		tile.add_status(TileStatus.CANDY)
		tile.add_poofcloud(tile.get_color())
		await Game.timeout(0.08)
