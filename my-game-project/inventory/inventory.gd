extends Resource

class_name Inv

signal update

# Array of inventory slots
@export var slots: Array[InvSlot]

# Put items into the first open slot of the inventory
func insert(item: InvItem):
	var emptyslots = slots.filter(func(slot): return slot.item == null)
	if !emptyslots.is_empty():
		emptyslots[0].item = item
	update.emit()

# Remove the last instance of the selected item from the inventory
func remove_item(item: InvItem):
	slots.reverse()
	for i in slots.size():
		if slots[i].item == item:
			slots[i].item = null
			slots.reverse()
			update.emit()
			break

# Remove everything from the inventory
func remove_all_items():
	for i in slots.size():
		slots[i].item = null
	update.emit()

# Return how many of the selected item is currently in the inventory
func count_item(item: InvItem):
	var count = 0
	for i in slots.size():
		if slots[i].item == item:
			count += 1
	return count
