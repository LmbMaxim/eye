extends Control

@onready var option_button = $VBoxContainer/OptionButton
@onready var difficulty_container = $VBoxContainer/HBoxContainer
@onready var easy_button = $VBoxContainer/HBoxContainer/EasyButton
@onready var medium_button = $VBoxContainer/HBoxContainer/MediumButton
@onready var hard_button = $VBoxContainer/HBoxContainer/HardButton

var target_manager
var camera_controller
var selected_motion = ""

func _ready():
    target_manager = get_node("../../TargetManager")
    camera_controller = get_node("../../Camera3D")
    difficulty_container.visible = false

    # Populate option button
    var motions = ["horizontal", "vertical", "infinity", "circular", "zigzag", "random"]
    for motion in motions:
        option_button.add_item(motion)

    # Connect signals
    option_button.connect("item_selected", Callable(self, "_on_motion_selected"))
    easy_button.connect("pressed", Callable(self, "_on_easy_pressed"))
    medium_button.connect("pressed", Callable(self, "_on_medium_pressed"))
    hard_button.connect("pressed", Callable(self, "_on_hard_pressed"))

func _on_motion_selected(index):
    selected_motion = option_button.get_item_text(index)
    difficulty_container.visible = true
    camera_controller.camera_motion = get_camera_motion_for(selected_motion)

func _on_easy_pressed():
    _on_difficulty_pressed("Easy")

func _on_medium_pressed():
    _on_difficulty_pressed("Medium")

func _on_hard_pressed():
    _on_difficulty_pressed("Hard")

func _on_difficulty_pressed(difficulty):
    var speed: float
    var size: float
    match difficulty:
        "Easy":
            speed = 0.5
            size = 1.5
        "Medium":
            speed = 1.0
            size = 1.0
        "Hard":
            speed = 2.0
            size = 0.5
    target_manager.start_level(selected_motion, speed, size, speed)  # spawn_rate = speed for random

func get_camera_motion_for(motion):
    match motion:
        "horizontal":
            return "vertical"
        "vertical":
            return "horizontal"
        "infinity":
            return "jump_sim"
        "circular":
            return "side_to_side"
        "zigzag":
            return "vertical"
        "random":
            return "static"
        _:
            return "static"