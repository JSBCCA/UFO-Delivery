extends Button

# Player var
@onready var player = $"../../../../../.."
# Speedup item var
@onready var spup = preload("res://inventory/items/speedup.tres")
# Player's inventory var
@onready var inv: Inv = preload("res://inventory/playerinv.tres")
# The visual for the current inventory slot
@onready var item_visual: Sprite2D = $CenterContainer/Panel/item_display
# Check if slot clicked has a speedup
var texturecheck = load("res://textures/Speedup.jpg")

# Show/hide inventory slot item textures
func update(slot: InvSlot):
	if !slot.item:
		item_visual.visible = false
	else:
		item_visual.visible = true
		item_visual.texture = slot.item.texture

# If the player clicks on a speedup item in the inventory, use it and drop it
func _on_pressed() -> void:
	if (item_visual.texture == texturecheck) && (item_visual.visible == true):
		player.drop(spup)
		player.speed_up()
