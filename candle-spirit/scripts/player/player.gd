extends CharacterBody3D

@export var max_distance_from_candle: float = 7.0
var candle_position: Vector3 = Vector3.ZERO

func _ready():
	candle_position = get_parent().get_node("Candle").global_position

func _physics_process(delta):
	# Mouse follow movement
	var mouse_pos = get_viewport().get_mouse_position()
	var camera = get_viewport().get_camera_3d()
	
	# Raycast dari mouse ke plane arena
	var from = camera.project_ray_origin(mouse_pos)
	var to = from + camera.project_ray_normal(mouse_pos) * 100
	
	var space_state = get_world_3d().direct_space_state
	var query = PhysicsRayQueryParameters3D.create(from, to)
	var result = space_state.intersect_ray(query)
	
	if result:
		var target_pos = result.position
		target_pos.y = global_position.y
		
		# Limit distance from candle
		var direction = target_pos - candle_position
		if direction.length() > max_distance_from_candle:
			direction = direction.normalized() * max_distance_from_candle
			target_pos = candle_position + direction
		
		# Smooth movement
		global_position = global_position.lerp(target_pos, 10 * delta)
	
	move_and_slide()
