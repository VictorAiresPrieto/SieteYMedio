class_name GameManager
extends Node

signal cards_left_updated
signal current_card_updated
signal current_player_updated

var players := 6
var cards_left := 40

var suit: String = ""
var value: float = 0.0

var _deck: SpanishDeck
var _turn: TurnManager

func _ready() -> void:
	_deck = SpanishDeck.new()
	_turn = TurnManager.new()
	_turn.player_count = players
	_turn.current_player_changed.connect(_on_current_player_changed)

func deal_card() -> Dictionary:
	var result := _deck.deal()
	if result.is_empty():
		return {}

	cards_left -= 1
	cards_left_updated.emit()

	suit = result.suit
	value = result.value
	current_card_updated.emit()

	return result

func next_player() -> void:
	_turn.next_player()

func cards_remaining() -> int:
	return _deck.cards_remaining()

func get_current_player() -> int:
	return _turn.get_current_player()

func _on_current_player_changed(new_player: int) -> void:
	current_player_updated.emit()
