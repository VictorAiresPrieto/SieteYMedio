extends Control

@onready var label := $Label

func _ready() -> void:
	GlobalController.current_card_updated.connect(_update_text)

func _update_text():
	var points_str := ""
	for i in range(GlobalController.players):
		if i > 0:
			points_str += ", "
		points_str += "P" + str(i + 1) + ": " + str(GlobalController.player_points[i])
	label.text = "Player Points: " + points_str
