extends Control

@export var label: Label
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalController.cards_left_updated.connect(_update_text)

func _update_text():
	label.text = "Cards Left: " + str(GlobalController.cards_left)
