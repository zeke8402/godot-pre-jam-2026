# globals/Weapon.gd
extends Node3D

@export var fire_rate := 0.8
@export var damage := 1

var _timer: Timer

func _ready() -> void:
	_timer = Timer.new()
	_timer.wait_time = fire_rate
	_timer.autostart = true
	_timer.timeout.connect(_fire)
	add_child(_timer)

func _fire() -> void:
	var pellet = Pellet.new()
	get_tree().current_scene.add_child(pellet)
	pellet.global_position = global_position
	pellet.init(-global_transform.basis.z)
