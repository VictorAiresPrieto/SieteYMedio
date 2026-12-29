extends Sprite2D

@onready var p = find_parent("Game")

const CARD_SIZE := Vector2(123,190)
var players_pos : Array = []

func _ready() -> void:
	self_modulate.a = 0.0
	set_positions()

func set_positions():
	players_pos.clear()
	for i in p.num_players:
		var d = i - (p.num_players - 2) / 2.0
		var pos = Vector2(d * 150, 150 - d * d * 15)
		if i == p.num_players - 1:
			pos = Vector2(0, -200)
		players_pos.append(pos)

func give_card(card: int, current_player: int):

	var column :=  card % 10
	@warning_ignore("integer_division")
	var row := card / 10
	var s := Sprite2D.new()

	s.texture = texture
	s.region_enabled = true
	s.region_rect = Rect2(CARD_SIZE * Vector2(column, row), CARD_SIZE)
	s.position = players_pos[current_player]
	s.scale = Vector2(0.9,0.9)

	add_child(s)
	s.add_to_group("cards")

func clear_table():
	for child in get_children():
		remove_child(child)
		child.queue_free()
