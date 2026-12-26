extends Node3D

@onready var sub_viewport: SubViewport = $SubViewport
@onready var h_box_container: HBoxContainer = $SubViewport/HBoxContainer
@onready var sprite: Sprite3D = $Sprite3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite.texture = sub_viewport.get_texture()
	sprite.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_h_box_container_minimum_size_changed() -> void:
	sub_viewport.size = h_box_container.get_combined_minimum_size()


func _on_clickable_clicked_left() -> void:
	pass # Replace with function body.


func _on_clickable_clicked_right() -> void:
	pass # Replace with function body.


func _on_clickable_raycast_entered() -> void:
	sprite.visible = true


func _on_clickable_raycast_exited() -> void:
	sprite.visible = false
