class_name CardsLeftUI
extends Control

@export var label: Label

func _ready() -> void:
	GameManager.cards_left_updated.connect(_update_text)
	_update_text()

func _update_text() -> void:
	label.text = "Cards Left: " + str(GameManager.cards_left)
