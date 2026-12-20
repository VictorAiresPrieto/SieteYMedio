extends Node2D

@onready var card_node := $players_location/cards

func _ready() -> void:

	GlobalController.current_player = 0
	deal_first_round()

func deal_first_round():

	GlobalController.is_dealing = true

	for i in range(GlobalController.players):
		card_node.give_card()
		GlobalController.count_cards()
		GlobalController.next_player()
		await get_tree().create_timer(0.5).timeout

	GlobalController.is_dealing = false
