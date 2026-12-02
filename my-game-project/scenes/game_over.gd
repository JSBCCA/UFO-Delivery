extends Control

# Retry button; allow the player to retry the game from the start/level 1
func _on_button_pressed() -> void:
	GameState.level = 1
	get_tree().change_scene_to_file("res://levels/game.tscn")

# Allow closing the game and changing screen size on game over screen
func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("fullscreen"):
		if !(DisplayServer.window_get_mode() == 3):
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	if Input.is_action_pressed("close game"):
		get_tree().quit()
