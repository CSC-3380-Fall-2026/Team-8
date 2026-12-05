extends CharacterBody2D


const max_speed: float = 110.0
const acceleration: float = 10.0
const friction: float = 8.0

func _physics_process(delta: float) -> void:
	var input: Vector2 = Vector2(
	Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"),
	Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	).normalized()
	
	var lerp_weight: float = delta * (acceleration if input else friction)
	velocity = lerp(velocity, input * max_speed, lerp_weight)
	
	move_and_slide()
