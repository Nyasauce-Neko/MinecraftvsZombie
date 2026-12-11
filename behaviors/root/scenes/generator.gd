class_name Generator
extends Node2D
@export var level:Level
@export var started:bool=false:
	set(v):
		started=v
		if v:
			_on_started()
@export var finished:bool=false
@export var angry:bool=false
@export var hard_a:bool=false:
	set(v):
		hard_a=v
		hard_visual_check()
@export var hard_b:bool=false:
	set(v):
		hard_b=v
		hard_visual_check()
@export var hard_b_extra:bool=false:
	set(v):
		hard_b_extra=v
		hard_visual_check()
func hard_visual_check():
	if hard_b_extra and hard_b:
		hard_visual_update("hard_b_extra")
	elif hard_a:
		hard_visual_update("hard_a")
	elif hard_b:
		hard_visual_update("hard_b")
	else:
		hard_visual_update("normal")
@warning_ignore("unused_parameter")
func hard_visual_update(theme:String) -> void:
	pass
func _on_started() -> void:
	pass
func init() -> void:
	pass
