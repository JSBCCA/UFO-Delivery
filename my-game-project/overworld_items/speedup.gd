extends Area3D

@export var item: InvItem
@onready var player = %player

func _on_body_entered(body: Node3D) -> void:
	if body == player:
		player.collect(item)
		queue_free()
