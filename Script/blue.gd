extends CharacterBody2D

const MOVE_SPEED = 400.0      # Aceleración
const MAX_SPEED = 180.0       # Velocidad máxima
const JUMP_HEIGHT = -600.0    # Impulso del salto
const GRAVITY = 1200.0        # Caída natural
const DAMAGE_FLASH_DURATION = 0.8
const MAX_JUMPS = 2  # máximo número de saltos permitidos

@onready var sprite = $AnimatedSprite2D
@onready var death_sound = $DeathSound
@onready var hurt_sound = $HurtSound  # Añadido para claridad

var lifes = 3
var is_blinking = false
var jumps_done = 0  # contador de saltos
var start_position: Vector2  # Almacena la posición inicial

func _ready() -> void:
	start_position = position  # Guarda la posición inicial al cargar la escena

func _physics_process(delta):
	velocity.y += GRAVITY * delta
	var friction = false
	var playing_animation = false

	if Input.is_action_pressed("ui_right"):
		sprite.flip_h = false
		velocity.x = min(velocity.x + MOVE_SPEED * delta, MAX_SPEED)
		playing_animation = true
	elif Input.is_action_pressed("ui_left"):
		sprite.flip_h = true
		velocity.x = max(velocity.x - MOVE_SPEED * delta, -MAX_SPEED)
		playing_animation = true

	# Si tocamos el suelo, reseteamos los saltos
	if is_on_floor():
		jumps_done = 0

	# Saltar
	if Input.is_action_just_pressed("ui_accept") and jumps_done < MAX_JUMPS:
		velocity.y = JUMP_HEIGHT
		jumps_done += 1
		sprite.play("jump")

	elif not is_on_floor():
		sprite.play("jump")
	elif playing_animation:
		sprite.play("walk")
	else:
		sprite.play("idle")

	# aplicar fricción
	if not playing_animation:
		velocity.x = lerp(velocity.x, 0.0, 2 * delta)  # Ajustado para menos fricción

	move_and_slide()

func _loseLife(enemyposx):
	if is_blinking:
		return

	velocity.x = 200 if position.x >= enemyposx else -200
	velocity.y = -100

	lifes -= 1
	print("Hemos perdido una vida. Vidas restantes: %s" % lifes)

	hurt_sound.volume_db = -5
	hurt_sound.play()

	var hud = get_tree().get_current_scene().get_node_or_null("HUD")
	if hud:
		hud.handleHearts(lifes)

	_start_blinking()

	if lifes <= 0 and hud:
		MusicController.stop_music()
		death_sound.volume_db = MusicController.volume
		death_sound.play()
		hud.mostrar_muerte()

		var cam = get_node_or_null("Camera2D")
		if cam:
			cam.enabled = false

		set_physics_process(false)
		if $CollisionShape2D:
			$CollisionShape2D.call_deferred("set_disabled", true)

		_start_death_fall()

func _start_death_fall():
	var tween = create_tween()
	tween.tween_property(self, "position:y", position.y + 500, 2.7).as_relative()
	tween.finished.connect(_restart_scene)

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

func reset_to_start() -> void:
	position = start_position  # Regresa al punto inicial
	velocity = Vector2.ZERO   # Resetea la velocidad
	jumps_done = 0            # Resetea los saltos         # Resta una vida al tocar la lava
	print("Jugador reiniciado en: %s" % start_position)

	hurt_sound.volume_db = -5
	hurt_sound.play()

	var hud = get_tree().get_current_scene().get_node_or_null("HUD")
	if hud:
		hud.handleHearts(lifes)

	_start_blinking()

	# Solo activa la muerte si las vidas llegan a 0
	if lifes <= 0 and hud:
		MusicController.stop_music()
		death_sound.volume_db = MusicController.volume
		death_sound.play()
		hud.mostrar_muerte()

		var cam = get_node_or_null("Camera2D")
		if cam:
			cam.enabled = false

		set_physics_process(false)
		if $CollisionShape2D:
			$CollisionShape2D.call_deferred("set_disabled", true)

		_start_death_fall()

func add_Coin():
	var canvasLayer = get_tree().get_current_scene().find_node("HUD", true, false)
	if canvasLayer:
		canvasLayer.handleCoinCollected()
