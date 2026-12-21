extends Node

signal cards_left_updated
signal current_card_updated
signal current_player_updated
signal player_bust_updated
signal game_winner_updated

var players := 7
var cards_left := 40
var suit := ""
var value := 0.0
var current_player := 0
var is_dealing := false
var game_phase := 0
var players_standing := []
var player_points := []
var players_bust := []
var bots := 0
var winner_players := []
var player_names := []

func _ready() -> void:
	for i in range(players):
		players_bust.append(false)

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

func check_bust(player_idx: int) -> void:
	if player_points[player_idx] > 7.5:
		players_bust[player_idx] = true
		player_bust_updated.emit()

func determine_winner() -> void:
	winner_players.clear()
	var bank_idx: int = players - 1
	var bank_bust: bool = players_bust[bank_idx]
	var bank_points: float = player_points[bank_idx]
	
	for i in range(players - 1):  # exclude bank
		if players_bust[i]:
			continue
		if bank_bust:
			winner_players.append(i)
		elif player_points[i] > bank_points:
			winner_players.append(i)
	
	game_winner_updated.emit()
