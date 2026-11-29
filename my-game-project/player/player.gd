extends CharacterBody3D

var SPEED = 14
const MOUSE_SENS: float = 0.005

#Inventory var
@export var inv: Inv
#Camera
@onready var neck: Node3D = $neck
#Delivery Message
@onready var textbox = $Label3D
#Blue Marker
@onready var bluemarker = $"../BlueMarker"

func _ready() -> void:
	textbox.visible = false
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)

func _input(event: InputEvent) -> void:
	if not Input.is_action_pressed("inventory"):
		if event is InputEventMouseMotion:
			var mouse_motion: Vector2 = event.relative
			rotate_y(-(mouse_motion.x * MOUSE_SENS))
			neck.rotate_x(-(mouse_motion.y * MOUSE_SENS))
			neck.rotation.x = deg_to_rad(clamp(rad_to_deg(neck.rotation.x), -25, 45))
	if Input.is_action_just_pressed("fullscreen"):
		if !(DisplayServer.window_get_mode() == 3):
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	if Input.is_action_pressed("close game"):
		get_tree().quit()

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	# Get the input direction and handle the movement/deceleration.
	var input_dir := Input.get_vector("left", "right", "forward", "backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	if self.global_position.y < -18:
		drop_all()
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		get_tree().change_scene_to_file("res://scenes/game_over.tscn")
	else:
		move_and_slide()

func collect(item):
	inv.insert(item)

func drop(item):
	inv.remove_item(item)
	
func drop_all():
	inv.remove_all_items()

# If a speedup item is used, increase speed for 4 seconds
func speed_up():
	SPEED = 30
	await get_tree().create_timer(4.5).timeout
	SPEED = 14

func display_message():
	textbox.visible = true
	await get_tree().create_timer(2).timeout
	textbox.visible = false
