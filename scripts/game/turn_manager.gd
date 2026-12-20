class_name TurnManager
extends RefCounted

signal current_player_changed(new_player: int)

var player_count := 6
var current_player := 0

func set_player_count(count: int) -> void:
	player_count = count
	current_player = 0

func next_player() -> void:
	current_player = (current_player + 1) % player_count
	current_player_changed.emit(current_player)

func get_current_player() -> int:
	return current_player
