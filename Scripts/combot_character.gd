extends CharacterBody2D

@onready var _focus: Sprite2D = $Focus
@onready var progress_bar: ProgressBar = $ProgressBar
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export var MAX_HEALTH: float = 7
@export var attack_power: int = 5

var health: float:
	set(value):
		health = value
		_update_progress_bar()

func _ready():
	health = MAX_HEALTH
	_update_progress_bar()

func _update_progress_bar():
	progress_bar.value = (health/MAX_HEALTH) * 100
	
func _play_animation():
	animation_player.play("Hurt")
	
func focus():
	_focus.show()
	
func unfocus():
	_focus.hide()
	
func take_damage(value):
	
	health = max(health - value, 0)
	
	_play_animation()
	
func is_alive() -> bool:
	return health > 0
