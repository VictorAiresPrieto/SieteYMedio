extends Node

signal cards_left_updated

var cards_left := 40

func count_cards():
	cards_left += -1
	cards_left_updated.emit()
