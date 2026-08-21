extends PathFollow2D

var speed: float = 0.19


func _process(delta):
	progress_ratio += delta * speed
