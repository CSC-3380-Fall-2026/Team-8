extends ProgressBar

@onready var player_health: Health = get_node("../Health") as Health
func _ready() -> void:
	max_value = player_health.max_health
	value = player_health.health
	player_health.health_changed.connect(update_health_bar)
	player_health.max_health_changed.connect(update_max_health_bar)
	
func update_health_bar(_diff: int) -> void:
	value = player_health.health
	
func update_max_health_bar(_diff: int) -> void:
	max_value = player_health.max_health
	value = player_health.health
