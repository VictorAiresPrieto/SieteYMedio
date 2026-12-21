extends Button

@onready var player_count := get_parent().get_node("PlayerCount")
@onready var bot_bar_container := get_parent().get_node("BotBarContainer")

func _ready() -> void:
	pressed.connect(_back)
	player_count.item_selected.connect(_on_player_count_selected)

func _back() -> void:
	get_tree().change_scene_to_file("res://scenes/main/main_menu.tscn")

func _on_player_count_selected(index: int) -> void:
	GlobalController.players = index + 2
	GlobalController.bots = 0
	bot_bar_container._update_bar()
