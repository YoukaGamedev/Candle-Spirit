extends Area3D
class_name WindBase

enum WindType { LIGHT, STRONG, ZIGZAG, TORNADO }

@export var wind_type: WindType = WindType.LIGHT
@export var speed: float = 3.0
@export var damage: float = 10.0
@export var health: float = 1.0

var target_position: Vector3
var is_blocked: bool = false
var direction: Vector3

func _ready():
	area_entered.connect(_on_area_entered)
	body_entered.connect(_on_body_entered)

func _physics_process(delta):
	if is_blocked:
		return
	
	# Move toward candle
	var move_direction = (target_position - global_position).normalized()
	global_position += move_direction * speed * delta
	
	# Check if reached candle
	if global_position.distance_to(target_position) < 0.5:
		hit_candle()

func _on_body_entered(body):
	if body.is_in_group("player"):
		take_hit()

func _on_area_entered(area):
	if area.is_in_group("candle"):
		hit_candle()

func take_hit():
	health -= 1
	if health <= 0:
		destroy()
	else:
		is_blocked = true
		await get_tree().create_timer(0.3).timeout
		is_blocked = false

func hit_candle():
	var candle = get_tree().get_first_node_in_group("candle")
	if candle:
		candle.take_damage(damage)
	destroy()

func destroy():
	queue_free()
