class_name Sunlight
extends Supply
func init() -> void:
	self.value=25
	self.animation_jump_height=64.0
func _on_level_set() -> void:
	collect.connect(level._on_sunlight_collected)
func _init() -> void:
	value_changed.connect(visual_update)
func visual_update(v:int) -> void:
	$Sprite2D.animation=reverse(v>=0)
func reverse(b:bool) -> StringName:
	if b:
		return &"default"
	else:
		return &"reversed"
