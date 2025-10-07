class_name HitBox
extends Area2D

## Inflicts damage to a HurtBox

signal hit(area)
signal area_left(area)


func _ready() -> void:
	set_collision_layer_value(1, false)
	set_collision_mask_value(1, false)
	set_collision_layer_value(4, true)
	set_collision_mask_value(3, true)
	
	monitoring = true
	monitorable = false
	
	area_entered.connect(_area_entered)
	area_exited.connect(_area_exited)


func _area_entered(area):
	if area is HurtBox:
		emit_signal("hit", area)


func _area_exited(area):
	if area is HurtBox:
		emit_signal("area_left", area)
