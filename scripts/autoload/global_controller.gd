extends Node

signal cards_left_updated
signal current_card_updated
signal current_player_updated

var players := 6
var cards_left := 40
var suit := ""
var value := 0.0
var current_player := 0
var is_dealing := false
var game_phase := 0
var players_standing := []
var player_points := []
var bots := 0

func count_cards():

	cards_left += -1

	cards_left_updated.emit()

func read_card(row, column):

	if row == 0:
		suit = "Clubs"
	elif row == 1:
		suit = "Swords"
	elif row == 2:
		suit = "Cups"
	elif row == 3:
		suit = "Golds"

	if column > 6:
		value = 0.5
	else:
		value = column+1

	current_card_updated.emit()

func next_player():

	if current_player < players-1:
		current_player += 1
	else:
		current_player = 0

	current_player_updated.emit()
