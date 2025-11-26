extends Node3D

signal candle_hit(damage: float)
signal candle_extinguished

@export var max_health: float = 100.0
@export var current_health: float = 100.0
@onready var light = $OmniLight3D
@onready var flame_particles = $GPUParticles3D

func _ready():
	update_flame_visual()

func take_damage(amount: float):
	current_health -= amount
	current_health = max(0, current_health)
	
	candle_hit.emit(amount)
	update_flame_visual()
	
	if current_health <= 0:
		extinguish()

func update_flame_visual():
	var health_ratio = current_health / max_health
	light.light_energy = health_ratio * 2.0
	light.omni_range = 5.0 + (health_ratio * 3.0)
	
	# Scale particles
	flame_particles.amount_ratio = health_ratio

func extinguish():
	flame_particles.emitting = false
	light.visible = false
	candle_extinguished.emit()
	print("Game Over!")
