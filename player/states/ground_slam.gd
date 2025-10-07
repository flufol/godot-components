extends State


@export var slam_speed: float = 600	
@export var acceleration: float = 10


func physics_process(delta: float) -> void:
	player.velocity.x = 0
	player.velocity.y = lerp(player.velocity.y, slam_speed, acceleration * delta)
	player.move_and_slide()


func process(delta: float) -> void:
	if player.is_on_floor():
		machine.transition_to_state("Idle")
