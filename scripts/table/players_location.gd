class_name PlayersLocation
extends Node2D

@export var players := 6
@export var texture: Texture2D
@export var spacing := 200   # pixels between cards (123 = no overlap)
@export var curve := 15      # how much the ends curve down
@export var angle := 0.13

var player_pos: Array[Vector2] = []
var player_rot: Array[float] = []

func _ready() -> void:
	for i in players:
		var d := i - (players - 1) / 2.0
		var s := Sprite2D.new()
		s.texture = texture
		s.position = Vector2(d * spacing, abs(d)**2 * -curve + 150)
		s.rotation = d * -angle
		player_pos.append(s.position)
		player_rot.append(s.rotation)
		add_child(s)
