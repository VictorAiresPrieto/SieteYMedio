class_name Card
extends Sprite2D

const CARD_SIZE := Vector2(123, 190)

@onready var _texture: Texture2D = preload("res://assets/textures/spanish_cards.png")

func show_card(card_data: Dictionary) -> void:
	texture = _texture
	region_enabled = true
	region_rect = Rect2(CARD_SIZE * Vector2(card_data.column, card_data.row), CARD_SIZE)
	scale = Vector2(0.9, 0.9)
	visible = true

func hide() -> void:
	visible = false
