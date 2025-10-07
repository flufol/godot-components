class_name ProjectileMovementPatternSine
extends ProjectileMovementPattern

@export var amplitude: float = 100.0
@export var frequency: float = 7

var sine_wave_offset := 300.0


#func _physics_process(delta: float) -> void:
	#if abs(projectile.direction.x) > abs(projectile.direction.y):
		#projectile.position.y += amplitude * sin(frequency * projectile.position.x * delta)
	#else:
		#projectile.position.x += amplitude * sin(frequency * projectile.position.y * delta)
#



func _physics_process(delta: float) -> void:
	sine_wave_offset += delta * frequency

	if abs(projectile.direction.x) > abs(projectile.direction.y):
		# Move mainly in the x direction, modulating y for the sine wave
		projectile.velocity.y = amplitude * sin(sine_wave_offset)
		projectile.velocity.x = projectile.speed * projectile.direction.x
	else:
		# Move mainly in the y direction, modulating x for the sine wave
		projectile.velocity.x = amplitude * sin(sine_wave_offset)
		projectile.velocity.y = projectile.speed * projectile.direction.y

	#projectile.velocity = projectile.direction * projectile.speed
