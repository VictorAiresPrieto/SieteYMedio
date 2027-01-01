extends GridContainer

@export var user_texture: Texture2D
@export var bot_texture: Texture2D

func update_pngs(users: int, bots: int):

	for child in get_children():
		remove_child(child)
		child.queue_free()

	for i in users:
		add_icon(user_texture)
	for j in bots:
		add_icon(bot_texture)
	
	%ChooseNames.name_boxes()

func add_icon(texture: Texture2D):
	var icon = TextureRect.new()
	icon.texture = texture
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.custom_minimum_size = Vector2(64, 64)  # icon size
	add_child(icon)
