extends Control

@onready var scoreBar = $%scoreLabel
@onready var hitButton = $%hitmeButton
@onready var endButton = $%endturnButton
@onready var menuPanel = $%menuPanelContainer
@onready var optionsContainer = $%optionsContainer
@onready var music_slider = $%musicHSlider
@onready var sfx_slider: HSlider = %SFXHSlider
@onready var drinkdescription_panel_container: PanelContainer = $drinkdescriptionPanelContainer
@onready var itemslot_1: ItemSlot = %itemslot1
@onready var itemslot_2: ItemSlot = %itemslot2
@onready var itemslot_3: ItemSlot = %itemslot3
@onready var drinkdescription_label: Label = %drinkdescriptionLabel
@onready var player_hand: CardHolder = %playerhand

const newcard := preload("res://Scenes/objects/card.tscn")

var cards_in_hand : int = 0

func _ready() -> void:
	music_slider.value = Global.musicVolume
	sfx_slider.value = Global.SFXVolume
	_turn_start(2)

func _process(delta: float) -> void:
	#visual refresh
	scoreBar.text = str(turnGlobal.playerScore) + "/" + str(turnGlobal.enenmyScore)
	
	if turnGlobal.isTurnStart:
		_turn_start(2)
	
	#input handler
	if Input.is_action_just_released("show_in_game_menu") or Input.is_action_just_released("back"):
		if optionsContainer.visible:
			optionsContainer.visible = false
			menuPanel.visible = true
		else:
			menuPanel.visible = !menuPanel.visible
#turns

func _deal_one_to_player():
	var card = Global._draw_card()
	player_hand._add_card(card.get("sprite"))
	if card.get("value") == "ace" and (turnGlobal.playerScore+11) > 21:
		turnGlobal.playerScore += 1
	else:
		turnGlobal.playerScore += card.get("points")

func _turn_start(cards_dealt : int):
	turnGlobal.isTurnStart = false
	if player_hand.get_child_count() > 0:
		var children = player_hand.get_children()
		for c in children:
			player_hand.remove_child(c)
			c.queue_free()
	cards_in_hand = 0
	for i in range(cards_dealt):
		_deal_one_to_player()
	hitButton.disabled = false
	endButton.disabled = false

func _on_hitme_button_pressed() -> void:
	if turnGlobal.deckSize != 0:
		_deal_one_to_player()

func _on_endturn_button_pressed() -> void:
	turnGlobal.isPlayerTurn = false
	hitButton.disabled = true
	endButton.disabled = true
#menu
func _on_exit_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/mainmenu.tscn")

func _on_options_button_pressed() -> void:
	menuPanel.visible = false
	optionsContainer.visible = true

func _on_back_button_pressed() -> void:
	menuPanel.visible = true
	optionsContainer.visible = false
#options
func _on_music_h_slider_value_changed(value: float) -> void:
	Global.musicVolume = music_slider.value
func _on_sfxh_slider_value_changed(value: float) -> void:
	Global.SFXVolume = sfx_slider.value
#drinks
func _on_drinkslot_1_mouse_entered() -> void:
	drinkdescription_panel_container.visible = true

func _on_drinkslot_1_mouse_exited() -> void:
	drinkdescription_panel_container.visible = false

func _on_drinkslot_2_mouse_entered() -> void:
	drinkdescription_panel_container.visible = true

func _on_drinkslot_2_mouse_exited() -> void:
	drinkdescription_panel_container.visible = false

func _on_drinkslot_3_mouse_entered() -> void:
	drinkdescription_panel_container.visible = true

func _on_drinkslot_3_mouse_exited() -> void:
	drinkdescription_panel_container.visible = false
