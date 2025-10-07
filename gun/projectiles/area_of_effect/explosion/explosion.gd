extends AreaOfAttack

@export var particles: PackedScene

func _ready() -> void:
	super()
	var instance = particles.instantiate()
	instance.global_position = global_position
	get_tree().get_root().add_child(instance)
