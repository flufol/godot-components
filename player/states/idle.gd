extends State


func enter(_args: Dictionary = {}) -> void:
	machine.transition_to_state("Jump", {"jump_buffer": true})


func process(_delta: float) -> void:
	if Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
		machine.transition_to_state("Run")
	
	if not player.is_on_floor():
		machine.transition_to_state("Fall", {"from_floor": true})
	
	if Input.is_action_just_pressed("jump"):
		machine.transition_to_state("Jump")
	
	if Input.is_action_pressed("crouch"):
		machine.transition_to_state("Crouch")
