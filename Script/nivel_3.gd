extends Node2D
#NIVEL 3
func _ready():
	# Cambia la música del nivel
	MusicController.change_music("res://Musica/POL-test-your-skills-short.wav")

func _input(event):
	if event.is_action_pressed("ui_cancel"):
		print("🔁 ESC presionado")
		GameManager.toggle_pause()


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		$CPUParticles2D.emitting = !$CPUParticles2D.emitting
		
