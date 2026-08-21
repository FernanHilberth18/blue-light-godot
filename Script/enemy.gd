extends CharacterBody2D

const walk = 70
const gravedad = 980

func _ready():
	velocity.x = -walk
	$AnimatedSprite2D.play("walk")

func _physics_process(delta: float):
	velocity.y += gravedad * delta

	if is_on_wall():
		if !$AnimatedSprite2D.flip_h:
			velocity.x = walk
		else:
			velocity.x = -walk

	if velocity.x < 0:
		$AnimatedSprite2D.flip_h = false
	elif velocity.x > 0:
		$AnimatedSprite2D.flip_h = true

	move_and_slide()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body._loseLife(position.x)  # Asegúrate que el jugador tenga esta función
