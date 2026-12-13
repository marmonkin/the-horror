extends Camera3D

@export var sensitivity: float = 0.15
@export var max_pitch_deg: float = 80.0
@export var max_yaw_deg: float = 90.0

var _start_rotation: Vector3

var _yaw_deg: float = 0.0:
	set(value):
		_yaw_deg = clampf(value, -max_yaw_deg, max_yaw_deg)

var _pitch_deg: float = 0.0:
	set(value):
		_pitch_deg = clampf(value, -max_pitch_deg, max_pitch_deg)


func _ready() -> void:
	_start_rotation = rotation
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	pass


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var mouse_delta: Vector2 = event.relative
		_yaw_deg = mouse_delta.x
		_pitch_deg = mouse_delta.y
		
		
		# TODO 4: clamp both offsets to their limits
		# TODO 5: apply the offsets to the camera's rotation
		pass

	# TODO 6 (optional): free the mouse when Esc is pressed
