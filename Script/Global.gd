extends Node

var idioma_actual := "es"

func aplicar_traduccion():
	TranslationServer.set_locale(idioma_actual)
	for node in get_tree().get_nodes_in_group("translatable"):
		if node.has_method("set_text"):
			node.text = tr(node.name)
