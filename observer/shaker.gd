extends Node3D

@export var strength: float = 0.03
@export var rot_strength_deg: float = 1.5
@export var speed: float = 8.0
@export var shake_position: bool
@export var shake_rotation: bool

var _noise := FastNoiseLite.new()
var _base_pos: Vector3
var _base_rot: Vector3
var _t := 0.0

var active: bool = true

func _ready() -> void:
	randomize()
	_noise.seed = randi()
	_noise.frequency = 1.0
	_base_pos = position
	_base_rot = rotation

func _process(delta: float) -> void:
	_t += delta * speed
	
	var pos_offset := Vector3(
		_noise.get_noise_2d(_t, 0.0),
		_noise.get_noise_2d(_t, 50.0),
		_noise.get_noise_2d(_t, 100.0)
	)
	var rot_offset := Vector3(
		_noise.get_noise_2d(_t, 150.0),
		_noise.get_noise_2d(_t, 200.0),
		_noise.get_noise_2d(_t, 250.0)
	)
	
	if active:
		if shake_position:
			position = _base_pos + pos_offset * strength
		if shake_rotation:
			rotation = _base_rot + rot_offset * deg_to_rad(rot_strength_deg)
