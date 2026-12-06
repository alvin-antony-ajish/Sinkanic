extends Timer

var rock = preload("res://scenes/rock.tscn")
@onready var marker = $Marker2D
@onready var marker2 = $Marker2D2
func _on_timeout() -> void:
	var spawn_rock = rock.instantiate()
	add_child(spawn_rock)
	print("Rock Spawned")
	spawn_rock.global_position = marker.global_position
	marker.position.x = randi_range(0, 720)
	
	var spawn_rock2 = rock.instantiate()
	add_child(spawn_rock2)
	spawn_rock2.global_position = marker2.global_position
	marker2.position.x = randi_range(0, 720)
