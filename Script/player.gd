extends CharacterBody2D

const MOVE_SPEED = 120.0
const MAX_SPEED = 80.0
const JUMP_HEIGHT = -300.0
const GRAVITY = 900.0
const DAMAGE_FLASH_DURATION = 0.8

@onready var sprite = $Sprite2D
@onready var animationPlayer = $AnimationPlayer
@onready var death_sound = $DeathSound

var lifes = 3
var is_blinking = false

func _physics_process(delta):
	velocity.y += GRAVITY * delta
	var friction = false

	if Input.is_action_pressed("ui_right"):
		sprite.flip_h = true
		animationPlayer.play("animacion2")
		velocity.x = min(velocity.x + MOVE_SPEED * delta, MAX_SPEED)
	elif Input.is_action_pressed("ui_left"):
		sprite.flip_h = false
		animationPlayer.play("animacion2")
		velocity.x = max(velocity.x - MOVE_SPEED * delta, -MAX_SPEED)
	else:
		animationPlayer.play("animacion1")
		friction = true

	if is_on_floor() and Input.is_action_just_pressed("ui_accept"):
		velocity.y = JUMP_HEIGHT
		animationPlayer.play("animacion3")

	if friction:
		velocity.x = lerp(velocity.x, 0.0, 10 * delta)
	else:
		velocity.x = lerp(velocity.x, 0.0, 1 * delta)

	if not is_on_floor():
		animationPlayer.play("animacion3")

	move_and_slide()

func _loseLife(enemyposx):
	if is_blinking:
		return

	if position.x < enemyposx:
		velocity.x = -200
		velocity.y = -100
	else:
		velocity.x = 200
		velocity.y = -100

	lifes -= 1
	print("Hemos perdido una vida. Vidas restantes: " + str(lifes))

	# Aplicar el mismo volumen configurado al sonido de daño
	$HurtSound.volume_db = 35
	$HurtSound.play()

	var hud = get_tree().get_current_scene().get_node_or_null("HUD")
	if hud:
		hud.handleHearts(lifes)

	_start_blinking()

	if lifes <= 0 and hud:
		MusicController.stop_music()

		# Aplicar volumen al sonido de muerte también
		death_sound.volume_db = MusicController.volume
		death_sound.play()

		hud.mostrar_muerte()

		var cam = get_node_or_null("Camera2D")
		if cam:
			cam.enabled = false

		set_physics_process(false)
		if $CollisionShape2D:
			$CollisionShape2D.call_deferred("set_disabled", true)

		var fall_time := 2.71
		var fall_speed := 500
		var timer := get_tree().create_timer(fall_time)
		while not timer.time_left == 0:
			position.y += fall_speed * get_process_delta_time()
			await get_tree().process_frame

		call_deferred("_restart_scene")




func _restart_scene():
	if is_inside_tree():
		GameManager.coins_total = GameManager.level_coin_checkpoint
		get_tree().reload_current_scene()

func _start_blinking():
	is_blinking = true
	var blink_times = int(DAMAGE_FLASH_DURATION / 0.1)
	for i in range(blink_times):
		sprite.visible = not sprite.visible
		await get_tree().create_timer(0.1).timeout
	sprite.visible = true
	is_blinking = false

func add_Coin():
	var canvasLayer = get_tree().get_current_scene().find_node("HUD", true, false)
	if canvasLayer:
		canvasLayer.handleCoinCollected()
