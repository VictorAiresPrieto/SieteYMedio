class_name Table
extends Node2D

@onready var _players_location: PlayersLocation = $PlayersLocation
@onready var _card_scene: PackedScene = preload("res://scenes/card.tscn")

func _ready() -> void:
	GameManager.cards_left_updated.connect(_on_cards_left_updated)
	GameManager.current_card_updated.connect(_on_current_card_updated)
	GameManager.current_player_updated.connect(_on_current_player_updated)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("More") and GameManager.cards_remaining() > 0:
		_deal_card()

	if event.is_action_pressed("Next"):
		GameManager.next_player()

func _deal_card() -> void:
	var card_data := GameManager.deal_card()
	if card_data.is_empty():
		return

	var current_player := GameManager.get_current_player()
	var card_instance: Card = _card_scene.instantiate()
	card_instance.show_card(card_data)
	card_instance.position = _players_location.player_pos[current_player]
	card_instance.rotation = _players_location.player_rot[current_player]
	add_child(card_instance)

func _on_cards_left_updated() -> void:
	pass  # UI handles this via signals

func _on_current_card_updated() -> void:
	pass  # UI handles this via signals

func _on_current_player_updated() -> void:
	pass  # UI handles this via signals
