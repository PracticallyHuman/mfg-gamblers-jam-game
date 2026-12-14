extends Node2D

@onready var game = get_node("/root/Game")


func start_time() -> void:
	$NightTimer.wait_time = 210
	$NightTimer.start()


func end_time() -> void:
	$NightTimer.stop()


func _on_night_timer_timeout() -> void:
	game.end_game(true)
