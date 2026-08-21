extends Control

var embebido := false

func _on_button_pressed() -> void:
	# Poner en pantalla completa
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)

func _ready():
	_apply_translation()

func _apply_translation():
	for node in get_tree().get_nodes_in_group("translatable"):
		if node.has_method("set_text"):
			node.text = tr(node.name)

func _on_button_3_pressed() -> void:
	# Poner la ventana en modo ventana normal
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)


func _on_button_4_pressed() -> void:
	# Minimizar la ventana
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_MINIMIZED)


func _on_back_from_options_pressed() -> void:
	if embebido:
		queue_free()
	else:
		get_tree().change_scene_to_file("res://Escenas/Opciones.tscn")
