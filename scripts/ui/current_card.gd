class_name CurrentCardUI
extends Control

@export var label: Label

func _ready() -> void:
	GameManager.current_card_updated.connect(_update_text)
	_update_text()

func _update_text() -> void:
	label.text = "Current Card: " + GameManager.suit + " " + str(GameManager.value)
