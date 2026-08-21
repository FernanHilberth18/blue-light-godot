extends Control



func _ready():
	_apply_translation()

func _apply_translation():
	for node in get_tree().get_nodes_in_group("translatable"):
		if node.has_method("set_text"):
			node.text = tr(node.name)


func _on_back_from_levels_pressed() -> void:
	get_tree().change_scene_to_file("res://Escenas/menú_del_juego.tscn")


func _on_level_1_pressed() -> void:
	get_tree().change_scene_to_file("res://Escenas/Nivel 1.tscn")


func _on_level_2_pressed() -> void:
	get_tree().change_scene_to_file("res://Escenas/Nivel 2.tscn")


func _on_level_3_pressed() -> void:
	get_tree().change_scene_to_file("res://Escenas/nivel_3.tscn")
