class_name Sunlight
extends Supply
func init() -> void:
	self.value=25
	self.animation_jump_height=64.0
func _on_level_set() -> void:
	collect.connect(level._on_sunlight_collected)
