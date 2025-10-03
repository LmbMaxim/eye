extends Node

@export var spawn_positions: Array[Vector3] = [Vector3(0, 10, 0)]

var current_targets = []
var current_target

func spawn_target(motion_type: String, speed: float, size: float, spawn_rate: float = 1.0, position: Vector3 = Vector3(0, 10, 0)):
	var target_scene = load("res://Target.tscn")
	var target = target_scene.instantiate()
	target.motion_type = motion_type
	target.speed = speed
	target.size = size
	target.spawn_rate = spawn_rate
	target.position = position
	add_child(target)
	current_targets.append(target)

func clear_targets():
	for target in current_targets:
		target.queue_free()
	current_targets.clear()

func start_level(motion_type: String, speed: float, size: float, spawn_rate: float = 1.0):
	clear_targets()
	for pos in spawn_positions:
		var target = spawn_target(motion_type, speed, size, spawn_rate, pos)
		current_target = target
