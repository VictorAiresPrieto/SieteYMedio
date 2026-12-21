extends Control

@onready var label := $Label

var players_cards := []
var current_player := 0

func _ready() -> void:

	GlobalController.current_card_updated.connect(cards_x_player)
	GlobalController.current_card_updated.connect(_update_text)
	GlobalController.current_card_updated.connect(points_x_player)
	GlobalController.current_player_updated.connect(next_player)

	for i in range(GlobalController.players):
		players_cards.append([])

func points_x_player():
	GlobalController.player_points[GlobalController.current_player] += GlobalController.value
	GlobalController.check_bust(GlobalController.current_player)

func next_player():
	current_player += 1

func cards_x_player():
	players_cards[GlobalController.current_player].append([GlobalController.suit, GlobalController.value])

func _update_text():
	label.text = "Player Card List: " + str(players_cards)
