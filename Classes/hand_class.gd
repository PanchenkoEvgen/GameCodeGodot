class_name CardHolder extends Node2D
@export var Size : Vector2
@export var left_limit : float
@export var right_limit : float
@export var start_pos : float

var cards_in_hand := []

const card := preload("res://Scenes/objects/card.tscn")

func _ready() -> void:
	pass

func _add_card(card_dict : Dictionary):
	var newchild = card.instantiate()
	newchild.texture = ResourceLoader.load(card_dict.get("sprite"))
	newchild.suit = card_dict.get("suit")
	newchild.value = card_dict.get("value")
	newchild.points = card_dict.get("points")
	cards_in_hand.append(newchild)
	self.add_child(newchild, true)
	if card_dict.get("value") == "ace" and (turnGlobal.playerScore+11) > 21:
		turnGlobal.playerScore += 1
	else:
		turnGlobal.playerScore += card_dict.get("points")
	_update_card_pos()

func _remove_card(card : Card):
	cards_in_hand.erase(card)
	self.remove_child(card)
	if card.value == "ace":
		turnGlobal.playerScore -= 1
	else:
		turnGlobal.playerScore -= card.points
	_update_card_pos()

func _update_card_pos():
	var children_count = self.get_child_count()
	var first_child_x_position : float = start_pos-32*(children_count-1)
	var child_y_position = self.Size[1]/2-10
	var children = self.get_children()
	if self.get_child_count() <= 6:
		for i in range(children_count):
			children[i].position = Vector2(first_child_x_position + 67*i,child_y_position)
	else:
		for i in range(children_count):
			children[i].position = Vector2(left_limit + (right_limit-left_limit)/(children_count-1)*i,child_y_position)
