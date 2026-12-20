extends Button

@export var table: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_play, 4)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _play():
	get_tree().change_scene_to_packed(table)
