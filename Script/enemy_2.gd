extends CharacterBody2D

const walk = 70
const gravedad = 980

func _ready():
	velocity.x = -walk
	$AnimatedSprite2D.play("walk")

func _physics_process(delta: float):
	velocity.y += gravedad * delta

	if is_on_wall():
		velocity.x *= -1  # invierte la dirección

	# CORREGIDO: dirección correcta del sprite
	if velocity.x < 0:
		$AnimatedSprite2D.flip_h = true
	elif velocity.x > 0:
		$AnimatedSprite2D.flip_h = false

	move_and_slide()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body._loseLife(position.x)
