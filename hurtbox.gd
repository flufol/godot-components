class_name HurtBox
extends Area2D

@export var health_component: HealthComponent

func _ready():
	assert(health_component != null, "Missing health component") 
	set_collision_layer_value(1, false)
	set_collision_mask_value(1, false)
	set_collision_layer_value(3, true)
	set_collision_mask_value(4, true)
	
	monitoring = false
	monitorable = true


func take_damage(amount: int):
	health_component.take_damage(amount)
