extends Spell
var used = false
var critamount = 0
var hurtamount = 3

#static func _instantiate_spell(_id: String) -> Spell:
#	"masochist:blood_sacrifice".spell_data.character_specific = true
#	return

func set_status_tooltips():
	status_tooltips = [TileStatus.CRIT]

var is_enhancing_word: = false

func _ready() -> void :
	spell_data.character_specific = true
	word_builder.post_tile_stats.connect(_on_word_builder_post_tile_stats)
	word_builder.submitted_word.connect(_on_submit_word)


func _use():
	is_enhancing_word = true
	critamount += 0.5
	word_builder.update()

	
	AudioManager.play_sound(Sounds.SPELLS.SLICE)
	Game.screenshake(4, 0.32)
	Game.player.hurt(hurtamount, Globals.DamageType.DIRECT, true)
	
	_post_use()
	
	
func _on_word_builder_post_tile_stats(_words):
	if is_enhancing_word:
		word_builder.damage_multiplier += critamount
		word_builder.defense_multiplier += critamount
		
func _on_submit_word(_words, _damage, _do_end_turn):
	await Game.timeout(0.5)
	is_enhancing_word = false
	critamount = 0
	
