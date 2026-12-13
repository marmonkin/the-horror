extends Node3D

@export var camera_positions: Array[PhantomCamera3D]

@export var look_up: Control
@export var look_down: Control


var current_position_id: int = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_visual()
	camera_positions[current_position_id].priority = 1


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func change_cam_position(index: int):
	if (current_position_id + index < 0 || 
	current_position_id + index > camera_positions.size() - 1): return
	
	camera_positions[current_position_id].priority = 0
	current_position_id += index
	camera_positions[current_position_id].priority = 1
	
	update_visual()


func update_visual():
	if (current_position_id == 0): look_up.visible = false
	else: look_up.visible = true
	
	if (current_position_id == camera_positions.size() - 1): look_down.visible = false
	else: look_down.visible = true


func _on_look_up_mouse_entered() -> void:
	change_cam_position(-1)


func _on_look_down_mouse_entered() -> void:
	change_cam_position(1)
