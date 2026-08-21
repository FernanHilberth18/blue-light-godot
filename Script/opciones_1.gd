extends Control

var embebido := false

func _on_back_from_options_pressed() -> void:
	if embebido:
		queue_free()
	else:
		get_tree().change_scene_to_file("res://Escenas/Opciones.tscn")

func _ready():
	_apply_translation()

func _apply_translation():
	for node in get_tree().get_nodes_in_group("translatable"):
		if node.has_method("set_text"):
			node.text = tr(node.name)

func _on_button_pressed() -> void:
	MusicController.set_volume_db(-80)

func _on_button_2_pressed() -> void:
	MusicController.set_volume_db(-25)

func _on_button_3_pressed() -> void:
	MusicController.set_volume_db(-10)

func _on_button_4_pressed() -> void:
	MusicController.set_volume_db(2)

func _on_button_5_pressed() -> void:
	MusicController.set_volume_db(8)
