extends Control

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/game.tscn")

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("fullscreen"):
		if !(DisplayServer.window_get_mode() == 3):
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	if Input.is_action_pressed("close game"):
		get_tree().quit()
