extends Button

@onready var player_count := get_parent().get_node("PlayerCount")
@onready var bot_bar_container := get_parent().get_node("BotBarContainer")
@onready var names_container := get_parent().get_node("PlayerNamesContainer")

var name_inputs := []

func _ready() -> void:
	pressed.connect(_back)
	player_count.item_selected.connect(_on_player_count_selected)

	# Restore saved values
	player_count.selected = GlobalController.players - 3
	_update_name_inputs()
	bot_bar_container._update_bar()

func _back() -> void:
	get_tree().change_scene_to_file("res://scenes/main/main_menu.tscn")

func _on_player_count_selected(index: int) -> void:
	GlobalController.players = index + 3
	GlobalController.bots = 0
	bot_bar_container._update_bar()
	_update_name_inputs()

func _update_name_inputs() -> void:
	# Clear existing inputs
	for child in names_container.get_children():
		child.queue_free()
	name_inputs.clear()

	# Create name inputs for each player
	GlobalController.player_names = []
	for i in range(GlobalController.players):
		# HBoxContainer for label + input
		var row := HBoxContainer.new()
		row.size_flags_horizontal = 3

		var label := Label.new()
		label.text = "Player " + str(i + 1) + ":"
		label.custom_minimum_size = Vector2(80, 0)
		label.add_theme_font_size_override("font_size", 18)
		row.add_child(label)

		var input := LineEdit.new()
		input.text = "Player " + str(i + 1)
		input.size_flags_horizontal = 3
		input.add_theme_font_size_override("font_size", 18)
		input.text_submitted.connect(_on_name_edited.bind(i))
		input.focus_entered.connect(func(): input.select_all())
		row.add_child(input)

		names_container.add_child(row)
		name_inputs.append(input)
		GlobalController.player_names.append("Player " + str(i + 1))

func _on_name_edited(player_index: int, new_text: String) -> void:
	if new_text != "":
		GlobalController.player_names[player_index] = new_text
	else:
		GlobalController.player_names[player_index] = "Player " + str(player_index + 1)
