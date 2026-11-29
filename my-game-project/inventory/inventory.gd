extends Resource

class_name Inv

signal update

@export var slots: Array[InvSlot]

func insert(item: InvItem):
	var emptyslots = slots.filter(func(slot): return slot.item == null)
	if !emptyslots.is_empty():
		emptyslots[0].item = item
	update.emit()

func remove_item(item: InvItem):
	slots.reverse()
	for i in slots.size():
		if slots[i].item == item:
			slots[i].item = null
			slots.reverse()
			update.emit()
			break

func remove_all_items():
	for i in slots.size():
		slots[i].item = null
	update.emit()

func count_item(item: InvItem):
	var count = 0
	for i in slots.size():
		if slots[i].item == item:
			count += 1
	return count
