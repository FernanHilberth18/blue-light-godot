extends CanvasLayer

@onready var language_selector := $HBoxContainer/OptionButton
@onready var btn_resume := $VBoxContainer/MENU_PAUSE
@onready var btn_options := $VBoxContainer/MENU_OPTIONS
@onready var btn_exit := $VBoxContainer/MENU_EXIT

var languages = {
	"Español": "es",
	"English": "en",
	"Frances": "fr",
	"italiano": "it",
	"Portugues": "pt"
}

func _ready():
	# Agregar idiomas al OptionButton
	for lang in languages.keys():
		language_selector.add_item(lang)

	# Seleccionar el idioma actual guardado
	var lang_index = languages.values().find(GameManager.current_language)
	if lang_index != -1:
		language_selector.select(lang_index)

	# Aplicar traducción al cargar
	GameManager.apply_translation()

	# Conectar evento de cambio
	language_selector.connect("item_selected", _on_language_selected)

func _on_resume_pressed() -> void:
	get_tree().paused = false
	queue_free()

func _on_exit_pressed() -> void:
	get_tree().paused = false
	MusicController.change_music("res://Musica/POL-spinning-gears-short.wav")
	get_tree().change_scene_to_file("res://Escenas/menú_del_juego.tscn")

func _on_menu_options_pressed() -> void:
	var opciones = preload("res://Escenas/Opciones.tscn").instantiate()
	opciones.embebido = true
	add_child(opciones)

func _on_language_selected(index):
	var lang_name = language_selector.get_item_text(index)
	var lang_code = languages[lang_name]
	GameManager.set_language(lang_code)
