extends Node2D


@onready var time = get_node("../NightTime/NightTimer")
@onready var game = get_node("/root/Game")
var space_pressed = false
var start_pressed = false


func _process(_delta: float) -> void:
	
	if space_pressed and start_pressed:
		space_pressed = false
		start_pressed = false
		game.start_game()
		$UI/MenuPhone.visible = true
		$UI/TutorialPhone/AnimatedSprite2D.visible = false
		$UI/TutorialPhone/Night1Text.visible = false
		$UI/TutorialPhone/Night2Text.visible = false
		$UI/TutorialPhone/Night3Text.visible = false
	
	$UI/MenuPhone/NightLabel.text = "Night " + str(game.night)
	if time.time_left >= 150:
		%TimeLabel.text =  str(floori((210 - time.time_left)/30) + 11) + ":" + str(floori((420-(time.time_left*2))/10) - 6 * floori(7-(time.time_left/30))) + str(floori(210-(2*time.time_left)) - (10*floori(21-(time.time_left/5))))
	else:
		%TimeLabel.text =  str(floori((210 - time.time_left)/30) - 1) + ":" + str(floori((420-(time.time_left*2))/10) - 6 * floori(7-(time.time_left/30))) + str(floori(210-(2*time.time_left)) - (10*floori(21-(time.time_left/5))))


func _unhandled_input(event):
	if event.is_action_pressed("Sleep"):
		space_pressed = true


func main_menu():
	$AnimationPlayer.play("menu up")


func night_ui():
	$AnimationPlayer.play("time up")


func _on_button_pressed() -> void:
	$UI/MenuPhone.visible = false
	space_pressed = false
	start_pressed = true
	if game.night == 1:
		$UI/TutorialPhone/AnimatedSprite2D.frame = 0
		$UI/TutorialPhone/AnimatedSprite2D.visible = true
		$UI/TutorialPhone/Night1Text.visible = true
	elif game.night == 2:
		$UI/TutorialPhone/AnimatedSprite2D.frame = 1
		$UI/TutorialPhone/AnimatedSprite2D.visible = true
		$UI/TutorialPhone/Night2Text.visible = true
	elif game.night == 3:
		$UI/TutorialPhone/AnimatedSprite2D.frame = 2
		$UI/TutorialPhone/AnimatedSprite2D.visible = true
		$UI/TutorialPhone/Night3Text.visible = true
	elif game.night == 4:
		$UI/TutorialPhone/AnimatedSprite2D.frame = 3
		$UI/TutorialPhone/AnimatedSprite2D.visible = true
		$UI/TutorialPhone/Night4Text.visible = true
	elif game.night == 5:
		$UI/TutorialPhone/AnimatedSprite2D.frame = 4
		$UI/TutorialPhone/AnimatedSprite2D.visible = true
		$UI/TutorialPhone/Night5Text.visible = true


func _on_night_button_pressed() -> void:
	$UI/NightPhone.visible = true
	$UI/MenuPhone.visible = false
	
	$UI/NightPhone/Night1Button.visible = false
	$UI/NightPhone/Night2Button.visible = false
	$UI/NightPhone/Night3Button.visible = false
	$UI/NightPhone/Night4Button.visible = false
	$UI/NightPhone/Night5Button.visible = false
	
	print(game.unlocked_night)
	if game.unlocked_night >= 2:
		$UI/NightPhone/Night1Button.visible = true
	if game.unlocked_night >= 3:
		$UI/NightPhone/Night2Button.visible = true
	if game.unlocked_night >= 4:
		$UI/NightPhone/Night3Button.visible = true
	if game.unlocked_night >= 5:
		$UI/NightPhone/Night4Button.visible = true
		$UI/NightPhone/Night5Button.visible = true
	#if game.unlocked_night >= 6:
	#	$UI/NightPhone/Night5Button.visible = true
	#if game.unlocked_night >= 7:
	#	$UI/NightPhone/Night6Button.visible = true
	#if game.unlocked_night >= 8:
	#	$UI/NightPhone/Night7Button.visible = true
	#if game.unlocked_night >= 9:
	#	$UI/NightPhone/Night8Button.visible = true
	#if game.unlocked_night >= 10:
	#	$UI/NightPhone/Night9Button.visible = true
	#if game.unlocked_night >= 11:
	#	$UI/NightPhone/Night10Button.visible = true
	#	$UI/NightPhone/Night11Button.visible = true


func _on_night_1_button_pressed() -> void:
	$UI/NightPhone.visible = false
	$UI/MenuPhone.visible = true
	game.set_night(1)
	game.start_game()


func _on_night_2_button_pressed() -> void:
	$UI/NightPhone.visible = false
	$UI/MenuPhone.visible = true
	game.set_night(2)
	game.start_game()


func _on_night_3_button_pressed() -> void:
	$UI/NightPhone.visible = false
	$UI/MenuPhone.visible = true
	game.set_night(3)
	game.start_game()


func _on_night_4_button_pressed() -> void:
	$UI/NightPhone.visible = false
	$UI/MenuPhone.visible = true
	game.set_night(4)
	game.start_game()


func _on_night_5_button_pressed() -> void:
	$UI/NightPhone.visible = false
	$UI/MenuPhone.visible = true
	game.set_night(5)
	game.start_game()


func _on_night_6_button_pressed() -> void:
	$UI/NightPhone.visible = false
	$UI/MenuPhone.visible = true
	game.set_night(6)
	game.start_game()


func _on_night_7_button_pressed() -> void:
	$UI/NightPhone.visible = false
	$UI/MenuPhone.visible = true
	game.set_night(7)
	game.start_game()


func _on_night_8_button_pressed() -> void:
	$UI/NightPhone.visible = false
	$UI/MenuPhone.visible = true
	game.set_night(8)
	game.start_game()


func _on_night_9_button_pressed() -> void:
	$UI/NightPhone.visible = false
	$UI/MenuPhone.visible = true
	game.set_night(9)
	game.start_game()


func _on_night_10_button_pressed() -> void:
	$UI/NightPhone.visible = false
	$UI/MenuPhone.visible = true
	game.set_night(10)
	game.start_game()


func _on_night_11_button_pressed() -> void:
	$UI/NightPhone.visible = false
	$UI/MenuPhone.visible = true
	game.set_night(11)
	game.start_game()


func _on_back_button_pressed() -> void:
	$UI/MenuPhone.visible = true
	$UI/NightPhone.visible = false
