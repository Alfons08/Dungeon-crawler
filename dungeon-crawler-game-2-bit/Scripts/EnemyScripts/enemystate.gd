extends Node

class_name EnemyState

var enemy: Enemy

var state_machine: EnemyStateMachine

func enter()->void:
	pass

func exit()->void:
	pass
	
func _physics_process(delta: float) -> void:
	pass
	
func take_turn()->void:
	pass
