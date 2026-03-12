extends Control

@onready var scoreBar = $%scoreLabel
@onready var hitButton = $%hitmeButton
@onready var endButton = $%endturnButton
@onready var player_hand: CardHolder = %playerhand
@onready var item_description: Sprite2D = %ItemDescription

@onready var item_slot_1: ItemSlot = %item_slot1
@onready var item_slot_2: ItemSlot = %item_slot2
@onready var item_slot_3: ItemSlot = %item_slot3

var item_slots : Array
var next_item_slot : int = 0

func _ready() -> void:
	item_slots = [item_slot_1, item_slot_2, item_slot_3]
	_turn_start(2)
	_give_item()

func _process(delta: float) -> void:
	if turnGlobal.isTurnStart:
		_turn_start(2)
	#visual refresh
	scoreBar.text = str(turnGlobal.playerScore) + "/" + str(turnGlobal.enenmyScore)

func _deal_one_to_player():
	var card = Global._draw_card()
	player_hand._add_card(card)

func _turn_start(cards_dealt : int):
	turnGlobal.isTurnStart = false
	if player_hand.get_child_count() > 0:
		var children = player_hand.get_children()
		for c in children:
			player_hand.remove_child(c)
			c.queue_free()
	for i in range(cards_dealt):
		_deal_one_to_player()
	hitButton.disabled = false
	endButton.disabled = false

func _give_item():
	for i in item_slots:
		if i.item == "none":
			i._add_item()
			break
		else:
			print("no empty slots")

func _on_hitme_button_pressed() -> void:
	if turnGlobal.deckSize != 0:
		_deal_one_to_player()

func _on_endturn_button_pressed() -> void:
	print(turnGlobal.allcards.size())
	turnGlobal.isPlayerTurn = false
	hitButton.disabled = true
	endButton.disabled = true
