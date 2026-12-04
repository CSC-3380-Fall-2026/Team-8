class_name Health
extends Node

signal max_health_changed(diff: int)
signal health_changed(diff: int)
signal health_depleted

@export var max_health: int = 20 :  set = set_max_health, get = get_max_health
@onready var health: int = max_health : set = set_health, get = get_health

func set_max_health(value: int) -> void:
	var clamped_value: int = 1 if value <= 0 else value
	
	if not clamped_value == max_health:
		var difference: int = clamped_value - max_health
		max_health = clamped_value
		max_health_changed.emit(difference)
		
		if health > max_health:
			health = max_health
	
func get_max_health() -> int:
	return max_health
	
	
func set_health(value: int) -> void:
	
	var clamped_value: int = clampi(value, 0, max_health)
	
	if clamped_value != health:
		var difference: int = clamped_value - health
		health = clamped_value
		health_changed.emit(difference)
		
		if health == 0:
			health_depleted.emit()
	
func get_health() -> int:
	return health
	
