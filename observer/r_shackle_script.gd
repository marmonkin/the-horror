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


@onready var shackle_pivot: Node3D = $shackle_pivot

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	
	origin_pos = shackle_pivot.position
	origin_rot = shackle_pivot.rotation


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_clickable_clicked_left() -> void:
	jitter_pos()
	jitter_rot()

func _on_clickable_clicked_right() -> void:
	jitter_rot()


func jitter_pos():
	if tween_pos:
		tween_pos.kill()
	
	tween_pos = create_tween()
	
	for i in jitter_steps:
		randomize_offset()
		
		tween_pos.tween_property(shackle_pivot, "position", origin_pos + offset, jitter_step_time)
	
	tween_pos.tween_property(shackle_pivot, "position", origin_pos, jitter_step_time)

func jitter_rot():
	if tween_rot:
		tween_rot.kill()
	
	tween_rot = create_tween()
	
	for i in jitter_steps:
		randomize_offset()
		
		tween_rot.tween_property(shackle_pivot, "rotation", origin_rot + offset / 2, jitter_step_time)
	
	tween_rot.tween_property(shackle_pivot, "rotation", origin_rot, jitter_step_time)


func randomize_offset():
		offset = Vector3(
			randf_range(-jitter_strength, jitter_strength),
			randf_range(-jitter_strength, jitter_strength),
			randf_range(-jitter_strength, jitter_strength)
			)
