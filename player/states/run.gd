extends State

@export var move_speed: float = 100
@export var acceleration: float = 9
@export var decceleration: float = 9


func enter(_args: Dictionary = {}) -> void:
	machine.transition_to_state("Jump", {"jump_buffer": true})


func physics_process(delta: float) -> void:
	if Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
		player.velocity.x = lerp(player.velocity.x, player.direction * move_speed, acceleration * delta)
		player.sprite.flip_h = player.direction == -1.0
	else:
		player.velocity.x = lerp(player.velocity.x, 0.0, decceleration * delta)
		if abs(player.velocity.x) < 	0.1:
			machine.transition_to_state("Idle")
	
	player.move_and_slide()


func process(delta: float) -> void:
	if not player.is_on_floor():
		machine.transition_to_state("Fall", {"from_floor": true})

	if Input.is_action_just_pressed("jump"):
		machine.transition_to_state("Jump")

	if Input.is_action_pressed("crouch"):
		machine.transition_to_state("CrouchWalk")
