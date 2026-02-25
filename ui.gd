extends CanvasLayer

# ── UI ────────────────────────────────────────────────
# Handles menu, score display, game-over panel with medals.
# All styling applied via code — no theme resources needed.
# Persists best score to user:// filesystem.

signal start_requested
signal restart_requested

enum St { MENU, PLAYING, DEAD }

var _st    := St.MENU
var _score := 0
var _best  := 0

const SAVE_PATH := "user://flappy_best.dat"

# Node references — paths must exactly match main.tscn
@onready var _score_lbl  : Label          = $ScoreLabel
@onready var _menu       : PanelContainer = $MenuPanel
@onready var _title      : Label          = $MenuPanel/VBox/TitleLabel
@onready var _best_lbl   : Label          = $MenuPanel/VBox/BestLabel
@onready var _start_btn  : Button         = $MenuPanel/VBox/StartButton
@onready var _creator    : Label          = $MenuPanel/VBox/CreatorLabel
@onready var _go_panel   : PanelContainer = $GameOverPanel
@onready var _medal_lbl  : Label          = $GameOverPanel/VBox/MedalLabel
@onready var _go_score   : Label          = $GameOverPanel/VBox/ScoreRow/ScoreVal
@onready var _go_best    : Label          = $GameOverPanel/VBox/BestRow/BestVal
@onready var _restart    : Button         = $GameOverPanel/VBox/RestartButton

func _ready() -> void:
	_load_best()
	_apply_all_styles()
	_start_btn.pressed.connect(_on_start_pressed)
	_restart.pressed.connect(_on_restart_pressed)
	_show_menu()

func _on_start_pressed() -> void:
	start_requested.emit()

func _on_restart_pressed() -> void:
	restart_requested.emit()

# ── Public API ───────────────────────────────────────
func show_playing() -> void:
	_st = St.PLAYING
	_score = 0
	_score_lbl.text    = "0"
	_score_lbl.visible = true
	var tw := create_tween()
	tw.tween_property(_menu, "modulate:a", 0.0, 0.3)
	tw.tween_callback(_menu.hide)

func add_score() -> int:
	_score += 1
	_score_lbl.text = str(_score)
	_bounce_score()
	return _score

func show_game_over() -> void:
	_st = St.DEAD
	if _score > _best:
		_best = _score
		_save_best()
	_go_score.text  = str(_score)
	_go_best.text   = str(_best)
	_medal_lbl.text = _get_medal(_score)
	_score_lbl.visible   = false
	_go_panel.modulate.a = 0.0
	_go_panel.visible    = true
	var tw := create_tween()
	tw.tween_property(_go_panel, "modulate:a", 1.0, 0.45)

# ── Internals ────────────────────────────────────────
func _show_menu() -> void:
	_best_lbl.text     = "Best: " + str(_best)
	_menu.modulate.a   = 1.0
	_menu.visible      = true
	_go_panel.visible  = false
	_score_lbl.visible = false

func _bounce_score() -> void:
	var tw := create_tween()
	tw.tween_property(_score_lbl, "scale", Vector2(1.45, 1.45), 0.07)
	tw.tween_property(_score_lbl, "scale", Vector2(1.00, 1.00), 0.12)

func _get_medal(s: int) -> String:
	if s >= 40:
		return "PLATINUM"
	if s >= 20:
		return "GOLD"
	if s >= 10:
		return "SILVER"
	if s >= 5:
		return "BRONZE"
	return "Keep flying!"

# ── Styling ──────────────────────────────────────────
func _apply_all_styles() -> void:
	# Panel styles
	for panel in [_menu, _go_panel]:
		var sf := StyleBoxFlat.new()
		sf.bg_color = Color(0.07, 0.10, 0.28, 0.92)
		sf.set_corner_radius_all(20)
		sf.border_width_top    = 2
		sf.border_width_left   = 2
		sf.border_width_right  = 2
		sf.border_width_bottom = 2
		sf.border_color = Color(0.45, 0.65, 1.0, 0.50)
		panel.add_theme_stylebox_override("panel", sf)

	# Button styles
	for btn in [_start_btn, _restart]:
		btn.add_theme_stylebox_override("normal",  _make_btn_style(Color(0.14, 0.60, 0.14)))
		btn.add_theme_stylebox_override("hover",   _make_btn_style(Color(0.22, 0.78, 0.22)))
		btn.add_theme_stylebox_override("pressed", _make_btn_style(Color(0.09, 0.44, 0.09)))
		btn.add_theme_color_override("font_color", Color.WHITE)
		btn.add_theme_font_size_override("font_size", 26)

	# Label styling
	_title.add_theme_font_size_override("font_size", 46)
	_title.add_theme_color_override("font_color", Color(1.0, 0.90, 0.10))
	_creator.add_theme_font_size_override("font_size", 16)
	_creator.add_theme_color_override("font_color", Color(0.72, 0.90, 1.0, 0.90))
	_best_lbl.add_theme_font_size_override("font_size", 22)
	_best_lbl.add_theme_color_override("font_color", Color(0.55, 1.0, 0.55))
	_score_lbl.add_theme_font_size_override("font_size", 72)
	_score_lbl.add_theme_color_override("font_color", Color.WHITE)
	_score_lbl.add_theme_color_override("font_shadow_color", Color(0.0, 0.0, 0.0, 0.50))
	_score_lbl.add_theme_constant_override("shadow_offset_x", 3)
	_score_lbl.add_theme_constant_override("shadow_offset_y", 3)
	_medal_lbl.add_theme_font_size_override("font_size", 28)
	_go_score.add_theme_font_size_override("font_size", 30)
	_go_score.add_theme_color_override("font_color", Color(1.0, 0.90, 0.15))
	_go_best.add_theme_font_size_override("font_size", 24)
	_go_best.add_theme_color_override("font_color", Color(0.55, 1.0, 0.55))

func _make_btn_style(col: Color) -> StyleBoxFlat:
	var sf := StyleBoxFlat.new()
	sf.bg_color = col
	sf.set_corner_radius_all(13)
	sf.border_width_bottom = 4
	sf.border_color = col.darkened(0.50)
	return sf

# ── Score persistence ────────────────────────────────
func _load_best() -> void:
	if FileAccess.file_exists(SAVE_PATH):
		var f := FileAccess.open(SAVE_PATH, FileAccess.READ)
		if f != null:
			_best = f.get_32()

func _save_best() -> void:
	var f := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if f != null:
		f.store_32(_best)
