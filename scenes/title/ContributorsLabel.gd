extends RichTextLabel

onready var _contributors: Contributors = preload("res://scenes/title/Contributors.gd").new()

func _ready() -> void:
	_update_label()


func _update_label() -> void:
	var lines = _contributors.get_lines_randomized()
	if lines.empty():
		return
	var formatted := []
	for line in lines:
		var s := str(line).strip_edges().to_upper()
		if s.empty() or s == "NULL":
			continue
		var n := s.length()
		var p1 := int(ceil(n / 3.0))
		var p2 := int(ceil(2.0 * n / 3.0))
		formatted.append("[color=green]%s[/color][color=white]%s[/color][color=black]%s[/color]" % [
			s.substr(0, p1),
			s.substr(p1, p2 - p1),
			s.substr(p2)
		])
	if formatted.empty():
		bbcode_text = ""
		return
	bbcode_text = "\n[wave amp=100 freq=2]%s[/wave]" % "\n".join(PoolStringArray(formatted))


func _on_Timer_timeout() -> void:
	_update_label()
