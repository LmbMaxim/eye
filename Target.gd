extends Node3D

@export var speed: float = 6.0
@export var motion_type: String = "horizontal"
@export var size: float = 10.0:
	set(value):
		size = value
		$MeshInstance3D.scale = Vector3(size, size, size)
@export var spawn_rate: float = 1.0  # For random motion

var time: float = 0.0
var initial_position: Vector3
var spawn_timer: float = 0.0

func _ready():
	$MeshInstance3D.scale = Vector3(size, size, size)
	initial_position = position

func _process(delta):
	time += delta
	match motion_type:
		"horizontal":
			position.x = initial_position.x + sin(time * speed) * 8.0
		"vertical":
			position.y = initial_position.y + sin(time * speed) * 5.0
		"infinity":
			position.x = initial_position.x + sin(time * speed) * 8.0
			position.y = initial_position.y + sin(time * speed * 2) * 2.0
		"circular":
			position.x = initial_position.x + cos(time * speed) * 6.0
			position.y = initial_position.y + sin(time * speed) * 6.0
		"zigzag":
			position.x = initial_position.x + sin(time * speed * 2) * 10
			position.y = initial_position.y + sin(time * speed) * 6.0
		"random":
			spawn_timer += delta
			if spawn_timer > 1.0 / spawn_rate:
				position = Vector3(randf_range(-18, 18), randf_range(1, 19), randf_range(-18, 18))
				spawn_timer = 0.0
		# Add more custom motions here
		_:
			pass  # Static

	position.x = clamp(position.x, -8.0, 8.0)
	position.y = clamp(position.y, 1.0, 16.0)
	position.z = clamp(position.z, 0.0, 18.0)
