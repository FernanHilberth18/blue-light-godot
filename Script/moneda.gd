extends Node2D
signal coinCollected

func _ready():
	add_to_group("Monedas")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		$AudioStreamPlayer2D.play()
		await get_tree().create_timer(0.1).timeout
		emit_signal("coinCollected")
		queue_free()
