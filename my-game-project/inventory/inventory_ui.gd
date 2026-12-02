extends Control

# Player's inventory var
@onready var inv: Inv = preload("res://inventory/playerinv.tres")
# Inventory slot UI var
@onready var slots: Array = $Panel/GridContainer.get_children()

# Track whether the inventory is open
var is_open = false

# Set inventory at start
func _ready():
	inv.update.connect(update_slots)
	update_slots()
	close()

# Keep inventory UI consistent with the player's inventory
func update_slots():
	for i in range(min(inv.slots.size(), slots.size())):
		slots[i].update(inv.slots[i])
		
# Open or close the inventory when the correct key is pressed
func _process(_delta):
	if Input.is_action_pressed("inventory"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		open()
	else:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
		close()
	
# Make the inventory visible
func open():
	visible = true
	is_open = true

# Hide the inventory
func close():
	visible = false
	is_open = false
