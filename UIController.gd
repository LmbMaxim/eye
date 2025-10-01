extends Control

@onready var target_option_button = $VBoxContainer/TargetOptionButton
@onready var camera_option_button = $VBoxContainer/CameraOptionButton
@onready var size_minus_button = $VBoxContainer/SizeHBox/SizeMinusButton
@onready var size_plus_button = $VBoxContainer/SizeHBox/SizePlusButton
@onready var speed_minus_button = $VBoxContainer/SpeedHBox/SpeedMinusButton
@onready var speed_plus_button = $VBoxContainer/SpeedHBox/SpeedPlusButton
@onready var start_button = $VBoxContainer/StartButton

var target_manager
var camera_controller
var selected_target_motion = ""
var selected_camera_motion = ""
var current_speed: float = 1.0
var current_size: float = 1.0

func _ready():
	target_manager = get_node("../../TargetManager")
	camera_controller = get_node("../../Camera3D")
	start_button.visible = false

	# Populate target option button
	var target_motions = ["horizontal", "vertical", "infinity", "circular", "zigzag", "random"]
	for motion in target_motions:
		target_option_button.add_item(motion)

	# Populate camera option button
	var camera_motions = ["static", "vertical", "horizontal", "side_to_side", "jump_sim"]
	for motion in camera_motions:
		camera_option_button.add_item(motion)

	# Connect signals
	target_option_button.connect("item_selected", Callable(self, "_on_target_selected"))
	camera_option_button.connect("item_selected", Callable(self, "_on_camera_selected"))
	size_minus_button.connect("pressed", Callable(self, "_on_size_minus"))
	size_plus_button.connect("pressed", Callable(self, "_on_size_plus"))
	speed_minus_button.connect("pressed", Callable(self, "_on_speed_minus"))
	speed_plus_button.connect("pressed", Callable(self, "_on_speed_plus"))
	start_button.connect("pressed", Callable(self, "_on_start_pressed"))

	# Trigger initial selections
	_on_target_selected(0)
	_on_camera_selected(0)

func _on_target_selected(index):
	selected_target_motion = target_option_button.get_item_text(index)
	check_show_controls()

func _on_camera_selected(index):
	selected_camera_motion = camera_option_button.get_item_text(index)
	check_show_controls()

func check_show_controls():
	if selected_target_motion != "" and selected_camera_motion != "":
		start_button.visible = true

func _on_size_minus():
	current_size = max(0.5, current_size - 0.5)
	if selected_target_motion != "" and selected_camera_motion != "":
		spawn()
	update_target()

func _on_size_plus():
	current_size = min(2.0, current_size + 0.5)
	if selected_target_motion != "" and selected_camera_motion != "":
		spawn()
	update_target()

func _on_speed_minus():
	current_speed = max(0.1, current_speed - 0.5)
	if selected_target_motion != "" and selected_camera_motion != "":
		spawn()
	update_target()

func _on_speed_plus():
	current_speed = min(3.0, current_speed + 0.5)
	if selected_target_motion != "" and selected_camera_motion != "":
		spawn()
	update_target()

func update_target():
	if target_manager.current_target:
		target_manager.current_target.size = current_size
		target_manager.current_target.speed = current_speed
		target_manager.current_target.spawn_rate = current_speed
		target_manager.current_target.get_node("MeshInstance3D").scale = Vector3(current_size, current_size, current_size)

func spawn():
	camera_controller.camera_motion = selected_camera_motion
	target_manager.start_level(selected_target_motion, current_speed, current_size, current_speed)

func _on_start_pressed():
	spawn()
