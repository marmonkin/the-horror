extends Node3D

@export var look_spots: Array[Node]

@onready var body: Node3D = $Body

var current_look_spot: Node

@export_category("Timer settings")
@onready var timer: Timer = $Timer

@export var min_turn_time:float = 1
@export var max_turn_time:float = 10

@export var min_sleep_time:float = 10
@export var max_sleep_time:float = 15

var current_timer: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body.active = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func what_next():
	pass


func switch_look_spot():
	pass


func active_state():
	pass


func sleepy_state():
	pass


func rand_timer():
	randomize()
	current_timer = randf_range(min_turn_time, max_turn_time)


func _on_timer_timeout() -> void:
	body.active = false
