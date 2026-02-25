extends Node2D

# ── Background ───────────────────────────────────────
# Gradient sky + two-layer parallax scrolling clouds.
# No textures — fully procedural via _draw().

var _cloud_offset := 0.0

func _process(delta: float) -> void:
	_cloud_offset -= 30.0 * delta
	var vp_w := get_viewport_rect().size.x
	if _cloud_offset < -vp_w:
		_cloud_offset += vp_w
	queue_redraw()

func _draw() -> void:
	var vp := get_viewport_rect().size

	# ── Sky gradient (4 colour bands) ──
	var sky_colours := [
		Color(0.14, 0.36, 0.76),
		Color(0.26, 0.56, 0.90),
		Color(0.44, 0.74, 0.97),
		Color(0.68, 0.88, 1.00),
	]
	var band_h := vp.y / float(sky_colours.size())
	for i in sky_colours.size():
		draw_rect(Rect2(0.0, float(i) * band_h, vp.x, band_h + 2.0), sky_colours[i])

	# ── Soft gradient overlay ──
	for j in 20:
		var t := float(j) / 20.0
		var c: Color = sky_colours[0].lerp(sky_colours[3], t)
		c.a = 0.05
		draw_rect(Rect2(0.0, vp.y * t, vp.x, vp.y / 20.0 + 2.0), c)

	# ── Clouds ──
	_draw_cloud_layer(_cloud_offset * 0.5, 0.48, 0.22)  # far
	_draw_cloud_layer(_cloud_offset * 1.0, 0.78, 0.40)  # near

func _draw_cloud_layer(off: float, alpha: float, y_frac: float) -> void:
	var vp := get_viewport_rect().size
	var col := Color(1.0, 1.0, 1.0, alpha)
	var positions: Array[Vector2] = [
		Vector2(0.08, 0.00), Vector2(0.33, 0.07), Vector2(0.60, -0.04),
		Vector2(0.83, 0.05), Vector2(1.08, -0.02), Vector2(1.35, 0.08),
	]
	for pos: Vector2 in positions:
		var cx: float = fmod(pos.x * vp.x + off, vp.x * 1.45) - vp.x * 0.12
		var cy: float = vp.y * (y_frac + pos.y * 0.12)
		var r: float  = vp.x * 0.072
		draw_circle(Vector2(cx,            cy           ), r * 0.65, col)
		draw_circle(Vector2(cx + r * 0.55, cy + r * 0.05), r * 0.50, col)
		draw_circle(Vector2(cx - r * 0.50, cy + r * 0.08), r * 0.45, col)
		draw_circle(Vector2(cx + r * 0.10, cy - r * 0.30), r * 0.38, col)
