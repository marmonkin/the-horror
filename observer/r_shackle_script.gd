extends Node3D

@export var health: float

@export_category("Jitter")
@export_range(0.0, 1, 0.1) var jitter_strength: float
@export var jitter_steps: int
@export var jitter_step_time: float

var origin_pos: Vector3
var origin_rot: Vector3
var tween_pos: Tween
var tween_rot: Tween

var offset

@onready var shackle_pivot: Node3D = $ShacklePivot


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	setup_shaker()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func setup_shaker():
	shackle_pivot.jitter_strength = jitter_strength
	shackle_pivot.jitter_steps = jitter_steps
	shackle_pivot.jitter_step_time = jitter_step_time
