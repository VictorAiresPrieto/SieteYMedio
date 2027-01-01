extends HBoxContainer

var num_players: int = 2
var users: int = 1
var bots: int = 1

func _ready() -> void:

	%ChooseNumberPlayers.value_changed.connect(update_values.bind(0).unbind(1))
	$Users/Left.pressed.connect(update_values.bind(-1))
	$Users/Right.pressed.connect(update_values.bind(1))
	$Bots/Left.pressed.connect(update_values.bind(1))
	$Bots/Right.pressed.connect(update_values.bind(-1))

	update_values(0)

func update_values(users_update: int):
	
	num_players = %ChooseNumberPlayers.value
	users = clampi(users + users_update, 1, num_players)
	$Users/Label.text = str(users)
	bots = num_players - users
	$Bots/Label.text = str(bots)
	$MarginContainer/PngContainer.update_pngs(users, bots)
