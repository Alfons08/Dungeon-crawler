extends Node
class_name EnemyManager

@export var turn_manager: TurnManager


func _ready() -> void:
	turn_manager.enemy_turn_started.connect(run_enemy_turn)


func run_enemy_turn()->void:
	var enemies = get_tree().get_nodes_in_group("enemies")
	print("enemies turn started")
	
	for enemy in enemies:
			
		if not is_instance_valid(enemy):
			continue
			
		await enemy.take_turn()
	
	#all enemies have finished turn
	turn_manager.finish_enemy_turn()
