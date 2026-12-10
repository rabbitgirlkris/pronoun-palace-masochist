extends TileBoard

func fill_board(instant := false, ignore_lock := false):
	if prevent_filling:
		return

	# ignore locked restocking when rerolling (instant)
	if restock_locked and (not instant and not ignore_lock):
		return

	prepare_queue()
	fill_queue()

	var doomed_columns := get_doomed_columns()

	var immediate_queued_tiles := queue.get_tiles(true)
	rng.fill.shuffle(immediate_queued_tiles)
	for queued_tile in immediate_queued_tiles:
		var coord := queue.get_queued_tile_coord(queued_tile)
		var is_doomed: bool = coord.x in doomed_columns
		if queued_tile.is_type(TileType.NONE):
			if is_doomed:
				var defense_chance := float(Game.balance.defense_in_bag) / float(Game.balance.defense_in_bag + Game.balance.damage_in_bag)
				if Game.random.randf() <= defense_chance:
					queued_tile.set_type(TileType.DEFENSE)
				else:
					queued_tile.set_type(TileType.DAMAGE)
			else:
				queued_tile.set_type(pop_from_bag())

		var can_crit: bool = queued_tile.has_status(TileStatus.DEFAULT)
		if is_doomed or main.tutorial.active:
			can_crit = false
		else:
			var queue_status: QueueStatus = queued_tile.get_status(TileStatus.QUEUE)
			if queue_status != null and queue_status.force_roll_crit:
				can_crit = true

		if can_crit and not Game.player.crits_are_wildcards() and roll_crit():
			var possible_status_replacement = Game.player.get_crit_chance().get("REPLACE_CRIT_WITH",TileStatus.CRIT)
			var crit_status = possible_status_replacement if StatusRegistry.has_data(possible_status_replacement) else TileStatus.CRIT
			queued_tile.add_status(crit_status)
			AchievementManager.rolled_crit()

	queue.clear_targeted_coords()

	is_restocking = true
	update_state()

	var shuffled_indices = range(num_columns)
	shuffled_indices.shuffle()
	var last_index = shuffled_indices[-1]

	var columns_to_fill = {}
	for x in shuffled_indices:
		var needed_tiles := get_column_needed_tiles(x)
		if needed_tiles > 0:
			columns_to_fill[x] = needed_tiles
			filling_columns += 1

	for x in columns_to_fill:
		var needed_tiles = columns_to_fill[x]
		_fill_column(x, needed_tiles, instant)
		if not instant and x != last_index:
			await Game.timeout(0.16)

	if filling_columns > 0:
		await all_columns_filled

	await wait_for_idle_tiles()
	is_restocking = false

	update_state()
	tiles_updated.emit()
