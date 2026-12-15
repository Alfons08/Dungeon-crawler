extends Node
class_name WorldPathFinder

@export var ground_layer: TileMapLayer
@export var wall_layer: TileMapLayer

var astar_grid: AStarGrid2D = AStarGrid2D.new()

"""
I need to make it so that 
the pathfinder takes other enemies 
in consideration while making path


"""


func _ready() -> void:
	create_pathfinding_grid()
	

func create_pathfinding_grid()-> void:
	var used_rect = ground_layer.get_used_rect()
	
	astar_grid.region = used_rect
	
	#disallow diagonal movement
	astar_grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_NEVER
	
	#create grid
	astar_grid.update()
	
	#check cells in grid
	for y in range(used_rect.position.y, used_rect.position.y + used_rect.size.y):
		for x in range(used_rect.position.x,used_rect.position.x + used_rect.size.x):
			var cell = Vector2i(x,y)
			
			#check if ground
			var is_ground = ground_layer.get_cell_source_id(cell) != -1
			
			#check if wall
			var is_wall = wall_layer.get_cell_source_id(cell) != -1
			
			#make walls and void inpassable for pathfinding
			if not is_ground or is_wall:
				astar_grid.set_point_solid(cell)
				

func find_path(from_position:Vector2, to_position:Vector2)-> Array[Vector2]:
	#convert globalposition to tilecordinates
	var start_cell = ground_layer.local_to_map(ground_layer.to_local(from_position))
	
	var target_cell = ground_layer.local_to_map(ground_layer.to_local(to_position))
	
	
	#check if position is viable
	
	if not astar_grid.is_in_boundsv(start_cell) or astar_grid.is_point_solid(start_cell):
		return []
	if not astar_grid.is_in_boundsv(target_cell) or astar_grid.is_point_solid(target_cell):
		return []
	
	#calculate path
	var cell_path = astar_grid.get_id_path(start_cell,target_cell)
	
	#convert tile_cordinates to global_cordinates
	var world_path: Array[Vector2] = []
	
	for cell in cell_path:
		var local_position = ground_layer.map_to_local(cell)
		var global_position = ground_layer.to_global(local_position)
		world_path.append(global_position)
		
		
	return world_path
	

						
