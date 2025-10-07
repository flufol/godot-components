extends AreaOfAttack

@export var strength: float = 15.0
@export var accel: float = 8.5


func _ready() -> void:
	super()


func _physics_process(delta: float) -> void:
	for body in get_overlapping_bodies():
		var direction = body.global_position.direction_to(global_position)
		var vel = lerp(Vector2.ZERO, direction * strength, accel * delta)
		body.velocity += vel
