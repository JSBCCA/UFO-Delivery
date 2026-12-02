extends Area3D

@export var item: InvItem
# Player var
@onready var player = %player

# Add this item to the player inventory if the player collides with it
func _on_body_entered(body: Node3D) -> void:
	if body == player:
		player.collect(item)
		queue_free()
