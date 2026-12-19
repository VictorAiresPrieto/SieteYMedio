extends Node

signal cards_left_updated
signal current_card_updated

var cards_left := 40
var suit := ""
var value := 0.0

func count_cards():
	cards_left += -1
	cards_left_updated.emit()

func read_card(row, column):

	if row == 1:
		suit = "clubs"
	elif row == 2:
		suit = "swords"
	elif row == 3:
		suit = "cups"
	elif row == 4:
		suit = "coins"
	if column > 7:
		value = 0.5
	else:
		value = column
	
	current_card_updated.emit()
