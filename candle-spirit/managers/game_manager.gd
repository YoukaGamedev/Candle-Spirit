extends Node

signal round_ended(round_number: int)
signal game_over

var current_round: int = 0
var round_duration: float = 45.0
var score: int = 0
var time_remaining: float = 0.0
var is_game_active: bool = false

func start_new_round():
	current_round += 1
	time_remaining = round_duration
	is_game_active = true
	
	# Increase difficulty
	adjust_difficulty()

func _process(delta):
	if not is_game_active:
		return
	
	time_remaining -= delta
	if time_remaining <= 0:
		end_round()

func end_round():
	is_game_active = false
	round_ended.emit(current_round)
	# Show power-up selection

func adjust_difficulty():
	var spawner = get_tree().get_first_node_in_group("spawner")
	if spawner:
		spawner.spawn_interval = max(0.5, 2.0 - (current_round * 0.1))

func add_score(points: int):
	score += points
