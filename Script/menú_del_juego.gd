extends Control 
@onready var language_selector := $HBoxContainer/OptionButton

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

	# Seleccionar el idioma actual en el menú
	var lang_index = languages.values().find(GameManager.current_language)
	if lang_index != -1:
		language_selector.select(lang_index)

	# Aplicar traducción al cargar
	GameManager.apply_translation()

	# Conectar evento de cambio
	language_selector.connect("item_selected", _on_language_selected)
	
	MusicController.change_music("res://Musica/POL-spinning-gears-short.wav")

func _on_language_selected(index):
	var lang_name = language_selector.get_item_text(index)
	var lang_code = languages[lang_name]
	GameManager.set_language(lang_code)

func _on_menu_start_pressed() -> void:
	get_tree().change_scene_to_file("res://Escenas/Niveles.tscn")

func _on_menu_options_pressed() -> void:
	get_tree().change_scene_to_file("res://Escenas/Opciones.tscn")

func _on_button_3_pressed() -> void:
	get_tree().quit()


func _on_credi_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Escenas/creditos.tscn")


func _on_info_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Escenas/información.tscn")
