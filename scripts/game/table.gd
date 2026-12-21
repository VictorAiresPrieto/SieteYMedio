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

	# Reset game state for a new game
	GlobalController.cards_left = 40
	GlobalController.cards_left_updated.emit()

	# Initialize second round state before dealing starts
	GlobalController.game_phase = 1
	GlobalController.players_standing = []
	GlobalController.player_points = []
	for i in range(GlobalController.players):
		GlobalController.players_standing.append(false)
		GlobalController.player_points.append(0)
		
	# Initialize player names if empty
	if GlobalController.player_names.size() == 0:
		for i in range(GlobalController.players):
			GlobalController.player_names.append("Player " + str(i + 1))
			
	for i in range(GlobalController.players):
		card_node.give_card()
		GlobalController.count_cards()
		GlobalController.next_player()
		await get_tree().create_timer(0.5).timeout

	GlobalController.is_dealing = false
