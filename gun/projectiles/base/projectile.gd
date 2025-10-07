@icon("res://assets/projectiles/base/Projectile.svg")
class_name Projectile
extends CharacterBody2D

signal initializing_finished

@export var damage: int = 10
@export var initial_speed: float = 240.0
@export var target_speed: float = 240.0
@export var acceleration: float = 8.0
@export var lifespan: float = 1.6

var direction := Vector2()
var group_spawned_from: String

@onready var speed: float = initial_speed

@onready var hitbox = $HitBox
@onready var life_timer := $LifeTimer

#TODO Add slowing and stunning


func init(_position: Vector2, _rotation: float, _direction: Vector2, _group_spawned_from: String, _speed: int = initial_speed):
	global_position = _position
	rotation = deg_to_rad(_rotation)
	direction = _direction
	group_spawned_from = _group_spawned_from 
	target_speed = _speed
	
	direction = direction.rotated(rotation)
	
	enable()
	
	initializing_finished.emit()


func _physics_process(delta: float) -> void:
	speed = lerp(speed, target_speed, acceleration * delta)
	move_and_slide()


func _ready():
	hitbox.hit.connect(_hit)

	life_timer.wait_time = lifespan
	life_timer.timeout.connect(_life_timer_timeout)
	life_timer.start()


func despawn():
	life_timer.stop()
	disable()


func enable():
	show()
	set_process(true)
	set_physics_process(true)
	hitbox.set_process(true)
	hitbox.set_physics_process(true)
	for i in get_children():
		if i is ProjectileMovementPattern:
			i.set_process(true)
			i.set_physics_process(true)


func disable():
	hide()
	set_process(false)
	set_physics_process(false)
	hitbox.set_process(false)
	hitbox.set_physics_process(false)
	for i in get_children():
		if i is ProjectileMovementPattern:
			i.set_process(false)
			i.set_physics_process(false)


func _hit(area):
	if not area.owner.is_in_group(group_spawned_from):
		area.take_damage(damage)
		despawn()
		disable()


func _life_timer_timeout():
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2.ZERO, 0.3)
	await tween.finished
	despawn()
