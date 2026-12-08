class_name Slowness
extends SpeedEffect
@export var effect_modulate:ColorModifier=load(GlobalConst.combatant_modulate_modifiers[&"hypnotize"])
func init() -> void:
	self.id=&"mvz:slowness"
	self.modifier=MultiModifier.init(0.5)
func frost(damage:int) -> void:
	target.take_damage(damage,DamageType.FROST)
func cool_day() -> void:
	self.modifier.assistant=2.0
func apply() -> void:
	target.modulate_layers.add(effect_modulate)
	super.apply()
func clear() -> void:
	target.modulate_layers.remove(effect_modulate)
	super.clear()
