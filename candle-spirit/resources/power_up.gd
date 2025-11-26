extends Resource
class_name PowerUp

enum Type { BIGGER_SPIRIT, WIND_BREAKER, SWIFT_GUARDIAN, STRONGER_FLAME, WARM_AURA, BARRIER }

@export var type: Type
@export var name: String
@export var description: String
@export var icon: Texture2D

func apply(player: CharacterBody3D, candle: Node3D):
	match type:
		Type.BIGGER_SPIRIT:
			player.scale *= 1.1
		Type.SWIFT_GUARDIAN:
			player.max_distance_from_candle += 1.0
		Type.STRONGER_FLAME:
			candle.max_health += 20
			candle.current_health += 20
