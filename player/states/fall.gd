extends State


@export var fall_gravity: float = 1200

var run_state: State
var jump_state: State


func enter(args: Dictionary = {}) -> void:
	var from_floor = args.get("from_floor", false)
	jump_state = machine.get_state("Jump")
	run_state = machine.get_state("Run")
	
	if jump_state and from_floor:
		jump_state.start_coyote_time()


func physics_process(delta: float) -> void:
	if run_state:
		player.velocity.x = (lerp(player.velocity.x, player.direction * run_state.move_speed, run_state.acceleration * delta))
	player.velocity.y += get_gravity() * delta
	player.move_and_slide()

#TODO Add fast falling state
func process(delta: float) -> void:
	if player.is_on_floor():
		if abs(player.velocity.x) < 0.1:
			machine.transition_to_state("Idle")
		else:
			machine.transition_to_state("Run")
	
	if Input.is_action_just_pressed("jump"):
		if jump_state:
			jump_state.start_jump_buffer()
		machine.transition_to_state("Jump", {"coyote_time": true})
		machine.transition_to_state("Jump")
		
	if machine.get_state("Jump"):
		if Input.is_action_just_released("jump")\
		and player.velocity.y < machine.get_state("Jump").minimum_jump_height\
		and machine.get_state("Jump").variable_jump_height:
			player.velocity.y = machine.get_state("Jump").minimum_jump_velocity
	
	if Input.is_action_just_pressed("slam"):
		machine.transition_to_state("GroundSlam")


func get_gravity() -> float:
	if jump_state:
		if player.velocity.y < 0.0:
			var jump_gravity = \
			((-2.0 * jump_state.jump_height) / (jump_state.jump_time_to_peak * jump_state.jump_time_to_peak)) * -1.0
			return jump_gravity
		else:
			var new_fall_gravity = \
			((-2.0 * jump_state.jump_height) / (jump_state.jump_time_to_descent * jump_state.jump_time_to_descent)) * -1.0
			return new_fall_gravity
	else:
		return fall_gravity
