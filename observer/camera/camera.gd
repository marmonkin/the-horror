extends Camera3D

@export var sensitivity: float = 0.15
@export var max_up_deg: float = 80.0
@export var max_down_deg: float = 80.0
@export var max_right_deg: float = 90.0
@export var max_left_deg: float = 90.0

@onready var ray_cast_3d: RayCast3D = $RayCast3D

var _start_rotation: Vector3

var _yaw_deg: float = 0.0:
	set(value):
		_yaw_deg = clampf(value, -max_left_deg, max_right_deg)

var _pitch_deg: float = 0.0:
	set(value):
		_pitch_deg = clampf(value, -max_up_deg, max_down_deg)


func _ready() -> void:
	_start_rotation = rotation
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	pass


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.is_pressed() and ray_cast_3d.is_colliding():
		var clickable = ray_cast_3d.get_collider() as Clickable
		
		if clickable:
			clickable.resolve_click(event)
		
	if event is InputEventMouseMotion:
		var mouse_delta: Vector2 = event.relative
		_yaw_deg = mouse_delta.x * sensitivity + _yaw_deg
		_pitch_deg = mouse_delta.y * sensitivity + _pitch_deg
		
		rotation.x = -deg_to_rad(_pitch_deg)
		rotation.y= -deg_to_rad(_yaw_deg)
