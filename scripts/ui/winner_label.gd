extends Control

@onready var label := $Label

func _ready() -> void:
	GlobalController.game_winner_updated.connect(_update_text)
	_update_text()

func _update_text() -> void:
	if GlobalController.winner_players.size() == 0:
		label.text = "Winner: None"
		return
	
	var names := []
	for i in GlobalController.winner_players:
		var player_name := "Player " + str(i + 1)
		if i < GlobalController.player_names.size():
			player_name = GlobalController.player_names[i]
		names.append(player_name)
	label.text = "Winner: " + ", ".join(names)
