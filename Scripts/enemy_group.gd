extends Node2D

var enemies: Array = []
var action_queue: Array = []
var is_battling: bool = false
var index: int = 0
var battle_over: bool = false

signal next_player
@onready var choice: VBoxContainer = $"../CanvasLayer/Choice"

@onready var player_group: Node2D = $"../PlayerGroup"

@onready var game_over_label: Label = $"../CanvasLayer/GameOverLabel"

@onready var victory_label: Label = $"../CanvasLayer/VictoryLabel"

@export var boss_spawn_position: Vector2 = Vector2(250, 100)

func _ready() -> void:
	
	if RunData.encounter_type == "boss":

		for child: Node in get_children():
			child.queue_free()

		await get_tree().process_frame

		create_boss()
		
	enemies = get_children()
	
	player_group.all_players_finished.connect(enemy_turn)
	
		
	show_choice()

func _process(_delta: float) -> void:
	
	if battle_over:
		return
	if not choice.visible:
		if Input.is_action_just_pressed("ui_up"):
			if index > 0:
				index -= 1
				switch_focus(index, index + 1)
		if Input.is_action_just_pressed("ui_down"):
			if index < enemies.size() - 1:
				index += 1
				switch_focus(index, index - 1)
		if Input.is_action_just_pressed("ui_accept"):
			if enemies[index].health <= 0:
				return
			
			_attack_enemy(index)
		
	if action_queue.size() == enemies.size() and not is_battling:
		is_battling = true
		_action(action_queue)


func _attack_enemy(enemy_index: int) -> void:
	
	enemies[enemy_index].take_damage(6) ## damage the enemies take
	
	if all_enemies_defeated():
		victory()
		return
		
	
	await get_tree().create_timer(1).timeout
	
	player_group.finish_current_player()

func _action(stack: Array) -> void:
	
	for i: int in stack:
		enemies[i].take_damage(2)
		await get_tree().create_timer(1).timeout
		
	if all_enemies_defeated():
		print("Victory!")
		return
		
		
	await enemy_turn()
	
	action_queue.clear()
	is_battling = false
	show_choice()

func enemy_turn() -> void:
	
	for enemy: CharacterBody2D in enemies:
		
		if enemy.health <= 0:
			continue
			
		var living_players: Array[CharacterBody2D] = []
		
		for player: CharacterBody2D in player_group.players:
			if player.is_alive():
				living_players.append(player)
		if living_players.is_empty():
			return
		var target: CharacterBody2D = living_players.pick_random()
		
		target.take_damage(enemy.attack_power) ##damage players take
		
		if all_players_defeated():
			game_over()
			return
		
		
		
		
		await get_tree().create_timer(1).timeout
		
		
		for player: CharacterBody2D in player_group.players:
			player.unfocus()
			
		for i: int in range(player_group.players.size()):
			if player_group.players[i].health > 0:
				player_group.index = i
				player_group.players[i].focus()
				break
			
			
		
	show_choice()



func switch_focus(x: int, y: int) -> void:
	enemies[x].focus()
	enemies[y].unfocus()

func show_choice() -> void:
	choice.show()
	choice.find_child("Attack").grab_focus()
	
func _reset_focus() -> void:
	index = 0
	for enemy: CharacterBody2D in enemies:
		enemy.unfocus()
		
func _start_choosing() -> void:
	_reset_focus()
	enemies[0].focus()


func _on_attack_pressed() -> void:
	choice.hide()
	_start_choosing()
	
	
func all_enemies_defeated() -> bool:
	
	for enemy: CharacterBody2D in enemies:
		if enemy.health > 0: 
			return false
			
	return true

func all_players_defeated() -> bool:
	for player: CharacterBody2D in player_group.players:
		if player.health > 0:
			return false
			
	return true

func victory() -> void:

	battle_over = true

	victory_label.show()

	await get_tree().create_timer(2).timeout
	
	if RunData.encounter_type == "boss":
		get_tree().change_scene_to_file("res://Scenes/End.tscn")
	else:
		get_tree().change_scene_to_file("res://Scenes/Map.tscn")

func game_over() -> void:
	
	battle_over = true
	
	print("GAME OVER FUNCTION CALLED")
	game_over_label.show()

	choice.hide()

	print("Game Over")
	
	
func create_boss() -> void:
	var boss: CharacterBody2D = preload("res://Scenes/Boss.tscn").instantiate() as CharacterBody2D
	
	add_child(boss)
	
	boss.position = boss_spawn_position
	
	enemies.append(boss)
