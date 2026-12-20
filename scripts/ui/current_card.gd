extends Control

@onready var label := $Label

func _ready() -> void:
	GlobalController.current_card_updated.connect(_update_text)

func _update_text():
	label.text = "Current Card: " + GlobalController.suit + " " +  str(GlobalController.value)
