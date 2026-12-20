extends Control

@onready var label := $Label

func _ready() -> void:
	GlobalController.cards_left_updated.connect(_update_text)

func _update_text():
	label.text = "Cards Left: " + str(GlobalController.cards_left)
