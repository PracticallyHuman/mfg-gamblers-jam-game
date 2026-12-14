extends Node2D

@onready var game = get_node("/root/Game")


@export var camera_speed = 150
var camera_direction = 0.0
var camera = false


func camera_on():
	camera = true


func camera_off():
	camera = false
	camera_direction = 0.0


func _process(delta: float) -> void:
	
	if game.night >= 4:
		$Room.frame = 1
	else:
		$Room.frame = 0
	
	
	if camera_direction != 0:
		%Camera.position.x += delta * camera_speed * camera_direction
	
	if %Camera.position.x > $Room.position.x * 2 - 640:
		%Camera.position.x = $Room.position.x * 2 - 640
	elif %Camera.position.x < 640:
		%Camera.position.x = 640
	
	if not camera:
		%Camera.position = lerp(%Camera.position,%CameraStart.position, delta * 4 )


func _input(event):
	if event is InputEventMouseMotion and camera:
		if event.position.x >= (0.8 * get_viewport().get_visible_rect().size.x):
			camera_direction = (((event.position.x / get_viewport().get_visible_rect().size.x)-0.8) * 5)
		elif event.position.x <= (0.2 * get_viewport().get_visible_rect().size.x):
			camera_direction = ((1 - ((event.position.x / get_viewport().get_visible_rect().size.x) * 5)) * -1)
		else:
			camera_direction = 0
