extends Node2D

@export var pipe_scene: PackedScene

func _ready():
	$SpawnTimer.timeout.connect(_on_timer_timeout)

func _on_timer_timeout():
	if pipe_scene == null:
		push_error("PipeSpawner: pipe_scene is not set! Drag pipe.tscn into the Inspector.")
		return

	var pipe = pipe_scene.instantiate()
	# Spawn just off the right edge at a random height
	pipe.position = Vector2(900, randf_range(300, 950))
	get_parent().add_child(pipe)
