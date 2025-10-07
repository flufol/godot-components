class_name StateMachine
extends Node

signal state_entered(state_name: String, state_node: State)

@export var starting_state: State

var states: Dictionary[String, State] = {}

@onready var current_state: State = starting_state


func _ready() -> void:
	assert(starting_state != null, "There is no current state")
	
	for child in get_children():
		if child is State:
			child.machine = self
			states[child.name] = child
			child.initialize()
			
	current_state.enter()


func _process(delta: float) -> void:
	current_state.process(delta)


func _physics_process(delta: float) -> void:
	current_state.physics_process(delta)


func transition_to_state(state_name: String, args: Dictionary = {}) -> void:
	assert(current_state != null, "There is no current state")
	
	var state = states.get(state_name)
	if state == null:
		return
	
	if state.can_enter(args):
		if current_state:
			current_state.exit()
			
		current_state = state
		current_state.enter(args)
		state_entered.emit(state_name, state)
	else:
		return


func get_state(state_name: String):
	state_name = state_name.to_pascal_case()
	return states.get(state_name)
