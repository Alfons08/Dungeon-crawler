extends EnemyState

#referens till spelare
@onready var player = get_tree().get_first_node_in_group("player")
var path: Array[Vector2] = []



func enter() -> void:
	print("enemy started chasing")
	#maybe add a turn-passed if entered line of sight
	
	
	if player == null:
		push_error("enemy could not find player")
		return
	path = enemy.path_finder.find_path(enemy.global_position,player.global_position)

	
func physics_update(_delta: float) -> void:
	# chase logic will go down below
	
	#update movement
	if enemy.is_moving:
		enemy.update_movement(_delta)
	#update vision ray
	
	

func take_turn()->void:
	if not is_instance_valid(player):
		return
	
	#check if player is in attack range
	var distance = abs(player.global_position-enemy.global_position)
	
	if distance.x + distance.y <= enemy.tile_size:
		print("player is within attack range")
		return
	
	#calculate new path
	path = enemy.path_finder.find_path(enemy.global_position,player.global_position)

	if path.size() < 2:
		print("path not found to player")
		return
	#get next position
	#n is there to be changed if i change the amount of moves an enemy can make.
	var n = enemy.action_points
	var next_position = path[n]
	
	#makes the difference between positions into a vector with -1,1 or 0
	var difference = next_position-enemy.global_position
	var direction = Vector2(sign(difference.x),sign(difference.y))
 	
	#check if movement is possible
	if not enemy.can_move(direction):
		print("something blocked enemy")
		return
	
	#start movement
	enemy.start_move(direction)
	
	#wait until movement is finished
	await enemy.movement_finished
	
	
		
	
	
func exit()->void:
	pass
