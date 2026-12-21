extends Sprite2D

const CARD_SIZE := Vector2(123, 190)

var deck: Array = []
@onready var location := get_parent()

func _ready() -> void:
	texture = preload("res://sprites/cards/spanish_cards.png")
	region_enabled = true
	visible = false  # hidden until the first Enter
	deck = range(40)
	deck.shuffle()

func _unhandled_input(event: InputEvent) -> void:
	if not GlobalController.is_dealing and GlobalController.game_phase == 1:
		if event.is_action_pressed("More") and len(deck) > 0:
			if GlobalController.player_points[GlobalController.current_player] < 7.5:
				give_card()
				GlobalController.count_cards()

		if event.is_action_pressed("Next"):
			GlobalController.players_standing[GlobalController.current_player] = true
			GlobalController.next_player()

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
