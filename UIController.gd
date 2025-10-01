extends Control

@onready var target_option_button = $VBoxContainer/TargetOptionButton
@onready var camera_option_button = $VBoxContainer/CameraOptionButton
@onready var difficulty_option_button = $VBoxContainer/DifficultyOptionButton
@onready var start_button = $VBoxContainer/StartButton

var target_manager
var camera_controller
var selected_target_motion = ""
var selected_camera_motion = ""
var selected_speed: float = 1.0
var selected_size: float = 1.0

func _ready():
    target_manager = get_node("../../TargetManager")
    camera_controller = get_node("../../Camera3D")
    difficulty_option_button.visible = false
    start_button.visible = false

    # Populate target option button
    var target_motions = ["horizontal", "vertical", "infinity", "circular", "zigzag", "random"]
    for motion in target_motions:
        target_option_button.add_item(motion)

    # Populate camera option button
    var camera_motions = ["static", "vertical", "horizontal", "side_to_side", "jump_sim"]
    for motion in camera_motions:
        camera_option_button.add_item(motion)

    # Populate difficulty option button
    var difficulties = ["Easy", "Medium", "Hard"]
    for diff in difficulties:
        difficulty_option_button.add_item(diff)

    # Connect signals
    target_option_button.connect("item_selected", Callable(self, "_on_target_selected"))
    camera_option_button.connect("item_selected", Callable(self, "_on_camera_selected"))
    difficulty_option_button.connect("item_selected", Callable(self, "_on_difficulty_selected"))
    start_button.connect("pressed", Callable(self, "_on_start_pressed"))

    # Trigger initial selections
    _on_target_selected(0)
    _on_camera_selected(0)

func _on_target_selected(index):
    selected_target_motion = target_option_button.get_item_text(index)
    check_show_difficulty()

func _on_camera_selected(index):
    selected_camera_motion = camera_option_button.get_item_text(index)
    check_show_difficulty()

func check_show_difficulty():
    if selected_target_motion != "" and selected_camera_motion != "":
        difficulty_option_button.visible = true

func _on_difficulty_selected(index):
    var difficulty = difficulty_option_button.get_item_text(index)
    match difficulty:
        "Easy":
            selected_speed = 0.5
            selected_size = 1.5
        "Medium":
            selected_speed = 1.0
            selected_size = 1.0
        "Hard":
            selected_speed = 2.0
            selected_size = 0.5
    start_button.visible = true

func _on_start_pressed():
    camera_controller.camera_motion = selected_camera_motion
    target_manager.start_level(selected_target_motion, selected_speed, selected_size, selected_speed)  # spawn_rate = speed for random

