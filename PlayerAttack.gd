extends Node

@export var attack_damage: int = 5

@onready var weapon_loadout: Node = get_node_or_null("../WeaponLoadout")

func attack(target: Health) -> void:
	if target == null:
		return

	var damage: int = attack_damage

	if weapon_loadout != null:
		var weapon: WeaponData = weapon_loadout.get_equipped_weapon()

		if weapon != null:
			damage = weapon.damage
			print("Attacking with: ", weapon.weapon_name)
		else:
			print("No weapon equipped. Using base attack.")

	target.health -= damage

	print("Damage dealt: ", damage)
