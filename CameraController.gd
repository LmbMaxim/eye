extends Camera3D

@export var camera_motion: String = "static"
@export var speed: float = 1.0

var time: float = 0.0
var initial_position: Vector3

func _ready():
    initial_position = position

func _process(delta):
    time += delta
    match camera_motion:
        "vertical":
            position.y = initial_position.y + sin(time * speed) * 2
        "horizontal":
            position.x = initial_position.x + sin(time * speed) * 2
        "side_to_side":
            position.x = initial_position.x + sin(time * speed) * 5
        "jump_sim":
            position.y = initial_position.y + abs(sin(time * speed)) * 3
        _:
            pass  # Static