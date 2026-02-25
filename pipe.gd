extends Node2D

@export var speed: float = 250.0

func _process(delta):
	position.x -= speed * delta

	# Delete pipe when it moves off the left side of the screen
	if position.x < -200:
		queue_free()
