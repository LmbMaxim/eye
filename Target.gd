extends Node3D

@export var speed: float = 1.0
@export var motion_type: String = "horizontal"
@export var size: float = 1.0
@export var spawn_rate: float = 1.0  # For random motion

var time: float = 0.0
var initial_position: Vector3

func _ready():
	$MeshInstance3D.scale = Vector3(size, size, size)
	initial_position = position

func _process(delta):
	time += delta
	match motion_type:
		"horizontal":
			position.x += speed * delta
		"vertical":
			position.y += speed * delta
		"infinity":
			position.x = initial_position.x + sin(time * speed) * 5
			position.z = initial_position.z + cos(time * speed * 2) * 5
		"circular":
			position.x = initial_position.x + cos(time * speed) * 5
			position.z = initial_position.z + sin(time * speed) * 5
		"zigzag":
			position.x = initial_position.x + sin(time * speed * 2) * 5
			position.z = initial_position.z + time * speed
		"random":
			if randf() < spawn_rate * delta:
				position = Vector3(randf_range(-9, 9), randf_range(1, 9), randf_range(-9, 9))
		# Add more custom motions here
		_:
			pass  # Static
