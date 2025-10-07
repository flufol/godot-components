@icon("res://assets/health_bar/HealthComponent.svg")
class_name HealthBar
extends TextureProgressBar

@export var health_component: HealthComponent
@export var hide_if_full: bool = false
@export var hide_if_empty: bool = false


func _ready():
	assert(health_component != null, "Missing health component") 
	
	max_value = health_component.max_health
	value = health_component.current_health
	
	health_component.damage_taken.connect(_health_changed)
	health_component.health_regenerated.connect(_health_changed)
	
	if hide_if_full:
		hide()


func _health_changed(_amount):
	var tween = get_tree().create_tween().bind_node(self).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "value", health_component.current_health, 0.4)
	
	if hide_if_full and health_component.current_health >= health_component.max_health or hide_if_empty == true and health_component.current_health <= 0:
		hide()
	else:
		show()
