extends Node2D

@onready var energy = get_node("/root/Game/Energy")
@onready var game = get_node("/root/Game")


var Phase = 0
var watched = false
var looking = false


func start_alarm():
	Phase = 0
	if game.night >= 4:
		$PhaseTimer.wait_time = 10 + (10 * randf())
		$PhaseTimer.start()


func stop_alarm():
	Phase = 0
	$PhaseTimer.stop()


func _ready() -> void:
	$AnimatedSprite2D.play("closed_door")
	$CanvasLayer/AnimatedSprite2D.play("default")


func _process(delta: float) -> void:
	if game.night >= 4:
		$AnimatedSprite2D.visible = true
	else:
		$AnimatedSprite2D.visible = false


func _on_phase_timer_timeout() -> void:
	Phase += 1
	$PhaseTimer.wait_time = 10 + (10 * randf())
	if Phase == 1:
		if game.night >= 5 and randf() >= 0.5:
			$FastAlarm.play()
			$BufferTimer.start()
		else:
			$Alarm.play()
	elif Phase == 2:
		$Alarm.play()
	else:
		$Alarm.play()
		$BufferTimer.start()
		Phase = 0


func _on_area_2d_mouse_entered() -> void:
	watched = true


func _on_area_2d_mouse_exited() -> void:
	watched = false


func _on_buffer_timer_timeout() -> void:
	$AnimationPlayer.play("door opened")
	$WatchTimer.start()


func _on_watch_timer_timeout() -> void:
	$AnimationPlayer.play("door closed")
	if not watched:
		energy.big_energy_loss()
		$AnimationPlayer.play("jumpscare")
