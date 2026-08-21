extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_jugar_button_pressed() -> void:
	get_tree().change_scene_to_file("res://SCENES/niveles.tscn")


func _on_opciones_button_pressed() -> void:
	get_tree().change_scene_to_file("res://SCENES/opciones.tscn")


func _on_salir_button_pressed() -> void:
	get_tree().quit()


func _on_credi_button_pressed() -> void:
	get_tree().change_scene_to_file("res://SCENES/creditos.tscn")


func _on_info_button_pressed() -> void:
	get_tree().change_scene_to_file("res://SCENES/información.tscn")
