extends Node2D

# ── Pipe ──────────────────────────────────────────────
# Two collision bodies (top + bottom) + an Area2D score trigger.
# Draws gradient metallic pipes with caps procedurally.

signal scored

@export var speed:    float = 260.0
@export var half_gap: float = 120.0

const PIPE_W  := 80.0
const BODY_H  := 700.0
const CAP_H   := 30.0
const CAP_PAD := 12.0

var _done := false

func _ready() -> void:
	# Position collision bodies around the gap centre
	$TopPipe.position    = Vector2(0.0, -(half_gap + BODY_H * 0.5))
	$BottomPipe.position = Vector2(0.0,  (half_gap + BODY_H * 0.5))
	# Connect score area
	$ScoreArea.body_entered.connect(_on_body_entered)
	queue_redraw()

func _process(delta: float) -> void:
	position.x -= speed * delta
	if position.x < -PIPE_W - 200.0:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if _done:
		return
	if not body.is_in_group("player"):
		return
	_done = true
	scored.emit()

# ── Procedural pipe drawing ──────────────────────────
func _draw() -> void:
	_draw_single_pipe(true)   # top pipe
	_draw_single_pipe(false)  # bottom pipe

func _draw_single_pipe(is_top: bool) -> void:
	var hw := PIPE_W * 0.5

	# Body y-coordinates (from gap edge outward)
	var body_y: float
	if is_top:
		body_y = -(half_gap + BODY_H)
	else:
		body_y = half_gap

	# Cap y-coordinate (at the open end facing the gap)
	var cap_y: float
	if is_top:
		cap_y = -half_gap - CAP_H
	else:
		cap_y = half_gap

	# ── Pipe body (3 colour strips for 3D look) ──
	var dark  := Color(0.10, 0.52, 0.10)
	var mid   := Color(0.20, 0.76, 0.20)
	var light := Color(0.48, 0.94, 0.48)

	# Left shadow strip
	draw_rect(Rect2(-hw, body_y, PIPE_W * 0.28, BODY_H), dark)
	# Centre body
	draw_rect(Rect2(-hw + PIPE_W * 0.28, body_y, PIPE_W * 0.48, BODY_H), mid)
	# Right highlight strip
	draw_rect(Rect2(hw - PIPE_W * 0.24, body_y, PIPE_W * 0.24, BODY_H), light)

	# ── Cap (wider metallic band) ──
	var cap_x := -hw - CAP_PAD
	var cap_w := PIPE_W + CAP_PAD * 2.0
	var cap_dk := Color(0.06, 0.42, 0.06)
	var cap_md := Color(0.14, 0.64, 0.14)
	var cap_hi := Color(0.40, 0.88, 0.40)

	draw_rect(Rect2(cap_x,                cap_y, cap_w * 0.30, CAP_H), cap_dk)
	draw_rect(Rect2(cap_x + cap_w * 0.30, cap_y, cap_w * 0.45, CAP_H), cap_md)
	draw_rect(Rect2(cap_x + cap_w * 0.75, cap_y, cap_w * 0.25, CAP_H), cap_hi)
