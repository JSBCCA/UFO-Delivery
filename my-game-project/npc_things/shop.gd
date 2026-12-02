extends Area3D

# Shop textbox var
@onready var textbox = $CollisionShape3D/Label3D
# Player var
@onready var player = %player
# Speedup item var
@onready var spup = preload("res://inventory/items/speedup.tres")
# Ore item var
@onready var ore = preload("res://inventory/items/ore.tres")
# Timer var
@onready var timer: Timer = $"../Timer"

# Check if player just traded but is still in range to trade
var shopcheck = false
# Check if the player just finished trading but is far away
var tradefinished = false

# Show the "Shop" text
func _ready() -> void:
	textbox.visible = true

# Manage the shop functionality
func _process(_delta):
	# Use distance to player to show different text
	var dist = $"..".position.distance_to(player.position)
	
	# If player is far away, show "Shop"
	# If they're still in the trading process, show "Trading..."
	# If they completed a trade but are far away, show "Trade complete!"
	if (dist > 18):
		if tradefinished:
			textbox.font_size = 24
			textbox.text = "Trade complete!\nHave a nice day!"
			await get_tree().create_timer(2).timeout
			tradefinished = false
		if (!timer.is_stopped()):
			textbox.font_size = 24
			textbox.text = "Trading...\nPlease wait " + str(snappedi(timer.time_left, 1)) + " seconds."
		else:
			textbox.font_size = 32
			textbox.text = "Shop"
	# If the player gets closer, show a trade offer
	# If they're still in the trading process, show "Trading..."
	# If they completed a trade but have moved away, show "Trade complete!"
	if (dist <= 18) && (dist > 4):
		textbox.font_size = 24
		if tradefinished:
			textbox.text = "Trade complete!\nHave a nice day!"
			await get_tree().create_timer(2).timeout
			tradefinished = false
		if (!timer.is_stopped()):
			textbox.text = "Trading...\nPlease wait " + str(snappedi(timer.time_left, 1)) + " seconds."
		else:
			textbox.text = "Approach to trade\n3 Purple Ores for\n1 Speed-Up Item!"
			shopcheck = false
	# If the player is close enough and has enough ores, initiate trade
	# Otherwise, tell them they don't have enough
	if (dist <= 4) && (shopcheck == false):
		if (player.inv.count_item(ore) >= 3) && (shopcheck == false):
			shopcheck = true
			textbox.text = "Trading...\nPlease wait 3 seconds."
			timer.start(3.0)
			await get_tree().create_timer(3.0).timeout
			trade()
			textbox.text = "Trade complete!\nHave a nice day!"
			await get_tree().create_timer(2).timeout
			tradefinished = false
		else:
			textbox.text = "Sorry. Not enough\nPurple Ores in\nyour Inventory."

# When called, gives the player a speedup in exchange for 3 ores
func trade():
	player.inv.remove_item(ore)
	player.inv.remove_item(ore)
	player.inv.remove_item(ore)
	player.inv.insert(spup)
	tradefinished = true
