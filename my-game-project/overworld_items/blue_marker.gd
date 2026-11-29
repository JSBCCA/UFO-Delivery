extends Node3D

@onready var player = %player
@onready var yellow_marker = $"../YellowMarker"

func _on_body_entered(body: Node3D) -> void:
	if body == player:
		spawn_yellow_marker()
		player.display_message()
		await get_tree().create_timer(.3).timeout
		queue_free()

func spawn_yellow_marker():
	if GameState.level == 1:
		yellow_marker.global_position = Vector3(15, 0, 19.5)
	elif GameState.level == 2:
		yellow_marker.global_position = Vector3(22.00, 0, 208.5)
	elif GameState.level == 3:
		yellow_marker.global_position = Vector3(-39.335, 0, -60.461)
	
