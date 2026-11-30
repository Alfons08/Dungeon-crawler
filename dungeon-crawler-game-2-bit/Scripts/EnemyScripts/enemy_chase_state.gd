extends EnemyState

#referens till spelare
var player = enemy.get_tree().get_first_node_in_group("player")

func enter() -> void:
	#maybe add a turn-passed if entered line of sight
	
	if player == null:
		push_error("enemy could not find player")
		return
	

	
func physics_update(_delta: float) -> void:
	# chase logic will go down below
	
	#recalculate path 
	var path = enemy.path_finder.find_path(enemy.global_position,player.global_position)
	
	
	
	
	#update vision ray
	
	
	pass
	
func exit()->void:
	pass
