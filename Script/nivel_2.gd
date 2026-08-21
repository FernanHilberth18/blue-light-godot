extends Node2D

func _ready():
	# Cambia la música del nivel
	MusicController.change_music("res://Musica/POL-star-way-short.wav")

func _input(event):
	if event.is_action_pressed("ui_cancel"):
		print("🔁 ESC presionado")
		GameManager.toggle_pause()
