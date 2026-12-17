extends Node

@onready var player: Player = $Player
@onready var HUD: CanvasLayer = $HUD
@onready var turn_manager: TurnManager = $GameThing/TurnManager

func _ready() -> void:
	#give refrences
	HUD.setup(player.stats)
	player.setup(turn_manager)
