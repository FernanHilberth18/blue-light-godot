extends PathFollow2D

var speed: float = 0.7

func _process(delta):
	progress_ratio += delta * speed
