extends Area2D

@export var speed: float = 200.0 # Velocidad del cohete (píxeles por segundo)
@export var end_position: Vector2 # Posición de destino (inicio del mapa)

func _physics_process(delta: float) -> void:
	# Mover el cohete hacia la posición de destino
	position = position.move_toward(end_position, speed * delta)
	
	# Si el cohete está cerca del destino, destruirlo
	if position.distance_to(end_position) < 5.0:
		queue_free() # Destruye el cohete

func _ready() -> void:
	print("Cohete creado")
	connect("body_entered",_on_area_2d_body_entered)
	

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body._loseLife(position.x)
		print("¡Cohete colisionó con el jugador!")
		queue_free() # Destruye el cohete al colisionar
