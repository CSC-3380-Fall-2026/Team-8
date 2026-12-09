extends Node

signal ailment_expired(ailment: String)

@export_enum("PLAYER", "ENEMY") var owner_turn: String = "PLAYER"

var ailments: Dictionary[String, int] = {}
var mixtures: Dictionary[String, PackedStringArray] = {
	"Steam": PackedStringArray(["Fire", "Water"])
}

func _ready() -> void:
	var turn_manager: Node = get_tree().get_first_node_in_group("turn_manager")
	if turn_manager != null:
		turn_manager.turn_ended.connect(_on_turn_ended)

func _on_turn_ended(finished_turn: String) -> void:
	if finished_turn == owner_turn:
		end_turn()

func add_ailment(ailment: String, turns: int) -> void:
	if turns > 0:
		ailments[ailment] = turns
		var mixture: String = check_mixture()
		if mixture != "":
			var pair: PackedStringArray = mixtures[mixture]
			ailments.erase(pair[0])
			ailments.erase(pair[1])
			ailments[mixture] = turns

func check_mixture() -> String:
	for mixture: String in mixtures.keys():
		var pair: PackedStringArray = mixtures[mixture]
		if ailments.has(pair[0]) and ailments.has(pair[1]):
			return mixture
	return ""

func end_turn() -> void:
	for ailment: String in ailments.keys():
		ailments[ailment] -= 1
		if ailments[ailment] == 0:
			ailments.erase(ailment)
			ailment_expired.emit(ailment)
