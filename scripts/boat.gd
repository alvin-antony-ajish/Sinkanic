extends CharacterBody2D

const SPEED = 450

func _ready() -> void:
	pass # Replace with function body.


func _physics_process(_delta: float) -> void:
	if Input.is_action_pressed("left"):
		velocity.x = -SPEED
		var tween = create_tween()
		tween.tween_property(self, "rotation",deg_to_rad(-20),0.1)
		tween.tween_property(self, "rotation",deg_to_rad(0),0.1)
		
	elif Input.is_action_pressed("right"):
		velocity.x = SPEED
		var tween = create_tween()
		tween.tween_property(self, "rotation",deg_to_rad(20),0.1)
		tween.tween_property(self, "rotation",deg_to_rad(0),0.1)
	else: velocity.x = 0
	move_and_slide()
