extends Node

# ----------------------------
# PAUSA
# ----------------------------
var pause_scene = preload("res://Escenas/menú_pausa.tscn")
var pause_instance: Node = null

func toggle_pause():
	if pause_instance:
		pause_instance.queue_free()
		pause_instance = null
		get_tree().paused = false
	else:
		pause_instance = pause_scene.instantiate()
		get_tree().current_scene.add_child(pause_instance)
		get_tree().paused = true

# ----------------------------
# IDIOMA
# ----------------------------
var current_language := "es"

func _ready():
	load_language()
	apply_translation()

func set_language(lang_code: String) -> void:
	current_language = lang_code
	TranslationServer.set_locale(lang_code)
	apply_translation()
	save_language()

func apply_translation():
	for node in get_tree().get_nodes_in_group("translatable"):
		if node.has_method("set_text"):
			node.text = tr(node.name)

func save_language():
	var config = ConfigFile.new()
	config.set_value("settings", "language", current_language)
	config.save("user://settings.cfg")

func load_language():
	var config = ConfigFile.new()
	if config.load("user://settings.cfg") == OK:
		current_language = config.get_value("settings", "language", "es")
		TranslationServer.set_locale(current_language)

# ----------------------------
# MONEDAS GLOBALES
# ----------------------------
var coins_total := 0
var level_coin_checkpoint := 0  # ← Esta línea es clave para restaurar progreso al morir
