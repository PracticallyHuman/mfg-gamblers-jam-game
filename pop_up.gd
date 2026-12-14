extends Node2D


@onready var energy = get_node("/root/Game/Energy")
@onready var game = get_node("/root/Game")
var time_to_attack = 5


func _ready() -> void:
	$CanvasLayer/Node2D/ProgressBar.max_value = time_to_attack
	$AttackTimer.wait_time = time_to_attack
	$CanvasLayer/Node2D/AnimatedSprite2D.play("default")
	$CanvasLayer/Node2D.set_position(Vector2(randi_range(144,1136),randi_range(96,624)))
	$PopUpOpen.play()


func _process(_delta: float) -> void:
	$CanvasLayer/Node2D/ProgressBar.value = $AttackTimer.time_left
	$CanvasLayer/Node2D/AnimatedSprite2D.speed_scale = $AttackTimer.time_left / time_to_attack * 3
	if game.state == 0:
		queue_free()


func _on_button_pressed() -> void:
	$AnimationPlayer.play("close")
	$PopUpClose.play()
	$LeaveTimer.start()


func _on_attack_timer_timeout() -> void:
	$AnimationPlayer.play("Fail")
	energy.small_energy_loss()
	$PopUpFail.play()
	$LeaveTimer.start()


func _on_leave_timer_timeout() -> void:
	queue_free()
