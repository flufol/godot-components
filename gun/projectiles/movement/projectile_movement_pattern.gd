class_name ProjectileMovementPattern
extends Node

#var speed: int
#var direction := Vector2()

@onready var projectile = get_parent() as Projectile


func _ready() -> void:
	assert(projectile is Projectile, "parent is not a projectile")
	
	#await projectile.initializing_finished
	#speed = projectile.speed
	#direction = projectile.direction
	
	#init()


func init():
	pass
