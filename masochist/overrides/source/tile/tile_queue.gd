extends "res://source/tile/tile_queue.gd"


func generate_queued_tile(face=null, allow_variation := true, census: LetterCensus = null, add_to_census: bool = true, letter_rng: RNG = rng.letter, variation_rng: RNG = rng.variation) -> TileInfo:
	var tile_info := TileInfo.create()
	tile_info.set_type(Globals.TileType.NONE)

	if face != null:
		tile_info.set_face(face)
	else:
		if Game.player.crits_are_wildcards() and Game.tile_board.roll_crit() and (not Game.player.get_crit_chance().keys().has("REPLACE_CRIT_WITH")):
				tile_info.set_face("*")
		else:
			if Game.main.tutorial.active:
				tile_info.set_face(Letters.get_random_letter(census, letter_rng, Game.main.tutorial.exclude_letters))
			else:
				tile_info.set_face(Letters.get_random_letter(census, letter_rng))

	if allow_variation:
		apply_tile_variation(tile_info, variation_rng)

	if census != null and add_to_census:
		if queued_tile_is_census_valid(tile_info):
			census.add_letter(tile_info.faces[0])

	return tile_info
