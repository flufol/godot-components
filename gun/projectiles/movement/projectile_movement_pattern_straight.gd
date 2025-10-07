class_name ProjectileMovementPatternStraight
extends ProjectileMovementPattern


func _physics_process(delta: float) -> void:
	projectile.velocity = projectile.direction * projectile.speed
