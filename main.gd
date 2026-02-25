extends Node2D

# ── Main ──────────────────────────────────────────────
# Game coordinator: connects signals from UI and Bird,
# handles pipe spawning and difficulty scaling.

@export var pipe_scene: PackedScene

var _speed    := 260.0
var _gap      := 240.0
var _timer    := 0.0
var _interval := 1.6
var _running  := false

@onready var _bird  : CharacterBody2D = $Bird
@onready var _ui    : CanvasLayer     = $UI
@onready var _cam   : Camera2D        = $Camera2D
@onready var _audio : Node            = $AudioManager
@onready var _pipes : Node2D          = $PipeContainer

func _ready() -> void:
	_ui.start_requested.connect(_on_start)
	_ui.restart_requested.connect(_on_restart)
	_bird.game_over_triggered.connect(_on_die)

func _process(delta: float) -> void:
	if not _running:
		return
	_timer += delta
	if _timer >= _interval:
		_timer = 0.0
		_spawn_pipe()

func _on_start() -> void:
	# Clear old pipes
	for child in _pipes.get_children():
		child.queue_free()
	# Reset difficulty
	_speed    = 260.0
	_gap      = 240.0
	_timer    = 0.0
	_interval = 1.6
	_running  = true
	# Reset bird
	_bird.position = Vector2(120.0, get_viewport_rect().size.y * 0.5)
	_bird.start()
	_bird.flap()
	_audio.play_flap()
	_ui.show_playing()

func _on_restart() -> void:
	get_tree().reload_current_scene()

func _on_die() -> void:
	_running = false
	_cam.shake()
	_audio.play_die()
	_ui.show_game_over()

func _spawn_pipe() -> void:
	if pipe_scene == null:
		return
	var vp := get_viewport_rect().size
	var half := _gap * 0.5
	var min_center := half + 90.0
	var max_center := vp.y - 85.0 - half
	var center_y := randf_range(min_center, max_center)
	var p := pipe_scene.instantiate()
	p.position = Vector2(vp.x + 60.0, center_y)
	p.speed    = _speed
	p.half_gap = half
	p.scored.connect(_on_pipe_scored)
	_pipes.add_child(p)

func _on_pipe_scored() -> void:
	var s: int = _ui.add_score()
	_audio.play_score()
	# Increase difficulty
	_speed    = 260.0 + s * 4.0
	_gap      = maxf(150.0, 240.0 - s * 3.0)
	_interval = maxf(0.85, 1.6 - s * 0.025)
