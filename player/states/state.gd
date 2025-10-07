class_name State
extends Node

var player: Player
var machine: StateMachine


func initialize() -> void:
	pass


func _ready() -> void:
	player = owner as Player
	
	if has_method("_process") or has_method("_physics_process"):
		push_error("This state should not implement _process() or _physics_process()")


func can_enter(_args: Dictionary = {}) -> bool:
	return true


func enter(_args: Dictionary = {}) -> void:
	pass


func process(_delta: float) -> void:
	pass


func physics_process(_delta: float) -> void:
	pass


func exit() -> void:
	pass


func _state_entered(_state_name: String, _state: State) -> void:
	pass
