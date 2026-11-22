class_name Freeze
extends SpeedEffects
func _init() -> void:
	id=&"mvz:freeze"
	self.modifier=MultiModifier.init(0.0)
func clear() -> void:
	super.clear()
	target.apply_effects([StatusEffect.init(&"mvz:slowness",3*duration.base)])
