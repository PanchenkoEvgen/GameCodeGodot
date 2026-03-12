extends Node

#vars

var playerHealth := 5
var enemyHealth := 3

#items
var item_used := "none"
var allItems := [{"itemname" : "beer", "itemsprite" : "res://assets/sprites/items/beer.png", "itemdesc" : "none"}]

#options

var musicVolume : float
var SFXVolume : float
#functions

func _ready() -> void:
	load_data()

#save data
var options_save := "res://optionssave.save"
func save_data():
	var save_file = FileAccess.open(options_save, FileAccess.WRITE)
	var save_dict = {
		"musicVolume" : musicVolume,
		"SFXVolume" : SFXVolume
	}
	save_file.store_var(save_dict)

func load_data():
	if FileAccess.file_exists(options_save):
		var save_file = FileAccess.open(options_save, FileAccess.READ)
		var save_dict = save_file.get_var()
		musicVolume = save_dict.get("musicVolume")
		SFXVolume = save_dict.get("SFXVolume")
	else:
		musicVolume = -60
		SFXVolume = -60
		

func _draw_card():
	var card = turnGlobal.deckArray[0]
	turnGlobal.deckArray.erase(card)
	turnGlobal.deckSize -= 1
	var pointsValue = card.get("points")
	if pointsValue == 11:
		turnGlobal.probabilityDeck.set(1, turnGlobal.probabilityDeck.get(1)-1)
	else:
		turnGlobal.probabilityDeck.set(pointsValue, turnGlobal.probabilityDeck.get(pointsValue)-1)
	return card
	
func _calculate_probability(score_needed):
	if score_needed >= 10:
		return 1
	if turnGlobal.deckSize == 0:
		return 0
	if score_needed <= 0:
		return 0
	var favorable_cards : float = 0
	for i in range(1, score_needed+1):
		favorable_cards += turnGlobal.probabilityDeck.get(i)
	return favorable_cards / turnGlobal.deckSize
