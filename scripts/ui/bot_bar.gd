extends Control

@onready var bar_label := get_parent().get_node("BotBarLabel")

func _ready() -> void:
	_update_bar()

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var click_x: float = event.position.x
		var container_width: float = size.x
		if container_width > 0:
			var ratio: float = click_x / container_width
			var total: int = GlobalController.players
			# Inverted: clicking left adds bots, clicking right adds humans
			var new_bots: int = total - int(ratio * total + 0.5)
			if new_bots < 0:
				new_bots = 0
			elif new_bots > total - 1:
				new_bots = total - 1
			GlobalController.bots = new_bots
			_update_bar()
			queue_redraw()

func _update_bar() -> void:
	var total: int = GlobalController.players
	var bots: int = GlobalController.bots
	var humans: int = total - bots

	if humans < 1:
		humans = 1
		GlobalController.bots = total - humans
		bots = GlobalController.bots

	bar_label.text = "Humans: " + str(humans) + " / Bots: " + str(bots)
	queue_redraw()

func _draw() -> void:
	var total: int = GlobalController.players
	var bots: int = GlobalController.bots
	var humans: int = total - bots

	if humans < 1:
		humans = 1
		bots = total - humans

	var bar_width: float = size.x
	var bar_height: float = 20.0

	# Draw human bar (blue) - proportional width
	if humans > 0:
		var human_width: float = bar_width * float(humans) / float(total)
		draw_rect(Rect2(0, 0, human_width, bar_height), Color(0.2, 0.6, 1.0, 1.0))

	# Draw bot bar (red) - proportional width
	if bots > 0:
		var bot_x: float = bar_width * float(humans) / float(total)
		var bot_width: float = bar_width - bot_x
		draw_rect(Rect2(bot_x, 0, bot_width, bar_height), Color(0.6, 0.2, 0.2, 1.0))
