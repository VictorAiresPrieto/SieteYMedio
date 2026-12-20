extends Node2D

@onready var card_node := $players_location/cards
@onready var menu_toggle := $CanvasLayer/MenuToggle
@onready var menu_panel := $CanvasLayer/MenuPanel

func _ready() -> void:
	GlobalController.current_player = 0
	menu_toggle.pressed.connect(_toggle_menu)
	deal_first_round()

func _toggle_menu() -> void:
	menu_panel.visible = not menu_panel.visible

func deal_first_round():
	GlobalController.is_dealing = true

	for i in range(GlobalController.players):
		card_node.give_card()
		GlobalController.count_cards()
		GlobalController.next_player()
		await get_tree().create_timer(0.5).timeout

	GlobalController.is_dealing = false
