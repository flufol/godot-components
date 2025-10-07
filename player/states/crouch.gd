class_name Crouch
extends State


@export var collision: CollisionShape2D


func initialize() -> void:
	assert(collision != null, "A collision shape has not been selected")


func enter(args: Dictionary = {}) -> void:
	#player.velocity = Vector2.ZERO
	player.collision.disabled = true
	collision.disabled = false


func process(delta: float) -> void:
	if Input.is_action_just_released("crouch"):
		machine.transition_to_state("Idle")
	
	if Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
		machine.transition_to_state("CrouchWalk")


func exit() -> void:
	player.collision.disabled = false
	collision.disabled = true
