extends Area3D

@onready var textbox = $CollisionShape3D/Label3D
@onready var player = %player

func _ready() -> void:
	textbox.visible = false

func _on_body_entered(body: Node3D) -> void:
	if body == player:
		textbox.visible = true

func _on_body_exited(body: Node3D) -> void:
	if body == player:
		textbox.visible = false
