extends Node3D

@onready var player = %player

func _on_body_entered(body: Node3D) -> void:
	player.display_message()
	player.textbox.text = "Delivery Successful!"
	if (body == player) && (GameState.level < 3):
		await get_tree().create_timer(1).timeout
		player.drop_all()
		get_tree().change_scene_to_file.call_deferred("res://scenes/next_level.tscn")
	elif (body == player) && GameState.level == 3:
		await get_tree().create_timer(1).timeout
		player.drop_all()
		GameState.level = 1
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		get_tree().change_scene_to_file.call_deferred("res://scenes/game_won.tscn")
		
