extends Sprite2D

const CARD_SIZE := Vector2(123, 190)

var deck: Array = []
var card_dealt = false
@onready var location := get_parent()

func _ready() -> void:
	texture = preload("res://sprites/cards/spanish_cards.png")
	region_enabled = true
	visible = false  # hidden until the first Enter
	deck = range(40)
	deck.shuffle()

func _unhandled_input(event: InputEvent) -> void:
	if not GlobalController.is_dealing:
		if event.is_action_pressed("More") and len(deck) > 0:
			give_card()
			GlobalController.count_cards()
			card_dealt = true
		if event.is_action_pressed("Next") and card_dealt:
			GlobalController.next_player()
			card_dealt = false

func give_card():

	var card: int = deck.pop_back()
	var column := card % 10
	@warning_ignore("integer_division")
	var row: = card / 10
	var s := Sprite2D.new()
	
	s.texture = texture
	s.region_enabled = true
	s.region_rect = Rect2(CARD_SIZE * Vector2(column, row), CARD_SIZE)
	s.position = location.player_pos[GlobalController.current_player]
	s.rotation = location.player_rot[GlobalController.current_player]
	s.scale = Vector2(0.9, 0.9)
	
	location.add_child(s)
	GlobalController.read_card(row, column)
