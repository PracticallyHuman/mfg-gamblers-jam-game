extends Node2D

@onready var game = get_node("/root/Game")

var key_ready = true
var keys_pressed = 0
var hovered_over = false
var required_keys = [100,600,600,600,900,600,600,600,2000,2000,2000]


func reset_typing() -> void:
	hovered_over = false
	keys_pressed = 0
	%TypingBar.max_value = required_keys[(game.night - 1)]
	%TypingBar.value = keys_pressed
	%TypingProgressText.text = str(keys_pressed) + " / " + str(required_keys[(game.night - 1)])


func _on_typing_cooldown_timeout() -> void:
	key_ready = true


func _on_area_2d_mouse_entered() -> void:
	hovered_over = true
	%AnimationPlayer.play("hands up")


func _on_area_2d_mouse_exited() -> void:
	hovered_over = false
	%AnimationPlayer.play("hands down")


func _input(event) -> void:
	if event is InputEventKey and key_ready and event.pressed == true and event.echo == false and event.is_action("Sleep") == false and hovered_over and game.state == 1:
		key_ready = false
		keys_pressed += 1
		%TypingBar.value = keys_pressed
		%TypingProgressText.text = str(keys_pressed) + " / " + str(required_keys[(game.night - 1)])
		if keys_pressed >= required_keys[(game.night - 1)]:
			game.end_game(true)
