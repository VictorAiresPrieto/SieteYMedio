extends Control

@onready var label := $Label

func _ready() -> void:
	GlobalController.new_round_started.connect(_update_text)
	_update_text()

func _update_text() -> void:
	label.text = "Round: " + str(GlobalController.round)
