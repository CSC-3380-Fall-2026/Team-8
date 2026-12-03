
extends Node

enum Position { VANGUARD, EQUILIBRIUM, REARGUARD }

@export var vanguard_weapon: WeaponData
@export var equilibrium_weapon: WeaponData
@export var rearguard_weapon: WeaponData

@export var current_position: Position = Position.EQUILIBRIUM

func get_equipped_weapon() -> WeaponData:
	match current_position:
		Position.VANGUARD:
			return vanguard_weapon
		Position.EQUILIBRIUM:
			return equilibrium_weapon
		Position.REARGUARD:
			return rearguard_weapon

	return null
func cycle_position() -> void:
	match current_position:
		Position.VANGUARD:
			current_position = Position.EQUILIBRIUM
		Position.EQUILIBRIUM:
			current_position = Position.REARGUARD
		Position.REARGUARD:
			current_position = Position.VANGUARD

func get_position_name() -> String:
	return Position.keys()[current_position]
