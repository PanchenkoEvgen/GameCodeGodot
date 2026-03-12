extends Node2D

@onready var music: AudioStreamPlayer = $%musicAudioStreamPlayer
@onready var timer: Timer = $Timer
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var characterhand_parallax: ParallaxLayer = $ParallaxBackground/characterhandParallax

var cards_in_hand := 0
var enemyTurnStart := true

func _process(delta: float) -> void:
	#options
	music.volume_db = Global.musicVolume
	
	#gameplay
	
	if enemyTurnStart:
		_turn_start(2)
	
	if !turnGlobal.isPlayerTurn:
		var enemy_turn := true
		while(enemy_turn):
			enemy_turn = _enemy_turn()
		#determine who won
		var isPlayerWon := false
		if turnGlobal.enenmyScore > 21 and turnGlobal.playerScore <= 21:
			isPlayerWon = true
		elif turnGlobal.enenmyScore < turnGlobal.playerScore and turnGlobal.playerScore <= 21:
			isPlayerWon = true
		if isPlayerWon:
			print("player won")
		elif !isPlayerWon and turnGlobal.enenmyScore > 21:
			print("draw")
		elif turnGlobal.playerScore == turnGlobal.enenmyScore:
			print("draw")
		else:
			print("player lost")
		turnGlobal._reset_data()
		enemyTurnStart = true


func _turn_start(cards : int):
	animation_player.play("character_walks_in")
	if characterhand_parallax.get_child_count() > 0:
		var children = characterhand_parallax.get_children()
		for c in children:
			characterhand_parallax.remove_child(c)
			c.queue_free()
	cards_in_hand = 0
	for i in range(cards):
		_deal_one_to_enemy()
	enemyTurnStart = false
	
func _enemy_turn():
	if turnGlobal.enenmyScore >= 21 or turnGlobal.enenmyScore > turnGlobal.playerScore or turnGlobal.playerScore > 21:
		return false
	var favorable_card_probability = Global._calculate_probability(21-turnGlobal.enenmyScore)
	var random_desicion = RandomNumberGenerator.new().randf_range(0,1)
	if random_desicion < favorable_card_probability:
		_deal_one_to_enemy()
		return true
	return false
	
func _deal_one_to_enemy():
	var card = Global._draw_card()
	_add_card_to_a_hand(card)
	if card.get("value") == "ace" and (turnGlobal.enenmyScore+11) > 21:
		turnGlobal.enenmyScore += 1
	else:
		turnGlobal.enenmyScore += card.get("points")

func _add_card_to_a_hand(card : Dictionary):
	var newCard = Sprite2D.new()
	newCard.texture = ResourceLoader.load(card.get("sprite"))
	cards_in_hand += 1
	characterhand_parallax.add_child(newCard, true)
	if cards_in_hand > 5:
		var cards = characterhand_parallax.get_children()
		for i in range(0,cards.size()):
			cards[i].position = Vector2(240 + i*32, 270)
	else:
		newCard.position = Vector2(176 + cards_in_hand*64,270)
