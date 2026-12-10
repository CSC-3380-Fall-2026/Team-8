extends Node

@onready var enemy_health: Health = get_node("../Health") as Health
@onready var defeat_label: Label = get_node("../EnemyDefeatUI/EnemyDefeatLabel") as Label
func _ready() -> void:
	enemy_health.health_depleted.connect(defeat_enemy)

func defeat_enemy() -> void:
	print("Enemy Defeated!")
	defeat_label.show()
	get_parent().hide()
