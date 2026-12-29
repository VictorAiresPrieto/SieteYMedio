extends Control

@onready var podium = $MarginContainer/VBoxContainer/Podium

var colors: Array = [Color.GOLD, Color.SILVER, Color.SADDLE_BROWN, Color.DIM_GRAY, Color.WEB_GRAY, Color.DARK_GRAY]

func _ready():
	podium.size_flags_vertical = Control.SIZE_EXPAND_FILL
	podium.alignment = BoxContainer.ALIGNMENT_CENTER

	var ranking = GlobalController.deaths.duplicate()  # worst to best
	for player_name in GlobalController.players:
		if player_name not in ranking:
			ranking.append(player_name)  # the winner goes last

	var total = ranking.size()
	var distance = 300.0 / total

	for place in total:
		var height = 100 + distance * (total - 1 - place)
		if place == 0:
			height += 75
		if place < 3:
			height += 75
		add_column(ranking[-1 - place], height, place)

func add_column(player_name: String, height: float, place: int) -> void:
	var column = VBoxContainer.new()
	column.alignment = BoxContainer.ALIGNMENT_END  # line up the bottoms
	podium.add_child(column)
	if place % 2 == 1:
		podium.move_child(column, 0)  # odd places go to the left

	var label = Label.new()
	label.text = player_name
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", 20)
	column.add_child(label)

	var rect = ColorRect.new()
	rect.custom_minimum_size = Vector2(150, height)  # width, height
	rect.custom_maximum_size = Vector2(150, height)  # width, height
	rect.color = colors[mini(place, colors.size() - 1)]
	column.add_child(rect)
