extends TileMapLayer

@export var players := 5
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var width := get_viewport_rect().size.x
	var height := get_viewport_rect().size.y
	for i in range(players):
		set_cell(local_to_map(Vector2(((width/players+1)*(i+1)),height/2)), 0, Vector2i(0,0), 1)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
