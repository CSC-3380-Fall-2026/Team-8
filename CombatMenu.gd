extends Control

@onready var active_label: Label = $ActiveLabel
@onready var ailment_button: Button = $AilmentButton
@onready var position_button: Button = $PositionButton
@onready var turn_manager: Node = $"../TurnManager"

func _ready() -> void:
	ailment_button.disabled = true
	position_button.disabled = false
	active_label.text = "Active: Player 1"

	position_button.pressed.connect(_on_position_pressed)

func _on_position_pressed() -> void:
	turn_manager.change_player_position()
