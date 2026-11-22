class_name Slowness
extends SpeedEffects
func _init() -> void:
	self.id=&"mvz:slowness"
	self.modifier=MultiModifier.init(0.5)
func frost(damage:int) -> void:
	target.take_damage(damage,DamageType.FROST)
func reverse() -> void:
	modifier.assistant=2.0
	clear()
	apply()
