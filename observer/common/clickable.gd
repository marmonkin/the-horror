@icon("res://2D/mouse_left_outline.png")
extends Area3D
class_name Clickable

signal clicked_left
signal clicked_right

signal raycast_entered
signal raycast_exited

func resolve_click(event: InputEvent):
	if event is InputEventMouseButton and event.is_pressed():
		if event.button_index == MOUSE_BUTTON_LEFT:
			emit_signal("clicked_left")
		if event.button_index == MOUSE_BUTTON_RIGHT:
			emit_signal("clicked_right")

func resolve_raycast_entered():
	emit_signal("raycast_entered")


func resolve_raycast_exited():
	emit_signal("raycast_exited")
