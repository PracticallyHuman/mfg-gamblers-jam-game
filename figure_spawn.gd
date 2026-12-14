extends Node2D


@onready var energy = get_node("/root/Game/Energy")
@onready var game = get_node("/root/Game")


var points = [312,952,1592,2232,2872,3512,4152,4792]
var next_position = Vector2(312,360)
var watching = false 
var time_watched = 0.0
var times_seen = 0
var max_times_seen = 3
var phase = 1


func _ready() -> void:
	if game.night >= 5:
		max_times_seen = 5
	$FigureAnimation.play("idle")
	$CanvasLayer/JumpscareAnimation.play("default")
	next_position = Vector2(points.pick_random(),360)
	set_position(next_position)
	$FigureSpawn.play()
	$AnimationPlayer.play("phase1")


func _on_area_2d_mouse_entered() -> void:
	watching = true


func _on_area_2d_mouse_exited() -> void:
	watching = false


func _process(delta: float) -> void:
	
	set_position(lerp(position,next_position,4*delta))
	
	if watching:
		time_watched += delta
		if time_watched >= 0.5:
			time_watched = -0.2
			times_seen += 1
			$FigureHit.play()
			if times_seen < max_times_seen:
				next_position = Vector2(points.pick_random(),360)
	
	if times_seen >= max_times_seen or game.state == 0:
		$AnimationPlayer.play("leave")
	


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "leave":
		queue_free()


func _on_phase_timer_timeout() -> void:
	if phase == 1:
		$AnimationPlayer.play("phase2")
		phase = 2
	elif phase == 2:
		$AnimationPlayer.play("phase3")
		phase = 3
	elif game.state > 0:
		$AnimationPlayer.play("jumpscare")
		$Jumpscare.play()
		energy.big_energy_loss()
		$LeaveTimer.start()


func _on_leave_timer_timeout() -> void:
	queue_free()
