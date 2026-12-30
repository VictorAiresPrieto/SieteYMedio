extends HBoxContainer

signal update_png(users: int, bots: int)

var num_players: int = 7
var users: int = 1
var bots: int = 1

func _ready() -> void:

	update_png.connect($PngContainer.update_pngs)

	$Users/Left.pressed.connect(update_values.bind(-1, 0))
	$Users/Right.pressed.connect(update_values.bind(1, 0))
	$Bots/Left.pressed.connect(update_values.bind(0, -1))
	$Bots/Right.pressed.connect(update_values.bind(0, 1))

	update_values(0, 0)

func update_values(users_update: int, bots_update: int):

	users = clampi(users + users_update, 1, num_players - bots)
	$Users/Label.text = str(users)
	bots = clampi(bots + bots_update, 0, num_players - users)
	$Bots/Label.text = str(bots)

	update_png.emit(users, bots)
