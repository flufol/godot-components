extends Crouch


@export var move_speed: float = 50
@export var acceleration: float = 9
@export var decceleration: float = 11


func physics_process(delta: float) -> void:
	if Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
		player.velocity.x = lerp(player.velocity.x, player.direction * move_speed, acceleration * delta)
		player.sprite.flip_h = player.direction == -1.0
	else:
		player.velocity.x = lerp(player.velocity.x, 0.0, decceleration * delta)
		if abs(player.velocity.x) < 0.1:
			machine.transition_to_state("Crouch")
	
	player.move_and_slide()


func process(delta: float) -> void:
	if Input.is_action_just_released("crouch"):
		machine.transition_to_state("Run")
