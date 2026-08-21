extends CanvasLayer

var heart1
var heart2
var heart3

func _ready():
	heart1 = get_node("Heart1")
	heart2 = get_node("Heart2")
	heart3 = get_node("Heart3")

	GameManager.apply_translation()

	for coin in get_tree().get_nodes_in_group("Monedas"):
		if not coin.is_connected("coinCollected", Callable(self, "handleCoinCollected")):
			coin.connect("coinCollected", Callable(self, "handleCoinCollected"))

	$CoinsCollectedText.text = str(GameManager.coins_total)
	$VICTORY_LABEL.visible = false
	$DEATH_LABEL.visible = false

func handleCoinCollected():
	GameManager.coins_total += 1
	print("Coin collected")
	$CoinsCollectedText.text = str(GameManager.coins_total)

	match GameManager.coins_total:
		6:
			GameManager.level_coin_checkpoint = 6
			$VICTORY_LABEL.visible = true
			await get_tree().create_timer(3).timeout
			get_tree().change_scene_to_file("res://Escenas/Nivel 2.tscn")
		16:
			GameManager.level_coin_checkpoint = 16
			$VICTORY_LABEL.visible = true
			await get_tree().create_timer(3).timeout
			get_tree().change_scene_to_file("res://Escenas/Nivel 3.tscn")
		28:
			GameManager.level_coin_checkpoint = 28
			$VICTORY_LABEL.visible = true
			await get_tree().create_timer(3).timeout
			MusicController.change_music("res://Musica/POL-spinning-gears-short.wav")
			get_tree().change_scene_to_file("res://Escenas/menú_del_juego.tscn")
			

func mostrar_muerte():
	$DEATH_LABEL.visible = true
	await get_tree().create_timer(2.71).timeout
	$DEATH_LABEL.visible = false

func handleHearts(lifes):
	if lifes <= 2:
		heart3.visible = false
	if lifes <= 1:
		heart2.visible = false
	if lifes <= 0:
		heart1.visible = false
