extends Control

var embebido := false

func _ready():
	_apply_translation()

func _apply_translation():
	for node in get_tree().get_nodes_in_group("translatable"):
		if node.has_method("set_text"):
			node.text = tr(node.name)


func _on_options_volume_pressed() -> void:
	var volumen = preload("res://Escenas/Opciones_1.tscn").instantiate()
	volumen.embebido = embebido
	add_child(volumen)

func _on_options_resolution_pressed() -> void:
	var resolucion = preload("res://Escenas/Opciones_2.tscn").instantiate()
	resolucion.embebido = embebido
	add_child(resolucion)


func _on_back_from_options_pressed() -> void:
	if embebido:
		queue_free()  # Solo cerrar si está dentro del juego
	else:
		get_tree().change_scene_to_file("res://Escenas/menú_del_juego.tscn")
