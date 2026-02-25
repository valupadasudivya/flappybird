extends CharacterBody2D

@export var gravity: float = 1200.0
@export var jump_force: float = -400.0

var alive: bool = true

func _physics_process(delta):
	if not alive:
		return

	# Apply gravity every frame
	velocity.y += gravity * delta

	# Jump on SPACE, Enter, or screen tap
	if Input.is_action_just_pressed("ui_accept"):
		velocity.y = jump_force

	move_and_slide()

	# Tilt bird based on speed (visual polish)
	rotation = deg_to_rad(clamp(velocity.y * 0.05, -30.0, 90.0))

	# Fell off bottom or flew off top = game over
	if position.y > 1400 or position.y < -100:
		_game_over()

	# Hit a pipe = game over
	if get_slide_collision_count() > 0:
		_game_over()

func _game_over():
	if not alive:
		return
	alive = false
	velocity = Vector2.ZERO
	get_tree().call_group("ui", "show_game_over")
	await get_tree().create_timer(2.0).timeout
	get_tree().reload_current_scene()
