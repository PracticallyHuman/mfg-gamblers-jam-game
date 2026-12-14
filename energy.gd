extends Node2D


@onready var game = get_node("/root/Game")


@export var max_energy = 100.0
@export var energy_loss = 5.0
@export var energy_gain = 20.0
var energy = 100.0
var sleeping = false
var time_sleeping = 0.0
var passed_out = false


func start_energy() -> void:
	energy = 100.0


func stop_energy() -> void:
	energy = 100.0


func big_energy_loss():
	energy = -50.0


func small_energy_loss():
	energy -= 20


func sleep() -> void:
	if not passed_out:
		time_sleeping = 0.0
		sleeping = true
		%AnimationPlayer.play("eyes close")


func wake() -> void:
	if not passed_out:
		sleeping = false
		%AnimationPlayer.play("eyes open")


func _process(delta: float) -> void:
	if sleeping:
		time_sleeping += delta/2
		if time_sleeping > 1:
			time_sleeping = 1
		energy += energy_gain * delta * time_sleeping
		if energy > max_energy:
			energy = max_energy
		if passed_out and energy == max_energy:
			passed_out = false
			wake()
	elif game.state != 0:
		energy -= energy_loss * delta
	
	if energy <= 0:
		sleep()
		passed_out = true
	
	%TiredRect.color = Color(0,0,0,0.3-(0.003*energy))
	%EnergyBar.value = energy
