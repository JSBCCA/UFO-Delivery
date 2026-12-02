extends Control

# If called, move to the next level
func _ready() -> void:
	await get_tree().create_timer(3).timeout
	if GameState.level == 1:
		get_tree().change_scene_to_file("res://levels/level_2.tscn")
		GameState.level += 1
	elif GameState.level == 2:
		get_tree().change_scene_to_file("res://levels/level_3.tscn")
		GameState.level += 1
		
# Allow changing screen size or closing the game while transitioning between levels
func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("fullscreen"):
		if !(DisplayServer.window_get_mode() == 3):
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	if Input.is_action_pressed("close game"):
		get_tree().quit()
