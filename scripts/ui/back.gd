extends Button

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_return, 4)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _return():
	get_tree().change_scene_to_file("res://scenes/main/main_menu.tscn")
