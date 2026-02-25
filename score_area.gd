extends Area2D

var scored: bool = false

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	# Only score once per pipe, only for the Player
	if scored:
		return
	if body.name == "Player":
		scored = true
		get_tree().call_group("ui", "add_score")
