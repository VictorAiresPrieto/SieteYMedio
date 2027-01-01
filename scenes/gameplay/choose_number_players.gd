extends HSlider

func _draw() -> void:
	var font := get_theme_default_font()
	var font_size := get_theme_default_font_size()
	var grabber := get_theme_icon("grabber").get_width()
	var steps := roundi((max_value - min_value) / step)

	for i in steps + 1:
		var x := grabber / 2.0 + (size.x - grabber) * i / steps
		var text := str(int(min_value + i * step))
		draw_string(font, Vector2(x - 50, size.y + font_size), text, HORIZONTAL_ALIGNMENT_CENTER, 100, font_size)
