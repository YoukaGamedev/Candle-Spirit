extends CanvasLayer

@onready var health_bar: ProgressBar = $ProgressBar

func update_health(current: float, maximum: float):
	health_bar.max_value = maximum
	health_bar.value = current
