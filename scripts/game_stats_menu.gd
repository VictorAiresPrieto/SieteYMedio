extends GridContainer

@onready var p = find_parent("Game")

func _ready() -> void:
	
	if not p.dic_ready:
		await p.dic_created
	update_menu()

func update_menu():
	columns = p.num_players + 1
	
	add_cell("Names")
	for i in p.num_players:
		add_cell(p.player_names[i])

	add_cell("Money")
	for i in p.num_players:
		add_cell(str(p.players[p.player_names[i]]["money"]))

	add_cell("Points")
	for i in p.num_players:
		add_cell(str(p.players[p.player_names[i]]["round_points"]))

	add_cell("Bet")
	for i in p.num_players:
		add_cell(str(p.players[p.player_names[i]]["bet"]))
	
func clear_menu():
	for player_name in p.player_names:
		p.players[player_name]["round_points"] = 0
	for child in get_children():
		remove_child(child)
		child.queue_free()

func add_cell(text: String) -> void:
	var label = Label.new()
	label.text = text
	label.custom_minimum_size = Vector2(90, 10)  # width, height
	if text == p.player_names[p.num_players - 1]:
		label.add_theme_color_override("font_color", Color(0.72156864, 0.5254902, 0.043137256, 1))
	add_child(label)
	label.add_to_group("stats")

func update_cell(cell: int, new_text: String):
	get_child(cell).text = new_text
