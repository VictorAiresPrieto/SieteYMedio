extends Control

@onready var label := $Label

func _ready() -> void:
	GlobalController.player_bust_updated.connect(_update_text)
	_update_text()

func _update_text() -> void:
	if GlobalController.players_bust.size() == 0:
		label.text = "Lost: None"
		return

	var lost_players := []
	for i in range(GlobalController.players_bust.size()):
		if GlobalController.players_bust[i]:
			lost_players.append("P" + str(i + 1))
	if lost_players.size() > 0:
		label.text = "Lost: " + ", ".join(lost_players)
	else:
		label.text = "Lost: None"
