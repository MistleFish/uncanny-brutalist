extends "res://source/enemies/brutalist.gd"

var coolStupidFureakingSprite:Sprite2D

func _on_word_submitted(words: WordList, _damage: int, _ending_turn: bool) -> void :
	super._on_word_submitted(words, _damage, _ending_turn)
	if "uncanny" in words.words:
		deal_damage(player, 10)
		#print("is uncanny.... fuck off cunt...")
	if "canny" in words.words:
		player.heal(10, false)
		#print("woa... you ARE canny!")

func _ready():
	super._ready()
	#print('this should beee running?')
	coolStupidFureakingSprite = Sprite2D.new()
	coolStupidFureakingSprite.texture = load("res://mods/uncanny_brutalist/canny.png")
	tile_board.add_child(coolStupidFureakingSprite)
	#tile_board.add_child()

func apply_fish(tile: Tile, fish: Fish) -> void :
	if fish.rng.randi_range(1, 3) == 1:
		tile.add_status(TileStatus.BLEED)

func _process(delta: float) -> void:
#	super._process(delta)
	if coolStupidFureakingSprite != null:
		coolStupidFureakingSprite.global_position = tile_board.global_position
		coolStupidFureakingSprite.visible = sprite.heart_sprite.visible
		coolStupidFureakingSprite.global_scale = Vector2(0.35, 0.35)
