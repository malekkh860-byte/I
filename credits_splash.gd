extends CanvasLayer

func _band(top, bottom, color):
	var r = ColorRect.new()
	r.color = color
	add_child(r)
	r.anchor_left = 0
	r.anchor_right = 1
	r.anchor_top = top
	r.anchor_bottom = bottom
	r.margin_left = 0
	r.margin_right = 0
	r.margin_top = 0
	r.margin_bottom = 0

func _label(top, bottom, text, color):
	var l = Label.new()
	l.text = text
	l.align = Label.ALIGN_CENTER
	l.valign = Label.VALIGN_CENTER
	l.add_color_override("font_color", color)
	add_child(l)
	l.anchor_left = 0
	l.anchor_right = 1
	l.anchor_top = top
	l.anchor_bottom = bottom
	l.margin_left = 0
	l.margin_right = 0
	l.margin_top = 0
	l.margin_bottom = 0
	return l

func _ready():
	layer = 100
	pause_mode = Node.PAUSE_MODE_PROCESS
	get_tree().paused = true

	_band(0.0, 0.3334, Color(0.0, 0.5, 0.2))
	_band(0.3334, 0.6667, Color(1, 1, 1))
	_band(0.6667, 1.0, Color(0, 0, 0))

	var l1 = _label(0.0, 0.3334, "Made by", Color(1, 1, 1))
	var l2 = _label(0.3334, 0.6667, "Malek Khallouf", Color(0.8, 0.0, 0.1))
	var l3 = _label(0.6667, 1.0, "Based on A Little Game Called Mario", Color(1, 1, 1))

	yield(get_tree(), "idle_frame")
	for l in [l1, l2, l3]:
		l.rect_pivot_offset = l.rect_size / 2
		l.rect_scale = Vector2(3, 3)

	yield(get_tree().create_timer(3.0), "timeout")
	get_tree().paused = false
	queue_free()
