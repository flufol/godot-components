class_name Player
extends CharacterBody2D

signal touched_ground

var direction: float

var was_on_floor: bool = false

@onready var state_machine := $StateMachine
@onready var sprite := $Sprite2D
@onready var collision := $CollisionShape2D
@onready var anim := $AnimationPlayer


func _ready() -> void:
	state_machine.state_entered.connect(change_animations)


func _physics_process(_delta: float) -> void:
	direction = Input.get_axis("move_left", "move_right")
	
	if is_on_floor() and not was_on_floor:
		touched_ground.emit()
	
	was_on_floor = is_on_floor()
	
	$CanvasLayer/Label.text = "Statemachine: " + str(state_machine.current_state.name)
	#$CanvasLayer/Label.text = "Can: " + str(state_machine.states.get("Jump").coyote_time_timer.time_left)


func change_animations(state_name: String, state: State) -> void:
	anim.play(state_name)
