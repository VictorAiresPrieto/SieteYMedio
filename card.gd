extends Sprite2D

const CARD_SIZE := Vector2(123, 190)

var deck: Array = []

func _ready() -> void:
	texture = preload("res://spanish_cards.png")
	region_enabled = true
	visible = false  # hidden until the first Enter

func _unhandled_input(event: InputEvent) -> void:
	
	if event.is_action_pressed("ui_accept"):
		if deck.is_empty():
			deck = range(40)
			deck.shuffle()
		var card: int = deck.pop_back()
		var column := card % 10
		@warning_ignore("integer_division")
		var row: = card / 10
		region_rect = Rect2(CARD_SIZE * Vector2(column, row), CARD_SIZE)
		visible = true
