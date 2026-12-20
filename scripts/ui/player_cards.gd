class_name PlayerCardsUI
extends Control

@export var label: Label

var players_cards: Array = []
var current_player := 0

func _ready() -> void:
	GameManager.current_card_updated.connect(_on_card_dealt)
	GameManager.current_card_updated.connect(_update_text)
	GameManager.current_player_updated.connect(_on_next_player)

	for i in range(GameManager.players):
		players_cards.append([])

	_update_text()

func _on_next_player() -> void:
	current_player += 1

func _on_card_dealt() -> void:
	players_cards[GameManager.get_current_player()].append([GameManager.suit, GameManager.value])

func _update_text() -> void:
	label.text = "Player Card List: " + str(players_cards)
