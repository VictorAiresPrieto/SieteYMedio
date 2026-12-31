extends HSlider


func _ready() -> void:
	tick_count = int(round((max_value - min_value) / step)) + 1
	queue_redraw()

func _draw() -> void:
	var count := int(round((max_value - min_value) / step)) + 1
	if count < 2:
		return

	var font := get_theme_default_font()
	var font_size := get_theme_default_font_size()
	var grabber_width := get_theme_icon("grabber").get_width()
	var usable_width := size.x - grabber_width

	for i in count:
		var text := str(int(min_value + i * step))
		var x := grabber_width / 2.0 + usable_width * i / (count - 1)
		var text_width := font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
		var pos := Vector2(x - text_width / 2.0, size.y + font_size)
		draw_string(font, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size)
