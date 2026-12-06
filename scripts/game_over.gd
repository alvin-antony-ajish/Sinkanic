extends Control


func _on_replay_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/gameplay.tscn")


func _on_quit_to_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
