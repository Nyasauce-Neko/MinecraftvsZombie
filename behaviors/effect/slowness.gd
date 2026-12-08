class_name Slowness
extends SpeedEffect
func init() -> void:
	self.id=&"mvz:slowness"
	self.modifier=MultiModifier.init(0.5)
func frost(damage:int) -> void:
	target.take_damage(damage,DamageType.FROST)
func cool_day() -> void:
	self.modifier.assistant=1.0/modifier.assistant
