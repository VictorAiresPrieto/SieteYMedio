extends Sprite2D

const CARD_SIZE := Vector2(123, 190)

var deck: Array = []
var next_player := 0

@onready var location := get_parent()

func _ready() -> void:
	texture = preload("res://spanish_cards.png")
	region_enabled = true
	visible = false  # hidden until the first Enter
	deck = range(40)
	deck.shuffle()

func _unhandled_input(event: InputEvent) -> void:

	if event.is_action_pressed("More") and len(deck) > 0:
		give_card()
		GlobalController.count_cards()

	if event.is_action_pressed("Next"):
		GlobalController.next_player()
		end_turn()

func give_card():

	var card: int = deck.pop_back()
	var column := card % 10
	@warning_ignore("integer_division")
	var row: = card / 10
	var s := Sprite2D.new()
	s.texture = texture
	s.region_enabled = true
	s.region_rect = Rect2(CARD_SIZE * Vector2(column, row), CARD_SIZE)
	s.position = location.player_pos[next_player]
	s.rotation = location.player_rot[next_player]
	s.scale = Vector2(0.9, 0.9)
	location.add_child(s)
	GlobalController.read_card(row, column)

func end_turn():

	if next_player == location.players-1:
		next_player = 0
	else:
		next_player += 1
