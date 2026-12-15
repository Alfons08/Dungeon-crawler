extends Node




signal player_health_changed(amount:int)
signal player_died

@export var max_health: int = 20

var current_health: int

func _ready() -> void:
	current_health = max_health

func take_damage(amount:int)->void:
	
	if current_health <= 0 or amount <= 0:
		return
	print("player took damage")
	current_health = max(0, current_health - amount)
	
	player_health_changed.emit(current_health)
	
	if current_health == 0:
		player_died.emit()
		
