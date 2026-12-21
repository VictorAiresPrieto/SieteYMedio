extends Node2D

@export var texture: Texture2D
@export var spacing := 200   # píxeles entre cartas (123 = sin solape)
@export var curve := 15    # cuánto bajan las cartas de los extremos
@export var angle := 0.13

var player_pos: Array[Vector2] = []
var player_rot: Array[float] = []
var cards_left_label: Label

#when table is loaded the players positions are set and saved
func _ready() -> void:
	var players: int = GlobalController.players
	# n-1 players in fan shape
	var fan_players := players - 1
	for i in range(fan_players):
		var d := i - (fan_players - 1) / 2.0
		var s := Sprite2D.new()
		s.texture = texture
		s.position = Vector2(d * spacing, abs(d)**2 * -curve + 150)
		s.rotation = d * -angle
		player_pos.append(s.position)
		player_rot.append(s.rotation)
		add_child(s)

	# Player at center left
	var center_player := Sprite2D.new()
	center_player.texture = texture
	center_player.position = Vector2(65, -200)
	center_player.rotation = 0
	player_pos.append(center_player.position)
	player_rot.append(center_player.rotation)
	add_child(center_player)

	# Card back at center right
	var deck_spot := Sprite2D.new()
	deck_spot.texture = texture
	deck_spot.position = Vector2(-65, -200)
	deck_spot.rotation = 0
	add_child(deck_spot)
	var deck_sprite := Sprite2D.new()
	deck_sprite.texture = preload("res://sprites/cards/card_back.png")
	deck_sprite.position = Vector2(-65, -200)
	deck_sprite.rotation = 0
	deck_sprite.scale = Vector2(0.9,0.9)
	add_child(deck_sprite)

	# Cards left label on card back
	cards_left_label = Label.new()
	cards_left_label.position = Vector2(-65, -200)
	cards_left_label.text = str(GlobalController.cards_left)
	cards_left_label.add_theme_font_size_override("font_size", 24)
	cards_left_label.add_theme_color_override("font_color", Color(1, 1, 1, 1))
	GlobalController.cards_left_updated.connect(_update_cards_left_label)
	add_child(cards_left_label)

func _update_cards_left_label() -> void:
	cards_left_label.text = str(GlobalController.cards_left)
	
