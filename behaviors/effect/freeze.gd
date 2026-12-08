class_name Freeze
extends SpeedEffect
@export var effect_modulate:ColorModifier=load(GlobalConst.combatant_modulate_modifiers[&"hypnotize"])
func init() -> void:
	id=&"mvz:freeze"
	self.modifier=MultiModifier.init(0.0)
func clear() -> void:
	target.modulate_layers.remove(effect_modulate)
	super.clear()
	target.apply_effects([StatusEffect.init(&"mvz:slowness",3*duration.base)])
func apply() -> void:
	target.modulate_layers.add(effect_modulate)
	super.apply()
