extends Area3D

# NPC textbox var
@onready var textbox = $CollisionShape3D/Label3D
# Player var
@onready var player = %player

# Hide NPC speech text by default
func _ready() -> void:
	textbox.visible = false

# Show NPC speech text when approached
func _on_body_entered(body: Node3D) -> void:
	if body == player:
		textbox.visible = true

# Hide NPC speech text when the player moves away
func _on_body_exited(body: Node3D) -> void:
	if body == player:
		textbox.visible = false
