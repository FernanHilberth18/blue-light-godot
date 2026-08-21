extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body._loseLife(position.x)  # Asegúrate que el jugador tenga esta función
		body.reset_to_start()
