extends Control

@onready var inv: Inv = preload("res://inventory/playerinv.tres")
@onready var slots: Array = $Panel/GridContainer.get_children()

var is_open = false

func _ready():
	inv.update.connect(update_slots)
	update_slots()
	close()

func update_slots():
	for i in range(min(inv.slots.size(), slots.size())):
		slots[i].update(inv.slots[i])
		
func _process(_delta):
	if Input.is_action_pressed("inventory"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		open()
	else:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
		close()
	
func open():
	visible = true
	is_open = true

func close():
	visible = false
	is_open = false
