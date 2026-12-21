extends Node2D

@export var texture: Texture2D
@export var spacing := 200   # píxeles entre cartas (123 = sin solape)
@export var curve := 15    # cuánto bajan las cartas de los extremos
@export var angle := 0.13

var player_pos: Array[Vector2] = []
var player_rot: Array[float] = []

#when table is loaded the players positions are set and saved
func _ready() -> void:
	var players := GlobalController.players
	for i in players:
		var d := i - (players - 1) / 2.0
		var s := Sprite2D.new()
		s.texture = texture
		s.position = Vector2(d * spacing, abs(d)**2 * -curve + 150)
		s.rotation = d * -angle
		player_pos.append(s.position)
		player_rot.append(s.rotation)
		add_child(s)
