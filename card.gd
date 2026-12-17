extends Sprite2D

const CARD_SIZE := Vector2(123, 190)

var deck: Array = []

func _ready() -> void:
	texture = preload("res://spanish_cards.png")
	region_enabled = true
	visible = false  # hidden until the first Enter
	deck = range(40)
	deck.shuffle()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept") and len(deck) > 0:
		card_array_pos()
		visible = true

func card_array_pos():
	var card: int = deck.pop_back()
	var column := card % 10
	@warning_ignore("integer_division")
	var row: = card / 10
	region_rect = Rect2(CARD_SIZE * Vector2(column, row), CARD_SIZE)
