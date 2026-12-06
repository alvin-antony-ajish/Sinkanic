extends Area2D

const SPEED = 300
func _on_body_entered(body: Node2D) -> void:
	if body.name == "Boat":
		Input.vibrate_handheld(200)
		get_tree().change_scene_to_file("res://scenes/game_over.tscn")

func _process(delta: float) -> void:
	position.y += SPEED * delta
