extends Node3D

# Player var
@onready var player = %player
# Yellow marker/delivery location var
@onready var yellow_marker = $"../YellowMarker"

# If blue marker/delivery package reached, start the delivery sequence
func _on_body_entered(body: Node3D) -> void:
	if body == player:
		spawn_yellow_marker()
		player.display_message()
		await get_tree().create_timer(.3).timeout
		queue_free()

# Summon the yellow marker/delivery location (location depends on the current level)
func spawn_yellow_marker():
	if GameState.level == 1:
		yellow_marker.global_position = Vector3(15, 0, 19.5)
	elif GameState.level == 2:
		yellow_marker.global_position = Vector3(22.00, 0, 208.5)
	elif GameState.level == 3:
		yellow_marker.global_position = Vector3(-39.335, 0, -60.461)
	
