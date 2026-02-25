extends CharacterBody2D

# ── Bird ──────────────────────────────────────────────
# Procedurally drawn bird with wing animation, physics,
# and input handling. Emits game_over_triggered on death.

signal game_over_triggered

const GRAVITY    := 1800.0
const JUMP_FORCE := -520.0

var alive     := false
var _wing_a   := 0.0
var _wing_dir := 1.0

func _ready() -> void:
	add_to_group("player")

func start() -> void:
	alive    = true
	rotation = 0.0
	velocity = Vector2.ZERO

func _physics_process(delta: float) -> void:
	# Wing always animates
	_wing_a += delta * 9.0 * _wing_dir
	if _wing_a > 0.55:
		_wing_dir = -1.0
	if _wing_a < -0.55:
		_wing_dir = 1.0
	queue_redraw()

	if not alive:
		# Idle bob on menu screen
		position.y = get_viewport_rect().size.y * 0.5 + sin(Time.get_ticks_msec() * 0.002) * 10.0
		return

	# Gravity
	velocity.y += GRAVITY * delta
	move_and_slide()

	# Tilt based on velocity
	rotation = deg_to_rad(clampf(velocity.y * 0.044, -28.0, 90.0))

	# Bounds check
	var vp := get_viewport_rect().size
	if position.y > vp.y - 75.0 or position.y < -60.0:
		_die()
		return

	# Pipe collision
	if get_slide_collision_count() > 0:
		_die()

func _input(event: InputEvent) -> void:
	if not alive:
		return
	var jumped := false
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_SPACE or event.physical_keycode == KEY_SPACE:
			jumped = true
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		jumped = true
	if jumped:
		flap()

func flap() -> void:
	velocity.y = JUMP_FORCE
	_wing_a = -0.9

func _die() -> void:
	if not alive:
		return
	alive = false
	velocity = Vector2.ZERO
	game_over_triggered.emit()

# ── Procedural bird drawing ──────────────────────────
func _draw() -> void:
	# Shadow
	draw_circle(Vector2(2.0, 5.0), 18.0, Color(0.0, 0.0, 0.0, 0.12))

	# Wing (animated)
	var wy := 5.0 + _wing_a * 16.0
	var wing_pts := PackedVector2Array([
		Vector2(-8.0, 2.0),
		Vector2(-22.0, wy - 5.0),
		Vector2(-24.0, wy + 7.0),
		Vector2(-10.0, wy + 10.0),
		Vector2(-4.0, 10.0),
	])
	draw_colored_polygon(wing_pts, Color(1.0, 0.70, 0.02))

	# Body — golden yellow
	draw_circle(Vector2.ZERO, 20.0, Color(1.0, 0.85, 0.08))

	# Belly highlight
	draw_circle(Vector2(-3.0, 5.0), 12.0, Color(1.0, 0.96, 0.72))

	# Beak
	var beak_pts := PackedVector2Array([
		Vector2(14.0, -5.0),
		Vector2(30.0, 0.0),
		Vector2(14.0, 6.0),
	])
	draw_colored_polygon(beak_pts, Color(1.0, 0.50, 0.0))
	draw_line(Vector2(14.0, 0.0), Vector2(29.0, 0.0), Color(0.80, 0.30, 0.0), 1.5)

	# Eye white
	draw_circle(Vector2(8.0, -8.0), 7.5, Color(1.0, 1.0, 1.0))
	# Pupil
	draw_circle(Vector2(10.0, -7.0), 4.0, Color(0.15, 0.12, 0.20))
	# Eye shine
	draw_circle(Vector2(11.0, -9.0), 2.0, Color(1.0, 1.0, 1.0, 0.95))

	# Feather tuft on top
	var tuft_col := Color(1.0, 0.70, 0.02)
	draw_circle(Vector2(-1.0, -21.0), 4.5, tuft_col)
	draw_circle(Vector2(5.0, -23.0), 4.0, tuft_col)
	draw_circle(Vector2(11.0, -21.0), 3.5, tuft_col)
