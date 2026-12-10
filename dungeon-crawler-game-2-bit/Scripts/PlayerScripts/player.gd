extends CharacterBody2D
class_name Player

@export var tile_size: int = 12
@export var move_speed: float = 8.0


@export var turn_manager: TurnManager 
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray_cast: RayCast2D = $RayCast2D

var target_position: Vector2 = Vector2.ZERO
var current_direction: Vector2 = Vector2.ZERO
var queued_direction: Vector2 = Vector2.ZERO
var facing_direction: Vector2 = Vector2.LEFT
var facing_right: bool = true




func _ready() -> void:
	add_to_group("player")
	#sätt spelaren på kanten av en ruta
	var half_tile = Vector2(tile_size,tile_size)/2
	#removes half a tile from the position
	var adjusted_position = global_position-half_tile
	#snaps to nearest tile cordinate
	adjusted_position = adjusted_position.snapped(Vector2(tile_size,tile_size))
	#move back to tile center
	global_position = adjusted_position + half_tile
	
	target_position = position
	turn_manager.player_turn_started.connect(_on_player_turn_started)
	turn_manager.player_turn_ended.connect(_on_player_turn_ended)
	
	
	
func _on_player_turn_started()->void:
	print("Player turn started")
	

func _on_player_turn_ended()->void:
	pass
	

	
func flip_direction(direction:Vector2)->void:	
	
	if direction == Vector2.LEFT and facing_right:
		animated_sprite_2d.flip_h = true
		facing_right = false
	elif direction == Vector2.RIGHT and not facing_right:
		animated_sprite_2d.flip_h = false
		facing_right = true
		
	
func get_just_pressed_direction() -> Vector2:
	#funktion som kikar ifall en ny riktning har angivits
	#ger en queued direction
	if Input.is_action_just_pressed("down"):
		return Vector2.DOWN
	elif Input.is_action_just_pressed("up"):
		return Vector2.UP
	elif Input.is_action_just_pressed("right"):
		return Vector2.RIGHT
	elif Input.is_action_just_pressed("left"):
		return Vector2.LEFT

	return Vector2.ZERO


func get_held_direction() -> Vector2:
	
	if Input.is_action_pressed("right"):
		return Vector2.RIGHT
	elif Input.is_action_pressed("left"):
		return Vector2.LEFT
	elif Input.is_action_pressed("down"):
		return Vector2.DOWN
	elif Input.is_action_pressed("up"):
		return Vector2.UP

	return Vector2.ZERO


func is_action_held() -> bool:
	if Input.is_action_pressed("right"): return true
	if Input.is_action_pressed("left"): return true	
	if Input.is_action_pressed("up"): return true
	if Input.is_action_pressed("down"): return true
	return false


func can_move_in(direction: Vector2) -> bool:
	if direction == Vector2.ZERO:
		return false
	
	ray_cast.target_position = direction * tile_size
	ray_cast.force_raycast_update()
	
	if ray_cast.is_colliding():
		return false
	else:
		return true
	"""
	var motion = direction*tile_size
	var collision = test_move(global_transform,motion)
	
	if collision:
		print("movement blocked")
		return false
	"""
	
	return true



func start_move(direction: Vector2) -> void:
	#check if player can move in this direction
	
	if direction == Vector2.ZERO:
		return
	
	flip_direction(direction)
	
	if not can_move_in(direction):
		return
	
	current_direction = direction
	
	
	target_position = position + direction * tile_size


func get_enemy_in_front() -> Enemy:
	#denna fungerar men tar inte i åtanke flera motståndare 
	#som kan stå bakom varandra och speciella abilities
	
	var target_position = global_position + facing_direction * tile_size
	var enemies =  get_tree().get_nodes_in_group("enemies")
	
	for enemy in enemies:
		
		if enemy.global_position.distance_to(target_position) <= 1.0:
			return enemy
	return null
	

func perform_basic_attack(amount:int)->void:
	#only attack during combat
	if GameManager.current_mode == GameManager.GameMode.EXPLORATION:
		return
	
	#check available action points
	if not turn_manager.can_perform_action(1):
		return
	
	var target = get_enemy_in_front()
	
	if target == null:
		print("no target found")
		return
		
	#deal damage
	target.take_damage(amount)
	# shake player
	
	# spend action point
	turn_manager.spend_action_point(1)
	
