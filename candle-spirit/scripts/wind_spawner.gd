extends Node3D

@export var wind_scene: PackedScene
@export var spawn_radius: float = 10.0
@export var spawn_interval: float = 2.0

var candle_position: Vector3
var current_round: int = 1

func _ready():
	candle_position = get_node("Candle").global_position
	start_spawning()

func start_spawning():
	while true:
		spawn_wind()
		await get_tree().create_timer(spawn_interval).timeout

func spawn_wind():
	var wind = wind_scene.instantiate()
	
	# Random position on circle edge
	var angle = randf() * TAU
	var spawn_pos = Vector3(
		cos(angle) * spawn_radius,
		0.5,
		sin(angle) * spawn_radius
	)
	
	wind.global_position = spawn_pos
	wind.target_position = candle_position
	
	add_child(wind)
