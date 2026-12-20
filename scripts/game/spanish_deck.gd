class_name SpanishDeck
extends RefCounted

const CARD_COUNT := 40

var deck: Array[int] = []

func _init() -> void:
	reset()

func reset() -> void:
	deck = range(CARD_COUNT)
	deck.shuffle()

func deal() -> Dictionary:
	if deck.is_empty():
		return {}

	var card := deck.pop_back()
	var column := card % 10
	var row := card div 10

	var suit: String
	match row:
		0: suit = "Clubs"
		1: suit = "Swords"
		2: suit = "Cups"
		3: suit = "Golds"
		_: suit = "Unknown"

	var value: float
	if column > 6:
		value = 0.5
	else:
		value = column + 1.0

	return {
		"card_index": card,
		"column": column,
		"row": row,
		"suit": suit,
		"value": value
	}

func cards_remaining() -> int:
	return deck.size()
