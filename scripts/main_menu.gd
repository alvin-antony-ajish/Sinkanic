extends Control




func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/gameplay.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_exit_button_pressed() -> void:
	$CreditsScreen.visible = false


func _on_credits_button_pressed() -> void:
	$CreditsScreen.visible = true


func _on_settings_button_pressed() -> void:
	$Settings.visible = true


func _on_exit_settings_pressed() -> void:
	$Settings.visible = false


func _on_sounds_toggled(toggled_on: bool) -> void:
	var master = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_mute(master, not toggled_on)
