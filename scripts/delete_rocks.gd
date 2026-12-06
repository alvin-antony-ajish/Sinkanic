extends Area2D

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("rocks"):
		area.queue_free()
		print("Rock Deleted")
