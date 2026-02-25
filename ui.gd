extends CanvasLayer

var score: int = 0

func _ready():
	$GameOverLabel.visible = false
	$ScoreLabel.text = "0"

func add_score():
	score += 1
	$ScoreLabel.text = str(score)

func show_game_over():
	$GameOverLabel.visible = true
	$GameOverLabel.text = "GAME OVER\nScore: " + str(score) + "\n\nRestarting..."
