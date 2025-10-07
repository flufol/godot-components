@icon("res://assets/health_component/HealthComponent.svg")
class_name HealthComponent
extends Node

signal damage_taken(amount)
signal health_regenerated(amount)
signal died

@export var max_health: int = 100
@export var health_regen_per_second: int = 0

var current_health: int:
	set(value):
		current_health = clamp(value, 0, max_health)

var health_regen_timer: Timer


func _ready():
	current_health = max_health
	damage_taken.connect(_damage_taken)
	
	if health_regen_per_second > 0:
		_create_health_regen_timer()


func take_damage(amount: int):
	amount = absi(amount)
	current_health = max(0, current_health - amount)
	print(current_health)
	damage_taken.emit(amount)


func regen_health(amount: int):
	amount = absi(amount) 
	current_health += amount
	
	health_regenerated.emit(amount)


func is_dead() -> bool:
	var is_dead = current_health == 0
	
	if is_dead:
		died.emit()

	return is_dead


func enable_regen():
	if health_regen_timer != null and not is_dead():
		if health_regen_per_second <= 0 or current_health == max_health and health_regen_timer.time_left > 0:
			health_regen_timer.stop()
		
		if health_regen_per_second > 0 and health_regen_timer.is_stopped():
			health_regen_timer.start()


func _create_health_regen_timer() -> void:
	if health_regen_timer == null:
		var new_timer = Timer.new()
		
		new_timer.wait_time = 1.0
		new_timer.one_shot = true
		health_regen_timer = new_timer
		
		add_child(new_timer)
		new_timer.timeout.connect(_health_regen_timer_timeout)


func _damage_taken(_amount: int):
	enable_regen()
	is_dead.call_deferred()


func _health_regen_timer_timeout():
	regen_health(health_regen_per_second)
