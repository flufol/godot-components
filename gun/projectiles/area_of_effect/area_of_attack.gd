class_name AreaOfAttack
extends Area2D

@export var damage: int = 10
@export var self_damage: bool = false
@export var tick_count: int = 1
@export var duration: float = 0.1

var ticks: int = 0

@onready var tick_timer := $TickTimer

#TODO Add slowing and stunning

func _ready() -> void:
	tick_timer.timeout.connect(_tick_timer_timeout)
	tick_timer.wait_time = duration / tick_count
	tick_timer.start()


func _tick_timer_timeout():
	ticks += 1
	for area in get_overlapping_areas():
		do_damage(area)
	if ticks < tick_count:
		tick_timer.start()
	elif ticks >= tick_count:
		despawn()


func do_damage(area):
	area.take_damage(damage)


func despawn():
	queue_free()
