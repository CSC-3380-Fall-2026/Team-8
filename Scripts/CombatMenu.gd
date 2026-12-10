extends Control

@onready var active_label: Label = $ActiveLabel
@onready var ailment_button: Button = $AilmentButton
@onready var position_button: Button = $PositionButton

func _ready() -> void:
	ailment_button.disabled = true
	position_button.disabled = true
	active_label.text = "Active: Player 1"
