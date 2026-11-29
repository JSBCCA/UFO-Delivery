extends Button

@onready var player = $"../../../../../.."
@onready var spup = preload("res://inventory/items/speedup.tres")
@onready var inv: Inv = preload("res://inventory/playerinv.tres")
@onready var item_visual: Sprite2D = $CenterContainer/Panel/item_display
# Check if slot clicked has a speedup
var texturecheck = load("res://textures/Speedup.jpg")

func update(slot: InvSlot):
	if !slot.item:
		item_visual.visible = false
	else:
		item_visual.visible = true
		item_visual.texture = slot.item.texture

func _on_pressed() -> void:
	if (item_visual.texture == texturecheck) && (item_visual.visible == true):
		player.drop(spup)
		player.speed_up()
