extends Node2D
signal coinCollected

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("Monedas")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		$AudioStreamPlayer2D.play()
		await get_tree().create_timer(0.1).timeout
		emit_signal("coinCollected")
		queue_free()
