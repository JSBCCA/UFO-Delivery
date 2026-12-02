extends CharacterBody3D

# Player var
@onready var player = %player

# Handle movement, gravity, chasing player, defeating player on collision
func _physics_process(delta: float) -> void:
	var diff = (player.global_position - self.global_position).normalized()
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# Follow player if they are in range
	if (position.distance_to(player.position) < 22):
		velocity.x = diff.x * 480 * delta
		velocity.z = diff.z * 480 * delta
	if (position.distance_to(player.position) > 26):
		velocity = Vector3.ZERO
	# End game if enemy touches player
	if (position.distance_to(player.position) < 5.5):
		player.drop_all()
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		game_over()
	else:
		move_and_slide()

# To call the Game Over screen after colliding with the player
func game_over():
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")
