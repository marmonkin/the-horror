extends Node3D

@export var look_spots: Array[Node]

@onready var body: Node3D = $Body

var current_look_spot: Node

var sleeping:bool = false
@export_category("Move settings")
@export var turn_trans: Tween.TransitionType = Tween.TRANS_CUBIC
@export var turn_ease: Tween.EaseType = Tween.EASE_OUT
@export var turn_duration: float = 0.6
@export var min_spin_speed: float = 0.5   # radians per second
@export var max_spin_speed: float = 3.0

var spin_speed: float = 0.0

@export_category("Timer settings")
@onready var look_timer: Timer = $"Look timer"
@onready var sleep_timer: Timer = $"Sleep timer"

@export var min_turn_time: float = 1
@export var max_turn_time: float = 10

@export var min_sleep_time: float = 10
@export var max_sleep_time: float = 15

@export var min_awake_time: float = 10
@export var max_awake_time: float = 10

var current_timer: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	enter_awake()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if sleeping:
		rotate_y(spin_speed * delta)


func enter_awake():
	sleeping = false
	await turn_to(pick_spot())
	body.active = true
	sleep_timer.start(randf_range(min_awake_time, max_awake_time))


func enter_sleep():
	sleeping = true
	body.active = false
	start_spin()
	sleep_timer.start(randf_range(min_sleep_time, max_sleep_time))


func switch_state():
	sleeping = !sleeping
	body.active = !body.active


func start_spin():
	var target: float = randf_range(min_spin_speed, max_spin_speed)
	target *= [-1.0, 1.0].pick_random()

	spin_speed = 0.0
	var tween := create_tween().set_parallel()
	tween.tween_property(self, "spin_speed", target, 2.0)
	tween.tween_property(self, "rotation:x", 0.0, 1.5)


func turn_to(spot: Node3D):
	var from = quaternion
	look_at(spot.global_position)
	var to = quaternion
	quaternion = from

	var tween := create_tween()
	tween.set_trans(turn_trans).set_ease(turn_ease)
	tween.tween_property(self, "quaternion", to, turn_duration)
	await tween.finished


func pick_spot():
	var options := look_spots.filter(func(s): return s != current_look_spot)
	if options.is_empty():
		options = look_spots
	current_look_spot = options.pick_random()
	return current_look_spot


func rand_sleep_timer():
	sleep_timer.wait_time = randf_range(min_turn_time, max_turn_time)
	sleep_timer.start()


func _on_timer_timeout() -> void:
	switch_state()
	
	if sleeping: enter_sleep()
	else: enter_awake()
