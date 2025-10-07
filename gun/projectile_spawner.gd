@tool
@icon("res://assets/ProjectileSpawner.svg")
class_name ProjectileSpawner
extends Node2D

@export var projectile: PackedScene
@export var projectile_speed: int = 0
@export var fire_rate: float = 0.2
@export_range(0, 360, 1) var spread: float = 0:
	set(value):
		spread = value
		queue_redraw()

@export var num_of_projectiles: int = 1
@export var spawn_position := Vector2(): 
	set(value):
		spawn_position = value
		queue_redraw()
@export var direction := Vector2():
	set(value):
		direction = value
		queue_redraw()

@export_group("Debug")
@export_enum("Off", "EditorOnly", "RunningOnly", "Both") var spawn_position_debug_setting: int:
	set(value):
		spawn_position_debug_setting = value
		queue_redraw()
@export_enum("Off", "EditorOnly", "RunningOnly", "Both") var direction_debug_setting: int:
	set(value):
		direction_debug_setting = value
		queue_redraw()
@export_enum("Off", "EditorOnly", "RunningOnly", "Both") var spread_debug_setting: int:
	set(value):
		spread_debug_setting = value
		queue_redraw()

var pool: Array = []
var pool_index: int = 0
var pool_size: int = 3000
var time_since_last_shot: float = 0.0


func _ready():
	assert(projectile != null, "projectile not chosen")
	

func _process(delta: float) -> void:
	if Engine.is_editor_hint():
		return
		
	time_since_last_shot += delta


func shoot():
	if not can_fire(): return
	
	var angle = rotation_degrees
	var angle_step = spread / (num_of_projectiles - 1)
	var start_angle = angle - spread / 2
	
	if num_of_projectiles == 1:
		instantiate_projectile(direction, projectile_speed, 0)
	elif num_of_projectiles > 1:
		for i in num_of_projectiles:
			var final_angle = start_angle + i * angle_step
			instantiate_projectile(direction, projectile_speed, final_angle)
	
	time_since_last_shot = 0.0


func instantiate_projectile(direction: Vector2 = direction, speed: int = projectile_speed, angle: float = 0):
	var instance = null
	
	if pool.size() < pool_size:
		instance = projectile.instantiate()
		pool.append(instance)
		add_child(instance)
	else:
		instance = pool[pool_index]
		pool_index = wrapi(pool_index + 1, 0, pool_size - 1)
		
	if speed == -1:
		instance.init(global_position + spawn_position, angle, direction, owner.get_groups()[0])
	else:
		instance.init(global_position + spawn_position, angle, direction, owner.get_groups()[0], speed)


func can_fire():
	return time_since_last_shot >= fire_rate


func _draw():
	if (spawn_position_debug_setting == 1 and Engine.is_editor_hint())\
	or (spawn_position_debug_setting == 2 and not Engine.is_editor_hint())\
	or spawn_position_debug_setting == 3:
		draw_circle(spawn_position, 0.5, Color.WHITE)

	if (direction_debug_setting == 1 and Engine.is_editor_hint())\
	or (direction_debug_setting == 2 and not Engine.is_editor_hint())\
	or direction_debug_setting == 3:
		draw_line(spawn_position, spawn_position + direction.normalized() * 5, Color.GREEN, 0.5)
	
	if (spread_debug_setting == 1 and Engine.is_editor_hint())\
	or (spread_debug_setting == 2 and not Engine.is_editor_hint())\
	or spread_debug_setting == 3:
		draw_line(spawn_position, spawn_position + direction.normalized().rotated(deg_to_rad(spread / 2)) * 5, Color.BLACK, 0.5)
		draw_line(spawn_position, spawn_position + direction.normalized().rotated(deg_to_rad(-spread / 2)) * 5, Color.BLACK, 0.5)
