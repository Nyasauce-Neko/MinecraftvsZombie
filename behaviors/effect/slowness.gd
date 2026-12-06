class_name Slowness
extends SpeedEffects
func init() -> void:
	self.id=&"mvz:slowness"
	self.modifier=MultiModifier.init(0.5)
func frost(damage:int) -> void:
	target.take_damage(damage,DamageType.FROST)
