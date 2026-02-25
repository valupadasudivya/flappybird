extends Camera2D

# ── Screen Shake ─────────────────────────────────────

var _shake_amount := 0.0
var _shake_time   := 0.0

func shake():
	_shake_amount = 14.0
	_shake_time   = 0.45

func _process(delta: float) -> void:
	if _shake_time > 0.0:
		_shake_time -= delta
		offset = Vector2(
			randf_range(-_shake_amount, _shake_amount),
			randf_range(-_shake_amount, _shake_amount)
		)
		_shake_amount = lerpf(_shake_amount, 0.0, delta * 10.0)
	else:
		offset = Vector2.ZERO
