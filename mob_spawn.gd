extends Node2D


@onready var game = get_node("/root/Game")

func start_timers() -> void:
	if game.night >= 2:
		$FigureTimer.start()
	if game.night >= 3:
		$PopUpTimer.start()


func stop_timers() -> void:
	$FigureTimer.stop()
	$PopUpTimer.stop()


func _on_figure_timer_timeout() -> void:
	$FigureTimer.wait_time = 25 + (5 * randf())
	const FIGURE = preload("res://figure.tscn")
	add_child(FIGURE.instantiate())


func _on_pop_up_timer_timeout() -> void:
	$PopUpTimer.wait_time = 8 + (2*randf())
	const POPUP = preload("res://pop_up.tscn")
	add_child(POPUP.instantiate())
	if game.night >= 5:
		$PopUpBuffer.start()


func _on_pop_up_buffer_timeout() -> void:
	$PopUpTimer.wait_time = 8 + (2*randf())
	const POPUP = preload("res://pop_up.tscn")
	add_child(POPUP.instantiate())
