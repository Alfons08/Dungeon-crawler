extends CanvasLayer

var player_stats: Stats

@onready var hp_bar:ProgressBar =  $Control/StatusPanel/StatusVbox/HealthRow/HPBar
@onready var hp_value: Label = $Control/StatusPanel/StatusVbox/HealthRow/HPvalue


func setup(player_stats_refrence: Stats)->void:
	player_stats = player_stats_refrence
	player_stats.health_changed.connect(_update_health)
	
	_update_health(player_stats.current_health)


	

func _update_health(current_health:int)->void:
	
	hp_bar.max_value = player_stats.max_health
	hp_bar.value = current_health
	
	hp_value.text = str(current_health) + "/" + str(player_stats.max_health)
	
