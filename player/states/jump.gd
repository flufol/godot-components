extends State

@export var minimum_jump_height: float = 6
@export var jump_height: float = 16
@export var jump_time_to_peak: float = 0.2
@export var jump_time_to_descent: float = 0.15

@export var jump_count: int = 1
@export var variable_jump_height: bool = true

@export_subgroup("Coyote Time and Jump Buffering")
@export var do_jump_buffer: bool = true
@export var jump_buffer_duration: float = 1
@export var do_coyote_time: bool = true
@export var coyote_time_duration: float = 1

@onready var jump_velocity: float = ((2.0 * jump_height) / jump_time_to_peak) * -1.0
@onready var minimum_jump_velocity: float = ((2.0 * minimum_jump_height) / jump_time_to_peak) * -1.0

var times_jumped: int = 0

var jump_buffer_timer: Timer = Timer.new()
var jump_buffer_active: bool = false

var coyote_time_timer: Timer = Timer.new()


func initialize() -> void:
	player.touched_ground.connect(func(): times_jumped = 0)
	
	if do_jump_buffer:
		jump_buffer_timer.one_shot = true
		jump_buffer_timer.wait_time = jump_buffer_duration
		jump_buffer_timer.autostart = false
		add_child(jump_buffer_timer)
		jump_buffer_timer.timeout.connect(func(): jump_buffer_active = false)
	if do_coyote_time:
		coyote_time_timer.one_shot = true
		coyote_time_timer.wait_time = coyote_time_duration
		coyote_time_timer.autostart = false
		add_child(coyote_time_timer)


func can_enter(args: Dictionary = {}) -> bool:
	if args.get("coyote_time", false):
		return do_coyote_time and not coyote_time_timer.is_stopped() and times_jumped < jump_count
	
	if args.get("jump_buffer", false):
		return do_jump_buffer and jump_buffer_active == true
	
	return times_jumped < jump_count


func enter(args: Dictionary = {}) -> void:
	jump_buffer_active = false
	
	player.velocity.y = jump_velocity
	times_jumped += 1
	
	machine.transition_to_state("Fall")


func start_jump_buffer() -> void:
	if do_jump_buffer:
		jump_buffer_active = true
		jump_buffer_timer.start()


func start_coyote_time() -> void:
	if do_coyote_time:
		coyote_time_timer.start()
