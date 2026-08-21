extends Node2D

@export var rocket_scene: PackedScene # Escena del cohete (Rocket.tscn)
@export var spawn_interval: float = 5.0 # Intervalo entre cohetes (segundos)

@onready var spawn_point: Marker2D = $inicio # Nodo de punto de generación
@onready var end_point: Marker2D = $final # Nodo de punto de destino
@onready var timer: Timer = $Timer # Nodo Timer para controlar el intervalo

func _ready() -> void:
	# Configurar el temporizador
	timer.wait_time = spawn_interval
	timer.one_shot = false
	timer.start()
	
func _on_timer_timeout() -> void:
	# Generar un nuevo cohete
	print("Timer activado")  # Para depuración
	var rocket = rocket_scene.instantiate()
	rocket.position = spawn_point.position
	rocket.end_position = end_point.position
	add_child(rocket)
