class_name ProjectileMovementPatternCircle
extends ProjectileMovementPattern


var radius: float = 5
var angle: float = 0.0


func _physics_process(delta: float) -> void:
	angle += projectile.speed * delta
	projectile.rotation = angle
	projectile.position.x += radius * cos(angle)
	projectile.position.y += radius * sin(angle)
