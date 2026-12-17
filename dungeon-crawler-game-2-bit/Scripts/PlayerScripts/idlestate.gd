extends PlayerState

func enter() -> void:
	pass


func physics_update(_delta: float) -> void:
	var direction: Vector2
	
	
	
	if GameManager.current_mode == GameManager.GameMode.COMBAT:
		#check if player can perform action
		if not player.turn_manager.can_perform_action(1):
				return
		#check if turn is passed
		
		#check if ability or attack is used
		
		# Get player movement input
		direction = player.get_just_pressed_direction()
		
	else:
		# Get player movement input
		direction = player.get_held_direction()
		
	
	if direction == Vector2.ZERO:
		return
	#update facing direction
	player.flip_direction(direction)
	
	
	#combat: check if enemy occupies destination
	if GameManager.current_mode == GameManager.GameMode.COMBAT:
		
		var target = player.get_enemy_in_front(direction)
		
		if target != null:
			player.perform_basic_attack(target)
			return
	
	#if no enemy present, check if movement is possible
	if player.can_move_in(direction):
		# Start movement
		player.start_move(direction)
		# Change state
		state_machine.transition_to("MovingState")


func exit() -> void:
	pass
