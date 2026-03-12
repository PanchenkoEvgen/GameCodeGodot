extends Node

var allcards := [
	{"suit" : "hearts", "value" : "two", "points" : 2, "sprite" : "res://assets/sprites/cards/twoofhearts.png"},
	{"suit" : "diamonds", "value" : "two", "points" : 2, "sprite" : "res://assets/sprites/cards/aceofdiamonds.png"},
	{"suit" : "spades", "value" : "two", "points" : 2, "sprite" : "res://assets/sprites/cards/aceofspades.png"},
	{"suit" : "clubs", "value" : "two", "points" : 2, "sprite" : "res://assets/sprites/cards/twoofclubs.png"},
	{"suit" : "hearts", "value" : "three", "points" : 3, "sprite" : "res://assets/sprites/cards/threeofhearts.png"},
	{"suit" : "diamonds", "value" : "three", "points" : 3, "sprite" : "res://assets/sprites/cards/aceofdiamonds.png"},
	{"suit" : "spades", "value" : "three", "points" : 3, "sprite" : "res://assets/sprites/cards/aceofspades.png"},
	{"suit" : "clubs", "value" : "three", "points" : 3, "sprite" : "res://assets/sprites/cards/threeofclubs.png"},
	{"suit" : "hearts", "value" : "four", "points" : 4, "sprite" : "res://assets/sprites/cards/fourofhearts.png"},
	{"suit" : "diamonds", "value" : "four", "points" : 4, "sprite" : "res://assets/sprites/cards/aceofdiamonds.png"},
	{"suit" : "spades", "value" : "four", "points" : 4, "sprite" : "res://assets/sprites/cards/aceofspades.png"},
	{"suit" : "clubs", "value" : "four", "points" : 4, "sprite" : "res://assets/sprites/cards/fourofclubs.png"},
	{"suit" : "hearts", "value" : "five", "points" : 5, "sprite" : "res://assets/sprites/cards/fiveofhearts.png"},
	{"suit" : "diamonds", "value" : "five", "points" : 5, "sprite" : "res://assets/sprites/cards/aceofdiamonds.png"},
	{"suit" : "spades", "value" : "five", "points" : 5, "sprite" : "res://assets/sprites/cards/aceofspades.png"},
	{"suit" : "clubs", "value" : "five", "points" : 5, "sprite" : "res://assets/sprites/cards/fiveofclubs.png"},
	{"suit" : "hearts", "value" : "six", "points" : 6, "sprite" : "res://assets/sprites/cards/sixofhearts.png"},
	{"suit" : "diamonds", "value" : "six", "points" : 6, "sprite" : "res://assets/sprites/cards/aceofdiamonds.png"},
	{"suit" : "spades", "value" : "six", "points" : 6, "sprite" : "res://assets/sprites/cards/aceofspades.png"},
	{"suit" : "clubs", "value" : "six", "points" : 6, "sprite" : "res://assets/sprites/cards/sixofclubs.png"},
	{"suit" : "hearts", "value" : "seven", "points" : 7, "sprite" : "res://assets/sprites/cards/sevenofhearts.png"},
	{"suit" : "diamonds", "value" : "seven", "points" : 7, "sprite" : "res://assets/sprites/cards/aceofdiamonds.png"},
	{"suit" : "spades", "value" : "seven", "points" : 7, "sprite" : "res://assets/sprites/cards/aceofspades.png"},
	{"suit" : "clubs", "value" : "seven", "points" : 7, "sprite" : "res://assets/sprites/cards/sevenofclubs.png"},
	{"suit" : "hearts", "value" : "eight", "points" : 8, "sprite" : "res://assets/sprites/cards/eightofhearts.png"},
	{"suit" : "diamonds", "value" : "eight", "points" : 8, "sprite" : "res://assets/sprites/cards/aceofdiamonds.png"},
	{"suit" : "spades", "value" : "eight", "points" : 8, "sprite" : "res://assets/sprites/cards/aceofspades.png"},
	{"suit" : "clubs", "value" : "eight", "points" : 8, "sprite" : "res://assets/sprites/cards/eightofclubs.png"},
	{"suit" : "hearts", "value" : "nine", "points" : 9, "sprite" : "res://assets/sprites/cards/nineofhearts.png"},
	{"suit" : "diamonds", "value" : "nine", "points" : 9, "sprite" : "res://assets/sprites/cards/aceofdiamonds.png"},
	{"suit" : "spades", "value" : "nine", "points" : 9, "sprite" : "res://assets/sprites/cards/aceofspades.png"},
	{"suit" : "clubs", "value" : "nine", "points" : 9, "sprite" : "res://assets/sprites/cards/nineofclubs.png"},
	{"suit" : "hearts", "value" : "ten", "points" : 10, "sprite" : "res://assets/sprites/cards/tenofhearts.png"},
	{"suit" : "diamonds", "value" : "ten", "points" : 10, "sprite" : "res://assets/sprites/cards/aceofdiamonds.png"},
	{"suit" : "spades", "value" : "ten", "points" : 10, "sprite" : "res://assets/sprites/cards/aceofspades.png"},
	{"suit" : "clubs", "value" : "ten", "points" : 10, "sprite" : "res://assets/sprites/cards/tenofclubs.png"},
	{"suit" : "hearts", "value" : "jack", "points" : 10, "sprite" : "res://assets/sprites/cards/aceofheards.png"},
	{"suit" : "diamonds", "value" : "jack", "points" : 10, "sprite" : "res://assets/sprites/cards/aceofdiamonds.png"},
	{"suit" : "spades", "value" : "jack", "points" : 10, "sprite" : "res://assets/sprites/cards/aceofspades.png"},
	{"suit" : "clubs", "value" : "jack", "points" : 10, "sprite" : "res://assets/sprites/cards/jackofclubs.png"},
	{"suit" : "hearts", "value" : "queen", "points" : 10, "sprite" : "res://assets/sprites/cards/aceofheards.png"},
	{"suit" : "diamonds", "value" : "queen", "points" : 10, "sprite" : "res://assets/sprites/cards/aceofdiamonds.png"},
	{"suit" : "spades", "value" : "queen", "points" : 10, "sprite" : "res://assets/sprites/cards/aceofspades.png"},
	{"suit" : "clubs", "value" : "queen", "points" : 10, "sprite" : "res://assets/sprites/cards/queenofclubs.png"},
	{"suit" : "hearts", "value" : "king", "points" : 10, "sprite" : "res://assets/sprites/cards/aceofheards.png"},
	{"suit" : "diamonds", "value" : "king", "points" : 10, "sprite" : "res://assets/sprites/cards/aceofdiamonds.png"},
	{"suit" : "spades", "value" : "king", "points" : 10, "sprite" : "res://assets/sprites/cards/aceofspades.png"},
	{"suit" : "clubs", "value" : "king", "points" : 10, "sprite" : "res://assets/sprites/cards/kingofclubs.png"},
	{"suit" : "hearts", "value" : "ace", "points" : 11, "sprite" : "res://assets/sprites/cards/aceofheards.png"},
	{"suit" : "diamonds", "value" : "ace", "points" : 11, "sprite" : "res://assets/sprites/cards/aceofdiamonds.png"},
	{"suit" : "spades", "value" : "ace", "points" : 11, "sprite" : "res://assets/sprites/cards/aceofspades.png"},
	{"suit" : "clubs", "value" : "ace", "points" : 11, "sprite" : "res://assets/sprites/cards/aceofclubs.png"}
	]

var allcards_count := allcards.size()

var current_card : Card

var deckArray := []
var playedoffArray := []

var probabilityDeck := {}

var deckSize := 0

var playerScore := 0
var enenmyScore := 0

var isPlayerTurn := true
var isTurnStart := true

func _reset_data():
	for i in range(allcards_count	):
		var card = allcards[RandomNumberGenerator.new().randi_range(0,allcards.size()-1)]
		deckArray.append(card)
	deckSize = deckArray.size()
	
	probabilityDeck = {
	1:4, 2:4, 3:4, 4:4, 5:4, 6:4, 7:4, 8:4, 9:4, 10:16
	}
	
	playerScore = 0
	enenmyScore = 0
	
	isPlayerTurn = true
	isTurnStart = true
