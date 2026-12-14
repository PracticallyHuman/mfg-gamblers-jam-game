extends Node2D


# state meaning: 0 = menu, 1 = awake, 2 = sleeping
var state = 0
var night = 1
var unlocked_night = 1


func set_night(new_night):
	night = new_night


func start_game():
	$Typing.reset_typing()
	$Room.camera_on()
	$NightTime.start_time()
	$Energy.start_energy()
	$MobSpawn.start_timers()
	$Menus.night_ui()
	$Alarm.start_alarm()
	state = 1


func end_game(win):
	state = 0
	$Alarm.stop_alarm()
	$Typing.reset_typing()
	$Room.camera_off()
	$NightTime.end_time()
	$Energy.stop_energy()
	$MobSpawn.stop_timers()
	$Menus.main_menu()
	if win and night <= 5:
		if unlocked_night <= 5 and unlocked_night == night:
			unlocked_night += 1
		night += 1

func _input(event) -> void:
	if event.is_action("Sleep") and event.echo == false:
		if state == 1 and event.is_pressed():
			state = 2
			$Energy.sleep()
		elif state == 2 and not event.is_pressed():
			state = 1
			$Energy.wake()
