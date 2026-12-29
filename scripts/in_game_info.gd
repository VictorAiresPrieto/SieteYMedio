extends Control

@onready var toggle_menu = $ToggleMenu
@onready var info_menu = $InfoMenu
@onready var exit_info_menu = $InfoMenu/ExitInfoMenu

func _ready() -> void:
	toggle_menu.visible = true
	info_menu.visible = false
	toggle_menu.pressed.connect(info_menu_toggle)
	exit_info_menu.pressed.connect(info_menu_toggle)
	
func info_menu_toggle():
	toggle_menu.visible = not toggle_menu.visible
	info_menu.visible = not info_menu.visible
