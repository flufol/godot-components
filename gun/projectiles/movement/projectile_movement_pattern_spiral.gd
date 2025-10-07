class_name ProjectileMovementPatternSpiral
extends ProjectileMovementPattern


@export var rotation_speed: float = 4.0


func _physics_process(delta: float) -> void:
	projectile.direction = projectile.direction.rotated(rotation_speed * delta)
	projectile.velocity = projectile.direction * projectile.speed
