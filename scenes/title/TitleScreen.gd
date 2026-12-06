extends Control

export(Array, String) var sprite_paths
export(Array, String) var label_texts
export(Array, String) var sfx_paths

const FileUtils = preload("res://scripts/FileUtils.gd")
const TextUtils = preload("res://scripts/TextUtils.gd")

func _ready() -> void:
	randomize()
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	Settings.load_data()
	if randf() < (1.0 / 5.0):
		alternate_title_screen()

func alternate_title_screen() -> void:
	if label_texts.size() != sprite_paths.size() or sprite_paths.size() != sfx_paths.size() or label_texts.empty():
		return

	var screen_index := randi() % label_texts.size()
	var sprite_path := sprite_paths[screen_index].rstrip(".import")
	var sfx_path := sfx_paths[screen_index]

	var mario_sprite := get_node("VBoxContainer/IdleMario")
	if ResourceLoader.exists(sprite_path) and mario_sprite and mario_sprite.texture:
		var old_size: Vector2 = mario_sprite.texture.get_size()
		var new_tex = ResourceLoader.load(sprite_path, "Texture")
		if new_tex:
			mario_sprite.texture = new_tex
			var new_size: Vector2 = new_tex.get_size()
			if new_size.x > 0 and new_size.y > 0:
				mario_sprite.scale *= (old_size / new_size)

	var mario_label := get_node("VBoxContainer/Mario")
	if mario_label:
		mario_label.text = label_texts[screen_index]
		mario_label.bbcode_text = "\n" + TextUtils.center(TextUtils.wave(TextUtils.rainbow(mario_label.text)))

	var on_click_sfx := get_node("VBoxContainer/IdleMario/Meow")
	if on_click_sfx and ResourceLoader.exists(sfx_path):
		on_click_sfx.stream = ResourceLoader.load(sfx_path)
