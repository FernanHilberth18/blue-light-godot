extends Control


func _ready():
	_apply_translation()

func _apply_translation():
	for node in get_tree().get_nodes_in_group("translatable"):
		if node.has_method("set_text"):
			node.text = tr(node.name)

func _on_back_from_options_pressed() -> void:
	get_tree().change_scene_to_file("res://Escenas/menú_del_juego.tscn")
